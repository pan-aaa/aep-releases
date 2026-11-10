"""Seal only this exclusive candidate directory; never integrates it."""
from pathlib import Path
import json,hashlib,datetime,sys
sys.dont_write_bytecode=True
B=Path(__file__).resolve().parent
assert (not (B/'SHA256.json').exists() and not (B/'SEAL.json').exists()) or sys.argv[1:]==['--replace-withdrawn-seal'],'already sealed'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def dump(p,v):p.write_text(json.dumps(v,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
files={}
for p in sorted(B.rglob('*')):
 if p.is_file() and p.relative_to(B).as_posix() not in ('SHA256.json','SEAL.json'):files[p.relative_to(B).as_posix()]=dict(bytes=p.stat().st_size,sha256=sha(p))
dump(B/'SHA256.json',dict(algorithm='SHA-256',exclusions=['SHA256.json','SEAL.json'],files=files))
fixed=sha(B/'SHA256.json')
dump(B/'SEAL.json',dict(manifest='SHA256.json',manifestSha256=fixed,fileCount=len(files),payloadBytes=sum(x['bytes'] for x in files.values()),
 sealedAtAsiaShanghai=datetime.datetime.now(datetime.timezone(datetime.timedelta(hours=8))).isoformat(),
 validation='build-r4;339 static checks; candidate25-class scope only',
 runtimeVerified=False,srRootCauseDetermined=False,srRecoveryProven=False,
 authenticity='Integrity hash only, not a signature or runtime/authenticity proof.'))
print(json.dumps(dict(manifestSha256=fixed,files=len(files),bytes=sum(x['bytes'] for x in files.values()))))
