"""Capture one supplemental read-only signed APK comparison invocation."""
from pathlib import Path
from datetime import datetime, timezone
import hashlib
import json
import subprocess
import sys

ROOT = Path('E:/muwindown/HozonMultiWindow-app-enhance')
HERE = Path(__file__).resolve().parent
assert Path.cwd().resolve() == ROOT.resolve() and not sys.flags.optimize
assert not (HERE / 'COMPARISON-RUN.json').exists()
argv = ['E:/WorkBuddy/resources/vendor/python/python.exe', '-X', 'utf8', '-B', str(HERE / 'compare_v217.py')]
started = datetime.now(timezone.utc).isoformat()
with (HERE / 'comparison.stdout.log').open('xb') as stdout, (HERE / 'comparison.stderr.log').open('xb') as stderr:
    result = subprocess.run(argv, cwd=ROOT, stdout=stdout, stderr=stderr)
record = dict(argv=argv, cwd=str(ROOT), startedAtUtc=started,
              endedAtUtc=datetime.now(timezone.utc).isoformat(), exitCode=result.returncode)
for stream in ['stdout', 'stderr']:
    record[stream + 'Sha256'] = hashlib.sha256((HERE / ('comparison.' + stream + '.log')).read_bytes()).hexdigest()
with (HERE / 'COMPARISON-RUN.json').open('x', encoding='utf-8') as output:
    json.dump(record, output, ensure_ascii=False, indent=2)
    output.write('\n')
print(json.dumps(record, ensure_ascii=False))
raise SystemExit(result.returncode)
