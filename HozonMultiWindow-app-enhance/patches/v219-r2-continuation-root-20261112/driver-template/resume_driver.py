"""Start one authorized existing-artifact entry after actual mainline precheck completion; retain all evidence."""
import argparse
import hashlib
import json
import os
import subprocess
import sys
import traceback
from datetime import datetime, timezone, timedelta
from pathlib import Path

ROOT = Path('E:/muwindown/HozonMultiWindow-app-enhance').resolve()
HERE = Path(__file__).resolve().parent
PYTHON = 'E:/WorkBuddy/resources/vendor/python/python.exe'
MAINLINE = '01a1b16b-8c6a-7ee3-92f2-d395f939e163'


def require(ok, message):
    if not ok:
        raise ValueError(message)


def at():
    return datetime.now(timezone(timedelta(hours=8))).isoformat(timespec='milliseconds')


def sha(path):
    value = hashlib.sha256()
    with path.open('rb') as stream:
        for block in iter(lambda: stream.read(1024 * 1024), b''):
            value.update(block)
    return value.hexdigest()


def plain(path):
    require(path.is_absolute() and path.resolve() == path, 'Redirected path')
    for part in (path,*path.parents):
        require(not part.is_symlink() and not getattr(part,'is_junction',lambda:False)(), 'Linked path')
    return path


def located(value):
    require(isinstance(value,str) and value and ':' not in value and '\\' not in value, 'Expected root-relative path')
    path = Path(value)
    require(not path.is_absolute() and '..' not in path.parts,'Path escaped project')
    return plain(ROOT/path)


def read(path):
    return json.loads(path.read_bytes())


def save(name, value):
    with (HERE/name).open('x',encoding='utf-8',newline='\n') as output:
        json.dump(value,output,ensure_ascii=False,indent=2)
        output.write('\n')


def outputs():
    return {p.name:dict(size=p.stat().st_size,mtimeNs=p.stat().st_mtime_ns)
            for p in (ROOT/'out').iterdir() if p.is_file()}


def row(path):
    plain(path)
    before = path.stat()
    result = dict(sha256=sha(path),sizeBytes=before.st_size)
    after = path.stat()
    require(before.st_size == after.st_size and before.st_mtime_ns == after.st_mtime_ns,'File changed while hashing: '+str(path))
    return result


def audit_tree(audit):
    # One complete new-audit byte sweep, including all cache paths; never reread the old audit tree here.
    files = {p.relative_to(ROOT).as_posix():p for p in audit.rglob('*') if p.is_file()}
    stats = {relative:dict(size=p.stat().st_size,mtimeNs=p.stat().st_mtime_ns) for relative,p in files.items()}
    values = {relative:row(path) for relative,path in sorted(files.items())}
    after = {p.relative_to(ROOT).as_posix():dict(size=p.stat().st_size,mtimeNs=p.stat().st_mtime_ns)
             for p in audit.rglob('*') if p.is_file()}
    require(stats == after and bool(values),'New completed audit changed during receipt capture')
    prefix = audit.relative_to(ROOT).as_posix()+'/'
    mapping = {p[len(prefix):]:r['sha256'] for p,r in values.items()}
    tree = dict(sha256=hashlib.sha256(json.dumps(mapping,sort_keys=True,separators=(',',':')).encode()).hexdigest(),files=len(mapping))
    return values,tree


def pinned_small(contract):
    result = {}
    for relative,expected in contract['protectedSmallFiles'].items():
        path = located(relative)
        actual = row(path)
        require(actual == expected,'Fixed execution input changed: '+relative)
        result[relative] = actual
    return result


def verify_preparation(expected):
    path = HERE/'PREPARATION-SHA256.json'
    require(len(expected) == 64 and sha(path) == expected,'Wrong fixed preparation manifest')
    manifest = read(path)
    require(manifest['scope'] == 'same-artifact-driver-preparation' and manifest['entryStarted'] is False,'Wrong preparation scope')
    for relative,expected_row in manifest['files'].items():
        path = located(relative)
        require(path.is_relative_to(HERE) and row(path) == expected_row,'Prepared driver source changed')
    return dict(path=(HERE/'PREPARATION-SHA256.json').relative_to(ROOT).as_posix(),sha256=expected)


