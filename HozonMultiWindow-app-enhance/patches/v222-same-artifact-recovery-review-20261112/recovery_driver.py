"""One V222 same-artifact recovery: unchanged original verifier, separate audit."""
import argparse
from collections import Counter
from concurrent.futures import ThreadPoolExecutor
from datetime import datetime, timedelta, timezone
import hashlib
import json
import os
from pathlib import Path
import shutil
import subprocess
import sys
import traceback
import zipfile

ROOT = Path('E:/muwindown/HozonMultiWindow-app-enhance')
FORMAL = ROOT / 'patches/v222-same-artifact-recovery-review-20261112'
MAINLINE = '01a1b16b-8c6a-7ee3-92f2-d395f939e163'
BUILDER = '01a1b52c-b023-7ea1-a393-445e36c96569'
PYTHON = Path('E:/WorkBuddy/resources/vendor/python/python.exe')
TZ = timezone(timedelta(hours=8))


def require(ok, message):
    if not ok:
        raise ValueError(message)


def now():
    return datetime.now(TZ).isoformat(timespec='milliseconds')


def read(path):
    return json.loads(path.read_bytes())


def sha(path):
    digest = hashlib.sha256()
    with path.open('rb') as stream:
        for block in iter(lambda: stream.read(1024 * 1024), b''):
            digest.update(block)
    return digest.hexdigest()


def row(path):
    before = path.stat()
    result = {'size': before.st_size, 'sha256': sha(path)}
    after = path.stat()
    require((before.st_size, before.st_mtime_ns) == (after.st_size, after.st_mtime_ns),
            'File changed while hashing: ' + str(path))
    return result


def located(relative):
    require(isinstance(relative, str) and relative and ':' not in relative and '\\' not in relative,
            'Expected root-relative POSIX path')
    require(all(part not in ('', '.', '..') for part in relative.split('/')), 'Path escaped project')
    path = ROOT / relative
    require(path.resolve().is_relative_to(ROOT.resolve()), 'Path resolves outside project')
    for part in (path, *path.parents):
        require(not part.is_symlink() and not part.is_junction(), 'Linked protected path: ' + str(part))
        if part == ROOT:
            break
    return path


def save(path, value):
    require(path.is_relative_to(FORMAL) or (path.parent.parent == ROOT / '.work')
            or any(p.parent == ROOT / '.work' and p.name.startswith('reverify-v222-recovery-')
                   for p in path.parents), 'Unapproved write location')
    with path.open('x', encoding='utf-8', newline='\n') as stream:
        json.dump(value, stream, ensure_ascii=False, indent=2)
        stream.write('\n')


def tree(path):
    files = []
    for item in sorted(path.rglob('*')):
        require(not item.is_symlink() and not item.is_junction(), 'Linked failure-audit member')
        if item.is_file():
            files.append(item)
    with ThreadPoolExecutor(max_workers=8) as pool:
        values = list(pool.map(row, files))
    return {item.relative_to(path).as_posix(): value for item, value in zip(files, values)}


def verify_hashes(values):
    def verify(item):
        path, expected = item
        require(sha(Path(path)) == expected, 'Protected input changed: ' + str(path))
    with ThreadPoolExecutor(max_workers=8) as pool:
        list(pool.map(verify, values.items()))


def outputs():
    return {p.name: {'size': p.stat().st_size, 'mtimeNs': p.stat().st_mtime_ns}
            for p in sorted((ROOT / 'out').iterdir()) if p.is_file()}


def capture(audit, stage, argv, environment):
    started = now()
    with (audit / (stage + '.stdout.txt')).open('xb') as stdout, (audit / (stage + '.stderr.txt')).open('xb') as stderr:
        child = subprocess.Popen(argv, cwd=ROOT, env=environment, stdout=stdout, stderr=stderr,
                                 shell=False, creationflags=subprocess.CREATE_NO_WINDOW)
        save(audit / (stage + '.process.json'), {'startedAt': started, 'argv': argv,
             'cwd': str(ROOT), 'pid': child.pid, 'shell': False})
        print(json.dumps({'stage': stage, 'pid': child.pid, 'audit': str(audit)}), flush=True)
        code = child.wait()
    result = {'startedAt': started, 'endedAt': now(), 'argv': argv, 'pid': child.pid,
              'exitCode': code, 'stdout': row(audit / (stage + '.stdout.txt')),
              'stderr': row(audit / (stage + '.stderr.txt'))}
    save(audit / (stage + '.result.json'), result)
    return result


