"""Capture only explicit, read-only SR window/compositor evidence."""
from pathlib import Path
from datetime import datetime, timezone
import hashlib
import json
import subprocess

HERE = Path(__file__).resolve().parent
ADB = 'C:/Users/W/AppData/Local/Android/Sdk/platform-tools/adb.exe'
SERIAL = '10.66.40.10:35555'
assert not (HERE / 'COMMANDS.json').exists()
commands = []
for label, args in [
    ('state', ['get-state']),
    ('pid-before', ['shell', 'pidof', 'com.hozonauto.multiwindow']),
    ('encodedviews', ['exec-out', 'cmd', 'window', 'dump-visible-window-views']),
    ('surface', ['shell', 'dumpsys', 'SurfaceFlinger']),
    ('package-path', ['shell', 'pm', 'path', 'com.hozonauto.multiwindow']),
    ('pid-after', ['shell', 'pidof', 'com.hozonauto.multiwindow']),
]:
    start = datetime.now(timezone.utc).isoformat()
    argv = [ADB, '-s', SERIAL, *args]
    try:
        result = subprocess.run(argv, capture_output=True, timeout=25)
        stdout, stderr, code = result.stdout, result.stderr, result.returncode
    except subprocess.TimeoutExpired as error:
        stdout, stderr, code = error.stdout or b'', error.stderr or b'', None
    (HERE / (label + '.stdout.bin')).write_bytes(stdout)
    (HERE / (label + '.stderr.bin')).write_bytes(stderr)
    commands.append({'name': label, 'argv': argv, 'startUtc': start,
        'endUtc': datetime.now(timezone.utc).isoformat(), 'exitCode': code,
        'bytes': len(stdout), 'sha256': hashlib.sha256(stdout).hexdigest()})
    if label == 'state' and (code != 0 or stdout.strip() != b'device'):
        break
(HERE / 'COMMANDS.json').write_text(json.dumps(commands, indent=2) + '\n', encoding='utf-8')
surface_path = HERE / 'surface.stdout.bin'
selected = []
if surface_path.exists():
    lines = surface_path.read_text(encoding='utf-8', errors='replace').splitlines()
    for index, line in enumerate(lines):
        if 'SurfaceView - com.hozonauto.multiwindow/' in line:
            selected.append({'line': index + 1, 'text': '\n'.join(lines[index:index + 42])})
(HERE / 'SURFACE-EXCERPTS.json').write_text(json.dumps(selected, indent=2) + '\n', encoding='utf-8')
print(json.dumps({'commands': commands, 'surfaceExcerpts': selected,
                  'deviceWrites': False, 'runtimeRecoveryProven': False}))
