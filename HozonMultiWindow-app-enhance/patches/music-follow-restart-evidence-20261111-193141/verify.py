"""One-time manifest or strictly read-only verification of this supplemental evidence."""
from pathlib import Path
import argparse,hashlib,json,sys
sys.dont_write_bytecode=True
P=Path(__file__).resolve().parent
def sha(path):return hashlib.sha256(path.read_bytes()).hexdigest()
def inventory():
 files={}
 for path in sorted(P.rglob('*')):
  assert not path.is_symlink()
  if path.is_file() and path!=P/'SEAL.json':files[path.relative_to(P).as_posix()]=dict(sha256=sha(path),bytes=path.stat().st_size)
 return files
def main():
 a=argparse.ArgumentParser(description=__doc__);a.add_argument('mode',choices=['create','verify']);a.add_argument('--expected');a.add_argument('--sources',action='store_true');args=a.parse_args()
 assert not sys.flags.optimize
 seal=P/'SEAL.json'
 if args.mode=='create':
  assert not seal.exists() and not args.expected
  seal.write_text(json.dumps(dict(schema='follow-restart-evidence-seal-v1',files=inventory()),sort_keys=True,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
 else:
  assert args.expected and sha(seal)==args.expected,'Fixed seal differs'
  assert inventory()==json.loads(seal.read_bytes())['files'],'Payload changed/missing/extra'
 source_items=json.loads((P/'INPUTS.json').read_bytes())['items']
 if args.sources:assert all(sha(Path(i['path']))==i['sha256'] for i in source_items),'Captured input changed'
 result=json.loads((P/'ANALYSIS.json').read_bytes());rows=json.loads((P/'FOLLOW-ROWS.json').read_bytes())['rows']
 assert len(rows)==483 and all(r['reason']==4 and r['sessions']==0 for r in rows)
 assert len(result['observed']['actualLogFiles'])==1 and len(result['observed']['grepErrors'])==1
 assert result['observed']['snapshotBeforeFinalRetainedRow']
 print(json.dumps(dict(status='passed',sealSha256=sha(seal),files=len(json.loads(seal.read_bytes())['files']),retainedRows=len(rows),filesWithRows=1,sourcesVerified=args.sources,readOnly=args.mode=='verify')))
if __name__=='__main__':main()
