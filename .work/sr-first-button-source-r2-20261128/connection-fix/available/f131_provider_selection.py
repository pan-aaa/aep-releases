"""One accepted Full provider union; no generation, build or release authority."""
import copy
import hashlib
import re
from pathlib import Path

from input_scope import checked, plain, relative, require, PHASES
from feature_profiles import strict_json

PROJECT = Path('E:/muwindown/HozonMultiWindow-app-enhance')
MUSIC = Path('E:/muwindown/.work/package-staging/music-enhancement-multiwindow-music-enhancement-05.33.33-20261126-203714000/output/music-enhancement-workspace')
DATA = Path('E:/muwindown/.work/f131-inputs')
CONTROL = Path('E:/muwindown/.work/f131-prepare-control')
WORKSPACE = Path('E:/muwindown/.work/f131/full-workspace')
SOURCE = Path('E:/muwindown/.work/sr-first-button-source-r2-20261128/connection-fix/available')
PROOF = {'path': str(SOURCE / 'f131-provider-and-host-seams.candidate.json'),
         'sha256': 'd267db8e2df7207ce134af3afbea8dceb60809d125503452950bda678506f691'}
PARENTS = {
    'descriptor': ('metadata/profiles/full/profile.json', '42992e0bf195a6af4168832d54af9cdc0ca04d2de17c95f4ff22bcdff06b0cb8'),
    'scopeSource': ('metadata/isolation/production.scope-source.json', '98c5efbab80c64304b9572dc17ef85c4d6012cfd814176ab54fdb2c478447f12'),
    'plan': ('metadata/profiles/full/release-plan.json', '77e98059c614c4baa4a3d9558c9ab32c943b817153e4e7f8a068db1fb042a397'),
    'config': ('metadata/profiles/full/feature-generation.json', '739d67f28b43b70c55b16c6f4908a9e0dbbe87c340915d169f90d087fc96bae8'),
    'aep': ('metadata/profiles/full/aep.json', '79fdfb80bc0ce22e18a700621e52782166c09de2c43b8baa82de28216c2a0e9c'),
    'changes': ('metadata/profiles/full/change-source.json', 'dca02658746d00b3ab86d31de85077bfec624431604b606fea1674d81be6ddaf'),
}
NAMES = {'descriptor': 'profile.json', 'scopeSource': 'scope.json', 'plan': 'plan.json',
         'config': 'config.json', 'aep': 'aep.json', 'changes': 'changes.json'}
EVIDENCE_NAMES = ('full-installed-diff.json', 'full-feature-review.json', 'full-mainline-reception.json',
                  'music-installed-diff.json', 'music-generation-reception.json', 'music-generation-report.json',
                  'INTEGRATION.md', 'INTEGRATION-CHANGES.json', 'SOURCE-GIT-PUSH-RESULT.json')
TIMING = {'target/decoded/smali_classes3/com/hozonauto/sr/util/SrWorkerTiming.smali',
          'target/decoded/smali_classes3/com/hozonauto/sr/util/SrWorkerTiming$1.smali'}


def read_pair(binding, expected_path=None):
    require(isinstance(binding, dict) and set(binding) == {'path', 'sha256'}, 'Exact path/SHA pair required')
    require(isinstance(binding['path'], str) and Path(binding['path']).is_absolute(), 'Absolute input required')
    path = plain(Path(binding['path']))
    if expected_path is not None:
        require(path == plain(Path(expected_path)), 'Unapproved exact input path')
    require(isinstance(binding['sha256'], str) and re.fullmatch('[0-9a-f]{64}', binding['sha256']), 'Invalid SHA')
    raw = path.read_bytes()
    require(hashlib.sha256(raw).hexdigest() == binding['sha256'], 'Pinned input changed: ' + str(path))
    return strict_json(raw)


def parents():
    return {key: read_pair({'path': str(PROJECT / path), 'sha256': sha})
            for key, (path, sha) in PARENTS.items()}


def selection_facts():
    """Recompute the union from accepted maps, never relabel a Music generation."""
    proof = read_pair(PROOF)
    require(proof['profile'] == 'full' and proof['selection']['selectedCount'] == 264
            and proof['selection']['generatedByThisWork'] is False, 'Provider proof identity differs')
    values = []
    for item in proof['inputPins']:
        path = plain(Path(item['path']))
        raw = path.read_bytes()
        require(len(raw) == item['bytes'] and hashlib.sha256(raw).hexdigest() == item['sha256'],
                'Accepted provider evidence changed: ' + str(path))
        values.append(strict_json(raw) if path.suffix == '.json' else raw)
    require(len(values) == 9, 'Provider evidence set differs')
    old = {row['path']: row['afterSha256'] for row in values[0]}
    music = values[3]['generated']
    require(len(old) == 258 and len(old) == len(values[0]) and len(music) == 244, 'Parent map count differs')
    overlap = old.keys() & music.keys()
    require(len(overlap) == 236 and sum(old[p] != music[p] for p in overlap) == 38
            and len(old.keys() - music.keys()) == 22 and len(music.keys() - old.keys()) == 8,
            'Accepted union intersection differs')
    expected = {p: h for p, h in old.items() if p not in music}
    expected.update({p: h for p, h in music.items() if p not in TIMING})
    rows = proof['providerRows']
    selected = {row['targetPath']: row for row in rows}
    require(len(rows) == len(selected) == len(expected) == 264
            and {p: r['sha256'] for p, r in selected.items()} == expected
            and not expected.keys() & TIMING, 'Selected Full map differs')
    for target, row in selected.items():
        relative(target)
        require(target.startswith('target/decoded/smali_classes3/') and target.endswith('.smali')
                and row['partition'] == 'classes3.dex', 'Selected partition differs')
        provider = MUSIC if target in music else PROJECT
        require(plain(Path(row['sourcePath'])) == checked(provider, target), 'Provider origin differs')
    return proof, selected


