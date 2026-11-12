"""Replay retained real device logs through installed production exporter."""
from pathlib import Path
import hashlib
import json
import os
import subprocess
import sys

P = Path(__file__).resolve().parent
R = P.parents[1]
W = P / 'offline-production'
assert not W.exists()
inputs = [R/'.work/car2-search-ambiguity-root-20261112'/name
          for name in ('lyric-events-0.log','lyric-health-0.log')]
sha = lambda p: hashlib.sha256(p.read_bytes()).hexdigest()
baseline = R/'patches/search-candidate-diagnostics-r2-20261112/offline-validation-after-f2'
retained = json.loads((baseline/'REPORT.json').read_bytes())
assert {p.relative_to(R).as_posix():sha(p) for p in inputs} == retained['inputs']
env = os.environ.copy()
env.update(PYTHONPATH=str(R/'scripts'), PYTHONDONTWRITEBYTECODE='1', PYTHONUTF8='1')
args = [sys.executable,'-X','utf8','-B',str(R/'scripts/offline_music_export.py'),
        *map(str, inputs),'--out',str(W)]
result = subprocess.run(args, cwd=R, env=env, capture_output=True, timeout=120,
    creationflags=subprocess.CREATE_NO_WINDOW)
(P/'offline.stdout.txt').write_bytes(result.stdout)
(P/'offline.stderr.txt').write_bytes(result.stderr)
assert result.returncode == 0
legacy = retained['legacyOutputsByteEqual']
assert len(legacy) == 12
for name, digest in legacy.items():
    assert sha(W/name) == digest == sha(baseline/'baseline'/name), name
new = json.loads((W/'search_candidates_summary.json').read_bytes())
assert new['records'] == new['invalid'] == new['truncated'] == 0
report = dict(status='passed', command=args, exitCode=result.returncode,
    inputs=retained['inputs'], legacyOutputCount=len(legacy),
    legacyOutputsByteEqual=legacy, newV6RealRows=new['records'],
    unitTestsRun=False, syntheticEvents=0, runtimeVerified=False)
(P/'OFFLINE-REPORT.json').write_text(json.dumps(report, ensure_ascii=False, indent=2)+'\n', encoding='utf-8')
print(json.dumps(dict(status='passed', legacyOutputs=12, newV6RealRows=0)))
