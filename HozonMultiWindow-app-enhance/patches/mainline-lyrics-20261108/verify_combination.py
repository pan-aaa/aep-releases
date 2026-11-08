"""Check production closure, real ABI, method boundaries and preserved baseline; no app execution."""
from pathlib import Path
import argparse, hashlib, json, os, shutil, subprocess, sys, tempfile, zipfile
HERE=Path(__file__).resolve().parent
PROJECT=HERE.parents[1]
THIRD=PROJECT.parent/'specs/enhancement-roadmap/parallel-20261107/third-party-lyrics/implementation-20261108'
sys.path[:0]=[str(PROJECT/'scripts'),str(THIRD)]
from release_contract import require,sha,current_inputs,method_delta,outside_methods
from smali_static_checks import definition,check
from platform_abi import contract
from regenerate_logging import dex_types

parser=argparse.ArgumentParser();parser.add_argument('generation');args=parser.parse_args()
generation_path=PROJECT/args.generation
generation=json.loads(generation_path.read_text(encoding='utf-8'))
require(generation['status']=='passed' and generation['installed'],'Generation not installed')
hosts=json.loads((HERE/'hosts.json').read_text(encoding='utf-8'))['hosts']
baseline=json.loads((HERE/'baseline.json').read_text(encoding='utf-8'))
current=current_inputs();old=baseline['decoded']
allowed={item['path'] for item in hosts}|{item['path'][len('target/decoded/'):] for item in generation['generated']}|{
    'res/layout/dock_card_item_media.xml','res/layout/dock_card_media_cover_or_lyric.xml'}
changed={p for p in old.keys()|current.keys() if old.get(p)!=current.get(p)}
require(changed<=allowed and old.keys()<=current.keys(),'Unexpected production change/removal')
require(all(sha(PROJECT/p)==s for p,s in baseline['java'].items()),'Existing feature Java changed')
for item in hosts:
    before=(PROJECT/item['beforeFile']).read_bytes();after=(PROJECT/'target/decoded'/item['path']).read_bytes()
    require(sha(PROJECT/'target/decoded'/item['path'])==item['afterSha256'],'Host changed since merge')
    require(method_delta(before,after)==item['methods'] and outside_methods(before)==outside_methods(after),'Method boundary mismatch')
for item in generation['generated']:
    require(sha(PROJECT/item['path'])==item['sha256']==sha(PROJECT/item['generatedPath']),'Generated file mismatch')
work=Path(tempfile.mkdtemp(prefix='mainline-lyrics-check-',dir=PROJECT/'.work'))
for name in ['logs','driver','assembly-src','assembled','resources','tmp','home']: (work/name).mkdir()
tools={key:Path(value['path']) for key,value in generation['tools'].items()}
for key,path in tools.items():require(sha(path)==generation['tools'][key]['sha256'],'Tool changed')
env=os.environ.copy()
for name in ['JAVA_TOOL_OPTIONS','_JAVA_OPTIONS','JDK_JAVA_OPTIONS','CLASSPATH']:env.pop(name,None)
env.update({'JAVA_TOOL_OPTIONS':'-Djava.io.tmpdir='+str(work/'tmp')+' -Duser.home='+str(work/'home')+' -XX:-UsePerfData',
            'TMP':str(work/'tmp'),'TEMP':str(work/'tmp'),'PYTHONDONTWRITEBYTECODE':'1'})
report={'status':'failed','generationReport':str(generation_path),'generationSha256':sha(generation_path),'commands':[],
        'runtime':'unverified','unitTestsRun':False,'work':str(work)}
def run(label,argv):
    args=list(map(str,argv));p=subprocess.run(args,cwd=work,env=env,capture_output=True)
    for suffix,raw in [('stdout',p.stdout),('stderr',p.stderr)]: (work/'logs'/(label+'.'+suffix+'.txt')).write_bytes(raw)
    report['commands'].append({'label':label,'argv':args,'exitCode':p.returncode})
    require(p.returncode==0,label+' failed; '+str(work/'logs'))
try:
    platform={}
    with zipfile.ZipFile(tools['android']) as z:
        for name in z.namelist():
            if name.endswith('.class'):
                obj=contract(z.read(name));platform[obj['owner']]=obj
    all_classes={}
    for folder in (PROJECT/'target/decoded').glob('smali*'):
        for p in folder.rglob('*.smali'):
            obj=definition(p.read_bytes());require(obj['owner'] not in all_classes,'Duplicate production class');all_classes[obj['owner']]=obj
    selected={item['class']:None for item in generation['generated']}
    for item in hosts:
        owner=definition((PROJECT/'target/decoded'/item['path']).read_bytes())['owner']
        selected[owner]=[m['signature'] for m in item['methods']]
    report['staticChecks']=check({**platform,**all_classes},selected)
    require(not report['staticChecks']['errors'] and not report['staticChecks']['unresolvedInheritedMembers'],'Combined ABI/register checks failed')
    for item in generation['generated']:
        source=PROJECT/item['path'];dest=work/'assembly-src'/(item['class'][1:-1]+'.smali');dest.parent.mkdir(parents=True,exist_ok=True);shutil.copyfile(source,dest)
    for item in hosts:
        source=PROJECT/'target/decoded'/item['path'];owner=definition(source.read_bytes())['owner'];dest=work/'assembly-src'/(owner[1:-1]+'.smali');dest.parent.mkdir(parents=True,exist_ok=True);shutil.copyfile(source,dest)
    run('compile-assembler',[tools['javac'],'-encoding','UTF-8','--release','8','-proc:none','-cp',tools['apktool'],'-d',work/'driver',THIRD/'CandidateAssembler.java'])
    cp=os.pathsep.join(map(str,[tools['apktool'],work/'driver']))
    run('assemble-production-methods',[tools['java'],'-cp',cp,'CandidateAssembler',work/'assembly-src',work/'assembled/candidate.dex'])
    owners,_=dex_types(work/'assembled/candidate.dex');require(owners==set(selected),'Assembled closure differs')
    cfg=json.loads((PROJECT/'metadata/local-tools.json').read_text(encoding='utf-8'))
    aapt=Path(cfg['sdk'])/'build-tools'/cfg['buildTools']/'aapt2.exe'
    for name in ['dock_card_item_media.xml','dock_card_media_cover_or_lyric.xml']:
        run('compile-'+name,[aapt,'compile',PROJECT/'target/decoded/res/layout'/name,'-o',work/'resources'])
    require(current_inputs()==current,'Production inputs changed during audit')
    old_features=[p for p in old if p.startswith(('smali_classes3/com/hozonauto/multiwindow/collection/','smali_classes3/com/hozonauto/multiwindow/ui/'))]
    require(all(old[p]==current[p] for p in old_features),'Existing feature output changed')
    report.update({'status':'passed','classCount':len(owners),'generatedClasses':len(generation['generated']),
       'hostCount':len(hosts),'hostMethodCount':sum(len(h['methods']) for h in hosts),'preservedFiles':len(old)-len(changed & old.keys()),
       'changedFiles':sorted(changed),'existingFeatureClassesUnchanged':old_features,'inputsUnchanged':True,
       'candidateDexSha256':sha(work/'assembled/candidate.dex')})
finally:
    path=work/'report.json';path.write_text(json.dumps(report,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
    (HERE/'verification.json').write_text(json.dumps({'status':report['status'],'report':str(path),'sha256':sha(path),'runtime':'unverified'},indent=2)+'\n',encoding='utf-8')
    print(json.dumps({'status':report['status'],'report':str(path),'staticCounts':report.get('staticChecks',{}).get('counts')},ensure_ascii=False))
