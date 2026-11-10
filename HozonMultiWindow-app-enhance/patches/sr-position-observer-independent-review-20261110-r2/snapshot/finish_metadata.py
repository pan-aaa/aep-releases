"""Bind the actual r2 build, unchanged API set, entry sources and exact deltas."""
from pathlib import Path
import datetime,difflib,hashlib,json,re,subprocess,sys
B=Path(__file__).resolve().parent
OLD=B.parents[1]/'patches/sr-position-observer-candidate-20261110'
sys.path.insert(0,str(B/'inputs/scripts'))
from smali_static_checks import definition
def sha(raw):return hashlib.sha256(raw).hexdigest()
def save(name,value):
 p=B/name;p.parent.mkdir(parents=True,exist_ok=True);p.write_text(json.dumps(value,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
def diff(name,old,new):
 p=B/'diffs'/name;p.parent.mkdir(parents=True,exist_ok=True)
 p.write_text(''.join(difflib.unified_diff(old.splitlines(True),new.splitlines(True),fromfile='sealed-r1/'+name,tofile='r2/'+name)),encoding='utf-8')

assert not (B/'R2-DELTA.json').exists()
before={p.relative_to(OLD/'candidate').as_posix():p.read_bytes() for p in (OLD/'candidate').rglob('*') if p.is_file()}
after={p.relative_to(B/'candidate').as_posix():p.read_bytes() for p in (B/'candidate').rglob('*') if p.is_file()}
assert before.keys()==after.keys()
changed=[rel for rel in before if before[rel]!=after[rel]]
assert changed==['target/java/com/hozonauto/sr/util/SrSurfacePositionDiagnostics.java'],changed
for rel in changed:diff(rel+'.diff',before[rel].decode('utf-8'),after[rel].decode('utf-8'))

oldgen=OLD/'build-r3/generated';newgen=B/'build-r1/generated'
oldfiles={p.relative_to(oldgen).as_posix():p for p in oldgen.rglob('*.smali')}
newfiles={p.relative_to(newgen).as_posix():p for p in newgen.rglob('*.smali')}
assert oldfiles.keys()==newfiles.keys()
changed_methods=[];changed_artifacts=[];calls=set();method_index=[]
def canonical(t):return '\n'.join(s for s in t.splitlines() if not s.strip().startswith('.line '))
for rel,path in newfiles.items():
 oldraw=oldfiles[rel].read_bytes();newraw=path.read_bytes();a=definition(oldraw);z=definition(newraw)
 assert a['methods'].keys()==z['methods'].keys() and a['fields']==z['fields']
 if oldraw!=newraw:
  changed_artifacts.append(rel);diff('generated/'+rel+'.diff',oldraw.decode('utf-8'),newraw.decode('utf-8'))
 for sig,m in z['methods'].items():
  if canonical(m['text'])!=canonical(a['methods'][sig]['text']):changed_methods.append(dict(owner=z['owner'],method=sig))
  if z['owner'].startswith('Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics'):
   lines=newraw.decode('utf-8').splitlines();start=next(i for i,s in enumerate(lines,1) if s==m['declaration'])
   method_index.append(dict(file='build-r1/generated/'+rel,signature=sig,line=start,sha256=sha(m['text'].encode('utf-8'))))
 for owner,member in re.findall(r'(Landroid/[^;]+;)->([^\s,]+)', '\n'.join(s for s in newraw.decode('utf-8').splitlines() if s.strip().startswith('invoke-'))):calls.add((owner,member))
expected_sample='sample(Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Data;Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Window;Landroid/view/View;IIIII)V'
assert changed_methods==[dict(owner='Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics;',method=expected_sample)],changed_methods
sample=definition((newgen/'com/hozonauto/sr/util/SrSurfacePositionDiagnostics.smali').read_bytes())['methods'][expected_sample]['text']
(B/'evidence').mkdir(exist_ok=True)
(B/'evidence/encoded-sample.smali.txt').write_text(sample,encoding='utf-8')
save('evidence/encoded-method-index.json',method_index)

abi=json.loads((B/'PLATFORM-ABI.json').read_text('utf-8'))
assert calls=={(r['owner'],r['member']) for r in abi['calls']}
argv=abi['command']['argv'];start=datetime.datetime.now(datetime.timezone.utc).isoformat()
p=subprocess.run(argv,cwd=B/'build-r1',capture_output=True)
stdout='build-r1/logs/platform-sdk-javap.stdout.txt';stderr='build-r1/logs/platform-sdk-javap.stderr.txt'
(B/stdout).write_bytes(p.stdout);(B/stderr).write_bytes(p.stderr)
assert p.returncode==0
assert p.stdout==(OLD/abi['command']['stdout']).read_bytes()
assert p.stderr==(OLD/abi['command']['stderr']).read_bytes()
abi['command']=dict(argv=argv,cwd=str(B/'build-r1'),start=start,end=datetime.datetime.now(datetime.timezone.utc).isoformat(),exit=p.returncode,stdout=stdout,stderr=stderr)
abi['r2Binding']=dict(actualGeneratedCallSetEqual=True,sdkDeclarationStdoutByteEqual=True,knownMissingHostStderrByteEqual=True,newAndroidCalls=0,
    generatedAndroidCalls=len(calls),source='evidence/encoded-method-index.json',runtimeAccessVerified=False)
save('PLATFORM-ABI.json',abi)

integration=json.loads((B/'INTEGRATION.json').read_text('utf-8'))
for row in integration['generatedClasses']:
 row['candidate']=row['candidate'].replace('build-r3/','build-r1/',1);raw=(B/row['candidate']).read_bytes()
 row.update(bytes=len(raw),sha256=sha(raw))
integration.update(repairFinding='SRPOS-SPEC-001',producerRevision='r2-stage-aware-card-operands',requiresIndependentReview=True)
save('INTEGRATION.json',integration)
for name in ['SCHEMA.json','READING.md','audit.py','INTEGRATION.json','PLATFORM-ABI.json']:
 diff(name+'.diff',(OLD/name).read_text('utf-8'),(B/name).read_text('utf-8'))
save('R2-DELTA.json',dict(status='static-delta-bound',changedCandidateFiles=changed,unchangedCandidateFiles=len(after)-len(changed),
 generatedArtifactFilesChanged=changed_artifacts,generatedMethodsChangedIgnoringLineMetadata=changed_methods,
 androidInvokeSetUnchanged=True,sdkResolvedInvokes=len(abi['sdkResolvedInvokes']),hostOnlyInvokes=len(abi['hostOnlyCarPropertyValue']),
 hostParameterWidthChanged=False,hostHooksChanged=False,writerChanged=False,exporterChanged=False,readerChanged=False,
 runtimeVerified=False,realPositiveSamples=0,srRecoveryProven=False))
print(json.dumps(dict(status='bound',changedCandidateFiles=len(changed),changedCodeMethods=len(changed_methods),androidCalls=len(calls),sdkJavapExit=p.returncode)))
