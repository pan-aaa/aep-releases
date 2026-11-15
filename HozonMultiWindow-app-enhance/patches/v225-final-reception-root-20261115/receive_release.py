"""Receive the sole builder's real artifacts, immutable evidence and original gate results."""
from datetime import datetime
from pathlib import Path
import hashlib
import json
import sys

P = Path(__file__).resolve().parent
R = P.parents[1]
B = R / 'patches/v225-local-release-20261115'
F = R / 'patches/v225-release-freeze-20261115'
read = lambda p: json.loads(p.read_bytes())


def sha(path):
    with path.open('rb') as stream:
        return hashlib.file_digest(stream, 'sha256').hexdigest()


def artifact_map(rows):
    return {str(Path(row['path']).resolve()): (row['size'], row['sha256']) for row in rows}


assert Path.cwd().resolve() == R
assert Path(sys.executable).resolve() == Path('E:/WorkBuddy/resources/vendor/python/python.exe').resolve()
assert sys.dont_write_bytecode and not sys.flags.optimize
assert not (P / 'FINAL-RECEPTION.json').exists()
seal, manifest, receipt = (read(B / name) for name in ('SEAL.json', 'MANIFEST.json', 'FINAL-RECEIPT.json'))
assert sha(B / 'MANIFEST.json') == seal['manifestSha256']
assert sha(B / 'FINAL-RECEIPT.json') == seal['receiptSha256']
assert {p.relative_to(B).as_posix() for p in B.rglob('*') if p.is_file()
        and p.name not in {'MANIFEST.json', 'SEAL.json'}} == set(manifest['files'])
for name, row in manifest['files'].items():
    path = B / name
    assert path.resolve().is_relative_to(B.resolve())
    assert path.stat().st_size == row['bytes'] and sha(path) == row['sha256'], name
assert len(manifest['files']) == seal['files']
assert sum(row['bytes'] for row in manifest['files'].values()) == seal['bytes']
execution = receipt['execution']
assert execution['entryInvocations'] == 1 and execution['fullBuildRepeated'] is False
for key in ('entryExitCode', 'buildExitCode', 'finalVerificationExitCode',
            'freezePrecheckExitCode', 'freezePostcheckExitCode'):
    assert execution[key] == 0, key
frozen = read(F / 'FREEZE.json')
assert sha(F / 'FREEZE.json') == execution['freezeSha256'] == seal['freezeSha256']
assert frozen['inputSetSha256'] == execution['inputSetSha256'] == seal['inputSetSha256']
assert frozen['sourceCommit'] == execution['frozenSourceCommit']
assert frozen['buildOwnerThread'] == receipt['buildOwnerThread'] == '01a1b52c-b023-7ea1-a393-445e36c96569'
assert frozen['sourceRootThread'] == receipt['sourceRootThread'] == '01a1de30-b0e5-7c60-a4f1-314b6aa48cb0'
assert sha(R / 'scripts/build_release.py') == execution['originalBuildEntrySha256']
for label in ('freeze-precheck', 'freeze-postcheck'):
    result = read(B / (label + '.stdout.txt'))
    assert result['status'] == 'passed' and result['inputs'] == len(frozen['inputs'])
    assert result['freezeSha256'] == sha(F / 'FREEZE.json')
    assert result['inputSetSha256'] == frozen['inputSetSha256']
root_check = read(P / 'FINAL-FREEZE-CHECK.stdout.json')
assert root_check['status'] == 'passed' and root_check['inputs'] == len(frozen['inputs'])
assert root_check['freezeSha256'] == sha(F / 'FREEZE.json')
assert root_check['inputSetSha256'] == frozen['inputSetSha256']
assert sha(B / receipt['auditPins']['path']) == receipt['auditPins']['sha256']
audit_pins = read(B / receipt['auditPins']['path'])
audit = Path(audit_pins['auditDirectory'])
assert audit.resolve().is_relative_to((R / '.work').resolve())
assert audit == Path(execution['auditDirectory'])
for name, row in audit_pins['files'].items():
    path = Path(row['path'])
    assert path == audit / name
    assert path.stat().st_size == row['size'] and sha(path) == row['sha256'], name
