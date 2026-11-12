"""Replay retained real logs using installed exporters and compare all V222 outputs."""
from pathlib import Path
import hashlib,json,os,subprocess,sys
P=Path(__file__).resolve().parent;R=P.parents[1]
A=R/'patches/strict-app-owner-followup-r2-20261112'
W=P/'offline-production';W.mkdir()
logs=sorted((A/'inputs/real-logs').glob('*.log'));assert logs
env=os.environ.copy();env.update(PYTHONUTF8='1',PYTHONDONTWRITEBYTECODE='1',PYTHONPATH=str(R/'scripts'))
commands=[]
for label,script,out in [('events','offline_music_export.py','events'),('health','export_lyric_health.py','health')]:
    argv=[sys.executable,'-X','utf8','-B',str(R/'scripts'/script),*map(str,logs),'--out',str(W/out)]
    result=subprocess.run(argv,cwd=R,env=env,capture_output=True,timeout=120,creationflags=subprocess.CREATE_NO_WINDOW)
    (W/(label+'.stdout.txt')).write_bytes(result.stdout);(W/(label+'.stderr.txt')).write_bytes(result.stderr)
    commands.append(dict(argv=argv,exitCode=result.returncode));assert result.returncode==0,label
sha=lambda p:hashlib.sha256(p.read_bytes()).hexdigest()
equal={}
baseline=A/'verification-final/baseline-real-export'
for old in sorted(baseline.iterdir()):
    if old.is_file():
        assert old.read_bytes()==(W/'events'/old.name).read_bytes(),old.name
        equal[old.name]=sha(old)
for old in (A/'verification-final/real-health-export').iterdir():
    if old.is_file():assert old.read_bytes()==(W/'health'/old.name).read_bytes(),old.name
summary=json.loads((W/'events/strict_owner_summary.json').read_bytes())
assert summary['records']==summary['invalid']==summary['truncated']==0 and not summary['input_errors']
report=dict(status='passed',commands=commands,inputs={p.relative_to(R).as_posix():sha(p) for p in logs},
    previousReleaseOutputsByteEqual=equal,healthOutputsByteEqual=True,newV7RealRows=0,
    runtimeVerified=False,syntheticRows=0,applicationExecuted=False,unitTestsRun=False)
(P/'OFFLINE-REPORT.json').write_text(json.dumps(report,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
print(json.dumps(dict(status='passed',legacyOutputs=len(equal),newV7RealRows=0)))
