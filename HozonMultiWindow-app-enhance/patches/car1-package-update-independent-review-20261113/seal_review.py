"""Seal only this review after final read-only boundary checks."""
from pathlib import Path
from datetime import datetime
import hashlib
import json

OUT=Path(__file__).resolve().parent
ROOT=OUT.parent.parent
CORE=ROOT/'patches/car1-neta-update-coldstart-followup-20261112'
INC=ROOT/'patches/car1-package-update-exporter-r2-20261113'
def sha(path): return hashlib.sha256(path.read_bytes()).hexdigest()
def load(path): return json.loads(path.read_text(encoding='utf-8-sig'))
def write(name,data): (OUT/name).write_text(json.dumps(data,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
def main():
    assert not (OUT/'SEAL.json').exists()
    assert load(OUT/'AUDIT.json')['status']=='passed'
    result=load(OUT/'RESULT.json')
    assert sha(CORE/'SEAL.json')==result['coreSealSha256']
    assert sha(INC/'SEAL.json')==result['exporterIncrementSealSha256']
    current=[]
    for r in load(CORE/'CHANGES.json'):
        assert sha(ROOT/r['path'])==r['beforeSha256']
        assert sha(CORE/'candidate/project'/r['path'])==r['afterSha256']
        current.append(r)
    assert load(ROOT/'metadata/release-plan.json')['reviewed'] is False
    assert sha(ROOT/'patches/car2-gap-production-independent-review-20261113/SEAL.json')=='00672acb800052d967c19faaca29117a4f2d8a8d8556c9e0545bd4b95e4504e7'
    write('PRE-SEAL-CHECK.json',{'status':'passed','checkedAt':datetime.now().astimezone().isoformat(),
                              'coreSealSha256':sha(CORE/'SEAL.json'),'incrementSealSha256':sha(INC/'SEAL.json'),
                              'currentJavaPreimages':current,'metadataReviewed':False,
                              'car2FormalSealPreserved':True})
    exclusions={'MANIFEST.json','SEAL.json','POST-SEAL-VERIFICATION.json'}
    rows=[{'path':p.relative_to(OUT).as_posix(),'bytes':p.stat().st_size,'sha256':sha(p)}
          for p in sorted(OUT.rglob('*')) if p.is_file() and p.name not in exclusions]
    write('MANIFEST.json',rows)
    write('SEAL.json',{'schemaVersion':1,'sealedAt':datetime.now().astimezone().isoformat(),
                      'scope':result['scope'],'status':result['status'],'files':len(rows),'bytes':sum(r['bytes'] for r in rows),
                      'manifestSha256':sha(OUT/'MANIFEST.json'),'resultSha256':sha(OUT/'RESULT.json'),
                      'reviewSha256':sha(OUT/'REVIEW.md'),'coreSealSha256':result['coreSealSha256'],
                      'incrementSealSha256':result['exporterIncrementSealSha256'],
                      'mainMayIntegrate':True,'standardsOpenFindings':0,'specOpenFindings':0,
                      'productionIntegrationAccepted':False,'releaseApproved':False,'runtimeValidated':False})
    for r in rows:
        assert (OUT/r['path']).stat().st_size==r['bytes'] and sha(OUT/r['path'])==r['sha256']
    assert {p.relative_to(OUT).as_posix() for p in OUT.rglob('*') if p.is_file()}=={r['path'] for r in rows}|{'MANIFEST.json','SEAL.json'}
    pins={name:sha(OUT/name) for name in ['RESULT.json','REVIEW.md','MANIFEST.json','SEAL.json']}
    write('POST-SEAL-VERIFICATION.json',{'status':'passed','payloads':len(rows),'bytes':sum(r['bytes'] for r in rows),'pins':pins})
    print(json.dumps(load(OUT/'POST-SEAL-VERIFICATION.json'),ensure_ascii=False))
if __name__=='__main__': main()
