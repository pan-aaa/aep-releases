"""Seal this limited production integration review; never write outside its directory."""
from datetime import datetime, timezone, timedelta
from pathlib import Path
import hashlib
import json
import sys

sys.dont_write_bytecode = True
P = Path(__file__).resolve().parent
sys.path.insert(0, str(P))
from audit import R, PINS, inventory, sha, read

assert not sys.flags.optimize
assert not (P / 'AUDIT-FAILURE.json').exists()
assert read(P / 'AUDIT-RESULT.json')['status'] == 'passed'
result = read(P / 'RESULT.json')
assert result['standards']['findings'] == result['spec']['findings'] == 0
assert result['integrationVerified'] and result['mainMayProceedToFinalFusion']
assert not result['releaseApproved'] and not result['providerMayRegister']
assert inventory() == read(P / 'PRODUCTION-SNAPSHOT.json')['inputs'], 'Production drift since review'
assert all(sha(R / rel) == digest for rel, digest in PINS.items())

code = read(P / 'CODE-EVIDENCE.json')
for group in code['anchors']:
    lines = (R / group['path']).read_text(encoding='utf-8').splitlines()
    for hit in group['hits']:
        assert lines[hit['line'] - 1] == hit['text']
refs = code['allExternalServiceAndNestedTypeReferences']
assert len(refs) == 1 and refs[0]['text'] == '.implements Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding$SelectionGuard;'
source_lines = (R / refs[0]['path']).read_text(encoding='utf-8').splitlines()
assert source_lines[refs[0]['line'] - 1].strip() == refs[0]['text']
assert code['unmatchedOptionalNeedles'] == [dict(path='target/java/com/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics.java', needle='v=7')]
diag = 'target/java/com/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics.java'
hits = [dict(line=i, text=line) for i, line in enumerate((R / diag).read_text(encoding='utf-8').splitlines(), 1) if 'owner!=null?7:candidates!=null?6:' in line]
assert len(hits) == 1
code['anchors'].append(dict(path=diag, needle='owner!=null?7:candidates!=null?6:', hits=hits))
code['unmatchedOptionalNeedles'] = []
with (P / 'CODE-EVIDENCE.json').open('w', encoding='utf-8', newline='\n') as stream:
    json.dump(code, stream, ensure_ascii=False, indent=2)
    stream.write('\n')

def save_new(name, value):
    with (P / name).open('x', encoding='utf-8', newline='\n') as stream:
        json.dump(value, stream, ensure_ascii=False, indent=2)
        stream.write('\n')

excluded = {'MANIFEST.json', 'SEAL.json', 'POST-SEAL-VERIFICATION.json'}
paths = sorted(x for x in P.rglob('*') if x.is_file() and x.relative_to(P).as_posix() not in excluded)
assert all('__pycache__' not in x.parts for x in paths)
files = [dict(path=x.relative_to(P).as_posix(), bytes=x.stat().st_size, sha256=sha(x)) for x in paths]
manifest = dict(schemaVersion=1, files=files, totalFiles=len(files), totalBytes=sum(x['bytes'] for x in files))
save_new('MANIFEST.json', manifest)
seal = dict(schemaVersion=1, sealedAt=datetime.now(timezone(timedelta(hours=8))).isoformat(),
            scope=result['scope'], status=result['status'], manifestSha256=sha(P / 'MANIFEST.json'),
            reviewSha256=sha(P / 'REVIEW.md'), resultSha256=sha(P / 'RESULT.json'),
            files=len(files), bytes=manifest['totalBytes'],
            productionSnapshotSha256=sha(P / 'PRODUCTION-SNAPSHOT.json'),
            generationReportSha256=PINS['.work/feature-generation-7ou7p3ud/report.json'],
            mainMayProceedToFinalFusion=True, releaseApproved=False, currentV222MayChange=False,
            providerMayRegister=False, runtimeVerified=False)
save_new('SEAL.json', seal)
assert {x.relative_to(P).as_posix() for x in P.rglob('*') if x.is_file()} == {x['path'] for x in files} | {'MANIFEST.json', 'SEAL.json'}
for row in files:
    file = P / row['path']
    assert file.stat().st_size == row['bytes'] and sha(file) == row['sha256']
assert sha(P / 'MANIFEST.json') == seal['manifestSha256']
assert all(sha(R / rel) == digest for rel, digest in PINS.items())
post = dict(status='passed', manifestSha256=sha(P / 'MANIFEST.json'), sealSha256=sha(P / 'SEAL.json'),
            resultSha256=sha(P / 'RESULT.json'), filesVerified=len(files), bytesVerified=manifest['totalBytes'],
            exactPayloadSet=True, fixedInputPinsRechecked=len(PINS), productionSnapshotRecheckedAtSealing=True,
            anchoredSourceLinesRechecked=True, releaseApproved=False, productionWritten=False)
save_new('POST-SEAL-VERIFICATION.json', post)
print(json.dumps(dict(seal=seal, post=post), ensure_ascii=False))
