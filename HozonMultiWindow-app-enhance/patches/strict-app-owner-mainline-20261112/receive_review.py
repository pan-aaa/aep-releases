"""Root acceptance of sealed Owner production review; does not approve a whole release."""
from pathlib import Path
import hashlib,json
P=Path(__file__).resolve().parent;R=P.parents[1]
V=R/'patches/strict-app-owner-production-review-20261112'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def read(p):return json.loads(p.read_bytes())
pins={'RESULT.json':'b4a066668a083ea5b83d98742ba2667da03f6df7f4156c959dfe3a3cd972a877',
      'REVIEW.md':'94f38be6bbaf18b314cc245a1afe86719e67c83fbcbcc09e720197dde9183a9c',
      'MANIFEST.json':'8d5c8c085629242f38f2a46768c68b4ecbeee381013945dc109c03fb9735ac25',
      'SEAL.json':'1bf931fc4ee17fc783becff51f4cfc469f10ac2cb9256e152ade58e479656664'}
for rel,pin in pins.items():assert sha(V/rel)==pin,rel
files=read(V/'MANIFEST.json')['files']
for row in files:
    p=V/row['path'];assert p.stat().st_size==row['bytes'] and sha(p)==row['sha256'],row['path']
for rel,pin in read(V/'PINS.json').items():assert sha(R/rel)==pin,rel
snapshot=read(V/'PRODUCTION-SNAPSHOT.json')['inputs']
for i,(rel,pin) in enumerate(snapshot.items(),1):
    assert sha(R/rel)==pin,rel
    if i%4000==0:print(json.dumps(dict(productionInputsVerified=i)),flush=True)
result=read(V/'RESULT.json');assert result['mainMayProceedToFinalFusion'] and result['findings']==[]
assert not result['releaseApproved'] and not result['providerMayRegister']
receipt=dict(status='accepted-owner-production-integration',reviewPins=pins,
    payloadFilesVerified=len(files),productionInputsVerified=len(snapshot),
    mainMayProceedToFinalFusion=True,releaseApproved=False,runtimeVerified=False,
    car2GapAnimationAccepted=False,searchAmbiguityFixed=False)
(P/'PRODUCTION-REVIEW-RECEPTION.json').write_text(json.dumps(receipt,indent=2)+'\n',encoding='utf-8')
print(json.dumps(receipt),flush=True)
