"""Actual SDK/host ABI and isolated selected closure assembly, with strict debug-only readback."""
from pathlib import Path
import ast,hashlib,json,os,re,shutil,subprocess,sys,zipfile
P=Path(__file__).resolve().parent;R=P.parent.parent;C=R
A=R/'patches/oem-coldstart-compat-20261119/author-r3'
O=R/'patches/selected-observation-lifecycle-candidate-20261112-r2'
W=P/'validation'
assert not W.exists(),'Do not overwrite prior candidate evidence'
W.mkdir()
for name in ['logs','driver','smali','readback','tmp','home']:(W/name).mkdir()
sys.path[:0]=[str(C/'scripts'),str(O/'support')]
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
report=dict(candidateNotInstalled=False,sourceBinding='C03 formal production generated closure and three installed modified host classes; validation read-only',status='running',unitTestsRun=False,applicationSimulated=False,fullApkBuilt=False,deviceOperations=0,productionWrites=False,runtimeVerified=False,commands=[])
env=os.environ.copy()
for key in ['JAVA_TOOL_OPTIONS','_JAVA_OPTIONS','JDK_JAVA_OPTIONS','CLASSPATH']:env.pop(key,None)
env.update(TEMP=str(W/'tmp'),TMP=str(W/'tmp'),TMPDIR=str(W/'tmp'),PYTHONDONTWRITEBYTECODE='1',JAVA_TOOL_OPTIONS='-Djava.io.tmpdir='+str(W/'tmp')+' -Duser.home='+str(W/'home')+' -XX:-UsePerfData')
def run(name,args):
    args=list(map(str,args));result=subprocess.run(args,cwd=W,env=env,capture_output=True,creationflags=subprocess.CREATE_NO_WINDOW,timeout=360)
    for ext,data in [('stdout',result.stdout),('stderr',result.stderr)]:(W/'logs'/(name+'.'+ext+'.txt')).write_bytes(data)
    report['commands'].append(dict(label=name,argv=args,exitCode=result.returncode));save(W/'REPORT.json',report)
    assert result.returncode==0,name
    print(json.dumps(dict(completed=name)),flush=True)