entry, build, final = (read(audit / name) for name in ('entry-result.json', 'build-result.json', 'final-verification.json'))
assert entry['exitCode'] == entry['buildExitCode'] == entry['finalVerificationExitCode'] == build['exitCode'] == final['exitCode'] == 0
assert build['entryRerun'] is False and build['cleanupRetried'] is False
assert build['historicalOutUnchanged'] is True and build['protectedHostsUnchanged'] is True
assert final['identityAndCompatibilityUnchanged'] is True and final['historicalSixHostSnapshotsUnchanged'] is True
assert final['independentStructureExitCode'] == 0 and len(final['allDexExtracted']) == 3
assert len(final['finalFeatureClasses']) == receipt['generatedFeatureClasses'] == 207
assert all(row['originalUnchanged'] is True for row in final['nativeLibrariesUnchanged'])
assert final['aepCreate']['payloadVerified'] is True and final['aepCreate']['apkSignatureVerified'] is True
assert final['independentStructure']['headerVerified'] is True and final['independentStructure']['loaderSchemaVerified'] is True
assert final['independentStructure']['payloadVerified'] is False and final['independentStructure']['envelopeVerified'] is False
comparison = read(P / 'ARTIFACT-HASHES.json')
assert comparison['status'] == 'passed-independent-actual-artifact-comparison'
assert artifact_map(receipt['artifacts']) == artifact_map(comparison['artifacts']) == artifact_map(final['artifacts']) == artifact_map(build['artifacts'])
for row in receipt['artifacts']:
    path = Path(row['path'])
    assert path.parent == R / 'out'
    assert path.stat().st_size == row['size'] and sha(path) == row['sha256']
assert sha(B / receipt['adjacentComparison']['path']) == receipt['adjacentComparison']['sha256']
builder_comparison = read(B / receipt['adjacentComparison']['path'])
assert builder_comparison['changedEntries'] == comparison['changedEntries']
assert builder_comparison['addedEntries'] == builder_comparison['removedEntries'] == []
assert receipt['sameFreezeBeforeAfter'] is True and receipt['finalArtifactsMutuallyMatched'] is True
for key in ('runtimeVerified', 'installed', 'published', 'unitTestsRun', 'aepFullEnvelopeDecryptionExecuted'):
    assert receipt[key] is False, key
assert receipt['deviceOperations'] == 0
unrelated = read(R / 'patches/v225-mainline-integration-20261115/UNRELATED-DIRTY-INPUTS.json')
for name, row in unrelated.items():
    path = R / name
    assert path.stat().st_size == row['bytes'] and sha(path) == row['sha256']
result = dict(status='accepted-new-v225-local-release', at=datetime.now().astimezone().isoformat(timespec='milliseconds'),
    revision=receipt['revision'], buildId=receipt['buildId'], sourceCommit=frozen['sourceCommit'],
    builderReceiptSha256=sha(B / 'FINAL-RECEIPT.json'), builderManifestSha256=sha(B / 'MANIFEST.json'),
    builderSealSha256=sha(B / 'SEAL.json'), builderPayloadFiles=seal['files'], builderPayloadBytes=seal['bytes'],
    originalAuditFilesVerified=len(audit_pins['files']), artifacts=receipt['artifacts'], execution=execution,
    rootFreezeCheckSha256=sha(P / 'FINAL-FREEZE-CHECK.stdout.json'),
    rootArtifactComparisonSha256=sha(P / 'ARTIFACT-HASHES.json'),
    adjacentComparison=dict(changedEntries=comparison['changedEntries'], addedEntries=[], removedEntries=[],
        manifestResourcesAssetsNativeLibrariesUnchanged=True,
        addedSignedDexClasses=receipt['adjacentComparison']['addedSignedDexClasses']),
    productionInputs=len(frozen['inputs']), frozenEvidence=len(frozen['evidence']),
    aepChecks=receipt['aepChecks'], naturalAcceptanceStillOpen=receipt['naturalAcceptanceStillOpen'],
    runtimeVerified=False, crossAppOemFixed=False, fullReflectionAbiVerified=False,
    deviceOperations=0, installed=False, published=False, unrelatedDirtyFilesPreserved=len(unrelated))
with (P / 'FINAL-RECEPTION.json').open('x', encoding='utf-8', newline='\n') as stream:
    json.dump(result, stream, ensure_ascii=False, indent=2)
    stream.write('\n')
print(json.dumps(dict(status=result['status'], buildId=result['buildId'], artifacts=len(result['artifacts']),
    builderPayloadFiles=seal['files'], builderPayloadBytes=seal['bytes'], originalAuditFilesVerified=len(audit_pins['files']),
    finalReceptionSha256=sha(P / 'FINAL-RECEPTION.json')), ensure_ascii=False))
