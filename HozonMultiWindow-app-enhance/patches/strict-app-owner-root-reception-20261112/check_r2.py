"""Verify r2 author bundle only; leave frozen production and author evidence untouched."""
from pathlib import Path
import hashlib
import json

P=Path(__file__).resolve().parent
B=P.parent/'strict-app-owner-followup-r2-20261112'
sha=lambda p:hashlib.sha256(p.read_bytes()).hexdigest()
assert sha(B/'SEAL.json')=='fa73268dc3db90a1c9f020369199d5a9488782f7647b9a35879cdaf63bf0998d'
seal=json.loads((B/'SEAL.json').read_bytes())
assert sha(B/'MANIFEST.json')==seal['manifestSha256']=='ae0ac624172b82f69fbed8edfbf3a571f119b71359f31189f979fc4303599715'
rows=json.loads((B/'MANIFEST.json').read_bytes())['files']
assert len(rows)==seal['files']==877
for row in rows:
    path=B/row['path']
    assert path.resolve().is_relative_to(B.resolve())
    assert path.stat().st_size==row['bytes'] and sha(path)==row['sha256'],row['path']
assert sum(row['bytes'] for row in rows)==seal['bytes']
for filename,key in [('REPORT.md','reportSha256'),('CONTRACT.md','contractSha256'),
                     ('verification-final/REPORT.json','finalVerificationSha256')]:
    assert sha(B/filename)==seal[key]
result=json.loads((B/'RESULT.json').read_bytes())
assert result['dexClasses']==164 and result['providerMayRegister'] is False
report=dict(status='author-r2-integrity-verified',files=len(rows),bytes=seal['bytes'],
    sealSha256=sha(B/'SEAL.json'),manifestSha256=sha(B/'MANIFEST.json'),
    sourceResultSha256=sha(B/'RESULT.json'),independentReviewPending=True,
    productionWritten=False,providerRegistered=False,runtimeAuthorityVerified=False)
(P/'R2-RECEPTION.json').write_text(json.dumps(report,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
print(json.dumps(report))
