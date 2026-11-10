"""Run the authorized unique release entry exactly once and preserve all results."""
from pathlib import Path
from datetime import datetime, timezone
import hashlib
import json
import subprocess
import sys
import traceback

sys.dont_write_bytecode = True
ROOT = Path('E:/muwindown/HozonMultiWindow-app-enhance')
HERE = Path(__file__).resolve().parent
PYTHON = 'E:/WorkBuddy/resources/vendor/python/python.exe'
FOLDER = ROOT / 'patches/v218-mainline-integration-20261110'
FREEZE = FOLDER / 'FREEZE.json'
FREEZE_PIN = 'd0b9a58e811bdd91a19fd81311bf9d1b54ed267bf1d992f88f528a11e28a0018'
APPROVAL_PIN = 'a2b3ff47c31ff59b5d5b4a0bde4b802b9f172faed9102960b787b002925173a3'
INPUTSET = '77cc03bcd0de4270345bb68f90d01f8913fbfd45054c3990c94cf71e9cc8dd8a'


def at():
    return datetime.now(timezone.utc).isoformat()


def sha(path):
    digest = hashlib.sha256()
    with Path(path).open('rb') as stream:
        for block in iter(lambda: stream.read(1024 * 1024), b''):
            digest.update(block)
    return digest.hexdigest()


def read(path):
    return json.loads(Path(path).read_bytes())


def save(name, value):
    with (HERE / name).open('x', encoding='utf-8', newline='\n') as stream:
        json.dump(value, stream, ensure_ascii=False, indent=2)
        stream.write('\n')


def command(label, argv, merged=False):
    started = at()
    out = HERE / (label + '.stdout.log')
    err = HERE / (label + '.stderr.log')
    save(label + '-invocation.json', dict(argv=argv, cwd=str(ROOT), startedAtUtc=started,
                                         mergedStderr=merged, shell=False))
    print(label + ' started ' + started, flush=True)
    with out.open('xb') as stdout, err.open('xb') as stderr:
        result = subprocess.run(argv, cwd=ROOT, stdout=stdout,
                                stderr=subprocess.STDOUT if merged else stderr)
    record = dict(argv=argv, cwd=str(ROOT), startedAtUtc=started, endedAtUtc=at(),
                  exitCode=result.returncode, stdoutSha256=sha(out), stderrSha256=sha(err),
                  stdoutBytes=out.stat().st_size, stderrBytes=err.stat().st_size,
                  mergedStderr=merged)
    save(label + '-result.json', record)
    print(label + ' exit=' + str(result.returncode), flush=True)
    return result.returncode


