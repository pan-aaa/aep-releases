"""Seal only this independent review after the real audit and manual review complete."""
from pathlib import Path
import hashlib,json

P=Path(__file__).resolve().parent
def sha(path):return hashlib.sha256(path.read_bytes()).hexdigest()
def load(name):return json.loads((P/name).read_bytes())
def save(name,value):(P/name).write_text(json.dumps(value,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')

assert not (P/'SEAL.json').exists(),'Do not replace a sealed review'
audit=load('AUDIT.json');result=load('RESULT.json')
assert audit['status']=='passed' and audit['productionUnchangedDuringAudit']
assert result['standards']['openFindings']==result['spec']['openFindings']==0
assert result['independentAuditExitCode']==0 and result['manualReviewComplete'] is True
assert result['runtimeVerified'] is False and result['crossAppOemFixed'] is False
assert result['fullReflectionAbiVerified'] is False and result['newApkBuiltByReviewer'] is False
assert result['releaseApprovedByReviewer'] is False
assert (P/'REVIEW.md').stat().st_size>0
excluded={'MANIFEST.json','SEAL.json','POST-SEAL.json'}
rows=[{'path':p.relative_to(P).as_posix(),'bytes':p.stat().st_size,'sha256':sha(p)}
      for p in sorted(P.rglob('*')) if p.is_file() and p.name not in excluded]
save('MANIFEST.json',rows)
seal={'scope':'final-media-fusion-production-and-v223-metadata-independent-review',
      'manifestSha256':sha(P/'MANIFEST.json'),'resultSha256':sha(P/'RESULT.json'),
      'reviewSha256':sha(P/'REVIEW.md'),'files':len(rows),'bytes':sum(r['bytes'] for r in rows),
      'productionSnapshotSha256':sha(P/'PRODUCTION-SNAPSHOT.json'),
      'rootPinsSha256':sha(P/'ROOT-PINS.json'),'productionWritten':False,'metadataWritten':False,
      'runtimeVerified':False,'fullReflectionAbiVerified':False,'crossAppOemFixed':False,
      'newApkBuiltByReviewer':False}
save('SEAL.json',seal)
for r in load('MANIFEST.json'):
    p=P/r['path'];assert p.stat().st_size==r['bytes'] and sha(p)==r['sha256'],r['path']
for name,key in [('MANIFEST.json','manifestSha256'),('RESULT.json','resultSha256'),('REVIEW.md','reviewSha256')]:
    assert sha(P/name)==seal[key]
post={'status':'passed','payloadsVerified':len(rows),'payloadBytes':sum(r['bytes'] for r in rows),
      'sealSha256':sha(P/'SEAL.json'),'files':{name:sha(P/name) for name in ('RESULT.json','REVIEW.md','MANIFEST.json','SEAL.json')}}
save('POST-SEAL.json',post)
print(json.dumps(post,ensure_ascii=False),flush=True)
