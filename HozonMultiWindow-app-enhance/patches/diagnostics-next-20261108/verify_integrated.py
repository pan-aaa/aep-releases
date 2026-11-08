"""Verify real combined production ABI and assemble its generated closure and touched hosts."""
from pathlib import Path
import json
import os
import shutil
import subprocess
import sys
import tempfile
import zipfile

HERE=Path(__file__).resolve().parent
ROOT=HERE.parents[1]
SUPPORT=ROOT.parent/'specs/enhancement-roadmap/parallel-20261107/third-party-lyrics/implementation-20261108'
sys.path[:0]=[str(ROOT/'scripts'),str(SUPPORT)]
from release_contract import read_json,sha,require
from regenerate_logging import TOOL_HASHES,dex_types
from smali_static_checks import definition,check
from platform_abi import contract

require(len(sys.argv)==2,'Pass the completed current feature generation report')
generation=ROOT/sys.argv[1]
features=read_json(generation)
require(features['status']=='passed' and features['installed'] and features['inputsUnchanged'],'Feature generation failed')
cfg=read_json(ROOT/'metadata/local-tools.json')
require(Path(sys.executable).resolve()==Path(cfg['python']).resolve(),'Use fixed Python')
work=Path(tempfile.mkdtemp(prefix='diagnostics-integration-check-',dir=ROOT/'.work'))
for name in ['smali','driver','logs','tmp','home']:(work/name).mkdir()
report={'status':'failed','featureReport':sys.argv[1],'featureReportSha256':sha(generation),'commands':[],
        'unitTestsRun':False,'runtimeVerified':False,'productionWrites':False}
selected={item['class']:None for item in features['generated']}
paths={item['path'] for item in features['generated']}
for item in read_json(ROOT/'metadata/logging-generation-dependencies.json')['generated_smali']:
    path=ROOT/item['path'];selected[definition(path.read_bytes())['owner']]=None;paths.add(item['path'])
for host in read_json(HERE/'INTEGRATION.json')['hostMethods']:
    path=ROOT/'target/decoded'/host['path']
    owner=definition(path.read_bytes())['owner']
    selected.setdefault(owner,set()).update(item['method'] for item in host['methods'])
    paths.add('target/decoded/'+host['path'])
watched={p:sha(ROOT/p) for p in paths}
env=os.environ.copy()
for name in ['JAVA_TOOL_OPTIONS','_JAVA_OPTIONS','JDK_JAVA_OPTIONS','CLASSPATH']:env.pop(name,None)
env['JAVA_TOOL_OPTIONS']='-Djava.io.tmpdir='+str(work/'tmp')+' -Duser.home='+str(work/'home')+' -XX:-UsePerfData'
def run(label,args):
    args=list(map(str,args));p=subprocess.run(args,cwd=work,env=env,capture_output=True)
    (work/'logs'/(label+'.stdout.txt')).write_bytes(p.stdout);(work/'logs'/(label+'.stderr.txt')).write_bytes(p.stderr)
    report['commands'].append({'label':label,'argv':args,'exitCode':p.returncode})
    require(p.returncode==0,'Verification command failed: '+label)
try:
    java=Path(cfg['jdk'])/'bin/java.exe';javac=Path(cfg['jdk'])/'bin/javac.exe';android=Path(cfg['androidJar']);apktool=ROOT/cfg['apktoolJar']
    for name,path in [('java',java),('javac',javac),('android',android),('apktool',apktool)]:
        require(sha(path)==TOOL_HASHES[name],'Tool changed: '+name)
    collection={}
    for folder in (ROOT/'target/decoded').glob('smali*'):
        for path in folder.rglob('*.smali'):
            parsed=definition(path.read_bytes());require(parsed['owner'] not in collection,'Duplicate owner');collection[parsed['owner']]=parsed
    with zipfile.ZipFile(android) as archive:
        for name in archive.namelist():
            if name.endswith('.class'):
                parsed=contract(archive.read(name));collection.setdefault(parsed['owner'],parsed)
    report['staticChecks']=check(collection,selected)
    require(not report['staticChecks']['errors'] and not report['staticChecks']['unresolvedInheritedMembers'],'Combined platform/host ABI check failed')
    for relative in paths:
        path=ROOT/relative;owner=definition(path.read_bytes())['owner'];destination=work/'smali'/(owner[1:-1]+'.smali')
        destination.parent.mkdir(parents=True,exist_ok=True);shutil.copyfile(path,destination)
    assembler=SUPPORT/'CandidateAssembler.java'
    run('compile-assembler',[javac,'--release','8','-encoding','UTF-8','-cp',apktool,'-d',work/'driver',assembler])
    run('assemble-integrated-smali',[java,'-cp',os.pathsep.join(map(str,[apktool,work/'driver'])),'CandidateAssembler',work/'smali',work/'combined.dex'])
    require(dex_types(work/'combined.dex')[0]==set(selected),'Assembled closure differs')
    require(all(sha(ROOT/p)==h for p,h in watched.items()),'Production changed during verification')
    report.update({'status':'passed','checkedClasses':len(selected),'assembledDexSha256':sha(work/'combined.dex'),'inputs':watched})
finally:
    result=work/'report.json';result.write_text(json.dumps(report,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
    pointer={'status':report['status'],'report':result.relative_to(ROOT).as_posix(),'sha256':sha(result)}
    (HERE/'verification.json').write_text(json.dumps(pointer,indent=2)+'\n',encoding='utf-8')
    print(json.dumps(pointer))
