"""Resolve the actual host universe, check selected new closure+one host, assemble/read back API28."""
from pathlib import Path
import ast,hashlib,json,os,re,shutil,subprocess,sys,zipfile
P=Path(__file__).resolve().parent;R=P.parent.parent;C=R;W=P/'validation-host'
assert not W.exists();W.mkdir()
for n in ['logs','driver','smali','readback','tmp','home']:(W/n).mkdir()
sys.path[:0]=[str(C/'scripts'),str(P/'support')]
from regenerate_logging import TOOL_HASHES,dex_types
from smali_static_checks import definition,check
from snapshot_log_methods import parse_methods
from release_contract import outside_methods
from aep_runtime import canonical_smali
from platform_abi import contract
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def save(p,v):p.write_text(json.dumps(v,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
cfg=json.loads((C/'metadata/local-tools.json').read_bytes());assert Path(sys.executable).resolve()==Path(cfg['python']).resolve() and not sys.flags.optimize
tools={n:Path(cfg['jdk'])/('bin/'+n+'.exe') for n in ['java','javac']};tools.update(android=Path(cfg['androidJar']),apktool=C/cfg['apktoolJar'])
for name,path in tools.items():assert sha(path)==TOOL_HASHES[name],name
report=dict(status='running',unitTestsRun=False,fullApkBuilt=False,deviceOperations=0,productionWrites=False,runtimeVerified=False,commands=[])
env=os.environ.copy()
for k in ['JAVA_TOOL_OPTIONS','_JAVA_OPTIONS','JDK_JAVA_OPTIONS','CLASSPATH']:env.pop(k,None)
env.update(TEMP=str(W/'tmp'),TMP=str(W/'tmp'),PYTHONDONTWRITEBYTECODE='1',JAVA_TOOL_OPTIONS='-Djava.io.tmpdir='+str(W/'tmp')+' -Duser.home='+str(W/'home')+' -XX:-UsePerfData')
def run(name,args):
 args=list(map(str,args));r=subprocess.run(args,cwd=W,env=env,capture_output=True,creationflags=subprocess.CREATE_NO_WINDOW,timeout=360)
 for ext,data in [('stdout',r.stdout),('stderr',r.stderr)]:(W/'logs'/(name+'.'+ext+'.txt')).write_bytes(data)
 report['commands'].append(dict(label=name,argv=args,exitCode=r.returncode));save(W/'REPORT.json',report);assert r.returncode==0,name
 print(json.dumps(dict(completed=name)),flush=True)
try:
 generation=[]
 received=json.loads((P/'RECEPTION.json').read_bytes())
 for path in [C/received['generation']['report']]:
  g=json.loads(path.read_bytes())
  if g['status']=='passed' and all(sha(C/row['path'])==row['sha256'] for row in g['sources']) and sha(C/g['configuration']['path'])==g['configuration']['sha256']:generation.append((g,path))
 assert len(generation)==1;g,gp=generation[0];assert g['installed'] and g['inputsUnchanged'] and not g['stubInDex']
 selected={row['class']:C/row['generatedPath'] for row in g['generated']}
 host=json.loads((P/'HOST-EDIT.json').read_bytes());hp=C/host['path'];assert sha(hp)==host['afterSha256']
 before=(P/'before-production'/host['path']).read_bytes();after=hp.read_bytes()
 old=b'invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->beforeSelect(I)V'
 new=old.replace(b'->beforeSelect(',b'->restoreSelection(')
 assert before.count(old)==1 and before.replace(old,new)==after,'Host bytes differ outside exact one invoke'
 assert host['invokeWordsBefore']==host['invokeWordsAfter']==1 and host['localsBefore']==host['localsAfter']==2
 d=definition(after);selected[d['owner']]=hp
 definitions={};hostInputs={}
 for i,path in enumerate((R/'target/decoded').glob('smali*/**/*.smali'),1):
  raw=path.read_bytes();d=definition(raw);assert d['owner'] not in definitions,d['owner'];definitions[d['owner']]=d;hostInputs[str(path)]=hashlib.sha256(raw).hexdigest()
  if i%3000==0:print(json.dumps(dict(hostDefinitionsRead=i)),flush=True)
 report['actualTargetDefinitions']=len(definitions)
 for owner,path in selected.items():definitions[owner]=definition(path.read_bytes())
 with zipfile.ZipFile(tools['android']) as archive:
  count=0
  for name in archive.namelist():
   if name.endswith('.class'):
    d=contract(archive.read(name));assert d['owner'] not in definitions,'Actual target/SDK owner collision '+d['owner'];definitions[d['owner']]=d;count+=1
 report['sdkDefinitions']=count
 result=check(definitions,{owner:None for owner in selected});save(W/'SDK-ACTUAL-HOST-ABI.json',result)
 assert not result['errors'] and not result['unresolvedInheritedMembers'],'Selected closure/host ABI rejected'
 save(W/'ACTUAL-HOST-INPUTS.json',hostInputs)
 node=next(n for n in ast.walk(ast.parse((P/'support/verify_release.py').read_bytes())) if isinstance(n,ast.FunctionDef) and n.name=='canonical_class')
 ns=dict(re=re,parse_methods=parse_methods,outside_methods=outside_methods);exec(compile(ast.Module(body=[node],type_ignores=[]),'pinned-debug-only-canonical','exec'),ns)
 canonical=lambda b:ns['canonical_class'](b,lambda text,sig:(canonical_smali(text),None),canonical_smali)
 for owner,path in selected.items():
  dest=W/'smali'/(owner[1:-1]+'.smali');dest.parent.mkdir(parents=True,exist_ok=True);shutil.copyfile(path,dest)
 run('compile-drivers',[tools['javac'],'--release','8','-encoding','UTF-8','-proc:none','-cp',tools['apktool'],'-d',W/'driver',P/'support/CandidateAssembler.java',C/'.tools/app-enhance/scripts/RuntimeDex.java'])
 cp=os.pathsep.join(map(str,[tools['apktool'],W/'driver']))
 run('assemble-host-union-api28',[tools['java'],'-cp',cp,'CandidateAssembler',W/'smali',W/'candidate-host.dex'])
 assert dex_types(W/'candidate-host.dex')[0]==set(selected)
 run('readback-host-union',[tools['java'],'-cp',cp,'RuntimeDex',W/'candidate-host.dex',W/'readback'])
 source=(C/'.tools/app-enhance/scripts/RuntimeDex.java').read_text(encoding='utf-8')
 assert source.count('public final class RuntimeDex')==1
 source=source.replace('public final class RuntimeDex','public final class HostRuntimeDex').replace('Baksmali.disassembleDexFile(dex, new File(args[1]), 1, new BaksmaliOptions());','BaksmaliOptions options = new BaksmaliOptions(); options.localsDirective = true; Baksmali.disassembleDexFile(dex, new File(args[1]), 1, options);')
 assert 'options.localsDirective = true' in source
 (W/'HostRuntimeDex.java').write_text(source,encoding='utf-8')
 run('compile-host-reader',[tools['javac'],'--release','8','-encoding','UTF-8','-proc:none','-cp',tools['apktool'],'-d',W/'driver',W/'HostRuntimeDex.java'])
 run('readback-host-locals',[tools['java'],'-cp',cp,'HostRuntimeDex',W/'candidate-host.dex',W/'readback-locals'])
 rb={definition(path.read_bytes())['owner']:path for path in (W/'readback').rglob('*.smali')};assert set(rb)==set(selected)
 for owner,path in selected.items():
  readback=(W/'readback-locals'/(owner[1:-1]+'.smali')) if path==hp else rb[owner]
  assert canonical(path.read_bytes())==canonical(readback.read_bytes()),owner
 assert all(sha(Path(path))==digest for path,digest in hostInputs.items()),'Actual target changed during host validation'
 report.update(status='passed',sourceGeneration=str(gp.relative_to(R)),sourceGenerationSha256=sha(gp),selectedClasses=len(selected),generatedClasses=len(g['generated']),hostClasses=1,exactSingleHostInvokeChange=True,parameterWordChecks=True,strictDebugOnlyReadbackEqual=True,assembledDexSha256=sha(W/'candidate-host.dex'),actualTargetUnchangedDuringValidation=True)
except BaseException as error:report.update(status='failed',failure=repr(error));raise
finally:save(W/'REPORT.json',report)
print(json.dumps({k:report[k] for k in ['status','selectedClasses','assembledDexSha256','strictDebugOnlyReadbackEqual']}),flush=True)
