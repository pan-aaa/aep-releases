"""Read-only supplement integrity and exact-recovery checks."""
from pathlib import Path
import sys,json,hashlib
sys.dont_write_bytecode=True
B=Path(__file__).resolve().parent;S=B.parent/'sr-routing-observation-next-20261110'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def load(p):return json.loads(p.read_text('utf-8'))
assert len(sys.argv)==3 and sys.argv[1]=='--manifest-sha256'
fixed=sys.argv[2];assert sha(B/'SHA256.json')==fixed
m=load(B/'SHA256.json');assert load(B/'SEAL.json')['manifestSha256']==fixed
actual={p.relative_to(B).as_posix() for p in B.rglob('*') if p.is_file() and p.relative_to(B).as_posix() not in ('SHA256.json','SEAL.json')}
assert actual==set(m['files'])
for name,row in m['files'].items():assert (B/name).stat().st_size==row['bytes'] and sha(B/name)==row['sha256'],name
old=B/'recovered-r1';om=load(old/'SHA256.json')
assert sha(old/'SHA256.json')=='e3a29a3b1e6ac680ea438fee0568ad0c0bdb950f16963fdc7719d009595a067b'
for name in ['verify_delivery.py','seal_delivery.py']:assert sha(old/name)==om['files'][name]['sha256'] and (old/name).stat().st_size==om['files'][name]['bytes']
assert not (old/'SEAL.json').exists() and load(B/'ORIGINAL-SEAL-DISPLAY.json')['originalBytesUnavailable']
assert load(B/'mainline-first-verification-tool-output.json')['exitCode']==1
assert load(B/'author-first-verification-tool-output.json')['exitCode']==1
assert load(B/'current-accepted-r2-verification-command.json')['exitCode']==0
assert sha(S/'SHA256.json')=='3fa96c5be0fa45423bdff7493536f9fd97003a9f173e25cad676eeaed5730849'
for name in ['SHA256.json','SEAL.json','verify_delivery.py','seal_delivery.py','SEAL-CORRECTION.md']:assert (B/'current-accepted-r2'/name).read_bytes()==(S/name).read_bytes()
print(json.dumps(dict(status='PASS-history-integrity',manifestSha256=fixed,files=len(actual),bytes=sum(x['bytes'] for x in m['files'].values()),
 recoveredR1ManifestExact=True,originalBadVerifierRecovered=True,originalR1SealBytesUnavailable=True,
 oldFailureExit1Preserved=True,currentAcceptedManifestUnchanged=True,candidateModified=False)))