def preparation(expected):
    manifest_path = FORMAL / 'PREPARATION-MANIFEST.json'
    require(sha(manifest_path) == expected, 'Preparation manifest differs from mainline pin')
    manifest = read(manifest_path)
    require(manifest['scope'] == 'v222-same-artifact-recovery-preparation'
            and not manifest['continuationExecuted'], 'Wrong preparation scope')
    allowed = set(manifest['files']) | {'PREPARATION-MANIFEST.json', 'SEAL.json'}
    require({p.relative_to(FORMAL).as_posix() for p in FORMAL.rglob('*') if p.is_file()} == allowed,
            'Preparation payload set changed or driver already attempted')
    for relative, expected_row in manifest['files'].items():
        path = FORMAL / relative
        require(path.resolve().is_relative_to(FORMAL.resolve()) and row(path) == expected_row,
                'Prepared payload changed: ' + relative)
    seal = read(FORMAL / 'SEAL.json')
    require(seal['manifestSha256'] == expected and seal['continuationExecuted'] is False,
            'Preparation seal differs')
    return manifest


def validate_state(contract, before_out=None):
    frozen_path = located(contract['productionFreeze']['path'])
    require(sha(frozen_path) == contract['productionFreeze']['sha256'], 'Production freeze changed')
    frozen = read(frozen_path)
    require(frozen['frozen'] and frozen['revision'] == 'V2.0.22'
            and len(frozen['inputs']) == 14679
            and frozen['inputSetSha256'] == contract['productionFreeze']['inputSetSha256'],
            'Wrong V222 freeze')
    for relative, expected in frozen['evidence'].items():
        require(sha(located(relative.replace('\\', '/'))) == expected, 'Frozen evidence changed: ' + relative)
    old_audit = located(contract['originalAudit'])
    inv = read(old_audit / 'invocation.json')
    build = read(old_audit / 'build-result.json')
    require(row(old_audit / 'invocation.json') == contract['originalInvocation'], 'Original invocation changed')
    require(row(old_audit / 'build-result.json') == contract['originalBuildResult'], 'Original build result changed')
    require(inv['buildId'] == build['buildId'] == contract['buildId'] and build['exitCode'] == 0,
            'Wrong original successful build stage')
    require(build['historicalOutUnchanged'] and build['protectedHostsUnchanged'] and not build['entryRerun'],
            'Original build-stage protection failed')
    require(inv['releasePlan'] == 'metadata/release-plan.json'
            and sha(located(inv['releasePlan'])) == inv['releasePlanSha256'], 'Original plan changed')
    require(len(inv['protectedHashes']) == 14682, 'Original protection map differs')
    require(all(Path(text).is_relative_to(ROOT) for text in inv['protectedHashes']), 'Protected path escaped project')
    verify_hashes(inv['protectedHashes'])
    require(build['artifacts'] == contract['artifacts'], 'Original four-artifact receipt differs')
    for artifact in contract['artifacts'] + contract['v221Artifacts']:
        path = Path(artifact['path'])
        require(path.parent == ROOT / 'out' and row(path) == {'size': artifact['size'], 'sha256': artifact['sha256']},
                'Fixed signed artifact changed: ' + path.name)
    for relative, expected in contract['sourcePins'].items():
        require(row(located(relative)) == expected, 'Recovery dependency changed: ' + relative)
    for relative in contract['absentOriginalResults']:
        require(not located(relative).exists(), 'Original missing result was filled in: ' + relative)
    require(tree(old_audit) == read(FORMAL / 'ORIGINAL-AUDIT-FILES.json')['files'],
            'Original failure audit changed')
    if before_out is not None:
        require(outputs() == before_out, 'Out file set, size or mtime changed')
    return inv


def protect_recovery(contract, old_inv, authorization, manifest):
    protected = dict(old_inv['protectedHashes'])
    for relative, expected in contract['sourcePins'].items():
        key = str(located(relative))
        require(key not in protected or protected[key] == expected['sha256'], 'Protection pin conflict')
        protected[key] = expected['sha256']
    for relative in [*manifest['files'], 'PREPARATION-MANIFEST.json', 'SEAL.json']:
        path = FORMAL / relative
        protected[str(path)] = sha(path)
    protected[str(authorization)] = sha(authorization)
    # The driver checks the complete old audit before and after; do not add its
    # thousands of extracted files to the unchanged verifier's protection loop.
    # Its fixed inventory is itself protected above as a preparation payload.
    for item in contract['artifacts'] + contract['v221Artifacts']:
        protected[item['path']] = item['sha256']
    return protected