def expected_scope(parent, selected):
    """Return exactly the existing declarations plus 38 replacements and six additions."""
    old_lifecycle = read_pair({'path': str(MUSIC / 'metadata/package-lifecycle.json'),
                               'sha256': '8232b1e3175352c93e783530adc6a9c4b28b35ec66dbbe9a8590b1f427bb9410'})
    current_lifecycle = read_pair({'path': str(PROJECT / 'metadata/package-lifecycle.json'),
                                   'sha256': '114e7acd6bcd50a636021a91251ba812fd6d45eee9f54dd3329c210686dd0581'})
    current_body = copy.deepcopy(current_lifecycle)
    collection = current_body.pop('collectionOnlyEntries', None)
    require(isinstance(collection, list) and len(collection) == 5 and current_body == old_lifecycle
            and len(old_lifecycle) == 13, 'Only the fixed historical collection configuration successor is allowed')
    result = copy.deepcopy(parent)
    lifecycle_rows = [row for row in result['files'] if row['path'] == 'metadata/package-lifecycle.json']
    require(len(lifecycle_rows) == 1, 'Historical lifecycle binding is not unique')
    lifecycle = lifecycle_rows[0]
    require(lifecycle == {'root': 'project', 'path': 'metadata/package-lifecycle.json',
                         'sha256': '8232b1e3175352c93e783530adc6a9c4b28b35ec66dbbe9a8590b1f427bb9410',
                         'role': 'configuration', 'action': 'copy', 'destination': 'metadata/package-lifecycle.json',
                         'phases': list(PHASES)}, 'Historical lifecycle scope preimage differs')
    lifecycle['sha256'] = '114e7acd6bcd50a636021a91251ba812fd6d45eee9f54dd3329c210686dd0581'
    require(result['rootSlots'] == ['project'], 'Original scope roots changed')
    result['rootSlots'] = ['project', 'music-provider', 'f131-inputs']
    copied = {}
    for row in result['files']:
        if row['action'] == 'copy':
            key = row['destination']
            if key in copied:
                require(all(copied[key][field] == row[field] for field in ('root', 'path', 'sha256', 'role', 'destination')), 'Parent scope duplicate differs')
            copied[key] = row
    replaced, added, retained = set(), set(), set()
    for target, item in selected.items():
        old = copied.get(target)
        if old is not None and old['sha256'] == item['sha256']:
            require(old['root'] == 'project' and old['path'] == target, 'Retained origin differs')
            retained.add(target)
            continue
        require(Path(item['sourcePath']) == checked(MUSIC, target), 'Override is not the accepted Music provider')
        if old is not None:
            require(old['root'] == 'project' and old['path'] == target, 'Replacement origin differs')
            replaced.add(target)
            for row in result['files']:
                if row['action'] == 'copy' and row['destination'] == target:
                    row.update(root='music-provider', path=target, sha256=item['sha256'])
        else:
            added.add(target)
            result['files'].append({'root': 'music-provider', 'path': target, 'sha256': item['sha256'],
                                    'role': 'generated', 'phases': ['generation', 'release', 'verification'],
                                    'action': 'copy', 'destination': target})
    require((len(retained), len(replaced), len(added)) == (220, 38, 6), 'Exact provider delta differs')
    return result


def row_key(row):
    import json
    return json.dumps(row, sort_keys=True, ensure_ascii=False, separators=(',', ':'))