try:
    gp=R/'.work/feature-generation-pyuo0b52/report.json'
    assert sha(gp)=='233fc12845ff9fa4611fbd8953fc7dd092a6f67c20ed06e5b64966835a800dd0'
    generation=json.loads(gp.read_bytes())
    assert generation['status']=='passed' and generation['installed'] is True
    assert generation['inputsUnchanged'] and not generation['stubInDex']
    assert all(sha(R/row['path'])==row['sha256'] for row in generation['sources'])
    assert sha(R/generation['configuration']['path'])==generation['configuration']['sha256']
    selected={row['class']:R/row['generatedPath'] for row in generation['generated']}
    hostOwners=set()
    candidateSeal=json.loads((A/'SOURCE-SEAL.json').read_bytes())
    assert sha(A/'SOURCE-SEAL.json')=='76e59a9059be1e77dfefb9ab23b28745cdaea41c453a72396b31125c6ab29d6d'
    assert len(candidateSeal['hostClosure'])==3
    for row in candidateSeal['hostClosure']:
        path=R/row['path'].split('/candidate/',1)[1];assert sha(path)==row['sha256']
        owner=definition(path.read_bytes())['owner'];assert owner not in selected
        selected[owner]=path;hostOwners.add(owner)
    definitions={};hostInputs={}
    for i,path in enumerate((R/'target/decoded').glob('smali*/**/*.smali'),1):
        raw=path.read_bytes();item=definition(raw);assert item['owner'] not in definitions,item['owner'];definitions[item['owner']]=item
        hostInputs[path.relative_to(R).as_posix()]=hashlib.sha256(raw).hexdigest()
        if i%4000==0:print(json.dumps(dict(actualHostDefinitionsRead=i)),flush=True)
    report['actualTargetDefinitions']=len(definitions)
    for owner,path in selected.items():definitions[owner]=definition(path.read_bytes())
    with zipfile.ZipFile(tools['android']) as archive:
        count=0
        for name in archive.namelist():
            if name.endswith('.class'):
                item=contract(archive.read(name));assert item['owner'] not in definitions,'SDK collision '+item['owner'];definitions[item['owner']]=item;count+=1
    report['sdkDefinitions']=count
    result=check(definitions,{owner:None for owner in selected});save(W/'SDK-ACTUAL-HOST-ABI.json',result)
    assert not result['errors'] and not result['unresolvedInheritedMembers'],'Selected closure/host ABI rejected'
    save(W/'ACTUAL-HOST-INPUTS.json',hostInputs)
    canonicalSource=C/'scripts/verify_release.py'
    canonicalTree=ast.parse(canonicalSource.read_bytes())
    nodes=[n for n in canonicalTree.body if isinstance(n,ast.FunctionDef) and n.name in ['canonical_class','normalized']
           or isinstance(n,ast.Assign) and any(isinstance(t,ast.Name) and t.id in ['_const4_literal','_const16_literal'] for t in n.targets)]
    assert len(nodes)==4,'Require exact current strict literal normalizer and canonical class'
    namespace=dict(re=re,parse_methods=parse_methods,outside_methods=outside_methods,
                   _historical_normalized=lambda text,sig:(canonical_smali(text),None))
    exec(compile(ast.Module(body=nodes,type_ignores=[]),str(canonicalSource),'exec'),namespace)
    canonical=lambda data:namespace['canonical_class'](data,namespace['normalized'],canonical_smali)
    report['canonicalSourceSha256']=sha(canonicalSource)
    report['canonicalScope']='Debug directives/labels/field order and exact current production const/4+const/16 numeric spelling only; opcodes/registers/ranges and all other rows retained.'
    for owner,path in selected.items():
        dest=W/'smali'/(owner[1:-1]+'.smali');dest.parent.mkdir(parents=True,exist_ok=True);shutil.copyfile(path,dest)
    driver=C/cfg['toolRoot']/'scripts/RuntimeDex.java'
    run('compile-drivers',[tools['javac'],'--release','8','-encoding','UTF-8','-proc:none','-cp',tools['apktool'],'-d',W/'driver',O/'support/CandidateAssembler.java',driver])
    cp=os.pathsep.join(map(str,[tools['apktool'],W/'driver']))
    run('assemble-selected-union-api28',[tools['java'],'-cp',cp,'CandidateAssembler',W/'smali',W/'candidate-host.dex'])
    assert dex_types(W/'candidate-host.dex')[0]==set(selected)
    run('readback-selected-union',[tools['java'],'-cp',cp,'RuntimeDex',W/'candidate-host.dex',W/'readback'])
    source=driver.read_text(encoding='utf-8');assert source.count('public final class RuntimeDex')==1
    source=source.replace('public final class RuntimeDex','public final class HostRuntimeDex').replace('Baksmali.disassembleDexFile(dex, new File(args[1]), 1, new BaksmaliOptions());','BaksmaliOptions options = new BaksmaliOptions(); options.localsDirective = true; Baksmali.disassembleDexFile(dex, new File(args[1]), 1, options);')
    assert 'options.localsDirective = true' in source
    (W/'HostRuntimeDex.java').write_text(source,encoding='utf-8')
    run('compile-locals-reader',[tools['javac'],'--release','8','-encoding','UTF-8','-proc:none','-cp',tools['apktool'],'-d',W/'driver',W/'HostRuntimeDex.java'])
    run('readback-host-locals',[tools['java'],'-cp',cp,'HostRuntimeDex',W/'candidate-host.dex',W/'readback-locals'])
    readback={definition(path.read_bytes())['owner']:path for path in (W/'readback').rglob('*.smali')};assert set(readback)==set(selected)
    mismatches=[]
    for owner,path in selected.items():
        rb=(W/'readback-locals'/(owner[1:-1]+'.smali')) if owner in hostOwners else readback[owner]
        if canonical(path.read_bytes())!=canonical(rb.read_bytes()):mismatches.append(owner)
    save(W/'READBACK-MISMATCHES.json',mismatches);assert not mismatches,'Strict readback differs'
    assert all(sha(R/path)==digest for path,digest in hostInputs.items()),'Actual production target changed during verification'
    report.update(status='passed',sourceGeneration=str(gp.relative_to(R)),sourceGenerationSha256=sha(gp),
        selectedClasses=len(selected),generatedClasses=len(generation['generated']),hostClasses=len(hostOwners),
        parameterWordChecks=True,strictDebugOnlyReadbackEqual=True,assembledDexSha256=sha(W/'candidate-host.dex'),actualTargetUnchangedDuringValidation=True,
        boundary='Selected generated closure plus changed host classes only, not full APK/AEP. Actual SDK/member resolution and strict static roundtrip do not prove device verification or behavior.')
except BaseException as error:report.update(status='failed',failure=repr(error));raise
finally:save(W/'REPORT.json',report)
print(json.dumps({k:report[k] for k in ['status','selectedClasses','hostClasses','assembledDexSha256','strictDebugOnlyReadbackEqual']}),flush=True)
