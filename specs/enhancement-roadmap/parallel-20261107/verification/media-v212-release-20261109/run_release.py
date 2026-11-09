"""Run the newly frozen release exactly once and preserve every exit code."""
from pathlib import Path
from datetime import datetime, timezone, timedelta
import hashlib
import json
import os
import subprocess
import sys

ROOT = Path('E:/muwindown/HozonMultiWindow-app-enhance')
HERE = Path(__file__).resolve().parent
PYTHON = Path('E:/WorkBuddy/resources/vendor/python/python.exe')
FREEZE = ROOT / 'patches/theme-next-20261109/FREEZE.json'
CHECKER = ROOT / 'patches/theme-next-20261109/freeze_inputs.py'
EXPECTED_FREEZE = 'b13098b04327e79883de348421b3eaaa3487a4bcc3561d1ff669d6ba09f93447'
EXPECTED_INPUT_SET = '7fa4bb886ae83584a6643ef8824716da7304c970b81006b992254099c4612f03'
LOCAL_TIME = timezone(timedelta(hours=8))


def now():
    return datetime.now(LOCAL_TIME).isoformat(timespec='milliseconds')


def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def save(name, value):
    (HERE / name).write_text(json.dumps(value, ensure_ascii=False, indent=2) + '\n', encoding='utf-8')


def run_phase(label, script, *args):
    command = [str(PYTHON), '-X', 'utf8', '-B', str(script), *args]
    record = {'phase': label, 'command': command, 'cwd': str(ROOT), 'startedAt': now()}
    with (HERE / (label + '.log')).open('xb') as output:
        process = subprocess.Popen(command, cwd=ROOT, env=env, stdout=output,
                                   stderr=subprocess.STDOUT,
                                   creationflags=getattr(subprocess, 'CREATE_NO_WINDOW', 0))
        record['pid'] = process.pid
        save(label + '-process.json', record)
        print(json.dumps(record, ensure_ascii=False), flush=True)
        record['exitCode'] = process.wait()
    record['endedAt'] = now()
    record['logSha256'] = sha(HERE / (label + '.log'))
    save(label + '-process.json', record)
    print(json.dumps(record, ensure_ascii=False), flush=True)
    return record


assert Path.cwd() == ROOT and Path(sys.executable).resolve() == PYTHON.resolve()
assert not sys.flags.optimize
freeze_data = FREEZE.read_bytes()
assert hashlib.sha256(freeze_data).hexdigest() == EXPECTED_FREEZE
frozen = json.loads(freeze_data)
assert frozen['inputSetSha256'] == EXPECTED_INPUT_SET and len(frozen['inputs']) == 14580
assert frozen['frozen'] and frozen['revision'] == 'V2.0.12' and frozen['themeColorFixIncluded']
assert frozen['buildOwnerThread'] == '01a1b52c-b023-7ea1-a393-445e36c96569'
assert hashlib.sha256(json.dumps(frozen['inputs'], sort_keys=True, separators=(',', ':')).encode()).hexdigest() == EXPECTED_INPUT_SET
assert not (HERE / 'LAUNCH.json').exists(), 'This single build has already been launched; never rerun'
with (HERE / 'LAUNCH.json').open('x', encoding='utf-8') as output:
    json.dump({'at': now(), 'driverPid': os.getpid(), 'freeze': str(FREEZE),
               'freezeSha256': EXPECTED_FREEZE, 'inputSetSha256': EXPECTED_INPUT_SET,
               'sourceCommit': frozen['sourceCommit'], 'runtimeVerified': False,
               'rule': 'One precheck; exactly one canonical build if precheck passes; one postcheck; no retry.'},
              output, ensure_ascii=False, indent=2)
(HERE / 'FREEZE-SNAPSHOT.json').write_bytes(freeze_data)
env = os.environ.copy()
env['PYTHONDONTWRITEBYTECODE'] = '1'
env['PYTHONUTF8'] = '1'
before_audits = {str(p.resolve()) for p in (ROOT / '.work').glob('release-*') if p.is_dir()}
pre = run_phase('freeze-before', CHECKER, '--check')
if pre['exitCode']:
    save('COMMAND-EXIT-CODES.json', {'status': 'blocked_before_build', 'freezeBefore': pre,
                                    'buildInvocations': 0, 'runtimeVerified': False})
    raise SystemExit(pre['exitCode'])

build = run_phase('build-entry', ROOT / 'scripts/build_release.py')
after_audits = {str(p.resolve()) for p in (ROOT / '.work').glob('release-*') if p.is_dir()}
new_audits = sorted(after_audits - before_audits)
save('AUDIT-DISCOVERY.json', {'auditDirectories': new_audits, 'buildEntryPid': build['pid']})
post = run_phase('freeze-after', CHECKER, '--check')
save('COMMAND-EXIT-CODES.json', {
    'status': 'passed' if build['exitCode'] == post['exitCode'] == 0 and len(new_audits) == 1 else 'failed',
    'freezeBefore': pre, 'buildEntry': build, 'freezeAfter': post,
    'buildInvocations': 1, 'auditDirectories': new_audits,
    'freezeSha256After': sha(FREEZE), 'runtimeVerified': False, 'unitTestsRun': False,
})
assert sha(FREEZE) == EXPECTED_FREEZE, 'New freeze changed during build'
assert len(new_audits) == 1, 'Expected exactly one new canonical audit'
raise SystemExit(build['exitCode'] or post['exitCode'])
