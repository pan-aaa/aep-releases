"""Bind the completed unified package-recovery verification to current production."""
from pathlib import Path
import hashlib, json
P = Path(__file__).resolve().parent
R = P.parents[1]
sha = lambda p: hashlib.sha256(p.read_bytes()).hexdigest()
read = lambda p: json.loads(p.read_bytes())
save = lambda p, v: p.write_text(json.dumps(v, ensure_ascii=False, indent=2) + '\n', encoding='utf-8')
assert not (P / 'INTEGRATION-VERIFICATION.json').exists(), 'Do not replace a fixed receipt'
gr = read(P / 'GENERATION.json')
assert gr['status'] == 'passed' and gr['exitCode'] == 0
gp = R / gr['report']
assert sha(gp) == gr['sha256']
generation = read(gp)
assert generation['status'] == 'passed' and generation['installed'] and generation['inputsUnchanged']
assert not generation['stubInDex'] and len(generation['sources']) == 45 and len(generation['generated']) == 197
validation = read(P / 'validation-candidate/REPORT.json')
assert validation['status'] == 'passed' and validation['selectedClasses'] == 197
assert validation['sourceGenerationSha256'] == sha(gp)
assert validation['strictDebugOnlyReadbackEqual'] and validation['actualTargetUnchangedDuringValidation']
assert len(validation['commands']) == 5 and all(row['exitCode'] == 0 for row in validation['commands'])
assert read(P / 'validation-candidate/READBACK-MISMATCHES.json') == []
abi = read(P / 'validation-candidate/SDK-ACTUAL-HOST-ABI.json')
assert not abi['errors'] and not abi['unresolvedInheritedMembers']
assert read(P / 'OFFLINE-REPORT.json')['status'] == 'passed'
identity = read(P / 'IDENTITY-OFFLINE-REPORT.json')
assert identity['status'] == 'passed' and identity['reviewedOutputByteEqual'] and identity['exitCode'] == 0
applied = read(P / 'APPLICATION.json')
assert applied['productionWritten'] and len(applied['files']) == 7
paths = set()
for row in applied['files']:
    assert sha(R / row['path']) == row['afterSha256'], row['path']
    paths.add(row['path'])
for row in generation['sources'] + generation['generated']:
    assert sha(R / row['path']) == row['sha256'], row['path']
    paths.add(row['path'])
host_inputs = read(P / 'validation-candidate/ACTUAL-HOST-INPUTS.json')
assert all(sha(R / rel) == digest for rel, digest in host_inputs.items())
car2 = read(R / 'patches/car2-gap-mainline-root-20261112/PRODUCTION-SNAPSHOT.json')
changes = {row['path'] for row in applied['files']} | {row['path'] for row in generation['generated']}
for rel, row in car2.items():
    if rel not in changes:
        assert sha(R / rel) == row['sha256'], rel
paths.update(['metadata/release-plan.json', generation['configuration']['path']])
assert not read(R / 'metadata/release-plan.json')['reviewed']
snapshot = {rel:dict(sha256=sha(R / rel), bytes=(R / rel).stat().st_size) for rel in sorted(paths)}
save(P / 'PRODUCTION-SNAPSHOT.json', snapshot)
files = ['PREPARATION.json', 'REVIEW-PINS.json', 'RECEPTION.json', 'APPLICATION.json', 'DRIVER-ORIGINS.json',
         'GENERATION.json', 'VALIDATION-DRIVER.json', 'OFFLINE-REPORT.json', 'IDENTITY-OFFLINE-REPORT.json',
         'PRODUCTION-SNAPSHOT.json', 'validation-candidate/REPORT.json',
         'validation-candidate/SDK-ACTUAL-HOST-ABI.json', 'validation-candidate/READBACK-MISMATCHES.json',
         'validation-candidate/ACTUAL-HOST-INPUTS.json']
receipt = dict(status='package-recovery-production-static-verified-awaiting-independent-review',
               files={rel:sha(P / rel) for rel in files}, generationReport=gp.relative_to(R).as_posix(),
               generationSha256=sha(gp), javaSources=45, generatedClasses=197,
               productionSnapshotFiles=len(snapshot), actualHostDefinitions=validation['actualTargetDefinitions'],
               sdkDefinitions=validation['sdkDefinitions'], assembledDexSha256=validation['assembledDexSha256'],
               runtimeVerified=False, positiveIdentityRowsVerified=False, crossAppOemFixed=False,
               releaseApproved=False, fullBuildStarted=False)
save(P / 'INTEGRATION-VERIFICATION.json', receipt)
print(json.dumps(receipt, ensure_ascii=False), flush=True)
