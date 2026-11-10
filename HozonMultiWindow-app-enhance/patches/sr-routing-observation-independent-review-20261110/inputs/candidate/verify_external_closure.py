"""Resolve only candidate selected/generated symbolic calls, fields, and inheritance.
This is not an audit of external method implementations or the whole application.
"""
from pathlib import Path
import re,json,sys,subprocess,os,hashlib
sys.dont_write_bytecode=True
B=Path(__file__).resolve().parent;A=B.parents[1];W=B/'build-r4'
sys.path.insert(0,str(B/'inputs/scripts'))
from smali_static_checks import definition,check
from snapshot_log_methods import parse_methods
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def dump(p,v):p.write_text(json.dumps(v,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
O=B/'external';O.mkdir(exist_ok=True)
cfg=json.loads((B/'inputs/patches/sr-position-observer-candidate-20261110-r2/inputs/metadata/local-tools.json').read_text('utf-8'))
collection={};checked={};origins={};loaded=[]
for p in (W/'generated').rglob('*.smali'):
 d=definition(p.read_bytes());collection[d['owner']]=d;checked[d['owner']]=None;origins[d['owner']]=str(p)
edits=json.loads((B/'EDITS.json').read_text('utf-8'))
for p in (B/'candidate/target/decoded').rglob('*.smali'):
 d=definition(p.read_bytes());rel=p.relative_to(B/'candidate/target').as_posix()
 base=definition((B/'inputs/target'/rel).read_bytes())
 collection[d['owner']]=d;origins[d['owner']]=str(p)
 checked[d['owner']]=set(d['methods'])-set(base['methods'])|{e['method'] for e in edits if e['file']==rel}
calls=[];fields=[];types=set()
for owner,selected in checked.items():
 for sig,m in collection[owner]['methods'].items():
  if selected is not None and sig not in selected:continue
  for line in m['text'].splitlines():
   if line.strip().startswith('invoke-'):
    match=re.search(r'(L[^;]+;|\[[^ ]+)->([^\s]+)',line)
    if match:calls.append(dict(caller=owner,method=sig,target=match[1],member=match[2],opcode=line.strip().split()[0]))
   elif re.match(r'\s*(?:iget|iput|sget|sput)',line):
    match=re.search(r'(L[^;]+;)->([^\s]+)',line)
    if match:fields.append(dict(caller=owner,method=sig,target=match[1],member=match[2],opcode=line.strip().split()[0]))
   if line.lstrip().startswith(('.',':','#')):continue
   types.update(re.findall(r'L[\w$/-]+;',line))
pending=set(types)|{c['target'] for c in calls+fields}
missing=[];platform=set();done=set()
while pending:
 owner=pending.pop()
 if owner in done or owner.startswith('['):continue
 done.add(owner)
 if owner in collection:
  d=collection[owner]
 elif owner.startswith(('Ljava/','Ljavax/','Landroid/','Ldalvik/')) and owner!='Landroid/car/hardware/CarPropertyValue;':
  platform.add(owner);continue
 else:
  matches=[root/Path(owner[1:-1]+'.smali') for root in (A/'target/decoded').glob('smali*') if (root/Path(owner[1:-1]+'.smali')).is_file()]
  if len(matches)!=1:missing.append(dict(owner=owner,matches=len(matches)));continue
  src=matches[0];dst=O/'app'/src.relative_to(A/'target/decoded');dst.parent.mkdir(parents=True,exist_ok=True);dst.write_bytes(src.read_bytes())
  d=definition(dst.read_bytes());assert d['owner']==owner;collection[owner]=d
  loaded.append(dict(source=str(src),snapshot=dst.relative_to(B).as_posix(),bytes=dst.stat().st_size,sha256=sha(dst)))
 pending.update(x for x in [d['super'],*d['interfaces']] if x)

# SDK/java declarations include protected members for inherited calls in original host methods.
commands=[];platformDefinitions={}
def javap(owners,roundno):
 args=[str(Path(cfg['jdk'])/'bin/javap.exe'),'-J-XX:-UsePerfData','-J-Djava.io.tmpdir='+str(W/'tmp'),'-J-Duser.home='+str(W/'home'),'-classpath',cfg['androidJar'],'-s','-protected']+[o[1:-1].replace('/','.') for o in sorted(owners)]
 env=os.environ.copy()
 for k in ['TMP','TEMP','TMPDIR']:env[k]=str(W/'tmp')
 result=subprocess.run(args,cwd=O,env=env,capture_output=True)
 out=O/f'platform-{roundno}.stdout.txt';err=O/f'platform-{roundno}.stderr.txt';out.write_bytes(result.stdout);err.write_bytes(result.stderr)
 commands.append(dict(argv=args,exit=result.returncode,stdout=out.relative_to(B).as_posix(),stderr=err.relative_to(B).as_posix()))
 assert result.returncode==0,result.stderr.decode('utf-8','replace')
 owner=None;declaration=None
 def desc(name):return 'L'+name.split('<',1)[0].replace('.','/')+';'
 for line in result.stdout.decode('utf-8').splitlines():
  clean=re.sub(r'<[^<>]*(?:<[^<>]*>[^<>]*)*>','',line)
  m=re.search(r'^(?:public |protected )?(?:final |abstract )?(class|interface|enum) ([\w.$]+)(.*)',clean)
  if m:
   owner=desc(m[2]);tail=m[3];sup=re.search(r'extends ([\w.$]+)',tail)
   superOwner=desc(sup[1]) if sup and m[1]!='interface' else ('Ljava/lang/Object;' if owner!='Ljava/lang/Object;' and m[1]!='interface' else None)
   it=re.search(('extends' if m[1]=='interface' else 'implements')+r' (.+?)(?: \{|$)',tail)
   interfaces=[] if not it else [desc(x.strip()) for x in it[1].split(',')]
   platformDefinitions[owner]=dict(owner=owner,methods={},fields={},super=superOwner,interfaces=interfaces,declaration='.class public '+owner)
  elif line.startswith('  ') and not line.startswith('    ') and ('public ' in line or 'protected ' in line):declaration=line.strip().rstrip(';')
  elif line.strip().startswith('descriptor:') and declaration and owner:
   descriptor=line.split('descriptor:',1)[1].strip();d=platformDefinitions[owner]
   if descriptor.startswith('('):
    name=declaration.split('(',1)[0].split()[-1]
    if name==owner[1:-1].replace('/','.'):name='<init>'
    d['methods'][name+descriptor]=dict(declaration='.method '+declaration,text='')
   else:
    name=declaration.split(' = ',1)[0].split()[-1];d['fields'][name+':'+descriptor]='.field '+declaration
   declaration=None
unqueried=platform
for roundno in range(1,8):
 if not unqueried:break
 javap(unqueried,roundno)
 unqueried={x for d in platformDefinitions.values() for x in [d['super'],*d['interfaces']] if x and x not in platformDefinitions}
assert not unqueried,unqueried
collection.update(platformDefinitions)
def find(owner,member,seen=None):
 seen=set() if seen is None else seen
 if owner in seen or owner not in collection:return None
 seen.add(owner);d=collection[owner];group=d['methods'] if '(' in member else d['fields']
 if member in group:return owner,group[member]
 for p in [d['super'],*d['interfaces']]:
  f=find(p,member,seen)
  if f:return f
 return None
resolution=[];unresolved=[];classAccessErrors=[]
for row in calls+fields:
 if row['target'].startswith('[') and row['member']=='clone()Ljava/lang/Object;':
  resolution.append(dict(**row,resolution='array_clone_intrinsic'));continue
 found=find(row['target'],row['member'])
 if found:
  defining,member=found;flags=member['declaration'] if isinstance(member,dict) else member
  target=collection.get(row['target'])
  if target and 'public' not in target['declaration'].split() and row['target'].rsplit('/',1)[0]!=row['caller'].rsplit('/',1)[0]:
   classAccessErrors.append(dict(**row,error='nonpublic target class across package'))
  resolution.append(dict(**row,declaredBy=defining,declaration=flags))
 else:unresolved.append(row)
result=check(collection,checked)
dump(O/'SOURCE-PINS.json',loaded);dump(O/'COMMANDS.json',commands);dump(O/'MEMBER-RESOLUTION.json',resolution)
dump(O/'STATIC.json',result)
status='PASS' if not missing and not unresolved and not result['errors'] and not classAccessErrors else 'FAIL'
dump(B/'EXTERNAL-CLOSURE.json',dict(status=status,build='build-r4',generatedClasses=21,hostClasses=4,
 selectedHostMethods=sum(len(v) for v in checked.values() if v is not None),externalAppDefinitions=len(loaded),platformDefinitions=len(platformDefinitions),
 symbolicInvokes=len(calls),symbolicFieldAccesses=len(fields),resolved=len(resolution),missingTypes=missing,unresolvedMembers=unresolved,staticErrors=result['errors'],classAccessErrors=classAccessErrors,
 staticCounts=result['counts'],protectedReceiverDataflow='not fully verified; original byte-preserved protected calls stay in original declaring subclass',
 boundary='Selected candidate/generated references plus external declarations and inheritance only. External implementations, reflection/JNI, complete ART dataflow, runtime OEM access, full mainline class closure and APK method-ID/multidex limits are not verified.',
 runtimeVerified=False,fullMainlineVerified=False))
assert status=='PASS',(missing,unresolved,result['errors'][:12],classAccessErrors)
print(json.dumps(dict(status=status,appDefinitions=len(loaded),platformDefinitions=len(platformDefinitions),invokes=len(calls),fields=len(fields),selectedMethods=sum(len(v) for v in checked.values() if v is not None))))
