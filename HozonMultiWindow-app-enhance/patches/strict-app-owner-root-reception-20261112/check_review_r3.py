from pathlib import Path
import hashlib,json
root=Path(__file__).resolve().parents[2]
review=root/'patches/strict-app-owner-independent-review-r3-20261112'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
pins={'REVIEW.md':'5cf20f5c875d8043d8c2e7cacaf81130e06921e9596d859fa9f10d4900fef08b',
 'RESULT.json':'57c820946e64e448140fa0a98f41a6fbbad9686ae3b73f382da2662faebe5f4c',
 'MANIFEST.json':'d70dddc3453e070a4e21835c2ea53fb208fd3aea5f19c0e50b6189176d1ae9ee',
 'SEAL.json':'46254503e824148c7cfba243ff2d25c95d64d3df97328e958b475d3e8cf6d2c7'}
for name,h in pins.items():assert sha(review/name)==h,name
rows=json.loads((review/'MANIFEST.json').read_bytes())['files']
total=0
for r in rows:
 p=(review/r['path']).resolve();assert review.resolve() in p.parents
 assert p.stat().st_size==r['bytes'] and sha(p)==r['sha256'],r['path']
 total+=r['bytes']
assert len(rows)==9 and total==30332
seal=json.loads((review/'SEAL.json').read_bytes())
assert seal['mainMayIntegrate'] and not seal['currentV222MayChange'] and not seal['providerMayRegister'] and not seal['completeStrictLyrics']
report={'status':'passed-root-independent-review-reception','files':len(rows),'bytes':total,'pins':pins,
 'N1Closed':True,'mayIntegrateInSubsequentVersion':True,'currentV222MayChange':False,
 'providerMayRegister':False,'completeStrictLyrics':False}
with (Path(__file__).parent/'R3-REVIEW-RECEPTION.json').open('x',encoding='utf-8') as f:json.dump(report,f,ensure_ascii=False,indent=2)
print(json.dumps(report,ensure_ascii=False))
