"""Read-only evidence validation and directory-local SHA inventory, not unit tests."""
from pathlib import Path
import hashlib,json,re,datetime,sys
from local_formats import Metadata,Elf
B=Path(__file__).resolve().parent
def read(n):return json.loads((B/n).read_text(encoding='utf-8'))
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def save(n,o):(B/n).write_text(json.dumps(o,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
checks=[]
def check(name,ok,detail=None):checks.append({'check':name,'passed':bool(ok),'detail':detail})
sources=read('INPUT-SHA256.json')['sources']
for s in sources:
 p=Path(s['path']);check('input stability: '+s['path'],sha(p)==s['sha256'])
 if s.get('snapshot'):check('frozen source: '+s['snapshot'],sha(B/s['snapshot'])==s['sha256'])
meta=next(s for s in sources if s['path'].endswith('global-metadata.dat'));so=next(s for s in sources if s['path'].endswith('libil2cpp.so'))
check('inherited OEM metadata digest',meta['sha256']=='70ad57c18909ae35e66314e1ca3ed80a1404c227d7d2f228151f5bacd8bfb1b6')
check('inherited OEM SO digest',so['sha256']=='04bd387011fe0ae7abb355b96af1377bb17798c3ea1a3338a482174fa594fe66')
m=Metadata(Path(meta['path']));e=Elf(Path(so['path']))
methods=read('TARGET-METHODS.json')['methods'];check('exact seven targets',len(methods)==7)
for r in methods:
 j=r['methodIndex'];mr=m.methods[j];slot=int(r['rvaProof']['slotVa'],16);a=int(r['rva'],16)
 check('method token/pointer/file mapping: '+r['name'],mr[5]==int(r['token'],16) and e.reloc.get(slot)==a and e.offset(a)==int(r['fileOffset'],16) and e.executable(a))
for r in read('TARGET-BODY-WINDOWS.json')['bodies']:
 raw=(B/r['file']).read_bytes();a=int(r['startRva'],16)
 check('body equals current SO: '+r['name'],sha(B/r['file'])==r['sha256'] and raw==e.b[e.offset(a):e.offset(a)+len(raw)])
for r in read('HOST-METHOD-BEFORE-DIFF.json')['methods']:
 p=Path(r['source']);raw=p.read_bytes();lines=raw.decode('utf-8').splitlines(keepends=True);block=''.join(lines[r['startLine']-1:r['endLine']]).encode('utf-8')
 check('host unchanged and exact method snapshot: '+r['method'],hashlib.sha256(raw).hexdigest()==r['sourceSha256'] and block==(B/r['before']).read_bytes() and sha(B/r['before'])==r['beforeSha256'] and (B/r['diff']).stat().st_size==0)
for p in B.rglob('*.json'):
 if p.name in ['OUTPUT-SHA256.json','VERIFICATION.json']:continue
 try:json.loads(p.read_text(encoding='utf-8'));ok=True
 except Exception:ok=False
 check('JSON readable: '+p.relative_to(B).as_posix(),ok)
for ref in re.findall(r'\]\(([^)]+)\)',(B/'RESULT.md').read_text(encoding='utf-8')):
 check('report link exists: '+ref,(B/ref).exists() or ref in ['OUTPUT-SHA256.json','VERIFICATION.json'])
passed=all(x['passed'] for x in checks)
save('VERIFICATION.json',{'at':datetime.datetime.now(datetime.timezone(datetime.timedelta(hours=8))).isoformat(),'status':'passed' if passed else 'failed','exitCode':0 if passed else 1,'checks':checks,'scope':'Structure, exact bytes, source stability and artifact completeness only; no unit tests, build or runtime validation.'})
rows=[{'path':p.relative_to(B).as_posix(),'bytes':p.stat().st_size,'sha256':sha(p)} for p in sorted(B.rglob('*')) if p.is_file() and p.name!='OUTPUT-SHA256.json']
save('OUTPUT-SHA256.json',{'algorithm':'SHA256','excludes':['OUTPUT-SHA256.json (self-reference)'],'files':rows})
print(json.dumps({'status':'passed' if passed else 'failed','checkCount':len(checks),'failures':[x for x in checks if not x['passed']],'outputFiles':len(rows),'verifiedAt':datetime.datetime.now(datetime.timezone(datetime.timedelta(hours=8))).isoformat()}))
sys.exit(0 if passed else 1)