def run(args):
    require(Path.cwd().resolve() == ROOT and not sys.flags.optimize and sys.dont_write_bytecode,'Use fixed Python -X utf8 -B from project root')
    require(Path(sys.executable).resolve() == Path(PYTHON).resolve(),'Wrong fixed Python')
    require(not (HERE/'CONTINUATION-STARTED.json').exists() and not (HERE/'DRIVER-RESULT.json').exists()
            and not (HERE/'DRIVER-FAILURE.json').exists(),'This exclusive driver already attempted; no retry')
    preparation = verify_preparation(args.expected_preparation_sha256)
    contract = read(HERE/'RECEPTION-CONTRACT.json')
    authorization_path = located(args.authorization)
    require(sha(authorization_path) == args.expected_authorization_sha256,'Mainline authorization changed')
    authorization = read(authorization_path)
    require(authorization['scope'] == 'authorized-same-artifact-continuation'
            and authorization['sourceThreadId'] == MAINLINE and authorization['explicitStartAuthorized'] is True
            and authorization['verificationFreeze'] == contract['verificationFreeze']
            and authorization['inputSetSha256'] == contract['inputSetSha256']
            and authorization['evidenceDirectory'] == HERE.relative_to(ROOT).as_posix()
            and authorization['fullBuildAuthorized'] is False and authorization['deviceOperationAuthorized'] is False
            and authorization['gitOperationAuthorized'] is False,'No exact mainline start authorization')
    validation = authorization['mainlineValidate']
    require(validation['terminalSource'] == 'exclusive-actual-preflight-result'
            and validation['evidence'] == authorization['precheckRecord'],
            'Mainline precheck has no fixed actual-result evidence')
    precheck_ref = authorization['precheckRecord']
    precheck_path = located(precheck_ref['path'])
    require(sha(precheck_path) == precheck_ref['sha256'],'Actual precheck record changed')
    precheck = read(precheck_path)
    require(precheck['status'] == 'passed' and type(precheck['exitCode']) is int and precheck['exitCode'] == 0
            and precheck['freezeSha256'] == contract['verificationFreeze']['sha256']
            and precheck['inputs'] == contract['inputCount'] == 14645
            and precheck['protectedFiles'] == 16794 and precheck['fullEntryStarted'] is False
            and precheck['releaseAccepted'] is False,
            'Actual exclusive preflight result does not match the approved freeze')
    frozen = read(located(contract['verificationFreeze']['path']))
    require(frozen['buildId'] == contract['buildId'] and frozen['scope'] == 'verification-only' and frozen['frozen'] is True
            and len(frozen['inputs']) == 14645 and frozen['inputSetSha256'] == contract['inputSetSha256']
            and frozen['changes'] == contract['changes'] and frozen['originalAuditTree'] == contract['originalAuditTree'], 'Wrong formal verification freeze')
    protected_before = pinned_small(contract)
    # Keep actual start notification and terminal facts bound before any entry launch.
    protected_before[args.authorization] = row(authorization_path)
    protected_before[precheck_ref['path']] = row(precheck_path)
    original_artifacts = {r['path']:dict(sha256=r['sha256'],sizeBytes=r['size']) for r in contract['artifacts']}
    for relative,expected in original_artifacts.items():
        require(row(located(relative)) == expected,'Original artifact changed before start')
    old_entry_path = located(contract['originalAudit'])/'entry-result.json'
    original_entry_before = row(old_entry_path)
    old_entry = read(old_entry_path)
    require(old_entry['buildExitCode'] == 0 and old_entry['finalVerificationExitCode'] == old_entry['exitCode'] == 1
            and not (old_entry_path.parent/'final-verification.json').exists(),'Original failure was overwritten')
    before = outputs()
    existing = sorted(p.name for p in (ROOT/'.work').glob('reverify-*') if p.is_dir())
    old_build_work = sorted(p.name for p in (ROOT/'.work').glob('aep-build-*') if p.is_dir())
    save('OUT-BEFORE.json',before)
    save('EXECUTION-SOURCE-PINS.json',dict(at=at(),preparation=preparation,authorization=dict(path=args.authorization,sha256=args.expected_authorization_sha256),
        mainlinePrecheck=precheck_ref,actualMainlineValidate=validation,protectedSmallFiles=protected_before,
        originalEntry=original_entry_before,verificationFreeze=contract['verificationFreeze'],inputSetSha256=contract['inputSetSha256']))
    argv = [PYTHON,'-X','utf8','-B',str(ROOT/'scripts/build_release.py'),
        '--verify-existing-audit',contract['originalAudit'],'--verification-freeze',contract['verificationFreeze']['path']]
    require(argv == contract['allowedEntry'],'Prepared argv differs from unique entry')
    invocation = dict(startedAt=at(),argv=argv,cwd=str(ROOT),shell=False,buildId=contract['buildId'],
        mode='verify-existing-artifact',existingReverifyAudits=existing,existingBuildWorkDirectories=old_build_work,
        sameArtifactContinuationInvocations=1,fullBuildInvocations=0,originalFullBuildInvocations=1,
        originalAudit=contract['originalAudit'],verificationFreeze=contract['verificationFreeze'],startAuthorization=authorization,
        preparation=preparation,newBuildStarted=False)
    # Atomic, nonoverwriting one-shot marker remains even if process launch or later validation fails.
    save('CONTINUATION-STARTED.json',invocation)
    print(json.dumps(dict(event='starting-single-existing-artifact-entry',at=at(),argv=argv),ensure_ascii=False),flush=True)
    env = os.environ.copy()
    env['PYTHONDONTWRITEBYTECODE'] = '1'
    env['PYTHONUTF8'] = '1'
    with (HERE/'entry.stdout.log').open('xb') as stdout,(HERE/'entry.stderr.log').open('xb') as stderr:
        child = subprocess.Popen(argv,cwd=ROOT,env=env,stdout=stdout,stderr=stderr,shell=False)
        save('ENTRY-PROCESS.json',dict(at=at(),pid=child.pid,argv=argv,cwd=str(ROOT),shell=False,attempt=1))
        print(json.dumps(dict(event='entry-process-started',pid=child.pid,at=at()),ensure_ascii=False),flush=True)
        code = child.wait()
    command_result = dict(**invocation,endedAt=at(),exitCode=code,pid=child.pid,
        stdout=row(HERE/'entry.stdout.log'),stderr=row(HERE/'entry.stderr.log'))
    save('ENTRY-COMMAND-RESULT.json',command_result)
    after = outputs()
    save('OUT-AFTER.json',after)
    all_audits = {p.name for p in (ROOT/'.work').glob('reverify-*') if p.is_dir()}
    new = sorted(all_audits-set(existing))
    fixed = pinned_small(contract)
    require(fixed == {k:protected_before[k] for k in fixed},'Protected execution sources drifted')
    require(row(authorization_path) == protected_before[args.authorization] and row(precheck_path) == protected_before[precheck_ref['path']], 'Start evidence changed')
    artifacts_ok = all(row(located(p)) == expected for p,expected in original_artifacts.items())
    old_entry_after = row(old_entry_path)
    failure_ok = original_entry_before == old_entry_after and not (old_entry_path.parent/'final-verification.json').exists()
    new_build_work = sorted(p.name for p in (ROOT/'.work').glob('aep-build-*') if p.is_dir())
    checks = dict(fullEntryExitCode=code,exactlyOneNewAudit=len(new) == 1,allOutSizesMtimesUnchanged=before == after,
        originalFourArtifactsUnchanged=artifacts_ok,originalEntryBytesUnchanged=failure_ok,
        fixedExecutionInputsUnchanged=True,newNormalBuildWorkCreated=new_build_work != old_build_work)
    if code != 0:
        save('DRIVER-RESULT.json',dict(status='failed',at=at(),buildId=contract['buildId'],newAudits=new,checks=checks,
            fullEntryExitCode=code,sameArtifactContinuationInvocations=1,fullBuildInvocations=0,successReceiptCreated=False,
            comparisonStarted=False,automaticRetry=False,runtimeVerified=False,releaseAccepted=False))
        print(json.dumps(dict(event='entry-failed-stopped',exitCode=code,newAudits=new),ensure_ascii=False),flush=True)
        return code
    require(len(new) == 1 and before == after and artifacts_ok and failure_ok and new_build_work == old_build_work,
            'Actual entry zero but external protection or new-audit count failed')
    audit = ROOT/'.work'/new[0]
    entry,final,inv = [read(audit/name) for name in ('entry-result.json','final-verification.json','invocation.json')]
    resumed = inv['resumedVerification']
    require(entry['exitCode'] == entry['finalVerificationExitCode'] == final['exitCode'] == 0
            and entry['postFreezeError'] is None and entry['newBuildStarted'] is False
            and entry['originalBuildExitCode'] == 0 and entry['originalEntryExitCode'] == 1
            and Path(entry['originalAudit']).resolve() == located(contract['originalAudit'])
            and entry['buildId'] == inv['buildId'] == contract['buildId'] and entry['mode'] == 'verify-existing-artifact',
            'Actual entry/final or full postfreeze did not pass')
    require(resumed['sameArtifacts'] is True and resumed['newBuildStarted'] is False
            and resumed['freezeSha256'] == contract['verificationFreeze']['sha256'] and resumed['changes'] == contract['changes']
            and Path(resumed['originalAudit']).resolve() == located(contract['originalAudit'])
            and Path(resumed['freeze']).resolve() == located(contract['verificationFreeze']['path'])
            and resumed['originalEntrySha256'] == original_entry_before['sha256'], 'Wrong actual resumption linkage')
    expected_verifier = [PYTHON,'-X','utf8','-B',str(ROOT/'scripts/verify_release.py'),str(audit)]
    require(resumed['command'] == expected_verifier,'Wrong actual full verifier command')
    require(final['independentStructureExitCode'] == 0 and final['identityAndCompatibilityUnchanged'] is True
            and final['historicalOutUnchanged'] is True and not final['finalFeatureStaticChecks']['errors']
            and len(final['finalFeatureClasses']) == 144 and len(final['fiveLoggerClasses']) == 5
            and len(final['comparisons']) == 184 and final['runtimeVerified'] is False,'Incomplete final verifier report')
    final_artifacts = {Path(r['path']).resolve().relative_to(ROOT).as_posix():dict(sha256=r['sha256'],sizeBytes=r['size']) for r in final['artifacts']}
    require(final_artifacts == original_artifacts and len(final['artifacts']) == 4,'Final report changed original four artifacts')
    # Complete pre/post gate is the actual evidence for the old full tree; no redundant old-tree byte replay here.
    checks.update(originalFailurePreserved=True,fullPostFreezePassed=True,finalVerificationExitCode=0,postFreezeExitCode=0,
        originalAuditProtection=dict(source='same actual build_release entry: complete pre/post validate_v219',
            originalAuditTree=contract['originalAuditTree'],entryResult=entry,oldEntryBytesUnchanged=True))
    print(json.dumps(dict(event='entry-and-postfreeze-zero-capturing-complete-new-audit',audit=audit.relative_to(ROOT).as_posix(),at=at()),ensure_ascii=False),flush=True)
    audit_files,tree = audit_tree(audit)
    require(outputs() == before and pinned_small(contract) == fixed,'Protection drift during new-audit capture')
    driver = dict(exitCode=0,fullEntryExitCode=0,finalVerificationExitCode=0,postFreezeExitCode=0,fullBuildInvocations=0,
        sameArtifactContinuationInvocations=1,exactlyOneNewAudit=True,originalFailurePreserved=True,
        originalFourArtifactsUnchanged=True,allOutSizesMtimesUnchanged=True,newBuildStarted=False)
    completed = dict(schemaVersion=1,scope='completed-same-artifact-reverification',status='passed',revision='V2.0.19',
        at=at(),buildId=contract['buildId'],successfulAudit=audit.relative_to(ROOT).as_posix(),
        verificationFreeze=contract['verificationFreeze'],originalAudit=contract['originalAudit'],
        originalAuditTree=contract['originalAuditTree'],artifacts=frozen['artifacts'],auditFiles=audit_files,auditTree=tree,
        comparisonToolReview=contract['comparisonToolReview'],driver=driver,checks=checks,
        commandResult=dict(path=(HERE/'ENTRY-COMMAND-RESULT.json').relative_to(ROOT).as_posix(),sha256=sha(HERE/'ENTRY-COMMAND-RESULT.json')),
        console=dict(stdout=dict(path=(HERE/'entry.stdout.log').relative_to(ROOT).as_posix(),**row(HERE/'entry.stdout.log')),
            stderr=dict(path=(HERE/'entry.stderr.log').relative_to(ROOT).as_posix(),**row(HERE/'entry.stderr.log'))),
        runtimeVerified=False,comparisonRun=False,releaseAccepted=False)
    save('COMPLETED-REVERIFICATION.json',completed)
    save('DRIVER-RESULT.json',dict(status='passed',at=at(),buildId=contract['buildId'],successfulAudit=completed['successfulAudit'],
        driver=driver,checks=checks,auditTree=tree,completedReceipt=dict(path=(HERE/'COMPLETED-REVERIFICATION.json').relative_to(ROOT).as_posix(),sha256=sha(HERE/'COMPLETED-REVERIFICATION.json')),
        comparisonStarted=False,automaticRetry=False,runtimeVerified=False,releaseAccepted=False))
    print(json.dumps(dict(status='passed',audit=completed['successfulAudit'],auditTree=tree,
        completedReceiptSha256=sha(HERE/'COMPLETED-REVERIFICATION.json'),comparisonStarted=False,releaseAccepted=False),ensure_ascii=False,indent=2),flush=True)
    return 0


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--authorization',required=True)
    parser.add_argument('--expected-authorization-sha256',required=True)
    parser.add_argument('--expected-preparation-sha256',required=True)
    args = parser.parse_args()
    try:
        return run(args)
    except Exception:
        detail = traceback.format_exc()
        if not (HERE/'DRIVER-FAILURE.json').exists():
            save('DRIVER-FAILURE.json',dict(status='failed',at=at(),traceback=detail,
                entryAttemptRecorded=(HERE/'CONTINUATION-STARTED.json').exists(),automaticRetry=False,
                successReceiptCreated=(HERE/'COMPLETED-REVERIFICATION.json').exists(),comparisonStarted=False,releaseAccepted=False))
        print(detail,file=sys.stderr,flush=True)
        return 1


if __name__ == '__main__':
    raise SystemExit(main())
