"""Read-only input audit. Writes only inside this pre-created audit directory."""
from pathlib import Path
import ast
import hashlib
import json

HERE = Path(__file__).resolve().parent
ROOT = HERE.parent.parent
INTEGRATION = ROOT / 'patches/v225-mainline-integration-20261115'
ALBUM = ROOT / 'patches/v225-album-tie-resolution-20261115-r2'
CANDIDATE = ALBUM / 'candidate/project'
COMBO = ROOT / 'patches/coldstart-combined-mainline-prep-20261115'
CROSS = ROOT / 'patches/cross-app-authority-isolation-20261115'
FREEZE = ROOT / 'patches/v224-release-freeze-20261113/FREEZE.json'
PLAN = ROOT / 'metadata/release-plan.json'
BOUND = {}

def digest(data):
    return hashlib.sha256(data).hexdigest()

def read(path):
    data = path.read_bytes()
    rel = path.relative_to(ROOT).as_posix()
    row = {'bytes': len(data), 'sha256': digest(data)}
    if rel in BOUND:
        assert BOUND[rel] == row, 'Input changed during audit: ' + rel
    BOUND[rel] = row
    return data

def load(path):
    return json.loads(read(path))

def info(path):
    read(path)
    return BOUND[path.relative_to(ROOT).as_posix()]

def write_local(name, value):
    path = HERE / name
    assert path.parent == HERE and not path.exists()
    path.write_text(json.dumps(value, ensure_ascii=False, indent=2) + '\n', encoding='utf-8')

expected_seals = {
    COMBO: 'f6000ba9721cd82155d286ed9e70c2d88d1bdd1ebe3458f27021dc23c18be6cd',
    CROSS: '70072553f024a291727994434c44c6f9539f8cb3a14d62ec05bff0b04e44ca19',
    ALBUM: 'ca53b606496bdfb2d343a0067012c7bff1b6e5201efcc67679faf56858c17f9e',
}
manifest_results = []
manifest_maps = {}
for folder, expected in expected_seals.items():
    seal = load(folder / 'SEAL.json')
    assert info(folder / 'SEAL.json')['sha256'] == expected
    rows = load(folder / 'MANIFEST.json')
    assert info(folder / 'MANIFEST.json')['sha256'] == seal['manifestSha256']
    assert len(rows) == seal['files']
    seen = set()
    total_bytes = 0
    for row in rows:
        assert row['path'] not in seen
        seen.add(row['path'])
        path = folder / row['path']
        assert path.resolve().is_relative_to(folder.resolve())
        actual = info(path)
        assert actual == {'bytes': row['bytes'], 'sha256': row['sha256']}, str(path)
        total_bytes += row['bytes']
    assert total_bytes == seal['bytes']
    assert info(folder / 'RESULT.json')['sha256'] == seal['resultSha256']
    manifest_maps[folder] = {row['path']: row for row in rows}
    manifest_results.append({'path': folder.relative_to(ROOT).as_posix(), 'files': len(rows), 'bytes': total_bytes, 'matched': True})

freeze = load(FREEZE)
assert info(FREEZE)['sha256'] == '9bfb792f48858e56a2e04524f50625b503f89a4d15384ee15acbbd4f6ab363a5'
frozen = freeze['inputs']
for rel, expected in frozen.items():
    assert info(ROOT / rel)['sha256'] == expected, 'Frozen production drift: ' + rel

script = read(INTEGRATION / 'apply_mainline.py')
ast.parse(script, filename='apply_mainline.py')
contract = load(INTEGRATION / 'APPLICATION-CONTRACT.json')
assert contract['scope'] == 'v225-root-exact-mainline-application'
assert contract['frozenInputsVerified'] == len(frozen) == 14724
assert contract['freeze'] == {'path': FREEZE.relative_to(ROOT).as_posix(), 'sha256': info(FREEZE)['sha256']}

expected_entries = {p.relative_to(CANDIDATE).as_posix(): p for p in (CANDIDATE / 'target/java').rglob('*.java')}
java_input_count = len(expected_entries)
for name in ('f10_contract.py', 'export_delegate.py', 'album_tie_export.py', 'offline_music_export.py'):
    expected_entries['scripts/' + name] = CANDIDATE / 'scripts' / name
expected_entries.update({
    'docs/music-delegate-schema.md': COMBO / 'SCHEMA.md',
    'docs/music-album-tie-schema.md': ALBUM / 'SCHEMA.md',
    'docs/music-public-priority-policy.md': CROSS / 'DIAGNOSTICS.md',
    'docs/music-external-membership.md': CROSS / 'MEMBERSHIP.md',
})
expected_rows = []
for rel, source in sorted(expected_entries.items()):
    target = ROOT / rel
    assert target.resolve().is_relative_to(ROOT.resolve())
    after = info(source)
    before = info(target) if target.exists() else None
    if before == after:
        continue
    assert before is None or rel in frozen and before['sha256'] == frozen[rel]
    expected_rows.append({'path': rel, 'before': before, 'after': after, 'source': source.relative_to(ROOT).as_posix()})
