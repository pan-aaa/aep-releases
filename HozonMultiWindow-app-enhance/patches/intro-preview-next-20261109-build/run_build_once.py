"""Record the sole authorized V215 build without altering release inputs."""
from pathlib import Path
from datetime import datetime
import hashlib
import json
import subprocess
import sys

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[1]
PYTHON = 'E:/WorkBuddy/resources/vendor/python/python.exe'
FREEZE = ROOT / 'patches/intro-preview-next-20261109/FREEZE.json'
FREEZE_SHA = '958931f0b4c2da6c06b34d04078812088cf6a17ff453958c4766fe83d5212e04'
INPUT_SHA = 'c85ac9d734fd211003b1e07a4f288aa0d42d13e08d13ba2a962afb62eb44a704'


def now():
    return datetime.now().astimezone().isoformat(timespec='milliseconds')


def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def write(name, value):
    with (HERE / name).open('x', encoding='utf-8') as f:
        json.dump(value, f, ensure_ascii=False, indent=2)
        f.write('\n')


def check_freeze(label):
    command = [PYTHON, '-X', 'utf8', '-B', str(FREEZE.parent / 'freeze_inputs.py'), '--check']
    started = now()
    result = subprocess.run(command, cwd=ROOT, capture_output=True)
    (HERE / (label + '.stdout.json')).write_bytes(result.stdout)
    (HERE / (label + '.stderr.txt')).write_bytes(result.stderr)
    record = {'command': command, 'cwd': str(ROOT), 'startedAt': started, 'endedAt': now(),
              'exitCode': result.returncode, 'freezeSha256': sha(FREEZE)}
    write(label + '.json', record)
    print(json.dumps({'stage': label, **record}, ensure_ascii=False), flush=True)
    return result.returncode


def main():
    assert Path.cwd() == ROOT and not sys.flags.optimize
    assert Path(sys.executable).resolve() == Path(PYTHON).resolve()
    assert sha(FREEZE) == FREEZE_SHA
    frozen = json.loads(FREEZE.read_bytes())
    assert len(frozen['inputs']) == 14581 and frozen['inputSetSha256'] == INPUT_SHA
    assert frozen['buildOwnerThread'] == '01a1b52c-b023-7ea1-a393-445e36c96569'
    with (HERE / 'SOLE-BUILD-START.json').open('x', encoding='utf-8') as f:
        json.dump({'startedAt': now(), 'freeze': str(FREEZE), 'freezeSha256': FREEZE_SHA,
                   'inputSetSha256': INPUT_SHA, 'sourceCommit': frozen['sourceCommit'],
                   'boundary': 'One full build, no retry, no production/frozen evidence edits, no device access.'}, f, ensure_ascii=False, indent=2)
    before = check_freeze('freeze-precheck')
    if before:
        write('RUN-RESULT.json', {'status': 'failed-precheck', 'freezePrecheckExitCode': before,
                                'buildStarted': False, 'entryRerun': False, 'deviceAccess': False})
        return before
    assert sha(FREEZE) == FREEZE_SHA
    command = [PYTHON, '-X', 'utf8', '-B', str(ROOT / 'scripts/build_release.py')]
    started = now()
    audits_before = {p.name for p in (ROOT / '.work').glob('release-*') if p.is_dir()}
    write('BUILD-COMMAND.json', {'command': command, 'cwd': str(ROOT), 'startedAt': started,
                               'auditsBefore': sorted(audits_before), 'attempt': 1})
    print(json.dumps({'stage': 'sole-full-build-start', 'command': command, 'startedAt': started}, ensure_ascii=False), flush=True)
    with (HERE / 'entry-console.log').open('xb') as log:
        result = subprocess.run(command, cwd=ROOT, stdout=log, stderr=subprocess.STDOUT)
    audits = [p.relative_to(ROOT).as_posix() for p in (ROOT / '.work').glob('release-*') if p.is_dir() and p.name not in audits_before]
    write('BUILD-EXIT.json', {'command': command, 'cwd': str(ROOT), 'startedAt': started, 'endedAt': now(),
                            'exitCode': result.returncode, 'newAudits': audits, 'entryRerun': False})
    print(json.dumps({'stage': 'sole-full-build-exit', 'exitCode': result.returncode, 'newAudits': audits}, ensure_ascii=False), flush=True)
    after = check_freeze('freeze-postcheck')
    code = result.returncode or after
    write('RUN-RESULT.json', {'status': 'passed-entry-and-freeze' if code == 0 else 'failed',
                            'startedAt': started, 'endedAt': now(), 'entryExitCode': result.returncode,
                            'freezePrecheckExitCode': before, 'freezePostcheckExitCode': after,
                            'freezeSha256': sha(FREEZE), 'expectedFreezeSha256': FREEZE_SHA,
                            'newAudits': audits, 'entryRerun': False, 'deviceAccess': False,
                            'unitTestsRun': False, 'productionEdited': False})
    return code


if __name__ == '__main__':
    sys.exit(main())
