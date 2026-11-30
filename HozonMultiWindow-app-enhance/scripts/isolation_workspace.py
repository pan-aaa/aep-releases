"""Exact-file workspace planning and transactional materialization. Never runs a build."""
import argparse
import hashlib
import json
import os
from pathlib import Path
import re
import sys
import uuid

sys.dont_write_bytecode = True
from input_scope import PHASES, checked, digest, plain, relative, require, resolve


def read(path):
    return json.loads(Path(path).read_text(encoding='utf-8-sig'))


def encoded(value):
    return (json.dumps(value, ensure_ascii=False, sort_keys=True, indent=2) + '\n').encode('utf-8')


def seal(value):
    return hashlib.sha256(encoded(value)).hexdigest()


def trusted(spec, policy, manifest_sha):
    """Policy is caller-approved input, never inferred from manifest roots."""
    package = 'exactStockDecoded' in policy
    stock_allowed = {}
    require(set(policy) == ({'schemaVersion', 'scopeId', 'manifestSha256', 'roots', 'outputRoot'}
                            | ({'exactStockDecoded'} if package else set())),
            'Unknown caller policy fields')
    require(policy['schemaVersion'] == 1 and policy['scopeId'] == spec['scopeId'], 'Scope policy mismatch')
    require(re.fullmatch(r'[a-z0-9][a-z0-9-]{0,63}', spec['scopeId']) is not None, 'Unsafe scope ID')
    require(policy['manifestSha256'] == manifest_sha, 'Caller has not approved this manifest')
    require(set(policy['roots']) == set(spec['roots']), 'Caller root set differs')
    if package:
        from package_inputs import trusted_stock
        stock_allowed = trusted_stock(spec, policy)
    for name, rule in policy['roots'].items():
        require(set(rule) == {'path', 'role', 'workProjectException', 'copyPaths', 'readPaths'},
                'Invalid caller root rule')
        approved = Path(rule['path'])
        require(approved.is_absolute() and plain(approved).is_dir(), 'Approved root unavailable')
        require(str(Path(spec['roots'][name])).casefold() == str(approved).casefold(),
                'Manifest cannot rebind approved root: ' + name)
        parts = {s.casefold() for s in approved.parts}
        require(not parts.intersection({'.local', '.git', '__pycache__', 'out'}), 'Protected root refused')
        require(rule['role'] in ('maintenance-project', 'frozen-project', 'evidence-read-only'),
                'Unapproved root role')
        require(type(rule['workProjectException']) is bool, 'Explicit work root decision required')
        if rule['role'] == 'maintenance-project':
            require('.work' not in parts and not rule['workProjectException'], 'Historical project root refused')
        elif rule['role'] == 'frozen-project':
            require('.work' in parts and rule['workProjectException'], 'Frozen project needs exact caller exception')
        else:
            require(not rule['copyPaths'] and not rule['workProjectException'], 'Evidence root must remain read-only')
        for field in ('copyPaths', 'readPaths'):
            require(isinstance(rule[field], list), 'Exact caller path list required')
            require(len({p.casefold() for p in rule[field]}) == len(rule[field]), 'Duplicate caller path')
            for path in rule[field]:
                relative(path)
                require(not {p.casefold() for p in path.split('/')}.intersection({'.local', '.git', '__pycache__'}),
                        'Protected path refused by caller policy')
                if field == 'copyPaths':
                    require(path.split('/')[0].casefold() in
                            {'src', 'scripts', 'metadata', 'target', 'compile-only', 'patches', '.tools'}
                            or (package and path in stock_allowed.get(name, set())),
                            'Caller cannot approve history/output tree copy')
    allowed = {name: {a: {p.casefold() for p in rule[f]} for a, f in
                     (('copy', 'copyPaths'), ('read', 'readPaths'), ('omit', 'readPaths'))}
               for name, rule in policy['roots'].items()}
    for row in spec['files']:
        require(row['root'] in allowed and row['action'] in allowed[row['root']], 'Unapproved root/action')
        require(row['path'].casefold() in allowed[row['root']][row['action']],
                'File/action outside caller-approved scope: ' + row['path'])
    output = plain(Path(policy['outputRoot']))
    require(output.is_absolute() and output.is_dir(), 'Caller output root must already exist')
    for value in spec['roots'].values():
        root = Path(value).resolve()
        require(not output.resolve().is_relative_to(root) and not root.is_relative_to(output.resolve()),
                'Caller output root overlaps input roots')
    return output