def check_record(contract):
    record = read(ROOT / 'out' / (contract['buildId'] + '.json'))
    sidecar = read(ROOT / 'out' / (contract['buildId'] + '.aep.json'))
    require(record['id'] == contract['buildId'] and record['aep'] == sidecar, 'Record/sidecar differ')
    by_name = {Path(r['path']).name: r for r in contract['artifacts']}
    require(len(by_name) == 4, 'Artifact names are not unique')
    apk, aep = by_name[record['apk']], by_name[sidecar['file']]
    require(record['sha256'] == apk['sha256'] == sidecar['apkSha256']
            and record['filesize'] == apk['size'] == sidecar['apkSize']
            and sidecar['sha256'] == aep['sha256'] and sidecar['filesize'] == aep['size'],
            'Record/artifact linkage differs')
    require(record['target'] == 'ep32-2.0.0' and sidecar['activationMode'] == 'vin'
            and sidecar['enhancementId'] == 'com.hozonauto.multiwindow', 'Identity changed')
    return record


def check_final(audit, contract, record):
    final = read(audit / 'final-verification.json')
    require(final['exitCode'] == final['independentStructureExitCode'] == 0
            and final['runtimeVerified'] is False and final['historicalOutUnchanged'] is True
            and final['identityAndCompatibilityUnchanged'] is True
            and final['historicalSixHostSnapshotsUnchanged'] is True, 'Incomplete full-verifier result')
    require(len(final['finalFeatureClasses']) == 171 and len(final['fiveLoggerClasses']) == 5
            and len(final['exactAllowedInputChanges']) == 212
            and not final['finalFeatureStaticChecks']['errors'], 'Final class/static contract differs')
    require(final['allDexExtracted'] == record['runtime']['dex'], 'Final DEX extraction coverage differs')
    require({r['path']: r for r in final['artifacts']} == {r['path']: r for r in contract['artifacts']}
            and len(final['artifacts']) == 4, 'Full verifier returned substituted artifacts')
    initial = read(located(contract['originalAudit']) / 'static-checks.json')
    require(Counter(json.dumps(r, sort_keys=True) for r in initial['unresolvedInheritedMembers'])
            == Counter(json.dumps(r, sort_keys=True) for r in final['finalFeatureStaticChecks']['unresolvedInheritedMembers']),
            'Inherited-member notes changed from original input check')
    structure = read(audit / 'aep-structure.stdout.json')
    require(structure == final['independentStructure'] and structure['headerVerified']
            and structure['loaderSchemaVerified'] and not structure['payloadVerified']
            and not structure['envelopeVerified'] and not structure['apkSignatureVerified'],
            'Independent AEP structure scope differs')
    require(record['aep']['payloadVerified'] and record['aep']['apkSignatureVerified']
            and not record['aep']['envelopeVerified'], 'Original AEP create scope differs')
    runtime = record['runtime']
    require(runtime['signature']['verified'] and runtime['signature']['contentSignatureVerified']
            and runtime['runtimeClassVerified'] and runtime['entriesVerified']
            and runtime['allDexScanned'] and runtime['dexZip16k'] and runtime['abis'] == ['arm64-v8a'],
            'Original final APK runtime/identity checks incomplete')
    require(all(r['verified'] and r['notInHostCatch'] and r['beforeHostInitialization'] for r in runtime['entries'])
            and all(r['elf16KAligned'] and r['zipStored'] and r['zip16KAligned'] and r['bundleVerified']
                    for r in runtime['libraries'].values())
            and all(r['originalUnchanged'] for r in final['nativeLibrariesUnchanged']),
            'Original runtime/library checks incomplete')
    return final


def zip_inventory(path):
    values = {}
    with zipfile.ZipFile(path) as archive:
        names = archive.namelist()
        require(len(names) == len(set(names)), 'Duplicate ZIP entry')
        for item in archive.infolist():
            if item.is_dir():
                continue
            digest = hashlib.sha256()
            with archive.open(item) as stream:
                for block in iter(lambda: stream.read(1024 * 1024), b''):
                    digest.update(block)
            values[item.filename] = digest.hexdigest()
    return values


