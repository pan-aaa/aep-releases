"""Caller-pinned review authority and phase transitions. Proposals never approve themselves."""
import hashlib
import json
from pathlib import Path
import re
import stat

STAGES = {'generation': 'generation-inputs', 'review': 'generated-candidate', 'release': 'release-inputs-reviewed',
          'verification': 'verification-inputs-reviewed'}
EDGES = {'generation-inputs': 'generated-candidate', 'generated-candidate': 'release-inputs-reviewed',
         'release-inputs-reviewed': 'verification-inputs-reviewed'}


def require(ok, reason):
    if not ok:
        raise ValueError(reason)


def sha(path):
    with Path(path).open('rb') as stream:
        return hashlib.file_digest(stream, 'sha256').hexdigest()


def plain(path):
    path = Path(path)
    require(path.is_absolute(), 'Expected absolute trusted path')
    for item in (path, *path.parents):
        if item.exists() or item.is_symlink():
            require(not item.is_symlink() and not getattr(item, 'is_junction', lambda: False)()
                    and not (getattr(item.lstat(), 'st_file_attributes', 0) & stat.FILE_ATTRIBUTE_REPARSE_POINT),
                    'Linked authority/reference path refused')
    return path


def record(path):
    return json.loads(plain(path).read_text(encoding='utf-8-sig'))


def authority(path, expected_sha, workspace, phase):
    require(path and isinstance(expected_sha, str) and re.fullmatch('[0-9a-f]{64}', expected_sha),
            'Caller-pinned external review authority required')
    path, workspace = plain(path), plain(workspace)
    require(not path.resolve().is_relative_to(workspace.resolve()), 'Authority cannot be inside inspected workspace')
    require(sha(path) == expected_sha, 'External review authority digest mismatch')
    value = record(path)
    require(set(value) == {'schemaVersion', 'decision', 'scopeId', 'workspaceRoot', 'manifest', 'policy',
                           'inputRoots', 'planSha256', 'phases', 'stage', 'parentAuthoritySha256',
                           'referenceRoot', 'reviewEvidence', 'toolBindings', 'phaseOutputs'}, 'Invalid review authority schema')
    require(value['schemaVersion'] == 1 and value['decision'] == 'accepted-inputs',
            'Candidate freeze is not accepted review authority')
    require(value['workspaceRoot'] == str(workspace), 'Authority workspace root mismatch')
    require(phase in STAGES and value['stage'] == STAGES[phase] and phase in value['phases'],
            'Authority does not approve this phase/stage')
    require(value['scopeId'] and re.fullmatch('[0-9a-f]{64}', value['planSha256']), 'Invalid authority binding')
    for key in ('manifest', 'policy', 'reviewEvidence'):
        ref = value[key]
        require(set(ref) == {'path', 'sha256'}, 'Invalid external evidence binding')
        source = plain(ref['path'])
        require(not source.resolve().is_relative_to(workspace.resolve()), 'External freeze input is self-hosted')
        require(sha(source) == ref['sha256'], 'External freeze evidence changed: ' + key)
    require(value['inputRoots'] and all(Path(v).is_absolute() for v in value['inputRoots'].values()),
            'Explicit reviewed input roots required')
    for root in value['inputRoots'].values():
        plain(root)
    reference = plain(value['referenceRoot'])
    require(reference.is_dir() and not reference.resolve().is_relative_to(workspace.resolve()),
            'Independent explicit referenceRoot required')
    for name, h in value['toolBindings'].items():
        require(Path(name).is_absolute() and sha(plain(name)) == h, 'Reviewed tool changed')
    mandatory = {str(Path(__file__).with_name(name)) for name in
                 ('input_scope.py', 'isolation_workspace.py', 'isolation_entry.py', 'phase_freeze.py', 'reference_inputs.py')}
    require(mandatory <= set(value['toolBindings']), 'Authority omits mandatory gate tools')
    require(isinstance(value['phaseOutputs'], dict), 'Exact phase output bindings required')
    for name, h in value['phaseOutputs'].items():
        require(isinstance(name, str) and name.split('/')[0] in ('.work', 'out')
                and all(part not in ('', '.', '..') for part in name.split('/'))
                and '\\' not in name and ':' not in name and not any(c in name for c in '*?[]'),
                'Only exact execution-output paths may be frozen')
        output = plain(workspace / name)
        require(output.resolve().is_relative_to(workspace.resolve()) and sha(output) == h,
                'Phase execution output changed')
    if phase != 'generation':
        require(isinstance(value['parentAuthoritySha256'], str)
                and re.fullmatch('[0-9a-f]{64}', value['parentAuthoritySha256']),
                'New phase requires explicit parent freeze binding')
    return value


def transition_proposal(parent_path, parent_sha, workspace, current_phase, next_stage, new_binding, evidence):
    parent = authority(parent_path, parent_sha, workspace, current_phase)
    require(EDGES.get(parent['stage']) == next_stage, 'Illegal phase transition')
    require(evidence and all(set(e) == {'path', 'sha256'} and sha(plain(e['path'])) == e['sha256'] for e in evidence),
            'Actual new phase evidence required')
    require(set(new_binding) == {'manifestSha256', 'policySha256', 'planSha256'}
            and all(isinstance(h, str) and re.fullmatch('[0-9a-f]{64}', h) for h in new_binding.values()),
            'Fresh phase binding required')
    require(new_binding['planSha256'] != parent['planSha256'], 'Do not inherit previous stage plan')
    return {'schemaVersion': 1, 'status': 'candidate-awaiting-independent-review', 'reviewed': False,
            'decision': 'proposal-only', 'scopeId': parent['scopeId'], 'parentAuthoritySha256': parent_sha,
            'nextStage': next_stage, 'binding': new_binding, 'evidence': evidence,
            'boundary': 'A trusted reviewer must issue and pin a new authority; reviewed=true alone is insufficient.'}
