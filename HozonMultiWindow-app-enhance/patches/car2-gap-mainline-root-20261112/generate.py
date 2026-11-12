"""Run the sole feature generator after accepted ten-source serial integration."""
from pathlib import Path
import hashlib,json,subprocess,sys
P=Path(__file__).resolve().parent;R=P.parents[1]
sha=lambda p:hashlib.sha256(p.read_bytes()).hexdigest()
applied=json.loads((P/'APPLICATION.json').read_bytes())
assert applied['productionWritten'] and not applied['releaseApproved']
assert not (P/'GENERATION.json').exists()
for row in applied['files']:assert sha(R/row['path'])==row['afterSha256'],row['path']
argv=[sys.executable,'-X','utf8','-B',str(R/'scripts/regenerate_features.py'),'--install']
result=subprocess.run(argv,cwd=R,capture_output=True,timeout=600,creationflags=subprocess.CREATE_NO_WINDOW)
(P/'generation.stdout.txt').write_bytes(result.stdout);(P/'generation.stderr.txt').write_bytes(result.stderr)
assert result.returncode==0,result.stderr.decode('utf-8',errors='replace')[-2000:]
row=json.loads(result.stdout.decode('utf-8').strip().splitlines()[-1])
report=json.loads((R/row['report']).read_bytes())
assert report['installed'] and report['inputsUnchanged'] and not report['stubInDex']
assert row['status']==report['status']=='passed' and sha(R/row['report'])==row['sha256']
assert len(report['sources'])==45 and len(report['generated'])==197
receipt=dict(status='passed',argv=argv,exitCode=result.returncode,report=row['report'],sha256=row['sha256'],
             sources=len(report['sources']),generatedClasses=len(report['generated']),releaseApproved=False)
(P/'GENERATION.json').write_text(json.dumps(receipt,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
print(json.dumps(receipt),flush=True)
