"""Record independent review only; never invoke the candidate gate or release entry."""
from datetime import datetime, timezone
import hashlib
import json
from pathlib import Path
import subprocess
import sys

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[1]
destination = HERE / 'commands/independent-tools-audit'
destination.mkdir(parents=True, exist_ok=False)
argv = [sys.executable, '-X', 'utf8', '-B', str(HERE / 'audit_tools.py'), '--candidate-manifest',
        '20a3a4f291338185a386642ebc36bad215466c392d42d69ca8d92fe3784368d2']
started = datetime.now(timezone.utc).isoformat()
result = subprocess.run(argv, cwd=ROOT, capture_output=True)
channels = {}
for channel, raw in [('stdout', result.stdout), ('stderr', result.stderr)]:
    path = destination / (channel + '.txt')
    with path.open('xb') as stream:
        stream.write(raw)
    channels[channel] = {'path': path.relative_to(HERE).as_posix(), 'bytes': len(raw),
                          'sha256': hashlib.sha256(raw).hexdigest()}
record = {'argv': argv, 'cwd': str(ROOT), 'startedAtUtc': started,
          'finishedAtUtc': datetime.now(timezone.utc).isoformat(), 'exitCode': result.returncode, **channels}
with (destination / 'COMMAND.json').open('x', encoding='utf-8', newline='\n') as stream:
    json.dump(record, stream, ensure_ascii=False, indent=2)
    stream.write('\n')
print(json.dumps(record), flush=True)
print(result.stdout.decode('utf-8', errors='replace'), flush=True)
print(result.stderr.decode('utf-8', errors='replace'), file=sys.stderr, flush=True)
raise SystemExit(result.returncode)
