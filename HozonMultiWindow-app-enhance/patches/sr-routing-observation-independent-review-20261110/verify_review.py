"""Read-only sealed review integrity audit, not an SR acceptance or runtime test."""
from pathlib import Path
import hashlib
import json
import sys

HERE=Path(__file__).resolve().parent
def sha(raw):return hashlib.sha256(raw).hexdigest()
def load(p):return json.loads(p.read_text('utf-8'))
args=sys.argv[1:]
assert len(args)==2 and args[0]=='--manifest-sha256'
expected=args[1]
raw=(HERE/'SHA256.json').read_bytes()
assert sha(raw)==expected,'external review manifest pin mismatch'
manifest=json.loads(raw)
assert manifest['algorithm']=='SHA-256' and manifest['exclusions']==['SHA256.json','SEAL.json']
paths={p.relative_to(HERE).as_posix():p for p in HERE.rglob('*') if p.is_file()
       and p.relative_to(HERE).as_posix() not in {'SHA256.json','SEAL.json'}}
assert set(paths)==set(manifest['files']),'review payload set mismatch'
for rel,p in paths.items():
    data=p.read_bytes();row=manifest['files'][rel]
    assert len(data)==row['bytes'] and sha(data)==row['sha256'],rel
seal=load(HERE/'SEAL.json')
assert seal['manifestSha256']==expected and seal['payloadFiles']==len(paths)
for row in load(HERE/'SOURCE-PINS.json'):
    data=(HERE/row['snapshot']).read_bytes()
    assert len(data)==row['bytes'] and sha(data)==row['sha256'],row['snapshot']
candidate=(HERE/'inputs/candidate/SHA256.json').read_bytes()
assert sha(candidate)=='3fa96c5be0fa45423bdff7493536f9fd97003a9f173e25cad676eeaed5730849'
review=load(HERE/'REVIEW.json')
assert review['status']=='changes_required' and review['axes']['Spec']['findingCount']==1
assert review['findings'][0]['id']=='SR-OBS-001'
assert not any(review[k] for k in ['runtimeVerified','srRootCauseProven','srRecoveryVerified','releaseAccepted'])
assert review['realPositiveSamples']==0
assert load(HERE/'PRODUCER-CONSUMER-CONTRACT.json')['unacceptedProducedPoints'][0]['stage']==24
for label in ['author-fixed-integrity','independent-evidence-r1','independent-contract-r2']:
    assert load(HERE/'commands'/label/'COMMAND.json')['exitCode']==0,label
assert load(HERE/'commands/independent-contract-r1/COMMAND.json')['exitCode']==1
print(json.dumps(dict(status='PASS-review-integrity',payloadFiles=len(paths),payloadBytes=sum(r['bytes'] for r in manifest['files'].values()),reviewStatus=review['status'],findings=1,standards='pass',spec='fail',tools='pass-isolated-only',runtimeVerified=False,srRecoveryVerified=False,realPositiveSamples=0)))