def compare_v221(audit, contract, record):
    baseline = read(located(contract['v221Result']['path']))
    old_record = read(ROOT / 'out' / (baseline['buildId'] + '.json'))
    old_apk = ROOT / 'out' / old_record['apk']
    new_apk = ROOT / 'out' / record['apk']
    old, new = zip_inventory(old_apk), zip_inventory(new_apk)
    delta = {name: {'beforeSha256': old.get(name), 'afterSha256': new.get(name)}
             for name in sorted(old.keys() | new.keys()) if old.get(name) != new.get(name)}
    non_signature = [name for name in delta if not name.startswith('META-INF/')]
    require(non_signature == ['classes3.dex'], 'V221 ZIP delta exceeds classes3.dex')
    identity = ['enhancementId', 'authorKeyFingerprint', 'activationMode', 'hostMinVersionCode',
                'authorProfileSha256', 'platformPublicKeySha256', 'platformConfigSha256']
    require(all(old_record['aep'][key] == record['aep'][key] for key in identity)
            and old_record['target'] == record['target']
            and old_record['originalApkSha256'] == record['originalApkSha256'], 'V221 identity changed')
    comparison = {'status': 'passed', 'scope': 'signed-apk-zip-entry-bytes-and-aep-identity',
        'baselineRevision': 'V2.0.21', 'baselineBuildId': baseline['buildId'],
        'baselineApkSha256': sha(old_apk), 'newRevision': 'V2.0.22',
        'newBuildId': contract['buildId'], 'newApkSha256': sha(new_apk),
        'baselineEntries': len(old), 'newEntries': len(new), 'delta': delta,
        'nonSignatureChanges': non_signature, 'aepIdentityFieldsUnchanged': identity,
        'manifestResourcesAndNativeLibrariesByteEqual': True,
        'methodLevelV221ComparisonRun': False, 'runtimeVerified': False,
        'boundary': 'ZIP entry bytes exclude APK signing blocks and archive metadata; the unchanged original verifier separately enforces the historical 1857 cumulative baseline.'}
    save(audit / 'V221-FINAL-ZIP-COMPARISON.json', comparison)
    return comparison


