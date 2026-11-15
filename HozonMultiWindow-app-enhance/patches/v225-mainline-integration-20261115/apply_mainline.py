"""Root-only exact source/script/schema application. Never approves, freezes, builds or operates a device."""
from pathlib import Path
import argparse
import hashlib
import json
import shutil

P = Path(__file__).resolve().parent
R = P.parent.parent
C = R / 'patches/v225-album-tie-resolution-20261115-r2/candidate/project'
COMBO = R / 'patches/coldstart-combined-mainline-prep-20261115'
CROSS = R / 'patches/cross-app-authority-isolation-20261115'
ALBUM = R / 'patches/v225-album-tie-resolution-20261115-r2'
FREEZE = R / 'patches/v224-release-freeze-20261113/FREEZE.json'
PLAN = R / 'metadata/release-plan.json'

def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()

def save(path, value):
    path.write_text(json.dumps(value, ensure_ascii=False, indent=2) + '\n', encoding='utf-8')

def verify_sources():
    for path, expected in [
        (COMBO / 'SEAL.json', 'f6000ba9721cd82155d286ed9e70c2d88d1bdd1ebe3458f27021dc23c18be6cd'),
        (CROSS / 'SEAL.json', '70072553f024a291727994434c44c6f9539f8cb3a14d62ec05bff0b04e44ca19'),
        (ALBUM / 'SEAL.json', 'ca53b606496bdfb2d343a0067012c7bff1b6e5201efcc67679faf56858c17f9e'),
        (FREEZE, '9bfb792f48858e56a2e04524f50625b503f89a4d15384ee15acbbd4f6ab363a5')]:
        assert sha(path) == expected, str(path)
    seal = json.loads((ALBUM / 'SEAL.json').read_bytes())
    assert sha(ALBUM / 'MANIFEST.json') == seal['manifestSha256']
    rows = json.loads((ALBUM / 'MANIFEST.json').read_bytes())
    for row in rows:
        path = ALBUM / row['path']
        assert path.resolve().is_relative_to(ALBUM.resolve())
        assert path.stat().st_size == row['bytes'] and sha(path) == row['sha256'], row['path']

def require_review(path):
    report = json.loads(path.read_bytes())
    counts = report.get('counts', report.get('priorityCounts'))
    assert counts is not None and counts['P1'] == counts['P2'] == 0, str(path)
    return dict(path=path.relative_to(R).as_posix(), sha256=sha(path))

parser = argparse.ArgumentParser()
parser.add_argument('--prepare', action='store_true')
parser.add_argument('--apply', action='store_true')
args = parser.parse_args()
assert args.prepare != args.apply
verify_sources()
frozen = json.loads(FREEZE.read_bytes())['inputs']
for rel, expected in frozen.items():
    assert sha(R / rel) == expected, 'V224 preimage drift: ' + rel
assert json.loads(PLAN.read_bytes())['reviewed'] is True
contract_path = P / 'APPLICATION-CONTRACT.json'
if args.prepare:
    assert not contract_path.exists()
    entries = {path.relative_to(C).as_posix(): path for path in (C / 'target/java').rglob('*.java')}
    for name in ('f10_contract.py', 'export_delegate.py', 'album_tie_export.py', 'offline_music_export.py'):
        entries['scripts/' + name] = C / 'scripts' / name
    entries.update({
        'docs/music-delegate-schema.md': COMBO / 'SCHEMA.md',
        'docs/music-album-tie-schema.md': ALBUM / 'SCHEMA.md',
        'docs/music-public-priority-policy.md': CROSS / 'DIAGNOSTICS.md',
        'docs/music-external-membership.md': CROSS / 'MEMBERSHIP.md'})
    rows = []
    for rel, source in sorted(entries.items()):
        target = R / rel
        after = dict(bytes=source.stat().st_size, sha256=sha(source))
        before = dict(bytes=target.stat().st_size, sha256=sha(target)) if target.exists() else None
        if before == after:
            continue
        assert target.resolve().is_relative_to(R.resolve())
        assert before is None or rel in frozen and before['sha256'] == frozen[rel]
        rows.append(dict(path=rel, before=before, after=after, source=source.relative_to(R).as_posix()))
    plan_bytes = PLAN.read_bytes()
    assert plan_bytes.count(b'"reviewed": true') == 1
    unreviewed = plan_bytes.replace(b'"reviewed": true', b'"reviewed": false', 1)
    original = json.loads(plan_bytes)
    original['reviewed'] = False
    assert json.loads(unreviewed) == original
    contract = dict(scope='v225-root-exact-mainline-application', sourceThreadId='01a1de30-b0e5-7c60-a4f1-314b6aa48cb0',
        freeze=dict(path=FREEZE.relative_to(R).as_posix(), sha256=sha(FREEZE)), frozenInputsVerified=len(frozen),
        beforePlanSha256=sha(PLAN), unreviewedPlanSha256=hashlib.sha256(unreviewed).hexdigest(), files=rows,
        note='Sources/scripts/schemas only. Root will run the original production generator once; no isolated generated smali copied.')
    save(contract_path, contract)
    (P / 'V224-PLAN-BEFORE.json').write_bytes(plan_bytes)
    print(json.dumps(dict(mode='prepared', files=len(rows), java=sum(r['path'].endswith('.java') for r in rows),
        scripts=sum(r['path'].startswith('scripts/') for r in rows), schemas=sum(r['path'].startswith('docs/') for r in rows),
        frozenInputsVerified=len(frozen), productionApplied=False)))
    raise SystemExit(0)
contract = json.loads(contract_path.read_bytes())
assert sha(PLAN) == contract['beforePlanSha256']
reviews = []
for axis in ('standards', 'spec'):
    reviews.append(require_review(R / f'patches/v225-independent-{axis}-20261115/CROSS-APP-REVIEW.json'))
    reviews.append(require_review(R / f'patches/v225-album-implementation-{axis}-20261115-r2/RESULT.json'))
for row in contract['files']:
    target = R / row['path']
    if row['before'] is None:
        assert not target.exists(), row['path']
    else:
        assert sha(target) == row['before']['sha256'] and target.stat().st_size == row['before']['bytes']
    source = R / row['source']
    assert source.stat().st_size == row['after']['bytes'] and sha(source) == row['after']['sha256']
assert not (P / 'APPLICATION.json').exists()
backup = P / 'before'
assert not backup.exists()
backup.mkdir()
shutil.copyfile(PLAN, backup / 'release-plan.json')
for row in contract['files']:
    if row['before'] is not None:
        dst = backup / row['path']
        dst.parent.mkdir(parents=True, exist_ok=True)
        shutil.copyfile(R / row['path'], dst)
PLAN.write_bytes(PLAN.read_bytes().replace(b'"reviewed": true', b'"reviewed": false', 1))
assert sha(PLAN) == contract['unreviewedPlanSha256']
for row in contract['files']:
    target = R / row['path']
    target.parent.mkdir(parents=True, exist_ok=True)
    shutil.copyfile(R / row['source'], target)
    assert sha(target) == row['after']['sha256']
save(P / 'APPLICATION.json', dict(scope=contract['scope'], productionApplied=True, generationPending=True,
    reviewed=False, metadataRevision='V2.0.24', finalRevisionPending='V2.0.25', contractSha256=sha(contract_path),
    files=len(contract['files']), reviews=reviews, unitTestsRun=False, deviceOperations=0, fullApkBuilt=False, runtimeVerified=False))
print(json.dumps(dict(mode='applied', files=len(contract['files']), reviewed=False, productionGenerationPending=True)))