def plan(manifest, policy_path, phases, destination):
    manifest, policy_path = plain(Path(manifest)), plain(Path(policy_path))
    manifest_sha, policy_sha = digest(manifest), digest(policy_path)
    spec, policy = read(manifest), read(policy_path)
    output = trusted(spec, policy, manifest_sha)
    require(phases and len(set(phases)) == len(phases) and set(phases) <= set(PHASES), 'Invalid phase selection')
    phases = [p for p in PHASES if p in phases]
    destination = plain(Path(destination))
    require(destination.is_absolute() and destination.parent == output, 'Destination outside approved output root')
    require(re.fullmatch(re.escape(spec['scopeId']) + r'-[a-zA-Z0-9-]+', destination.name), 'Destination scope differs')
    require(not destination.exists(), 'Destination already exists; no reuse or overwrite')
    copies, references, omitted, source_actions, parent_keys = {}, {}, {}, {}, set()
    for phase in phases:
        resolved = resolve(spec, phase, destination, verify=True)
        for action, entries in (('copy', resolved['copyFiles']), ('read', resolved['readReferences']),
                                ('omit', resolved['omittedInputs'])):
            for item in entries:
                source_key = item['source'].casefold()
                old_actions = source_actions.setdefault(source_key, set())
                require(not (action == 'omit' and 'copy' in old_actions or action == 'copy' and 'omit' in old_actions),
                        'Cross-phase copy/omit conflict: ' + item['source'])
                old_actions.add(action)
                if action == 'copy':
                    key = item['destination'].casefold()
                    if key in copies:
                        previous = copies[key]
                        require(all(previous[k] == item[k] for k in ('source', 'sha256', 'role', 'destination')),
                                'Cross-phase destination source/hash/role conflict: ' + item['destination'])
                        previous['phases'].append(phase)
                        continue
                    pieces = key.split('/')
                    require(not any('/'.join(pieces[:n]) in copies for n in range(1, len(pieces)))
                            and key not in parent_keys, 'Cross-phase destination file/directory conflict')
                    parent_keys.update('/'.join(pieces[:n]) for n in range(1, len(pieces)))
                    copies[key] = dict(item, phases=[phase])
                else:
                    store = references if action == 'read' else omitted
                    key = (source_key, item['role'])
                    if key in store:
                        require(store[key]['sha256'] == item['sha256'], 'Cross-phase reference hash conflict')
                        store[key]['phases'].append(phase)
                    else:
                        store[key] = dict(item, phases=[phase])
    copy_files = [copies[k] for k in sorted(copies)]
    result = {'schemaVersion': 1, 'scopeId': spec['scopeId'], 'phases': phases,
              'manifest': str(manifest), 'manifestSha256': manifest_sha,
              'policy': str(policy_path), 'policySha256': policy_sha,
              'destination': str(destination), 'copyFiles': copy_files,
              'readReferences': list(references.values()), 'omittedInputs': list(omitted.values()),
              'copyBytes': sum(Path(i['source']).stat().st_size for i in copy_files),
              'externalServices': spec['externalServices'], 'releaseApproved': False,
              'tools': {name: digest(Path(__file__).with_name(name)) for name in
                        ('input_scope.py', 'isolation_workspace.py')}}
    result['planSha256'] = seal(result)
    return result


def verify_tree(root, files, extra=()):
    """Only walk our newly assembled subtree; never scan input/history trees."""
    expected = {i['destination'].casefold(): i for i in files}
    exact_extra=list(extra)
    folded_extra={p.casefold() for p in exact_extra}
    require(len(folded_extra)==len(exact_extra),'Case-insensitive phase output collision')
    require(not (folded_extra & set(expected)),'Phase output overlaps copied input')
    extra=folded_extra
    found = set()
    for directory, dirs, names in os.walk(root, followlinks=False):
        plain(Path(directory))
        for name in dirs:
            plain(Path(directory) / name)
        for name in names:
            path = plain(Path(directory) / name)
            rel = path.relative_to(root).as_posix().casefold()
            require(rel not in found, 'Case-insensitive assembled path collision')
            found.add(rel)
            if rel in extra:
                continue
            require(rel in expected and path.is_file(), 'Undeclared file in assembled tree: ' + rel)
            require(digest(path) == expected[rel]['sha256'], 'Assembled digest differs: ' + rel)
    require(found == set(expected) | set(extra), 'Assembled file set differs')


