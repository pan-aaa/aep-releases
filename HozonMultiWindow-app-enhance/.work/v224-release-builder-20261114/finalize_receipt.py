"""Receive completed entry, frozen inputs and root's adjacent signed-APK evidence."""
from datetime import datetime, timezone, timedelta
from pathlib import Path
import hashlib
import json
import sys

R = Path('E:/muwindown/HozonMultiWindow-app-enhance')
P = Path(__file__).resolve().parent
A = R / '.work/release-20261114T190538159'
BUILD = 'multiwindow-05.33.33-20261114-190655486'
ROOT_COMPARISON = R / 'patches/v224-final-reception-root-20261114/ARTIFACT-HASHES.json'
F = R / 'patches/v224-release-freeze-20261113/FREEZE.json'


def read(path):
    return json.loads(path.read_bytes())


def sha(path):
    value = hashlib.sha256()
    with path.open('rb') as stream:
        for block in iter(lambda: stream.read(1048576), b''):
            value.update(block)
    return value.hexdigest()


def save(name, value):
    with (P / name).open('x', encoding='utf-8', newline='\n') as stream:
        json.dump(value, stream, ensure_ascii=False, indent=2)
        stream.write('\n')


assert Path.cwd().resolve() == R.resolve() and not sys.flags.optimize and sys.dont_write_bytecode
authorization = read(P / 'START-AUTHORIZATION.json')
start, end = read(P / 'ENTRY-START.json'), read(P / 'ENTRY-END.json')
post = read(P / 'freeze-postcheck.result.json')
entry, build, final = (read(A / name) for name in
                       ['entry-result.json', 'build-result.json', 'final-verification.json'])
assert end['exitCode'] == entry['exitCode'] == entry['buildExitCode'] == build['exitCode'] == 0
assert entry['finalVerificationExitCode'] == final['exitCode'] == final['independentStructureExitCode'] == 0
assert authorization['precheck']['exitCode'] == post['exitCode'] == 0
assert start['fullBuildEntryInvocations'] == end['fullBuildEntryInvocations'] == 1
assert entry['buildId'] == build['buildId'] == BUILD
assert sha(F) == start['freezeSha256'] == authorization['pins'][F.relative_to(R).as_posix()]
post_stdout = read(P / 'freeze-postcheck.stdout.json')
assert post_stdout['status'] == 'passed' and post_stdout['inputs'] == 14724
assert post_stdout['freezeSha256'] == sha(F)
assert post_stdout['inputSetSha256'] == start['freezeInputSetSha256']
assert build['historicalOutUnchanged'] and build['protectedHostsUnchanged']
assert final['historicalOutUnchanged'] and final['historicalSixHostSnapshotsUnchanged']
assert final['identityAndCompatibilityUnchanged'] and not final['runtimeVerified']
assert len(final['finalFeatureClasses']) == 205 and len(final['exactAllowedInputChanges']) == 246
comparison = read(ROOT_COMPARISON)
assert comparison['buildId'] == BUILD
assert comparison['baselineBuildId'] == 'multiwindow-05.33.33-20261113-034027526'
assert set(comparison['changedEntries']) == {
    'classes3.dex', 'META-INF/APP-ENHA.RSA', 'META-INF/APP-ENHA.SF', 'META-INF/MANIFEST.MF'}
assert comparison['addedEntries'] == comparison['removedEntries'] == []
assert comparison['manifestResourcesNativeLibrariesUnchanged'] is True
assert comparison['runtimeVerified'] is comparison['crossAppOemFixed'] is False
assert {row['path']: (row['size'], row['sha256']) for row in final['artifacts']} == {
    row['path']: (row['size'], row['sha256']) for row in comparison['artifacts']}
assert {row['path']: (row['size'], row['sha256']) for row in build['artifacts']} == {
    row['path']: (row['size'], row['sha256']) for row in final['artifacts']}
artifacts = final['artifacts']
assert len(artifacts) == 4 and len({row['path'] for row in artifacts}) == 4
for row in artifacts:
    path = Path(row['path'])
    assert path.is_file() and path.stat().st_size == row['size'] and sha(path) == row['sha256']
record = read(R / 'out' / (BUILD + '.json'))
sidecar = read(R / 'out' / (BUILD + '.aep.json'))
assert record['aep'] == sidecar == final['aepCreate']
assert record['id'] == sidecar['releaseId'] == BUILD
assert record['apk'] == BUILD + '.apk'
assert sidecar['payloadVerified'] is sidecar['apkSignatureVerified'] is True
assert sidecar['envelopeVerified'] is False and sidecar['activationMode'] == 'vin'
structure = final['independentStructure']
assert structure['headerVerified'] is structure['loaderSchemaVerified'] is True
assert structure['payloadVerified'] is structure['envelopeVerified'] is structure['apkSignatureVerified'] is False
old_receipt = read(R / 'patches/v223-protection-union-recovery-root-20261113/FINAL-RECEPTION.json')
old_record = read(R / 'out' / (comparison['baselineBuildId'] + '.json'))
old_final = read(Path(old_receipt['audit']) / 'final-verification.json')
identity_fields = ['enhancementId', 'authorKeyFingerprint', 'activationMode', 'hostMinVersionCode',
                   'authorProfileSha256', 'platformPublicKeySha256', 'platformConfigSha256']