assert contract['files'] == expected_rows
assert len(expected_rows) == 17
assert len({r['path'] for r in expected_rows}) == 17
assert sum(r['path'].endswith('.java') for r in expected_rows) == 9
assert sum(r['path'].startswith('scripts/') for r in expected_rows) == 4
assert sum(r['path'].startswith('docs/') for r in expected_rows) == 4
assert all(not r['path'].endswith('.smali') for r in expected_rows)
assert not any(r['path'].endswith('regenerate_features.py') for r in expected_rows)
for rel, source in expected_entries.items():
    if source.is_relative_to(ALBUM):
        folder = ALBUM
    elif source.is_relative_to(COMBO):
        folder = COMBO
    else:
        folder = CROSS
    manifest_row = manifest_maps[folder][source.relative_to(folder).as_posix()]
    assert info(source) == {'bytes': manifest_row['bytes'], 'sha256': manifest_row['sha256']}

plan_bytes = read(PLAN)
assert plan_bytes == read(INTEGRATION / 'V224-PLAN-BEFORE.json')
assert digest(plan_bytes) == contract['beforePlanSha256']
assert plan_bytes.count(b'"reviewed": true') == 1
plan = json.loads(plan_bytes)
assert plan['reviewed'] is True
unreviewed_bytes = plan_bytes.replace(b'"reviewed": true', b'"reviewed": false', 1)
assert digest(unreviewed_bytes) == contract['unreviewedPlanSha256']
expected_plan = dict(plan)
expected_plan['reviewed'] = False
assert json.loads(unreviewed_bytes) == expected_plan
assert not (INTEGRATION / 'APPLICATION.json').exists()
assert not (INTEGRATION / 'before').exists()

schema_files = {rel: row for rel, row in BOUND.items() if rel in frozen and ('schema' in rel.lower())}
reviews = []
for axis in ('standards', 'spec'):
    paths = [
        ROOT / f'patches/v225-independent-{axis}-20261115/CROSS-APP-REVIEW.json',
        ROOT / f'patches/v225-album-implementation-{axis}-20261115-r2/RESULT.json',
    ]
    for path in paths:
        if not path.exists():
            reviews.append({'path': path.relative_to(ROOT).as_posix(), 'present': False})
            continue
        report = load(path)
        counts = report.get('counts', report.get('priorityCounts'))
        reviews.append({'path': path.relative_to(ROOT).as_posix(), 'present': True, 'sha256': info(path)['sha256'],
            'status': report.get('status'), 'counts': counts, 'candidateSealSha256': report.get('candidateSealSha256')})

generator_sha256 = info(ROOT / 'scripts/regenerate_features.py')['sha256']
for rel, expected in BOUND.items():
    path = ROOT / rel
    assert path.stat().st_size == expected['bytes'] and digest(path.read_bytes()) == expected['sha256'], 'Input drift at finish: ' + rel

write_local('INPUTS.json', BOUND)
write_local('STATIC-VERIFICATION.json', {
    'mode': 'read-only-static-actual-file-verification',
    'candidateManifests': manifest_results,
    'frozenProductionFilesMatched': len(frozen),
    'candidateJavaInputsCompared': java_input_count,
    'contractFiles': expected_rows,
    'uniqueContractPaths': 17,
    'contractExact': True,
    'allContractSourcesMatchSealedManifest': True,
    'planExactSnapshot': True,
    'planUniqueReviewedBooleanOnly': True,
    'planBeforeSha256': contract['beforePlanSha256'],
    'planUnreviewedSha256': contract['unreviewedPlanSha256'],
    'productionNotApplied': True,
    'existingSchemaNamedFrozenInputs': schema_files,
    'productionGeneratorSha256': generator_sha256,
    'reviewsAtAuditTime': reviews,
    'boundInputsCount': len(BOUND),
    'allBoundInputsRehashedAtFinish': True,
    'unitTestsRun': False,
    'simulatedRows': False,
    'deviceOperations': 0,
    'gitWrites': False,
    'productionWrites': False,
})
print(json.dumps({'status': 'static-inputs-matched', 'frozenProductionFilesMatched': len(frozen), 'contractFiles': len(expected_rows), 'boundInputs': len(BOUND), 'reviews': reviews}, ensure_ascii=False))
