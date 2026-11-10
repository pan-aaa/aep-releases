"""Recover only exactly hash-verifiable r1 evidence; current delivery stays read-only."""
from pathlib import Path
import json,hashlib,sys,shutil
sys.dont_write_bytecode=True
B=Path(__file__).resolve().parent
S=B.parent/'sr-routing-observation-next-20261110'
R1='e3a29a3b1e6ac680ea438fee0568ad0c0bdb950f16963fdc7719d009595a067b'
R2='3fa96c5be0fa45423bdff7493536f9fd97003a9f173e25cad676eeaed5730849'
def sha(raw):return hashlib.sha256(raw).hexdigest()
def rawjson(v):return (json.dumps(v,ensure_ascii=False,indent=2)+'\n').encode('utf-8')
def dump(name,v):(B/name).write_bytes(rawjson(v))
assert sha((S/'SHA256.json').read_bytes())==R2
O=B/'recovered-r1';O.mkdir(exist_ok=True)
v=(S/'verify_delivery.py').read_bytes()
old=v.replace(b"p.relative_to(B).as_posix() not in ('SHA256.json','SEAL.json')",b"p.name not in ('SHA256.json','SEAL.json')")
assert old!=v and old.replace(b"p.name not in ('SHA256.json','SEAL.json')",b"p.relative_to(B).as_posix() not in ('SHA256.json','SEAL.json')")==v
(O/'verify_delivery.py').write_bytes(old)
s=(S/'seal_delivery.py').read_bytes()
oldseal=s.replace(b"assert (not (B/'SHA256.json').exists() and not (B/'SEAL.json').exists()) or sys.argv[1:]==['--replace-withdrawn-seal'],'already sealed'",b"assert not (B/'SHA256.json').exists() and not (B/'SEAL.json').exists(),'already sealed'")
oldseal=oldseal.replace(b"if p.is_file() and p.relative_to(B).as_posix() not in ('SHA256.json','SEAL.json'):",b"if p.is_file():")
assert oldseal!=s
(O/'seal_delivery.py').write_bytes(oldseal)
m=json.loads((S/'SHA256.json').read_bytes())
del m['files']['SEAL-CORRECTION.md']
for name,data in [('verify_delivery.py',old),('seal_delivery.py',oldseal)]:
 m['files'][name]=dict(bytes=len(data),sha256=sha(data))
restored=rawjson(m).replace(b'\n',b'\r\n') # Original Windows Path.write_text newline translation.
assert sha(restored)==R1,'Cannot claim byte-exact r1 manifest recovery'
assert len(m['files'])==786 and sum(v['bytes'] for v in m['files'].values())==13916628
(O/'SHA256.json').write_bytes(restored)
snapshot=B/'current-accepted-r2';snapshot.mkdir(exist_ok=True)
for name in ['SHA256.json','SEAL.json','verify_delivery.py','seal_delivery.py','SEAL-CORRECTION.md']:
 shutil.copyfile(S/name,snapshot/name)
dump('RECOVERY.json',dict(status='partial-history-recovered-with-fixed-hash',
 withdrawnR1ManifestSha256=R1,currentAcceptedR2ManifestSha256=R2,
 recoveredR1ManifestByteExact=True,originalBadVerifierBoundByRecoveredManifest=True,
 originalSealScriptBoundByRecoveredManifest=True,recoveredPayloadFiles=786,recoveredPayloadBytes=13916628,
 r1SealJsonRecovered=False,r1SealJsonMissingReason='Original root SEAL.json was overwritten before a snapshot was retained. Its exact timestamp/content is unavailable; no substitute is fabricated.',
 currentAcceptedDirectoryModified=False,candidateModified=False,buildR4Modified=False))
print(json.dumps(dict(r1ManifestByteExact=True,r1ManifestSha256=sha(restored),r1SealJsonRecovered=False,currentDirectoryModified=False)))
