"""Apply fixed reviewed diagnostic patches; preserve every reviewed raw pre/post hash."""
import hashlib
import json
from pathlib import Path

P = Path(__file__).resolve().parent
R = P.parents[1]
C = R / 'patches/cross-app-oem-package-diagnostics-r3-20261113'
V = R / 'patches/cross-app-oem-package-diagnostics-r3-review-20261113'
sha = lambda data: hashlib.sha256(data).hexdigest()
load = lambda path: json.loads(path.read_bytes())

assert not (P / 'APPLICATION.json').exists()
assert sha((C / 'SEAL.json').read_bytes()) == '82b0310c6b499e0f1a96a357dd25caa07d26ae370cc413bc185166008fb270d5'
assert sha((V / 'SEAL.json').read_bytes()) == '8d00023dad3313146dcb618e0b17791e802f8a6356203454c1ff6d108d67be57'
assert sha((V / 'RESULT.json').read_bytes()) == 'b2e0de0f98b289ec3f6dae72824c684d5ac17e538e7558ad4ae604fb3a38b4df'
review = load(V / 'RESULT.json')
assert review['integratable'] and review['P1'] == review['P2'] == 0
for directory in (C, V):
    manifest = load(directory / 'MANIFEST.json')
    rows = manifest if isinstance(manifest, list) else manifest['files']
    for item in rows:
        path = directory / item['path']
        raw = path.read_bytes()
        assert path.resolve().is_relative_to(directory.resolve())
        assert len(raw) == item['bytes'] and sha(raw) == item['sha256'], str(path)

patches = load(C / 'EXACT-PATCHES.json')
pins = load(C / 'SOURCE-PINS.json')
before, after = {}, {}
for item in pins:
    path = R / item['path']
    if item['v223BeforeSha256'] is None:
        assert not path.exists(), str(path)
    else:
        raw = path.read_bytes()
        assert sha(raw) == item['v223BeforeSha256'], str(path)
        before[item['path']] = raw
        after[item['path']] = raw
for phase_index, phase in enumerate(patches['orderedExistingSourcePhases']):
    for item in phase['patches']:
        key = item['path']
        raw = after[key]
        if 'stepBeforeSha256' in item:
            assert sha(raw) == item['stepBeforeSha256']
        text = raw.decode('utf-8').replace('\r\n', '\n')
        assert text.count(item['before']) == item['expectedMatches']
        text = text.replace(item['before'], item['after'])
        # R1 author serialized CRLF; R2 corrections serialized LF. Verify both
        # original intermediate and final byte pins instead of normalizing pins.
        after[key] = (text.replace('\n', '\r\n') if phase_index == 0 else text).encode('utf-8')
        if 'stepAfterSha256' in item:
            assert sha(after[key]) == item['stepAfterSha256']
for item in pins:
    if item['v223BeforeSha256'] is not None:
        assert sha(after[item['path']]) == item['r3AfterSha256']
for item in patches['newFiles']:
    raw = Path(item['candidate']).read_bytes()
    assert sha(raw) == item['sha256'] and not (R / item['path']).exists()
    after[item['path']] = raw

export_path = 'scripts/export_oem_package.py'
assert not (R / export_path).exists()
after[export_path] = (C / 'export_oem_package.py').read_bytes()
plan_path = 'metadata/release-plan.json'
before[plan_path] = (R / plan_path).read_bytes()
plan = load(R / plan_path)
assert plan['enhancementRevision'] == 'V2.0.23'
plan['reviewed'] = False
after[plan_path] = (json.dumps(plan, ensure_ascii=False, indent=2) + '\n').encode('utf-8')

for key, raw in before.items():
    path = P / 'before' / key
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_bytes(raw)
files = []
# Revoke the previous release approval before writing new feature inputs.
for key in [plan_path, *[key for key in after if key != plan_path]]:
    path = R / key
    assert (path.read_bytes() == before[key]) if key in before else not path.exists()
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_bytes(after[key])
    assert path.read_bytes() == after[key]
    files.append(dict(path=key, beforeSha256=sha(before[key]) if key in before else None,
                      afterSha256=sha(after[key])))
receipt = dict(status='applied-reviewed-diagnostics', files=files,
               candidateSealSha256=sha((C / 'SEAL.json').read_bytes()),
               reviewSealSha256=sha((V / 'SEAL.json').read_bytes()),
               productionWritten=True, releaseApproved=False, fullBuildStarted=False,
               runtimeVerified=False, businessCrossAppSwitchFixed=False)
(P / 'APPLICATION.json').write_text(json.dumps(receipt, ensure_ascii=False, indent=2) + '\n', encoding='utf-8')
print(json.dumps(receipt), flush=True)
