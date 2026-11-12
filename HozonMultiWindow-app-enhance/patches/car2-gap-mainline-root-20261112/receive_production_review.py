"""Accept the fixed production review without approving a whole release."""
from pathlib import Path
import hashlib, json
P = Path(__file__).resolve().parent
R = P.parents[1]
V = R / 'patches/car2-gap-production-independent-review-20261113'
sha = lambda p: hashlib.sha256(p.read_bytes()).hexdigest()
read = lambda p: json.loads(p.read_bytes())
pins = {'MANIFEST.json':'3d0643dc6330b782762690fa896a86990fe7ede2d7f2a64e9ef1398226596bc8',
        'SEAL.json':'00672acb800052d967c19faaca29117a4f2d8a8d8556c9e0545bd4b95e4504e7',
        'RESULT.json':'30cedc226b4d556daa685d55f13fb466205eb11586d97dc060b65ed7444c78e8',
        'REVIEW.md':'b2fa6b45a5971c1d2be271a1d4454bba6ae7f5c10b3d1590001f9edb6d41c02a'}
for rel, digest in pins.items():
    assert sha(V / rel) == digest, rel
files = read(V / 'MANIFEST.json')['files']
for rel, row in files.items():
    p = V / rel
    assert p.stat().st_size == row['bytes'] and sha(p) == row['sha256'], rel
excluded = {'MANIFEST.json', 'SEAL.json', 'POST-SEAL-VERIFICATION.json'}
assert {p.relative_to(V).as_posix() for p in V.rglob('*') if p.is_file() and p.name not in excluded} == set(files)
post = read(V / 'POST-SEAL-VERIFICATION.json')
assert post['status'] == 'passed' and post['sealSha256'] == pins['SEAL.json']
result = read(V / 'RESULT.json')
assert result['mainMayReceiveAndCommitThisIntegration'] and result['mainMayContinueMinimalFusion']
assert not result['findings'] and result['standards']['openFindings'] == result['spec']['openFindings'] == 0
assert not result['wholeReleaseApproved'] and not result['releaseApproved'] and not result['runtimeVerified']
assert sha(P / 'INTEGRATION-VERIFICATION.json') == result['rootIntegrationReceiptSha256']
assert sha(P / 'PRODUCTION-SNAPSHOT.json') == result['rootProductionSnapshotSha256']
assert sha(R / result['generationReport']) == result['generationReportSha256']
for rel, row in read(P / 'PRODUCTION-SNAPSHOT.json').items():
    assert sha(R / rel) == row['sha256'] and (R / rel).stat().st_size == row['bytes'], rel
assert not read(R / 'metadata/release-plan.json')['reviewed']
receipt = dict(status='accepted-car2-production-integration', reviewPins=pins,
               reviewPayloadFiles=len(files), reviewPayloadBytes=sum(row['bytes'] for row in files.values()),
               integrationReceiptSha256=result['rootIntegrationReceiptSha256'],
               productionSnapshotSha256=result['rootProductionSnapshotSha256'],
               productionWritten=False, metadataWritten=False, releaseApproved=False, runtimeVerified=False)
(P / 'PRODUCTION-REVIEW-RECEPTION.json').write_text(json.dumps(receipt, indent=2) + '\n', encoding='utf-8')
print(json.dumps(receipt), flush=True)
