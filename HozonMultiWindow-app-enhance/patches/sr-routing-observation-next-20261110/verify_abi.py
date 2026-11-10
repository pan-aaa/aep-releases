"""Fresh public SDK descriptor checks plus pinned OEM class ABI, not runtime proof."""
from pathlib import Path
import re,json,sys,subprocess,os,hashlib
sys.dont_write_bytecode=True
B=Path(__file__).resolve().parent
def dump(p,v):p.write_text(json.dumps(v,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
cfg=json.loads((B/'inputs/patches/sr-position-observer-candidate-20261110-r2/inputs/metadata/local-tools.json').read_text('utf-8'))
W=B/'build-r4'; O=B/'abi';O.mkdir(exist_ok=True)
calls=set()
for p in (W/'generated').rglob('*.smali'):
    for line in p.read_text('utf-8').splitlines():
        if line.strip().startswith('invoke-'):
            m=re.search(r'(Landroid/[^;]+;)->([^\s]+)',line)
            if m:calls.add(m.groups())
owners=sorted({o for o,m in calls if o!='Landroid/car/hardware/CarPropertyValue;'})
args=[str(Path(cfg['jdk'])/'bin/javap.exe'),'-J-XX:-UsePerfData','-J-Djava.io.tmpdir='+str(W/'tmp'),'-J-Duser.home='+str(W/'home'),'-classpath',cfg['androidJar'],'-s','-public']+[o[1:-1].replace('/','.') for o in owners]
env=os.environ.copy()
for name in ['TMP','TEMP','TMPDIR']:env[name]=str(W/'tmp')
p=subprocess.run(args,cwd=O,env=env,capture_output=True)
(O/'javap.stdout.txt').write_bytes(p.stdout);(O/'javap.stderr.txt').write_bytes(p.stderr)
dump(O/'COMMAND.json',dict(argv=args,exit=p.returncode,stdout='abi/javap.stdout.txt',stderr='abi/javap.stderr.txt'))
assert p.returncode==0,p.stderr.decode('utf-8','replace')
declarations={};owner=None;member=None
for line in p.stdout.decode('utf-8').splitlines():
    m=re.search(r'^public (?:final |abstract )?(?:class|interface|enum) ([\w.$]+)',line)
    if m:owner='L'+m[1].replace('.','/')+';';declarations.setdefault(owner,set())
    elif line.strip().startswith('public ') and '(' in line:
        member=line.split('(',1)[0].split()[-1]
        if owner and member==owner[1:-1].replace('/','.'):member='<init>'
    elif line.strip().startswith('descriptor:') and member:
        declarations[owner].add(member+line.split('descriptor:',1)[1].strip());member=None
parents={
 'Landroid/view/SurfaceView;':'Landroid/view/View;',
 'Landroid/view/ViewGroup;':'Landroid/view/View;'}
host=json.loads((W/'HOST-ABI.json').read_text('utf-8'))[0]
assert host['className']=='android.car.hardware.CarPropertyValue'
resolved=[];hostonly=[];unresolved=[]
for owner,member in sorted(calls):
    row=dict(owner=owner,member=member)
    if owner=='Landroid/car/hardware/CarPropertyValue;':
        assert member in host['methods'];hostonly.append(row);continue
    at=owner
    while at and member not in declarations.get(at,set()):at=parents.get(at)
    if at:resolved.append(dict(**row,declaredBy=at))
    else:unresolved.append(row)
dump(B/'PLATFORM-ABI.json',dict(status='PASS' if not unresolved else 'FAIL',calls=[dict(owner=o,member=m) for o,m in sorted(calls)],sdkResolved=resolved,hostOnlyCarPropertyValue=hostonly,unresolved=unresolved,command='abi/COMMAND.json',oemEvidence='build-r4/HOST-ABI.json',runtimeVerified=False,privateFieldAccessNew=False))
assert not unresolved,unresolved
print(json.dumps(dict(sdkResolved=len(resolved),oemHostResolved=len(hostonly),unresolved=0)))
