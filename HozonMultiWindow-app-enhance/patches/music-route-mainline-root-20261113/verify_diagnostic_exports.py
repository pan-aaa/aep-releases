"""Compare both installed numeric exporters with reviewed existing-log outputs."""
from pathlib import Path
import hashlib, json, subprocess, sys
P=Path(__file__).resolve().parent;R=P.parents[1]
sha=lambda p:hashlib.sha256(p.read_bytes()).hexdigest()
read=lambda p:json.loads(p.read_bytes())
assert sha(R/'scripts/f10_contract.py')=='dcc642bc2f4d40a4ba76040fa13573b6cd7da3bbb377f2a3bc286e0c93c0745b'
reports=[]
for tag,folder,command_key in [
    ('identity','car1-package-update-exporter-r2-20261113','exitCode'),
    ('route','cross-app-oem-follow-diagnostics-r2-20261113','realExportExitCode')]:
    author=R/'patches'/folder
    result=read(author/'validation/RESULT.json');assert result[command_key]==0
    for row in result['inputReferences']:
        p=Path(row['path']);assert sha(p)==row['sha256'] and p.stat().st_size==row['bytes']
    argv=[sys.executable,'-X','utf8','-B',str(R/('scripts/export_music_'+tag+'.py')),
          *[row['path'] for row in result['inputReferences']]]
    run=subprocess.run(argv,cwd=R,capture_output=True,timeout=120,creationflags=subprocess.CREATE_NO_WINDOW)
    stdout=P/(tag+'-offline.stdout.json');stdout.write_bytes(run.stdout)
    (P/(tag+'-offline.stderr.txt')).write_bytes(run.stderr)
    assert run.returncode==0 and run.stdout==(author/'validation/real-export.stdout.json').read_bytes(),tag
    exported=json.loads(run.stdout)
    assert not exported['rows'] and not exported['rejected'] and not exported['input_partial']
    reports.append(dict(tag=tag,argv=argv,exitCode=run.returncode,inputReferences=result['inputReferences'],
                        outputBytes=len(run.stdout),outputSha256=sha(stdout),reviewedOutputByteEqual=True,positiveRows=0))
report=dict(status='passed',exports=reports,unitTestsRun=False,syntheticRows=0,
            applicationExecuted=False,runtimeVerified=False)
(P/'DIAGNOSTIC-EXPORTS.json').write_text(json.dumps(report,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
print(json.dumps(dict(status='passed',exporters=2,reviewedOutputByteEqual=True)),flush=True)
