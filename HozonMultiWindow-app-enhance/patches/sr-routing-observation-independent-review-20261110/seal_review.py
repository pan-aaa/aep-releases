"""Seal only this review directory with root-relative exclusions."""
from pathlib import Path
import datetime
import hashlib
import json

HERE=Path(__file__).resolve().parent
def dump(p,value):p.write_text(json.dumps(value,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
assert not (HERE/'SHA256.json').exists() and not (HERE/'SEAL.json').exists()
files={}
for p in sorted(HERE.rglob('*')):
    rel=p.relative_to(HERE).as_posix()
    if p.is_file() and rel not in {'SHA256.json','SEAL.json'}:
        raw=p.read_bytes();files[rel]=dict(bytes=len(raw),sha256=hashlib.sha256(raw).hexdigest())
dump(HERE/'SHA256.json',dict(algorithm='SHA-256',exclusions=['SHA256.json','SEAL.json'],files=files))
digest=hashlib.sha256((HERE/'SHA256.json').read_bytes()).hexdigest()
seal=dict(manifestSha256=digest,payloadFiles=len(files),payloadBytes=sum(r['bytes'] for r in files.values()),sealedAt=datetime.datetime.now(datetime.timezone.utc).isoformat(),reviewStatus='changes_required',finding='SR-OBS-001',runtimeVerified=False,srRecoveryVerified=False)
dump(HERE/'SEAL.json',seal)
print(json.dumps(dict(**seal,reviewSha256=hashlib.sha256((HERE/'REVIEW.json').read_bytes()).hexdigest())))
