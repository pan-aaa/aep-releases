from pathlib import Path
import hashlib,json
root=Path(__file__).resolve().parents[2]
author=root/'patches/strict-app-owner-followup-r3-20261112'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
pins={'MANIFEST.json':'6276e42f2d39b614a083f17dc284101e2a25c87a21f4654ca6f624f8d5ac1f46',
 'RESULT.json':'63fc7b472345aba29ca273d7ea60aae4b9c362dd5581a6538ec8e8eea64daa52',
 'REPORT.md':'f7dafb7fefb405a2d647acdc2606f7f7dbbe26d15a1bac81ffc11999f33738dd'}
for name,value in pins.items():assert sha(author/name)==value,name
seal=json.loads((author/'SEAL.json').read_bytes())
assert seal['manifestSha256']==pins['MANIFEST.json'] and seal['resultSha256']==pins['RESULT.json']
rows=json.loads((author/'MANIFEST.json').read_bytes())['files']
total=0
for r in rows:
 p=(author/r['path']).resolve();assert author.resolve() in p.parents
 assert p.stat().st_size==r['bytes'] and sha(p)==r['sha256'],r['path']
 total+=r['bytes']
assert len(rows)==1102 and total==12926409
result=json.loads((author/'RESULT.json').read_bytes())
assert result['sourceDeltaLines']==1 and result['authorityAndRetirementBehaviorUnchanged']
assert result['authorVerificationPassed'] and not result['currentV222MayChange'] and not result['providerMayRegister']
report={'status':'passed-author-integrity-reception-awaiting-independent-review','files':len(rows),'bytes':total,
 'pins':pins,'sealSha256':sha(author/'SEAL.json'),'sourceDeltaLines':1,
 'mainlineIntegrationAuthorized':False,'currentV222MayChange':False,'completeStrictLyrics':False}
with (Path(__file__).parent/'R3-RECEPTION.json').open('x',encoding='utf-8') as f:json.dump(report,f,ensure_ascii=False,indent=2)
print(json.dumps(report,ensure_ascii=False))
