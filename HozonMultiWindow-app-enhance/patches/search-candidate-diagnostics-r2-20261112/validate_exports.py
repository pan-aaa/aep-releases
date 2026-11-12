"""Replay retained real logs, compare every existing output, without synthetic rows."""
from pathlib import Path
import hashlib
import json
import os
import subprocess
import sys

P=Path(__file__).resolve().parent
R=P.parent.parent
assert Path(sys.executable).resolve()==Path('E:/WorkBuddy/resources/vendor/python/python.exe').resolve()
W=P/'offline-validation-after-f2'
W.mkdir(exist_ok=False)
inputs=[R/'.work/car2-search-ambiguity-root-20261112/lyric-events-0.log',R/'.work/car2-search-ambiguity-root-20261112/lyric-health-0.log']
sha=lambda path:hashlib.sha256(path.read_bytes()).hexdigest()
report=dict(status='running',unitTestsRun=False,applicationSimulated=False,productionWrites=False,runtimeVerified=False,
    inputs={p.relative_to(R).as_posix():sha(p) for p in inputs},commands=[])
env=os.environ.copy()
env.update(PYTHONPATH=str(R/'scripts'),PYTHONDONTWRITEBYTECODE='1',PYTHONUTF8='1')
for label,script in [('baseline',R/'scripts/offline_music_export.py'),('candidate',P/'candidate/scripts/offline_music_export.py')]:
    args=[sys.executable,'-X','utf8','-B',str(script),*map(str,inputs),'--out',str(W/label)]
    result=subprocess.run(args,cwd=R,env=env,capture_output=True,timeout=120)
    (W/(label+'.stdout.txt')).write_bytes(result.stdout)
    (W/(label+'.stderr.txt')).write_bytes(result.stderr)
    report['commands'].append(dict(argv=args,exitCode=result.returncode))
    assert result.returncode==0,label
old={p.name:sha(p) for p in (W/'baseline').iterdir() if p.is_file()}
assert all(sha(W/'candidate'/name)==digest for name,digest in old.items())
new=json.loads((W/'candidate/search_candidates_summary.json').read_bytes())
assert new['records']==0 and new['invalid']==0 and new['truncated']==0
for path in [P/'candidate/scripts/offline_music_export.py',P/'candidate/scripts/search_candidate_export.py']:
    compile(path.read_bytes(),str(path),'exec')
report.update(status='passed',legacyOutputCount=len(old),legacyOutputsByteEqual=old,newV6RealRows=new['records'],
    boundary='Real retained event and health inputs only. No v6 runtime sample exists; parsers validated by source review and compilation, not generated fixtures. No recovery of request72 is claimed.')
with (W/'REPORT.json').open('x',encoding='utf-8',newline='\n') as stream:json.dump(report,stream,indent=2);stream.write('\n')
print(json.dumps({key:report[key] for key in ['status','legacyOutputCount','newV6RealRows']}))
