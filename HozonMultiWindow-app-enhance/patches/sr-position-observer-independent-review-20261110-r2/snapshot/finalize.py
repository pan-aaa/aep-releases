"""Seal r2 or audit it read-only; original candidate and review remain read-only."""
from pathlib import Path
import datetime,hashlib,json,subprocess,sys
B=Path(__file__).resolve().parent
def sha(raw):return hashlib.sha256(raw).hexdigest()
def write(name,value):(B/name).write_text(json.dumps(value,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
def files():return {p.relative_to(B).as_posix():p for p in sorted(B.rglob('*')) if p.is_file() and p.relative_to(B).as_posix() not in ['SHA256.json','SEAL-RECEIPT.json']}
mode=sys.argv[1] if len(sys.argv)==2 else None
assert mode in ['seal','audit']
argv=[sys.executable,'-X','utf8','-B',str(B/'audit_r2.py')]
start=datetime.datetime.now(datetime.timezone.utc).isoformat();p=subprocess.run(argv,cwd=B,capture_output=True)
if p.returncode:sys.stdout.buffer.write(p.stdout);sys.stderr.buffer.write(p.stderr);raise SystemExit(p.returncode)
result=json.loads(p.stdout)
if mode=='seal':
 assert not (B/'SHA256.json').exists()
 (B/'FINAL-AUDIT.stdout.txt').write_bytes(p.stdout);(B/'FINAL-AUDIT.stderr.txt').write_bytes(p.stderr)
 write('FINAL-AUDIT-COMMAND.json',dict(argv=argv,cwd=str(B),start=start,end=datetime.datetime.now(datetime.timezone.utc).isoformat(),exit=p.returncode))
 payload={rel:dict(bytes=path.stat().st_size,sha256=sha(path.read_bytes())) for rel,path in files().items()}
 write('SHA256.json',dict(version=1,scope='SRPOS-SPEC-001 exact isolated observer repair; no runtime certification',files=payload))
 write('SEAL-RECEIPT.json',dict(manifestSha256=sha((B/'SHA256.json').read_bytes()),payloadFiles=len(payload),payloadBytes=sum(r['bytes'] for r in payload.values()),runtimeVerified=False,srRecoveryProven=False))
manifest=json.loads((B/'SHA256.json').read_text('utf-8'));actual=files();assert actual.keys()==manifest['files'].keys()
for rel,row in manifest['files'].items():
 raw=actual[rel].read_bytes();assert len(raw)==row['bytes'] and sha(raw)==row['sha256'],rel
receipt=json.loads((B/'SEAL-RECEIPT.json').read_text('utf-8'));assert sha((B/'SHA256.json').read_bytes())==receipt['manifestSha256']
print(json.dumps(dict(status='PASS',mode=mode,baselineChecks=result['baselineChecks'],r2Checks=result['r2Checks'],originalPayloadFilesUnchanged=result['originalPayloadFilesUnchanged'],**receipt)))
