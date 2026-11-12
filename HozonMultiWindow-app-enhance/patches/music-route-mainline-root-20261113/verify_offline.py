"""Export only retained real logs and compare every sealed candidate output."""
from pathlib import Path
import hashlib,json,os,subprocess,sys
P=Path(__file__).resolve().parent;R=P.parents[1]
A=R/'patches/car2-lyric-gap-implementation-20261112-r2'
W=P/'offline-production';W.mkdir()
sha=lambda p:hashlib.sha256(p.read_bytes()).hexdigest()
inputs=json.loads((A/'evidence-final/REAL-LOG-INPUTS.json').read_bytes())
commands=[];summaries=[]
for label in ['owner-historical','car2-natural']:
    rows=[row for row in inputs if row['dataset']==label]
    for row in rows:assert sha(Path(row['path']))==row['sha256']
    logs=[row['path'] for row in rows]
    for kind,script in [('candidate','offline_music_export.py'),('health','export_lyric_health.py')]:
        out=W/(label+'-'+kind)
        argv=[sys.executable,'-X','utf8','-B',str(R/'scripts'/script),*logs,'--out',str(out)]
        result=subprocess.run(argv,cwd=R,capture_output=True,timeout=120,creationflags=subprocess.CREATE_NO_WINDOW)
        (W/(label+'-'+kind+'.stdout.txt')).write_bytes(result.stdout)
        (W/(label+'-'+kind+'.stderr.txt')).write_bytes(result.stderr)
        commands.append(dict(argv=argv,exitCode=result.returncode));assert result.returncode==0
        compared={}
        for old in sorted((A/'evidence-final'/(label+'-'+kind)).iterdir()):
            if old.is_file():
                assert old.read_bytes()==(out/old.name).read_bytes(),(label,kind,old.name)
                compared[old.name]=sha(old)
        summaries.append(dict(dataset=label,kind=kind,byteIdenticalOutputs=compared))
for row in inputs:assert sha(Path(row['path']))==row['sha256']
report=dict(status='passed',commands=commands,realInputs=inputs,comparisons=summaries,
            syntheticRows=0,unitTestsRun=False,applicationExecuted=False,runtimeVerified=False)
(P/'OFFLINE-REPORT.json').write_text(json.dumps(report,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
print(json.dumps({'status':'passed','datasets':2,'comparisons':len(summaries)}),flush=True)
