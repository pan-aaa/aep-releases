"""Seal this history directory only, excluding its own two root seal files."""
from pathlib import Path
import sys,json,hashlib
sys.dont_write_bytecode=True
B=Path(__file__).resolve().parent
assert not (B/'SHA256.json').exists() and not (B/'SEAL.json').exists()
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
files={p.relative_to(B).as_posix():dict(bytes=p.stat().st_size,sha256=sha(p)) for p in sorted(B.rglob('*')) if p.is_file()}
def dump(p,v):p.write_text(json.dumps(v,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
dump(B/'SHA256.json',dict(algorithm='SHA-256',exclusions=['SHA256.json','SEAL.json'],files=files))
fixed=sha(B/'SHA256.json')
dump(B/'SEAL.json',dict(manifestSha256=fixed,files=len(files),bytes=sum(x['bytes'] for x in files.values()),
 historyOnly=True,oldR1SealOriginalBytesUnavailable=True,candidateModified=False))
print(json.dumps(dict(manifestSha256=fixed,files=len(files),bytes=sum(x['bytes'] for x in files.values()))))