def run(args):
    require(Path(__file__).resolve().parent == FORMAL.resolve() and Path.cwd().resolve() == ROOT.resolve(),
            'Migrate preparation into the formal exclusive directory; run from project root')
    require(Path(sys.executable).resolve() == PYTHON.resolve() and not sys.flags.optimize
            and sys.dont_write_bytecode, 'Use fixed Python -X utf8 -B without -O')
    manifest = preparation(args.expected_preparation_sha256)
    contract = read(FORMAL / 'RECEPTION-CONTRACT.json')
    require(sha(FORMAL / 'RECEPTION-CONTRACT.json') == args.expected_contract_sha256,
            'Contract differs from mainline pin')
    authorization_path = located(args.authorization)
    require(sha(authorization_path) == args.expected_authorization_sha256, 'Start authorization changed')
    auth = read(authorization_path)
    require(auth['scope'] == 'authorized-v222-same-artifact-recovery'
            and auth['sourceThreadId'] == MAINLINE and auth['builderThreadId'] == BUILDER
            and auth['explicitStartAuthorized'] is True and auth['spaceRecovered'] is True
            and auth['originalBuildTerminal'] is True and auth['buildId'] == contract['buildId']
            and auth['preparationManifestSha256'] == args.expected_preparation_sha256
            and auth['contractSha256'] == args.expected_contract_sha256
            and auth['productionFreeze'] == contract['productionFreeze']
            and auth['fullBuildAuthorized'] is False and auth['deviceOperationAuthorized'] is False
            and auth['gitOperationAuthorized'] is False and auth['remoteOperationAuthorized'] is False,
            'Exact mainline start authorization is required')
    require(shutil.disk_usage(ROOT).free >= contract['minimumFreeBytes'], 'Insufficient recovered E: free space')
    before_out = outputs()
    old_inv = validate_state(contract, before_out)
    record = check_record(contract)
    protected = protect_recovery(contract, old_inv, authorization_path, manifest)
    before_build_work = sorted(p.name for p in (ROOT / '.work').glob('aep-build-*') if p.is_dir())
    audit = ROOT / '.work' / ('reverify-v222-recovery-' + datetime.now(TZ).strftime('%Y%m%dT%H%M%S%f')
                             + '-' + str(os.getpid()))
    save(FORMAL / 'RECOVERY-STARTED.json', {'at': now(), 'audit': str(audit), 'buildId': contract['buildId'],
         'sameArtifactAttempts': 1, 'newFullBuildInvocations': 0, 'automaticRetry': False,
         'authorizationSha256': args.expected_authorization_sha256})
    audit.mkdir()
    for name in ('temp', 'java-home', 'cache', 'home'):
        (audit / name).mkdir()
    environment = {}
    old_audit = located(contract['originalAudit'])
    for key, value in old_inv['environment'].items():
        updated = value.replace(str(old_audit), str(audit)).replace(old_audit.as_posix(), audit.as_posix())
        require(str(old_audit).lower() not in updated.lower(), 'Old audit scratch write path remains')
        environment[key] = updated
    env = os.environ.copy()
    for key in ('_JAVA_OPTIONS', 'JDK_JAVA_OPTIONS', 'CLASSPATH'):
        env.pop(key, None)
    env.update(environment)
    verifier = [str(PYTHON), '-X', 'utf8', '-B', str(ROOT / 'scripts/verify_release.py'), str(audit)]
    inv = dict(old_inv, environment=environment, protectedHashes=protected, outBefore=before_out)
    inv['startedAt'] = now()
    inv['recoveryVerification'] = {'originalAudit': contract['originalAudit'],
        'originalInvocation': contract['originalInvocation'], 'originalBuildExitCode': 0,
        'originalEntryExitCode': None, 'originalFinalVerificationExitCode': None,
        'originalEntryResultMissing': True, 'outerTerminalObservation': contract['outerTerminalObservation'],
        'sameArtifacts': True, 'newBuildStarted': False, 'verifierCommand': verifier,
        'preparationManifestSha256': args.expected_preparation_sha256,
        'contractSha256': args.expected_contract_sha256, 'authorizationSha256': args.expected_authorization_sha256}
    save(audit / 'invocation.json', inv)
    save(audit / 'OUT-BEFORE.json', before_out)
    state = {'at': now(), 'buildId': contract['buildId'], 'audit': str(audit),
        'originalAudit': contract['originalAudit'], 'originalBuildExitCode': 0,
        'originalEntryExitCode': None, 'originalFinalVerificationExitCode': None,
        'newFullBuildInvocations': 0, 'sameArtifactAttempts': 1, 'automaticRetry': False,
        'runtimeVerified': False, 'releaseAccepted': False}
    errors, final, comparison = [], None, None
    post_protections_ok = False
    pre = verify = post = None
    freeze_command = [str(PYTHON), '-X', 'utf8', '-B', str(located(contract['freezeCheckScript'])), '--check']
    try:
        pre = capture(audit, 'freeze-precheck', freeze_command, env)
        require(pre['exitCode'] == 0, 'Actual production freeze precheck failed')
        verify = capture(audit, 'verify', verifier, env)
        require(verify['exitCode'] == 0, 'Original full verifier failed; no retry')
        final = check_final(audit, contract, record)
        comparison = compare_v221(audit, contract, record)
    except Exception as error:
        errors.append(type(error).__name__ + ': ' + str(error))
        with (audit / 'driver-exception.txt').open('x', encoding='utf-8') as stream:
            traceback.print_exc(file=stream)
    finally:
        try:
            post = capture(audit, 'freeze-postcheck', freeze_command, env)
            require(post['exitCode'] == 0, 'Actual production freeze postcheck failed')
            validate_state(contract, before_out)
            verify_hashes(protected)
            require(before_build_work == sorted(p.name for p in (ROOT / '.work').glob('aep-build-*') if p.is_dir()),
                    'A new build work directory appeared')
            post_protections_ok = True
        except Exception as error:
            errors.append(type(error).__name__ + ': ' + str(error))
    success = bool(not errors and pre and verify and post and final and comparison)
    code = 0 if success else (verify['exitCode'] if verify and verify['exitCode'] else 1)
    state.update(endedAt=now(), status='passed-same-artifact-recovery' if success else 'failed',
        exitCode=code, originalFullBuildInvocations=1,
        freezePrecheckExitCode=pre['exitCode'] if pre else None,
        finalVerificationExitCode=verify['exitCode'] if verify else None,
        freezePostcheckExitCode=post['exitCode'] if post else None,
        aepIndependentStructureExitCode=final['independentStructureExitCode'] if final else None,
        v221ZipComparisonPassed=bool(comparison), errors=errors,
        artifacts=contract['artifacts'], productionFreeze=contract['productionFreeze'],
        originalFailurePreserved=post_protections_ok, allOutSizesMtimesUnchanged=outputs() == before_out,
        originalFourArtifactsUnchanged=post_protections_ok, fullBuildStarted=False,
        contractSha256=args.expected_contract_sha256,
        preparationManifestSha256=args.expected_preparation_sha256)
    save(audit / 'OUT-AFTER.json', outputs())
    save(audit / 'entry-result.json', dict(state, mode='verify-existing-artifact-recovery'))
    save(audit / 'RECOVERY-RESULT.json', state)
    print(json.dumps(state, ensure_ascii=False), flush=True)
    return code


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--authorization', required=True)
    parser.add_argument('--expected-authorization-sha256', required=True)
    parser.add_argument('--expected-preparation-sha256', required=True)
    parser.add_argument('--expected-contract-sha256', required=True)
    sys.exit(run(parser.parse_args()))