assert all(old_record['aep'][key] == sidecar[key] for key in identity_fields)
assert old_record['runtime']['signature']['certificateSha256'] == record['runtime']['signature']['certificateSha256']
stable_headers = ['package', 'name', 'author', 'compatibility', 'enhancementId', 'activationMode', 'hostMinVersionCode']
assert all(old_final['independentStructure']['metadata'][key] == structure['metadata'][key] for key in stable_headers)
assert structure['metadata']['description'].startswith('V1.3.1\n【增强修订】V2.0.24')
execution = dict(status='passed-entry-and-freeze-checks', buildId=BUILD, entryInvocations=1,
    entryExitCode=end['exitCode'], buildExitCode=entry['buildExitCode'],
    finalVerificationExitCode=entry['finalVerificationExitCode'],
    freezePrecheckExitCode=authorization['precheck']['exitCode'], freezePostcheckExitCode=post['exitCode'],
    auditDirectory=str(A), entryPid=start['pid'], sessionId=34351,
    freezeSha256=sha(F), inputSetSha256=start['freezeInputSetSha256'])
save('EXECUTION-RESULT.json', execution)
evidence_paths = [P / name for name in ['START-AUTHORIZATION.json', 'ENTRY-START.json', 'ENTRY-END.json',
    'entry.stdout.log', 'entry.stderr.log', 'freeze-postcheck.result.json', 'freeze-postcheck.stdout.json',
    'freeze-postcheck.stderr.txt', 'EXECUTION-RESULT.json']]
evidence_paths += [A / name for name in ['invocation.json', 'build-result.json', 'entry-result.json',
    'final-verification.json', 'build-console.log', 'verify-console.log',
    'aep-structure.stdout.json', 'aep-structure.stderr.txt']]
evidence_paths += [ROOT_COMPARISON, F]
report = dict(status='passed-new-v224-local-release',
    at=datetime.now(timezone(timedelta(hours=8))).isoformat(timespec='milliseconds'),
    buildId=BUILD, revision='V2.0.24', artifacts=artifacts, execution=execution,
    adjacentBaseline=comparison['baselineBuildId'],
    adjacentComparison=dict(path=ROOT_COMPARISON.relative_to(R).as_posix(), sha256=sha(ROOT_COMPARISON),
        performedBy='root', actualSessionId=34333, completionChunk='85890a', exitCode=0,
        changedEntries=comparison['changedEntries'], addedEntries=[], removedEntries=[],
        manifestResourcesNativeLibrariesUnchanged=True),
    aepChecks=dict(create=dict(payloadVerified=True, envelopeVerified=False, apkSignatureVerified=True),
        independentStructure=dict(exitCode=0, headerVerified=True, loaderSchemaVerified=True,
            payloadVerified=False, envelopeVerified=False, apkSignatureVerified=False)),
    stableIdentityFields=identity_fields, stableHeaderMetadataFields=stable_headers,
    certificateUnchanged=True, vinActivationUnchanged=True,
    sources=46, finalFeatureClasses=205, cumulativeWhitelist=246,
    frozenInputCount=14724, frozenSourceCommit=read(F)['sourceCommit'],
    evidence={path.relative_to(R).as_posix(): sha(path) for path in evidence_paths},
    unusedPreparedAdjacentComparatorExecuted=False, rootComparisonReused=True,
    fullBuildEntryInvocations=1, rerun=False, resign=False, productionWritten=False,
    runtimeVerified=False, crossAppOemFixed=False, netaControlBusinessAdded=False,
    deviceOperations=0, published=False,
    boundary='Actual new signed APK/AEP and paired records; original complete entry, final verifier, '
        'create payload/signature self-check, independent structure and same-freeze pre/post all passed. '
        'Adjacent signed ZIP comparison reuses root actual evidence. No vehicle/ART/all-component '
        'runtime acceptance or AEP full envelope decryption; cross-app switching remains open.')
save('FINAL-RECEIPT.json', report)
print(json.dumps(dict(status=report['status'], buildId=BUILD, artifacts=artifacts,
    receipt=str(P / 'FINAL-RECEIPT.json'), receiptSha256=sha(P / 'FINAL-RECEIPT.json')), ensure_ascii=False))
