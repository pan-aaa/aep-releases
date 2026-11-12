"""Seal only a completed, unchanged Car2 production integration review."""
from pathlib import Path
from datetime import datetime, timezone, timedelta
import importlib.util
import json

P = Path(__file__).resolve().parent
R = P.parents[1]
spec = importlib.util.spec_from_file_location('car2_production_audit', P / 'audit.py')
audit = importlib.util.module_from_spec(spec)
spec.loader.exec_module(audit)
sha, read, save = audit.sha, audit.read, audit.save
excluded = {'MANIFEST.json', 'SEAL.json', 'POST-SEAL-VERIFICATION.json'}
assert all(not (P / name).exists() for name in excluded), 'Already sealed'
assert read(P / 'AUDIT-RESULT.json')['status'] == 'passed'
result = read(P / 'RESULT.json')
assert result['standards']['openFindings'] == result['spec']['openFindings'] == 0
assert result['findings'] == [] and result['mainMayReceiveAndCommitThisIntegration']
assert result['mainMayContinueMinimalFusion'] and not result['releaseApproved']
assert not result['runtimeVerified'] and not result['wholeReleaseApproved']
pins = read(P / 'PINS.json')
assert all(sha(R / rel) == pin for rel, pin in pins.items())
assert audit.inventory() == read(P / 'PRODUCTION-SNAPSHOT.json')['inputs'], 'Production changed before sealing'
stamp = datetime.now(timezone(timedelta(hours=8))).isoformat()
save('PRE-SEAL-CHECK.json', dict(status='passed', checkedAt=stamp, fixedInputs=len(pins),
    completeProductionInputs=result['productionInputs'], productionUnchanged=True,
    releaseApproved=False, runtimeVerified=False))
files = {path.relative_to(P).as_posix(): dict(bytes=path.stat().st_size, sha256=sha(path))
    for path in sorted(P.rglob('*')) if path.is_file() and path.name not in excluded}
save('MANIFEST.json', dict(schemaVersion=1, files=files))
save('SEAL.json', dict(schemaVersion=1, sealedAt=stamp, scope=result['scope'], status=result['status'],
    files=len(files), bytes=sum(row['bytes'] for row in files.values()),
    manifestSha256=sha(P / 'MANIFEST.json'), resultSha256=sha(P / 'RESULT.json'),
    reviewSha256=sha(P / 'REVIEW.md'), productionSnapshotSha256=sha(P / 'PRODUCTION-SNAPSHOT.json'),
    rootIntegrationReceiptSha256=result['rootIntegrationReceiptSha256'],
    rootProductionSnapshotSha256=result['rootProductionSnapshotSha256'],
    generationReportSha256=result['generationReportSha256'], dexSha256=result['dexSha256'],
    standardsOpenFindings=0, specOpenFindings=0, F1='closed', F2='closed',
    mainMayReceiveAndCommitThisIntegration=True, mainMayContinueMinimalFusion=True,
    releaseApproved=False, wholeReleaseApproved=False, runtimeVerified=False, currentV222MayChange=False))
assert {p.relative_to(P).as_posix() for p in P.rglob('*') if p.is_file()} - excluded == set(files)
for rel, row in files.items():
    assert sha(P / rel) == row['sha256'] and (P / rel).stat().st_size == row['bytes']
seal = read(P / 'SEAL.json')
assert seal['manifestSha256'] == sha(P / 'MANIFEST.json')
assert seal['resultSha256'] == sha(P / 'RESULT.json') and seal['reviewSha256'] == sha(P / 'REVIEW.md')
post = dict(status='passed', verifiedAt=datetime.now(timezone(timedelta(hours=8))).isoformat(),
    files=len(files), payloadBytes=seal['bytes'], exactPayloadSet=True,
    manifestSha256=sha(P / 'MANIFEST.json'), sealSha256=sha(P / 'SEAL.json'),
    resultSha256=sha(P / 'RESULT.json'), reviewSha256=sha(P / 'REVIEW.md'),
    mainMayReceiveAndCommitThisIntegration=True, mainMayContinueMinimalFusion=True,
    releaseApproved=False, runtimeVerified=False)
save('POST-SEAL-VERIFICATION.json', post)
print(json.dumps(post, ensure_ascii=False), flush=True)
