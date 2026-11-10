"""Create an exclusive release receipt or verify its immutable file inventory."""
from pathlib import Path
from datetime import datetime
import argparse
import hashlib
import json
import shutil
import subprocess

ROOT = Path('E:/muwindown/HozonMultiWindow-app-enhance')
BUILDER = ROOT / 'patches/v217-health-follow-cover-retain-release-20261110'
DEST = ROOT / 'patches/v217-health-follow-cover-retain-release-20261110'
FREEZE = ROOT / 'patches/v217-mainline-integration-20261110/FREEZE.json'
EXPECTED_FREEZE = '08d81b0c724d14ca711b1e63cce2ec5baee2c74552e4d9f0993fec7e7245aef0'


def now():
    return datetime.now().astimezone().isoformat(timespec='milliseconds')


def read(path):
    return json.loads(path.read_bytes())


def sha(path):
    digest = hashlib.sha256()
    with path.open('rb') as stream:
        for block in iter(lambda: stream.read(1024 * 1024), b''):
            digest.update(block)
    return digest.hexdigest()


def write(path, data):
    with path.open('x', encoding='utf-8') as stream:
        json.dump(data, stream, ensure_ascii=False, indent=2)
        stream.write('\n')


def binding(path):
    return dict(size=path.stat().st_size, sha256=sha(path))


def verify(expected=None):
    manifest = DEST / 'SHA256.json'
    manifest_sha = sha(manifest)
    if expected:
        assert manifest_sha == expected, 'Release seal digest mismatch'
    values = read(manifest)
    total = 0
    for relative, item in values.items():
        path = ROOT / relative
        assert path.is_file() and binding(path) == item, relative
        total += item['size']
    for path in DEST.rglob('*'):
        if path.is_file() and path.name not in ('SHA256.json', 'SEAL-CHECK.json'):
            assert path.relative_to(ROOT).as_posix() in values
    receipt = read(DEST / 'RELEASE-RECEIPT.json')
    assert receipt['status'] == 'passed' and receipt['fullBuildInvocations'] == 1
    return dict(status='passed', at=now(), immutableFiles=len(values), immutableBytes=total,
                manifestSha256=manifest_sha, receiptSha256=sha(DEST / 'RELEASE-RECEIPT.json'),
                revision=receipt['revision'], buildId=receipt['buildId'], runtimeVerified=False)


parser = argparse.ArgumentParser(description=__doc__)
parser.add_argument('--verify', action='store_true')
parser.add_argument('--expected-sha256')
args = parser.parse_args()
if args.verify:
    print(json.dumps(verify(args.expected_sha256), ensure_ascii=False, indent=2))
    raise SystemExit(0)

assert Path.cwd() == ROOT and DEST.is_dir() and not (DEST / 'RELEASE-RECEIPT.json').exists(), 'Preserve existing release receipt'
driver = read(BUILDER / 'driver-result.json')
delta = read(BUILDER / 'V216-DELTA.json')
assert driver['status'] == delta['status'] == 'passed' and driver['fullBuildInvocations'] == 1
assert len(driver['newAudits']) == 1 and sha(FREEZE) == EXPECTED_FREEZE
audit = ROOT / '.work' / driver['newAudits'][0]
entry = read(audit / 'entry-result.json')
final = read(audit / 'final-verification.json')
build = read(audit / 'build-result.json')
assert entry['exitCode'] == entry['buildExitCode'] == entry['finalVerificationExitCode'] == final['exitCode'] == 0
assert build['exitCode'] == 0 and build['historicalOutUnchanged'] and build['protectedHostsUnchanged']
assert final['independentStructureExitCode'] == 0 and final['identityAndCompatibilityUnchanged']
assert final['historicalOutUnchanged'] and not final['runtimeVerified']
assert all(driver[k] == 0 for k in ('precheckExitCode', 'releaseExitCode', 'postcheckExitCode'))
assert driver['freezeUnchanged'] and delta['newSha256'] == final['sha256']
artifacts = []
for item in final['artifacts']:
    path = Path(item['path'])
    actual = binding(path)
    assert actual == dict(size=item['size'], sha256=item['sha256']), str(path)
    artifacts.append(dict(path=path.relative_to(ROOT).as_posix(), **actual))