def main():
    assert Path.cwd().resolve() == ROOT.resolve() and not sys.flags.optimize
    assert Path(sys.executable).resolve() == Path(PYTHON).resolve()
    assert not (HERE / 'BUILD-ONCE-STARTED.json').exists()
    assert not (HERE / 'DRIVER-RESULT.json').exists()
    assert sha(FREEZE) == FREEZE_PIN
    assert sha(FOLDER / 'REVIEW-RECEIPT.json') == APPROVAL_PIN
    frozen = read(FREEZE)
    assert frozen['frozen'] and frozen['revision'] == 'V2.0.18'
    assert frozen['buildOwnerThread'] == '01a1b52c-b023-7ea1-a393-445e36c96569'
    assert frozen['sourceCommit'] == '68b96de0de35c436cbd087e021c4f9e18a27b8f8'
    assert frozen['inputSetSha256'] == INPUTSET and len(frozen['inputs']) == 14634
    assert hashlib.sha256(json.dumps(frozen['inputs'], sort_keys=True, separators=(',', ':')).encode()).hexdigest() == INPUTSET
    assert frozen['srPositionDiagnosticsIncluded'] and not frozen['srRepairIncluded']
    assert not frozen['deviceDeploymentApproved'] and not frozen['runtimeVerified']
    sys.path.insert(0, str(ROOT / 'scripts'))
    from reverify_release import inventory
    before = inventory()
    assert before == frozen['inputs']
    save('INPUTS-BEFORE.json', before)
    pins = {}
    for relative in ['patches/v218-mainline-integration-20261110/FREEZE.json',
                     'patches/v218-mainline-integration-20261110/REVIEW-RECEIPT.json',
                     'patches/v217-mainline-integration-20261110/FREEZE.json',
                     'patches/v217-health-follow-cover-retain-release-20261110/RELEASE-RECEIPT.json',
                     'scripts/build_release.py', 'scripts/verify_release.py',
                     'scripts/release_contract.py', 'metadata/aep.json',
                     'metadata/release-plan.json', 'metadata/local-tools.json']:
        path = ROOT / relative
        destination = HERE / 'inputs' / relative
        destination.parent.mkdir(parents=True, exist_ok=True)
        with destination.open('xb') as stream:
            stream.write(path.read_bytes())
        pins[relative] = dict(sha256=sha(path), sizeBytes=path.stat().st_size,
                              snapshot=destination.relative_to(HERE).as_posix())
    save('INPUT-PROVENANCE.json', dict(sources=pins, freezeSha256=FREEZE_PIN,
                                      approvalSha256=APPROVAL_PIN, inputSetSha256=INPUTSET,
                                      sourceCommit=frozen['sourceCommit'], freezeCommitAsDispatched='4c19b56',
                                      gitOperationsPerformed=False,
                                      exclusiveBuilderThread=frozen['buildOwnerThread']))
    check = [PYTHON, '-X', 'utf8', '-B', str(FOLDER / 'freeze_inputs.py'), '--check']
    pre = command('freeze-before', check)
    assert pre == 0, 'Frozen precheck failed; no build started'
    existing = {p.name for p in (ROOT / '.work').glob('release-*') if p.is_dir()}
    entry = [PYTHON, '-X', 'utf8', '-B', str(ROOT / 'scripts/build_release.py')]
    save('BUILD-ONCE-STARTED.json', dict(startedAtUtc=at(), argv=entry, cwd=str(ROOT),
                                      fullBuildInvocations=1, rerunPermitted=False,
                                      existingAudits=sorted(existing), freezeSha256=FREEZE_PIN))
    release = command('entry', entry, merged=True)
    current_audits = {p.name for p in (ROOT / '.work').glob('release-*') if p.is_dir()}
    new = sorted(current_audits - existing)
    post = command('freeze-after', check)
    after = inventory()
    save('INPUTS-AFTER.json', after)
    delta = {p: dict(before=before.get(p), after=after.get(p))
             for p in sorted(before.keys() | after.keys()) if before.get(p) != after.get(p)}
    save('FROZEN-INPUT-DELTA.json', dict(changed=delta, count=len(delta),
                                       freezeSha256Before=FREEZE_PIN, freezeSha256After=sha(FREEZE),
                                       frozenInputsUnchanged=not delta))
    status = 'passed' if release == post == 0 and not delta and sha(FREEZE) == FREEZE_PIN and len(new) == 1 else 'failed'
    result = dict(status=status, endedAtUtc=at(), fullBuildInvocations=1,
                  precheckExitCode=pre, releaseExitCode=release, postcheckExitCode=post,
                  newAudits=new, freezeUnchanged=sha(FREEZE) == FREEZE_PIN,
                  inputCount=len(after), frozenInputChanges=len(delta),
                  productionWrites=False, regenerationRun=False, entryRerun=False,
                  unitTestsRun=False, deviceRun=False, gitOperationsPerformed=False,
                  remotelyPublished=False, runtimeVerified=False, srRepairIncluded=False)
    save('DRIVER-RESULT.json', result)
    print(json.dumps(result), flush=True)
    return 0 if status == 'passed' else 1


if __name__ == '__main__':
    try:
        raise SystemExit(main())
    except Exception:
        error = traceback.format_exc()
        if not (HERE / 'DRIVER-FAILURE.json').exists():
            save('DRIVER-FAILURE.json', dict(status='failed', atUtc=at(), traceback=error,
                                            completeBuildNotRerun=True))
        print(error, file=sys.stderr, flush=True)
        raise