def materialize(manifest, policy_path, phases, destination):
    resolved = plan(manifest, policy_path, phases, destination)
    destination = Path(resolved['destination'])
    token = uuid.uuid4().hex
    lock = destination.parent / ('.' + destination.name + '.lock')
    lock_data = encoded({'token': token, 'planSha256': resolved['planSha256']})
    stage = destination.parent / ('.' + destination.name + '.staging-' + token)
    acquired = False
    try:
        with lock.open('xb') as stream:
            stream.write(lock_data)
        acquired = True
        plain(destination.parent)
        require(not destination.exists(), 'Destination appeared after planning')
        stage.mkdir()
        for item in resolved['copyFiles']:
            source = plain(Path(item['source']))
            require(digest(source) == item['sha256'], 'Source changed before copy: ' + str(source))
            target = checked(stage, item['destination'])
            target.parent.mkdir(parents=True, exist_ok=True)
            with source.open('rb') as incoming, target.open('xb') as outgoing:
                while block := incoming.read(1024 * 1024):
                    outgoing.write(block)
            require(digest(target) == item['sha256'], 'Copy byte check failed: ' + str(target))
        verify_tree(stage, resolved['copyFiles'])
        # Recheck all sources, read references, manifest, policy and tool bindings before commit.
        require(plan(manifest, policy_path, phases, destination) == resolved, 'Inputs/policy/tools changed during assembly')
        receipt = dict(resolved, status='materialized-not-release-approved', materialized=True,
                       generated=False, built=False, runtimeVerified=False)
        with (stage / '.isolation-receipt.json').open('xb') as stream:
            stream.write(encoded(receipt))
        with (stage / '.isolation-entry.json').open('xb') as stream:
            stream.write(encoded(entry_binding(receipt)))
        verify_tree(stage, resolved['copyFiles'], ('.isolation-receipt.json', '.isolation-entry.json'))
        plain(destination.parent)
        require(not destination.exists(), 'Destination appeared before commit')
        # Windows rename refuses an existing destination. No replacement or merge operation is used.
        require(os.name == 'nt', 'Commit semantics currently verified for Windows only')
        stage.rename(destination)
        return receipt
    except BaseException as error:
        if stage.exists():
            failed = stage.with_name('.' + destination.name + '.failed-' + token)
            stage.rename(failed)
            with (failed / '.isolation-failure.json').open('xb') as stream:
                stream.write(encoded({'status': 'failed-quarantined', 'errorType': type(error).__name__,
                                      'error': str(error), 'finalDestinationAbsent': not destination.exists(),
                                      'planSha256': resolved['planSha256'], 'releaseApproved': False}))
        raise
    finally:
        if acquired:
            require(plain(lock).read_bytes() == lock_data, 'Lock changed; retained for owner investigation')
            lock.unlink()


def entry_binding(receipt):
    return {key: receipt[key] for key in ('schemaVersion', 'scopeId', 'manifest', 'manifestSha256',
                                          'policy', 'policySha256', 'destination', 'planSha256', 'phases')}


def verify_workspace(workspace, authority_path=None, authority_sha=None, phase=None):
    workspace = plain(Path(workspace))
    from phase_freeze import authority
    expected = authority(authority_path, authority_sha, workspace, phase)
    receipt = read(plain(workspace / '.isolation-receipt.json'))
    for key in ('scopeId', 'planSha256', 'phases'):
        require(receipt.get(key) == expected[key], 'Receipt differs from external authority: ' + key)
    require(receipt.get('destination') == expected['workspaceRoot'], 'Receipt root differs from authority')
    for key in ('manifest', 'policy'):
        require(receipt.get(key) == expected[key]['path'] and
                receipt.get(key + 'Sha256') == expected[key]['sha256'], 'Receipt external binding differs: ' + key)
    manifest, policy_path = Path(expected['manifest']['path']), Path(expected['policy']['path'])
    spec, policy = read(manifest), read(policy_path)
    require(spec['roots'] == expected['inputRoots'], 'Input root map differs from external authority')
    output = trusted(spec, policy, digest(manifest))
    require(workspace.parent == output and str(workspace) == receipt['destination'], 'Workspace receipt moved')
    require(receipt['status'] == 'materialized-not-release-approved' and receipt['releaseApproved'] is False,
            'Invalid assembly receipt status')
    # Plan against an uncreated sibling to validate source selection, then restore destination binding.
    current = plan(manifest, policy_path, receipt['phases'], output / (receipt['scopeId'] + '-verify-' + uuid.uuid4().hex))
    current['destination'] = str(workspace)
    current.pop('planSha256')
    current['planSha256'] = seal(current)
    for key, value in current.items():
        require(receipt.get(key) == value, 'Assembly receipt/input binding differs: ' + key)
    require(read(plain(workspace / '.isolation-entry.json')) == entry_binding(receipt), 'Entry binding differs')
    verify_tree(workspace, receipt['copyFiles'], ('.isolation-receipt.json', '.isolation-entry.json',
                                                *expected['phaseOutputs'].keys()))
    return {'status': 'passed-exact-assembled-workspace', 'scopeId': receipt['scopeId'],
            'copyFiles': len(receipt['copyFiles']), 'copyBytes': receipt['copyBytes'],
            'planSha256': receipt['planSha256'], 'releaseApproved': False, 'built': False}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('operation', choices=('plan', 'materialize', 'verify'))
    parser.add_argument('--manifest', type=Path)
    parser.add_argument('--policy', type=Path)
    parser.add_argument('--phase', action='append', choices=PHASES)
    parser.add_argument('--destination', type=Path, required=True)
    parser.add_argument('--authority', type=Path)
    parser.add_argument('--authority-sha256')
    args = parser.parse_args()
    try:
        if args.operation == 'verify':
            require(args.phase and len(args.phase) == 1, 'Verification needs exactly one approved phase')
            result = verify_workspace(args.destination, args.authority, args.authority_sha256, args.phase[0])
        else:
            require(args.manifest and args.policy and args.phase, 'Manifest, caller policy and phase required')
            operation = plan if args.operation == 'plan' else materialize
            result = operation(args.manifest, args.policy, args.phase, args.destination)
        print(json.dumps(result, ensure_ascii=False, indent=2))
    except (OSError, ValueError, KeyError, TypeError) as error:
        parser.exit(2, 'Stopped: ' + str(error) + '\n')


if __name__ == '__main__':
    main()