assert len(artifacts) == 4 and len({item['path'] for item in artifacts}) == 4
frozen = read(FREEZE)
record = read(ROOT / 'out' / (entry['buildId'] + '.json'))
assert (DEST / 'VALIDATION.md').is_file() and (DEST / 'DELIVERY.md').is_file()
receipt = dict(status='passed', at=now(), revision='V2.0.17', originalVersion='V1.3.1',
               buildId=entry['buildId'], project=str(ROOT), target=record['target'],
               approvedSourceCommit=frozen['sourceCommit'], freezeCommit='94f8943',
               gitOperationsPerformed=False,
               fullBuildInvocations=driver['fullBuildInvocations'], buildAudit=audit.relative_to(ROOT).as_posix(),
               exclusiveBuilderEvidence=BUILDER.relative_to(ROOT).as_posix(),
               freeze=dict(path=FREEZE.relative_to(ROOT).as_posix(), sha256=sha(FREEZE),
                           inputCount=len(frozen['inputs']), inputSetSha256=frozen['inputSetSha256'],
                           boundEvidenceCount=len(frozen['evidence']), precheckExitCode=driver['precheckExitCode'],
                           postcheckExitCode=driver['postcheckExitCode'], unchanged=True),
               exitCodes=dict(uniqueEntry=entry['exitCode'], fullBuild=entry['buildExitCode'],
                              finalVerification=entry['finalVerificationExitCode'], independentAepStructure=final['independentStructureExitCode']),
               artifacts=artifacts, finalDex=final['allDexExtracted'],
               verifiedSourceClassCount=len(final['comparisons']), featureClassCount=len(final['finalFeatureClasses']),
               finalFeatureStaticErrors=len(final['finalFeatureStaticChecks']['errors']),
               oemNativeLibraryCount=len(final['nativeLibrariesUnchanged']),
               identityAndCompatibilityUnchanged=True, authorCredentialsRegenerated=False,
               activationCodeRegenerated=False, enhancementId=record['aep']['enhancementId'],
               activationMode=record['aep']['activationMode'],
               v216Comparison=dict(path=(BUILDER/'V216-DELTA.json').relative_to(ROOT).as_posix(),
                                   sha256=sha(BUILDER/'V216-DELTA.json'),
                                   sourceInputChanges=delta['sourceInputChangeCount'],
                                   changedExistingClasses=len(delta['changedClasses']), addedClasses=len(delta['addedClasses']),
                                   semanticUnchangedExistingClasses=delta['semanticUnchangedExistingClasses'],
                                   archiveChangedEntries=delta['archiveChangedEntries'],
                                   resourcesManifestAndNativePreserved=delta['resourcesManifestAndNativePreserved']),
               sourceBarLayoutRepairIncluded=True, searchDiagnosticsIncluded=True,
               healthDiagnosticsIncluded=True, healthExporterR7Included=True,
               sourceFollowIncluded=True, coverRaceRepairIncluded=True, pauseRetentionIncluded=True, srDiagnosticsIncluded=True, strictNativeComplete=False,
               srRepairIncluded=False, historicalOutUnchanged=True, frozenInputsUnchanged=True,
               unitTestsRun=False, runtimeVerified=False, deviceDeployed=False, remotelyPublished=False,
               validation='patches/v217-health-follow-cover-retain-release-20261110/VALIDATION.md',
               limitations=['No vehicle/ART/pixel/long-term performance or lifecycle verification.',
                            'Health rows are callback opportunities, not a persistent heartbeat.',
                            'No positive vehicle health samples or storage permission/retention verification.',
                            'Source following, pause retention, and cover order still require parked vehicle validation; intermittent blank lyrics, strict native supply and SR recovery are not proven fixed.'])
write(DEST / 'RELEASE-RECEIPT.json', receipt)
paths = {FREEZE}
accepted_v216 = ROOT / 'patches/v216-health-release-20261110-r1/RELEASE-RECEIPT.json'
paths.add(accepted_v216)
paths.add(ROOT / 'patches/lyrics-health-r7-next-20261110/FREEZE.json')
paths.update(ROOT / item['path'] for item in read(accepted_v216)['artifacts'])
paths.update(p for p in (ROOT / '.work' / (entry['buildId'] + '-logs')).rglob('*') if p.is_file())
paths.update(ROOT / relative for relative in frozen['evidence'])
paths.update(Path(item['path']) for item in final['artifacts'])
paths.update(p for p in BUILDER.rglob('*') if p.is_file())
paths.update(p for p in DEST.rglob('*') if p.is_file())
for path in audit.rglob('*'):
    if path.is_file() and not ({'temp','java-home','cache','home','__pycache__'} & set(path.relative_to(audit).parts)):
        paths.add(path)
manifest = {path.relative_to(ROOT).as_posix():binding(path) for path in sorted(paths)}
assert not (set(manifest) & set(frozen['inputs'])), 'Keep evolving production inputs outside immutable release seal'
write(DEST / 'SHA256.json', manifest)
result = verify()
write(DEST / 'SEAL-CHECK.json', result)
print(json.dumps(result | dict(artifacts=artifacts, receipt=str(DEST/'RELEASE-RECEIPT.json')), ensure_ascii=False, indent=2))
