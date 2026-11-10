"""Independent static producer/consumer and isolated build evidence review; no samples or tests."""
from pathlib import Path
import ast
import hashlib
import json
import re
import struct
import zlib

HERE=Path(__file__).resolve().parent
B=HERE/'inputs/candidate'
def sha(raw):return hashlib.sha256(raw).hexdigest()
def load(p):return json.loads(p.read_text('utf-8'))
def dump(name,value):(HERE/name).write_text(json.dumps(value,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
host=B/'candidate/target/decoded/smali_classes2/com/hozonauto/multiwindow/MainActivity$10.smali'
lines=host.read_text('utf-8').splitlines()
points=[]
for i,line in enumerate(lines):
    m=re.search(r'invoke-static \{(v\d+), (?:v\d+|p\d+)\}, .*->sRoutePoint\(II\)V',line)
    if not m:continue
    stage=None
    for j in range(i-1,-1,-1):
        c=re.search(r'const(?:/4|/16)? '+m[1]+r', (-?(?:0x[0-9a-f]+|\d+))',lines[j])
        if c:stage=int(c[1],0);break
        assert not lines[j].startswith('.method'),('stage not resolved',i)
    points.append(dict(stage=stage,line=i+1,constantLine=j+1))
parser=B/'candidate/scripts/offline_sr_observation_export.py'
tree=ast.parse(parser.read_text('utf-8'))
allowed=set()
for node in ast.walk(tree):
    if isinstance(node,ast.Compare) and isinstance(node.left,ast.Subscript) and isinstance(node.left.slice,ast.Constant) and node.left.slice.value=='a':
        for op,right in zip(node.ops,node.comparators):
            if isinstance(op,ast.In) and isinstance(right,ast.Tuple):
                vals=[v.value for v in right.elts if isinstance(v,ast.Constant) and isinstance(v.value,int)]
                allowed.update(vals)
missing=[p for p in points if p['stage'] not in allowed]
assert [p['stage'] for p in missing]==[24]
contract=dict(status='FAIL',analysis='source/AST only; no exporter execution, synthetic log, unit test or device',
    producedPointStages=points,consumerPointStages=sorted(allowed),unacceptedProducedPoints=missing,
    generatedPointExists='srObservation stage15 carries originalStage unchanged and original detail unless stage>=100',
    trigger='EP32, no fault, split_float_layout exists, original setOverridePage returns',
    detail='original page index v0 is 0 or 1; no predicate conversion',
    effect='admitted stage15/a24 row is rejected invalid_stage_fields; exporter marks validationClean false and returns 2',
    findingId='SR-OBS-001')
dump('PRODUCER-CONSUMER-CONTRACT.json',contract)

build=B/'build-r4'
sourcepins=load(build/'BUILD-SOURCES.json')
for row in sourcepins:
    raw=(B/row['path']).read_bytes()
    assert sha(raw)==row['sha256'] and len(raw)==row['bytes'],row['path']
commands=load(build/'COMMANDS.json')
d8=next(c for c in commands if c['label']=='d8')
assert all(c['exit']==0 for c in commands)
assert d8['argv'][d8['argv'].index('--min-api')+1]=='28'
programs=d8['argv'][d8['argv'].index('--output')+2:]
assert len(programs)==21 and all('/classes/' in p.replace('\\','/') and '/stub-classes/' not in p.replace('\\','/') for p in programs)
classfiles=list((build/'classes').rglob('*.class'))
assert len(classfiles)==21
generated={p.relative_to(build/'generated').as_posix() for p in (build/'generated').rglob('*.smali')}
assert generated=={p.relative_to(build/'classes').as_posix()[:-6]+'.smali' for p in classfiles}
original_hosts=list((B/'candidate/target/decoded').rglob('*.smali'))
assert len(original_hosts)==4
for p in original_hosts:
    combined=build/'combined/hosts'/p.relative_to(B/'candidate/target/decoded')
    assert p.read_bytes()==combined.read_bytes()
for p in (build/'generated').rglob('*.smali'):
    assert p.read_bytes()==(build/'combined/generated'/p.relative_to(build/'generated')).read_bytes()
dex=[]
for rel in ['dex/classes.dex','combined.dex','roundtrip.dex']:
    raw=(build/rel).read_bytes()
    assert raw[:4]==b'dex\n'
    assert hashlib.sha1(raw[32:]).digest()==raw[12:32]
    assert zlib.adler32(raw[12:])&0xffffffff==struct.unpack_from('<I',raw,8)[0]
    dex.append(dict(path='build-r4/'+rel,bytes=len(raw),sha256=sha(raw),sha1AndAdler32Valid=True))
envelope=build/'generated/com/hozonauto/sr/util/SrRoutingDiagnostics$Envelope.smali'
raw=envelope.read_text('utf-8')
assert raw.count('Ljava/lang/Runnable;->run()V')==1
main=(build/'generated/com/hozonauto/sr/util/SrRoutingDiagnostics.smali').read_text('utf-8')
method=re.search(r'^\.method [^\n]* rethrow\(Ljava/lang/Throwable;\)V\n.*?^\.end method',main,re.S|re.M)[0]
method=re.sub(r'^    \.annotation [^\n]*\n.*?^    \.end annotation\n','',method,flags=re.S|re.M)
instructions=[line.strip() for line in method.splitlines()[1:-1] if line.strip() and not line.strip().startswith(('.',':','#'))]
assert instructions==['throw p0'],instructions
abi=load(build/'HOST-ABI.json')
for row in abi:
    src=B/'inputs/target/decoded'/row['host']
    assert sha(src.read_bytes())==row['sha256']
    source=src.read_text('utf-8')
    for field in row['fields']:
        declaration=next(l for l in source.splitlines() if l.startswith('.field ') and field in l)
        assert 'public' in declaration.split() and 'static' not in declaration.split(),field
    for m in row['methods']:
        declaration=next(l for l in source.splitlines() if l.startswith('.method ') and l.endswith(' '+m))
        assert 'public' in declaration.split(),m
platform=load(B/'PLATFORM-ABI.json');external=load(B/'EXTERNAL-CLOSURE.json')
assert platform['status']=='PASS' and not platform['unresolved']
assert external['status']=='PASS' and not any(external[k] for k in ['missingTypes','unresolvedMembers','staticErrors','classAccessErrors'])
tools=dict(status='PASS-isolated-evidence',analysis='consumed existing actual compiler evidence; independently bound inputs, tools, class closures and DEX bytes',
    build='build-r4',sourcePins=len(sourcepins),actualCommands=len(commands),generatedClasses=21,hostClasses=4,roundtripClasses=25,
    hostStubsNotInD8Programs=True,hostABIRows=len(abi),publicSdkCalls=len(platform['sdkResolved']),oemGetterCalls=len(platform['hostOnlyCarPropertyValue']),
    symbolicInvokes=external['symbolicInvokes'],symbolicFields=external['symbolicFieldAccesses'],resolved=external['resolved'],dex=dex,
    runnableCallsPerWrapperInvocation=1,sameObjectThrowableRethrowInstructions=instructions,
    authorStaticChecksDoNotCoverProducedStage24=True,testsRun=False,deviceRun=False,fullAPKBuildRun=False,runtimeVerified=False,realPositiveSamples=0)
dump('ISOLATED-BUILD-REVIEW.json',tools)
print(json.dumps(dict(contract=contract['status'],missingStages=[p['stage'] for p in missing],build=tools['status'],generatedClasses=21,hostClasses=4,roundtripClasses=25)))