def load_inputs(bindings, root, key, control, destination, reference_root, project_role):
    require(root == PROJECT and reference_root == PROJECT and key == 'full'
            and project_role == 'maintenance-project' and control == CONTROL and destination == WORKSPACE,
            'Standalone f131 inputs are limited to this native Full transaction')
    require(isinstance(bindings, dict) and set(bindings) == set(NAMES), 'Exactly six explicit input pairs required')
    values = {key: read_pair(bindings[key], DATA / name) for key, name in NAMES.items()}
    original = parents()
    descriptor = copy.deepcopy(original['descriptor'])
    for field in ('scopeSource', 'plan', 'config', 'aep', 'changes'):
        descriptor[field] = NAMES[field]
    require(values['descriptor'] == descriptor, 'Native Full descriptor changed outside six input locators')
    require(values['config'] == original['config'] and values['changes'] == original['changes']
            and values['changes']['changes'] == [], 'Original Full host ABI/config or empty operations changed')
    require(values['plan']['featureProfile'] == 'full' and values['plan']['reviewed'] is False,
            'Input preparation cannot approve a release')
    require(values['plan']['previousRecord'] == original['plan']['previousRecord']
            and values['plan']['previousApkPath'] == original['plan']['previousApkPath'], 'A4 prior baseline differs')
    proof, selected = selection_facts()
    expected = expected_scope(original['scopeSource'], selected)
    actual = copy.deepcopy(values['scopeSource'])
    refs = []
    for field, name in NAMES.items():
        refs.append({'root': 'f131-inputs', 'path': name, 'sha256': bindings[field]['sha256'],
                     'role': 'configuration', 'phases': list(PHASES), 'action': 'read', 'destination': None})
    evidence = [('provider-selection.json', PROOF['sha256'])]
    evidence.extend((name, item['sha256']) for name, item in zip(EVIDENCE_NAMES, proof['inputPins']))
    for name, sha in evidence:
        path = 'metadata/evidence/' + name
        require(hashlib.sha256(checked(DATA, path).read_bytes()).hexdigest() == sha, 'Read-only evidence alias differs')
        refs.append({'root': 'f131-inputs', 'path': path, 'sha256': sha, 'role': 'evidence',
                     'phases': list(PHASES), 'action': 'read', 'destination': None})
    # Self-referential scope SHA is inserted after reading, never embedded in scope.json.
    declared = [row for row in actual['files'] if row['root'] == 'f131-inputs']
    require(len({row_key(r) for r in declared}) == len(declared)
            and all(row in refs for row in declared), 'Unknown or duplicated standalone input reference')
    actual['files'] = [row for row in actual['files'] if row['root'] != 'f131-inputs']
    require({row_key(r) for r in actual['files']} == {row_key(r) for r in expected['files']}
            and len(actual['files']) == len(expected['files']), 'Scope changed outside the exact 44 provider destinations')
    actual.pop('files'); expected.pop('files')
    require(actual == expected, 'Scope identity/services/boundary changed')
    roots = {'project': {'path': str(PROJECT), 'role': 'maintenance-project', 'workProjectException': False},
             'music-provider': {'path': str(MUSIC), 'role': 'frozen-project', 'workProjectException': True},
             'f131-inputs': {'path': str(DATA), 'role': 'evidence-read-only', 'workProjectException': False}}
    values['scopeSource']['files'] = [row for row in values['scopeSource']['files'] if row['root'] != 'f131-inputs'] + refs
    return values, roots


def check_workspace(workspace):
    """Before direct lower: actual 264 generated + 81 preserved and exact package inventory."""
    require(plain(Path(workspace)) == WORKSPACE, 'Only this Full workspace is admitted')
    proof, selected = selection_facts()
    original = parents()
    cfg = original['config']
    require(cfg['dexPartition'] == 'smali_classes3' and len(cfg['preservedHostClasses']) == 81,
            'Original Full host/partition contract differs')
    expected = {p: item['sha256'] for p, item in selected.items()}
    for item in cfg['preservedHostClasses']:
        require(item['path'] not in expected, 'Generated/host collision')
        expected[item['path']] = item['sha256']
    require(len(expected) == 345, 'Duplicate preserved host')
    owners = set()
    for path, sha in expected.items():
        raw = checked(WORKSPACE, path).read_bytes()
        require(hashlib.sha256(raw).hexdigest() == sha, 'Prepared Full class differs: ' + path)
        classes = re.findall(rb'^\.class[^\r\n]* (L[^\s;]+;)\s*$', raw, re.M)
        expected_owner = ('L' + path.split('smali_classes3/', 1)[1][:-6] + ';').encode('ascii')
        require(classes == [expected_owner] and expected_owner not in owners, 'Class owner/partition collision')
        owners.add(expected_owner)
    partition = checked(WORKSPACE, 'target/decoded/smali_classes3')
    found = {p.relative_to(WORKSPACE).as_posix() for prefix in cfg['packagePrefixes']
             for p in checked(partition, prefix.rstrip('/')).rglob('*.smali')}
    require(found == set(expected), 'Original Full feature package inventory differs')
    for target in TIMING:
        require(not checked(WORKSPACE, target).exists(), 'TimingExcluded class appeared')
    for item in proof['hostMethodDelta']:
        require(expected.get(item['targetPath']) == item['after']['sha256'], 'Installed two-host fix differs')
    return {'profile': 'full', 'generatedSelection': 264, 'preservedHosts': 81,
            'inventory': 345, 'providerSelectionSha256': PROOF['sha256'],
            'newGeneration': False, 'runtimeVerified': False, 'releaseApproved': False}
