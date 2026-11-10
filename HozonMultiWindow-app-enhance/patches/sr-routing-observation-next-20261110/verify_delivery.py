"""Read-only fixed-manifest/source integrity verifier; no compiler/tests/target execution."""
from pathlib import Path
import sys,json,hashlib,re
sys.dont_write_bytecode=True
B=Path(__file__).resolve().parent
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def load(p):return json.loads(p.read_text('utf-8'))
def main():
 assert len(sys.argv)==3 and sys.argv[1]=='--manifest-sha256'
 fixed=sys.argv[2];assert re.fullmatch('[0-9a-f]{64}',fixed)
 assert sha(B/'SHA256.json')==fixed,'fixed manifest mismatch'
 manifest=load(B/'SHA256.json');seal=load(B/'SEAL.json')
 assert seal['manifestSha256']==fixed
 actual={p.relative_to(B).as_posix() for p in B.rglob('*') if p.is_file() and p.relative_to(B).as_posix() not in ('SHA256.json','SEAL.json')}
 assert actual==set(manifest['files']),'payload file set mismatch'
 total=0
 for name,row in manifest['files'].items():
  p=B/name;assert p.stat().st_size==row['bytes'] and sha(p)==row['sha256'],name
  total+=row['bytes']
 pins=load(B/'SOURCE-PINS.json')+load(B/'SUPPLEMENTAL-SOURCE-PINS.json')+load(B/'external/SOURCE-PINS.json')
 for row in pins:
  assert sha(Path(row['source']))==row['sha256'] and sha(B/row['snapshot'])==row['sha256'],row['source']
 v=load(B/'VERIFICATION.json')
 assert v['status']=='PASS-static-only' and v['build']=='build-r4' and v['checkCount']==339
 assert not v['runtimeVerified'] and not v['srRootCauseDetermined'] and not v['srRecoveryProven']
 print(json.dumps(dict(status='PASS-read-only-integrity',manifestSha256=fixed,files=len(actual),bytes=total,
     sourcePinEntries=len(pins),staticChecks=v['checkCount'],runtimeVerified=False,srRootCauseDetermined=False,srRecoveryProven=False)))
if __name__=='__main__':main()
