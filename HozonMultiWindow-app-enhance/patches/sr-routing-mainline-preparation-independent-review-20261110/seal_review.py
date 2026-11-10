"""Seal this review directory; root-relative exclusion preserves all nested seals."""
from pathlib import Path
import datetime
import hashlib
import json

HERE=Path(__file__).resolve().parent
def dump(p,v):p.write_text(json.dumps(v,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
assert not (HERE/'SHA256.json').exists() and not (HERE/'SEAL.json').exists()
files={}
for p in sorted(HERE.rglob('*')):
    name=p.relative_to(HERE).as_posix()
    if p.is_file() and name not in {'SHA256.json','SEAL.json'}:
        raw=p.read_bytes();files[name]=dict(bytes=len(raw),sha256=hashlib.sha256(raw).hexdigest())
dump(HERE/'SHA256.json',dict(algorithm='SHA-256',exclusions=['SHA256.json','SEAL.json'],files=files))
digest=hashlib.sha256((HERE/'SHA256.json').read_bytes()).hexdigest()
row=dict(manifestSha256=digest,payloadFiles=len(files),payloadBytes=sum(r['bytes'] for r in files.values()),sealedAt=datetime.datetime.now(datetime.timezone.utc).isoformat(),reviewStatus='pass_preparation_only',runtimeVerified=False,srRecoveryProven=False)
dump(HERE/'SEAL.json',row)
print(json.dumps(dict(**row,reviewSha256=hashlib.sha256((HERE/'REVIEW.json').read_bytes()).hexdigest())))
