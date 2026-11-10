"""Seal this evidence directory; audit mode writes nothing."""
from pathlib import Path
import datetime,hashlib,json,subprocess,sys
B=Path(__file__).resolve().parent
def sha(raw):return hashlib.sha256(raw).hexdigest()
def save(name,obj):(B/name).write_text(json.dumps(obj,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
def files():return {p.relative_to(B).as_posix():p for p in sorted(B.rglob('*')) if p.is_file() and p.relative_to(B).as_posix() not in ['SHA256.json','SEAL-RECEIPT.json']}
mode=sys.argv[1] if len(sys.argv)==2 else None;assert mode in ['seal','audit']
argv=[sys.executable,'-X','utf8','-B',str(B/'verify_evidence.py')]
start=datetime.datetime.now(datetime.timezone.utc).isoformat();r=subprocess.run(argv,cwd=B,capture_output=True)
if r.returncode:sys.stdout.buffer.write(r.stdout);sys.stderr.buffer.write(r.stderr);raise SystemExit(r.returncode)
result=json.loads(r.stdout)
if mode=='seal':
 assert not (B/'SHA256.json').exists()
 (B/'FINAL-AUDIT.stdout.txt').write_bytes(r.stdout);(B/'FINAL-AUDIT.stderr.txt').write_bytes(r.stderr)
 save('FINAL-AUDIT-COMMAND.json',dict(argv=argv,cwd=str(B),start=start,end=datetime.datetime.now(datetime.timezone.utc).isoformat(),exit=r.returncode))
 payload={rel:dict(bytes=len(p.read_bytes()),sha256=sha(p.read_bytes())) for rel,p in files().items()}
 save('SHA256.json',dict(version=1,scope='existing OEM callback record provenance and original-byte binding; strict SHA1 failure retained',files=payload))
 save('SEAL-RECEIPT.json',dict(manifestSha256=sha((B/'SHA256.json').read_bytes()),payloadFiles=len(payload),payloadBytes=sum(v['bytes'] for v in payload.values()),runtimeVerified=False,srRecoveryProven=False))
manifest=json.loads((B/'SHA256.json').read_text('utf-8'));actual=files();assert actual.keys()==manifest['files'].keys()
for rel,row in manifest['files'].items():
 raw=actual[rel].read_bytes();assert len(raw)==row['bytes'] and sha(raw)==row['sha256'],rel
receipt=json.loads((B/'SEAL-RECEIPT.json').read_text('utf-8'));assert sha((B/'SHA256.json').read_bytes())==receipt['manifestSha256']
print(json.dumps(dict(status='PASS',mode=mode,checks=result['checks'],sourcesVerified=result['uniqueSourcesVerified'],**receipt)))
