from pathlib import Path
import hashlib,json
root=Path(__file__).resolve().parents[2]
review=root/'patches/strict-app-owner-independent-review-r2-20261112'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
pins={'REVIEW.md':'32e5fdc81f7f0469c5b36d59124b1174ec29bbe10cb0c61f6867fe300b0ece8e',
 'RESULT.json':'a633506cfc8d7bff5aef0399ca0f898256e203beef1413a13eb9dd2fbbf5402b',
 'MANIFEST.json':'ff8b6d33add845d1bf429aeddc0fd4fa6b9c0c2b6e454ad627979914ac691570',
 'SEAL.json':'d8537e5c6aadc5d2e2f7505d00390156dbbd8869a8ce5f20b59364403e58c616'}
for name,expected in pins.items():assert sha(review/name)==expected,name
rows=json.loads((review/'MANIFEST.json').read_bytes())['files']
total=0
for row in rows:
 p=(review/row['path']).resolve();assert review.resolve() in p.parents
 assert p.stat().st_size==row['bytes'] and sha(p)==row['sha256'],row['path']
 total+=row['bytes']
assert len(rows)==53 and total==442455
seal=json.loads((review/'SEAL.json').read_bytes())
assert seal['mainMayIntegrate'] and not seal['currentV222MayChange'] and not seal['providerMayRegister'] and not seal['completeStrictLyrics']
report={'status':'passed-root-reception-only','files':len(rows),'bytes':total,'pins':pins,
 'mainMayIntegrateInLaterVersion':True,'currentV222MayChange':False,'providerMayRegister':False,
 'nonblockingNote':'N1: empty selection diagnostic route misclassified; preserve for follow-up',
 'boundary':'Does not establish real Owner issuance, v7 runtime logs or strict lyrics completion.'}
with (Path(__file__).parent/'R2-REVIEW-RECEPTION.json').open('x',encoding='utf-8') as f:json.dump(report,f,ensure_ascii=False,indent=2)
print(json.dumps(report,ensure_ascii=False))
