"""Seal only this independent review; no mutable production scan or write."""
from pathlib import Path
from datetime import datetime
import hashlib
import json
OUT=Path(__file__).resolve().parent
ROOT=OUT.parent.parent
ORIGINAL=ROOT/'patches/cross-app-oem-follow-diagnostics-20261113'
R2=ROOT/'patches/cross-app-oem-follow-diagnostics-r2-20261113'
def sha(path):return hashlib.sha256(path.read_bytes()).hexdigest()
def load(path):return json.loads(path.read_text(encoding='utf-8-sig'))
def write(name,data):(OUT/name).write_text(json.dumps(data,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
def main():
    assert not (OUT/'SEAL.json').exists()
    result=load(OUT/'RESULT.json');audit=load(OUT/'AUDIT.json')
    assert audit['status']=='passed-original-plus-fixed-r2'
    assert sha(ORIGINAL/'SEAL.json')==result['originalSealSha256']
    assert sha(R2/'SEAL.json')==result['r2SealSha256']
    assert sha(ROOT/'patches/car1-package-update-independent-review-20261113/SEAL.json')==result['coreAcceptedReviewSealSha256']
    recipe=load(OUT/'R2-EVIDENCE.json')['combinedJavaChanges']
    for r in recipe:assert sha(Path(r['source']))==r['afterSha256']
    write('PRE-SEAL-CHECK.json',{'status':'passed','checkedAt':datetime.now().astimezone().isoformat(),
         'originalSealSha256':sha(ORIGINAL/'SEAL.json'),'r2SealSha256':sha(R2/'SEAL.json'),
         'combinedJavaAfterimagesVerified':recipe,'mutableProductionNotScanned':True})
    exclusions={'MANIFEST.json','SEAL.json','POST-SEAL-VERIFICATION.json'}
    rows=[{'path':p.relative_to(OUT).as_posix(),'bytes':p.stat().st_size,'sha256':sha(p)}
          for p in sorted(OUT.rglob('*')) if p.is_file() and p.name not in exclusions]
    write('MANIFEST.json',rows)
    write('SEAL.json',{'schemaVersion':1,'sealedAt':datetime.now().astimezone().isoformat(),
          'scope':result['scope'],'status':result['status'],'files':len(rows),'bytes':sum(r['bytes'] for r in rows),
          'manifestSha256':sha(OUT/'MANIFEST.json'),'resultSha256':sha(OUT/'RESULT.json'),'reviewSha256':sha(OUT/'REVIEW.md'),
          'originalSealSha256':result['originalSealSha256'],'r2SealSha256':result['r2SealSha256'],
          'mainMayIntegrate':True,'standardsOpenFindings':0,'specOpenFindings':0,'R1':'closed','R2':'closed',
          'productionIntegrationAccepted':False,'releaseApproved':False,'runtimeValidated':False,'crossAppOemFixed':False})
    for r in rows:assert sha(OUT/r['path'])==r['sha256'] and (OUT/r['path']).stat().st_size==r['bytes']
    assert {p.relative_to(OUT).as_posix() for p in OUT.rglob('*') if p.is_file()}=={r['path'] for r in rows}|{'MANIFEST.json','SEAL.json'}
    pins={name:sha(OUT/name) for name in ['RESULT.json','REVIEW.md','MANIFEST.json','SEAL.json']}
    write('POST-SEAL-VERIFICATION.json',{'status':'passed','payloads':len(rows),'bytes':sum(r['bytes'] for r in rows),'pins':pins})
    print(json.dumps(load(OUT/'POST-SEAL-VERIFICATION.json'),ensure_ascii=False))
if __name__=='__main__':main()
