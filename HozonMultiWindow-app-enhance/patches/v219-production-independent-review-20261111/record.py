"""Record only this review's independent read-only production audit."""
from datetime import datetime, timezone
from pathlib import Path
import hashlib
import json
import subprocess
import sys

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[1]
destination = HERE / 'commands/independent-production-audit'
destination.mkdir(parents=True, exist_ok=False)
command = [sys.executable, '-X', 'utf8', '-B', str(HERE / 'audit_production.py')]
started = datetime.now(timezone.utc).isoformat()
result = subprocess.run(command, cwd=ROOT, capture_output=True)
rows = {}
for label, raw in [('stdout', result.stdout), ('stderr', result.stderr)]:
    path = destination / (label + '.txt')
    path.write_bytes(raw)
    rows[label] = {'path': path.relative_to(HERE).as_posix(), 'bytes': len(raw), 'sha256': hashlib.sha256(raw).hexdigest()}
record = {'argv': command, 'cwd': str(ROOT), 'startedAtUtc': started, 'finishedAtUtc': datetime.now(timezone.utc).isoformat(),
          'exitCode': result.returncode, **rows}
(destination / 'COMMAND.json').write_text(json.dumps(record, ensure_ascii=False, indent=2) + '\n', encoding='utf-8')
print(json.dumps(record))
print(result.stdout.decode('utf-8', errors='replace'))
print(result.stderr.decode('utf-8', errors='replace'), file=sys.stderr)
raise SystemExit(result.returncode)
