"""Authorized read-only car1 framework and bounded existing SR log evidence."""
from pathlib import Path
from datetime import datetime
import hashlib
import json
import subprocess

APP = Path(__file__).resolve().parents[2]
ADB = Path('C:/Users/W/AppData/Local/Android/Sdk/platform-tools/adb.exe')
SERIAL = '10.66.40.10:35555'
OUT = APP / '.work' / ('car1-sr-framework-' + datetime.now().strftime('%Y%m%dT%H%M%S'))
OUT.mkdir()
commands = []


def run(label, args, timeout=30):
    argv = [str(ADB), '-s', SERIAL, *args]
    start = datetime.now().astimezone().isoformat()
    process = subprocess.run(argv, capture_output=True, timeout=timeout)
    stdout = OUT / (label + '.stdout.txt')
    stderr = OUT / (label + '.stderr.txt')
    stdout.write_bytes(process.stdout)
    stderr.write_bytes(process.stderr)
    commands.append(dict(label=label, argv=argv, exitCode=process.returncode,
                         startedAt=start, endedAt=datetime.now().astimezone().isoformat(),
                         stdout=stdout.name, stderr=stderr.name))
    (OUT / 'COMMANDS.json').write_text(json.dumps(commands, indent=2) + '\n', encoding='utf-8')
    assert process.returncode == 0, label
    return process.stdout.decode('utf-8', 'replace').strip()


assert run('state', ['get-state']) == 'device'
pid = run('pid-before', ['shell', 'pidof', 'com.hozonauto.multiwindow'])
assert pid.isdecimal(), 'Expected a unique actual desktop process'
apk_paths = run('apk-path', ['shell', 'pm', 'path', 'com.hozonauto.multiwindow'])
paths = [line.removeprefix('package:') for line in apk_paths.splitlines() if line.startswith('package:')]
assert len(paths) == 1 and paths[0].startswith('/') and '\n' not in paths[0]
apk_hash = run('mounted-apk-sha256', ['shell', 'sha256sum', paths[0]]).split()[0]
framework_before = run('framework-sha256-before', ['shell', 'sha256sum', '/system/framework/framework.jar']).split()[0]
run('framework-pull', ['pull', '/system/framework/framework.jar', str(OUT / 'framework.jar')], timeout=60)
framework_after = run('framework-sha256-after', ['shell', 'sha256sum', '/system/framework/framework.jar']).split()[0]
local_hash = hashlib.sha256((OUT / 'framework.jar').read_bytes()).hexdigest()
assert local_hash == framework_before == framework_after
run('sr-existing-logcat', ['logcat', '-d', '-t', '1500', '--pid=' + pid, '-v', 'threadtime',
    'AndroidRuntime:E', 'Unity:I', 'SrUnityHelper:I', 'UnityViewHelper:I',
    'MainActivity:I', 'CardScrollLayout:I', 'MultiWindowDataManager:I', '*:S'])
pid_after = run('pid-after', ['shell', 'pidof', 'com.hozonauto.multiwindow'])
result = dict(status='read-only-evidence-collected', observedAt=datetime.now().astimezone().isoformat(),
    directory=str(OUT), pidBefore=pid, pidAfter=pid_after, pidUnchanged=pid == pid_after,
    mountedApkSha256=apk_hash, frameworkSha256=local_hash,
    frameworkBytes=(OUT / 'framework.jar').stat().st_size,
    files=[dict(path=p.name, bytes=p.stat().st_size, sha256=hashlib.sha256(p.read_bytes()).hexdigest())
           for p in OUT.iterdir() if p.is_file()],
    deviceChanges=False, logBuffersCleared=False, screenCaptured=False,
    renderSuccessProven=False, historicalFailureExplained=False)
(OUT / 'RESULT.json').write_text(json.dumps(result, indent=2) + '\n', encoding='utf-8')
print(json.dumps({k:result[k] for k in ['status','directory','pidBefore','pidAfter',
    'mountedApkSha256','frameworkSha256','frameworkBytes']}, ensure_ascii=False))
