"""Prepare four exact diagnostic source changes and the reviewed exporter increment."""
from pathlib import Path
import difflib, hashlib, json
P = Path(__file__).resolve().parent
R = P.parents[1]
A = R / 'patches/cross-app-oem-follow-diagnostics-20261113'
B = R / 'patches/cross-app-oem-follow-diagnostics-r2-20261113'
sha = lambda p: hashlib.sha256(p.read_bytes()).hexdigest()
read = lambda p: json.loads(p.read_bytes())
assert not (P / 'PREPARATION.json').exists()
pins = {A:'1ba7e1b7c0faddd61dbe2881ad5bcee8dba94c677767f5966f58de92337b75af',
        B:'c08aa2454d68cb79e80b6c27a019a4a0762c85e14483b71f463d949d3519c354'}
for folder, digest in pins.items():
    assert sha(folder / 'SEAL.json') == digest
    for row in read(folder / 'SEAL.json'):
        path = folder / row['path']
        assert path.stat().st_size == row['bytes'] and sha(path) == row['sha256'], row['path']
core = R / 'patches/car1-package-update-mainline-root-20261113'
assert read(core / 'INTEGRATION-VERIFICATION.json')['status'] == 'package-recovery-production-static-verified-awaiting-independent-review'
assert all(sha(R / rel) == row['sha256'] for rel, row in read(core / 'PRODUCTION-SNAPSHOT.json').items())
increment = {row['path']:row for row in read(B / 'CHANGES.json')}
files = []
for row in read(A / 'INTEGRATION.json')['changes']:
    rel = row['path']
    original = A / 'candidate/project' / rel
    assert sha(original) == row['afterSha256']
    source = original
    if rel in increment:
        changed = increment[rel]
        assert changed['beforeSha256'] == row['afterSha256']
        source = B / changed['postimagePath']
        assert sha(source) == changed['afterSha256']
    destination = R / rel
    assert sha(destination) == row['beforeSha256'], rel
    before = P / 'before' / rel
    before.parent.mkdir(parents=True, exist_ok=True)
    before.write_bytes(destination.read_bytes())
    patch = P / 'diffs' / (destination.name + '.diff')
    patch.parent.mkdir(parents=True, exist_ok=True)
    patch.write_text(''.join(difflib.unified_diff(destination.read_text(encoding='utf-8').splitlines(keepends=True),
                      source.read_text(encoding='utf-8').splitlines(keepends=True),
                      fromfile='a/'+rel, tofile='b/'+rel)), encoding='utf-8', newline='\n')
    files.append(dict(path=rel, source=source.relative_to(R).as_posix(), beforeSha256=sha(destination),
                      afterSha256=sha(source), rootDiff=patch.relative_to(P).as_posix(), rootDiffSha256=sha(patch)))
exporter = B / 'export_music_route.py'
assert sha(exporter) == increment['export_music_route.py']['afterSha256']
assert not (R / 'scripts/export_music_route.py').exists()
files.append(dict(path='scripts/export_music_route.py', source=exporter.relative_to(R).as_posix(),
                  beforeSha256=None, afterSha256=sha(exporter)))
helper = R / 'scripts/f10_contract.py'
assert sha(helper) == sha(A / 'f10_contract.py') == 'dcc642bc2f4d40a4ba76040fa13573b6cd7da3bbb377f2a3bc286e0c93c0745b'
assert len(files) == 5
receipt = dict(status='prepared-only-awaiting-pinned-route-review', files=files,
               authorSeals={p.relative_to(R).as_posix():v for p,v in pins.items()},
               coreIntegrationReceiptSha256=sha(core / 'INTEGRATION-VERIFICATION.json'),
               preservedHelperSha256=sha(helper), productionWritten=False, releaseApproved=False,
               runtimeVerified=False, crossAppOemFixed=False)
(P / 'PREPARATION.json').write_text(json.dumps(receipt, ensure_ascii=False, indent=2)+'\n', encoding='utf-8')
print(json.dumps(dict(status=receipt['status'], files=len(files), productionWritten=False)), flush=True)
