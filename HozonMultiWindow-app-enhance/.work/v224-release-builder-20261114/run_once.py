"""Log the authorized single invocation of the unchanged complete release entry."""
from datetime import datetime, timezone, timedelta
from pathlib import Path
import hashlib
import json
import subprocess
import sys

R = Path('E:/muwindown/HozonMultiWindow-app-enhance')
P = Path(__file__).resolve().parent
PY = Path('E:/WorkBuddy/resources/vendor/python/python.exe')


def save(name, value):
    with (P / name).open('x', encoding='utf-8', newline='\n') as stream:
        json.dump(value, stream, ensure_ascii=False, indent=2)
        stream.write('\n')


def at():
    return datetime.now(timezone(timedelta(hours=8))).isoformat(timespec='milliseconds')


assert Path.cwd().resolve() == R.resolve()
assert Path(sys.executable).resolve() == PY.resolve()
assert not sys.flags.optimize and sys.dont_write_bytecode
assert not (P / 'ENTRY-START.json').exists() and not (P / 'ENTRY-END.json').exists()
authorization = json.loads((P / 'START-AUTHORIZATION.json').read_bytes())
for relative, expected in authorization['pins'].items():
    assert hashlib.sha256((R / relative).read_bytes()).hexdigest() == expected, relative
command = [str(PY), '-X', 'utf8', '-B', str(R / 'scripts/build_release.py')]
started = at()
with (P / 'entry.stdout.log').open('xb') as stdout, (P / 'entry.stderr.log').open('xb') as stderr:
    process = subprocess.Popen(command, cwd=R, stdout=stdout, stderr=stderr,
                               creationflags=subprocess.CREATE_NO_WINDOW)
    save('ENTRY-START.json', dict(startedAt=started, command=command, cwd=str(R),
        pid=process.pid, fullBuildEntryInvocations=1, mode='default-new-build',
        freezeSha256=authorization['pins']['patches/v224-release-freeze-20261113/FREEZE.json'],
        freezeInputSetSha256=authorization['freezeInputSetSha256'], fullBuildStarted=True))
    print(json.dumps(dict(status='single-complete-entry-started', pid=process.pid,
                         startedAt=started, audit=str(P), command=command)), flush=True)
    exit_code = process.wait()
save('ENTRY-END.json', dict(startedAt=started, endedAt=at(), pid=process.pid,
    command=command, exitCode=exit_code, fullBuildEntryInvocations=1,
    rerun=False, resign=False, deviceOperations=0))
print(json.dumps(dict(status='single-complete-entry-finished', exitCode=exit_code,
                     pid=process.pid, audit=str(P))), flush=True)
sys.exit(exit_code)
