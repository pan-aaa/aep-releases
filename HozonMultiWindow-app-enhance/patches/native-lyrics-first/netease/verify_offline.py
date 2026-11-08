"""Verify request/replay bridge Java, compile-only ABI, closure and seven exact host method edits."""
from pathlib import Path
import hashlib,json,os,shutil,subprocess,sys,tempfile,zipfile
ROOT=Path(__file__).resolve().parent
PROJECT=ROOT.parents[2]
SEALED=PROJECT.parent/'specs/enhancement-roadmap/parallel-20261107/lyrics'
EVIDENCE=PROJECT/'.work/lyrics-device-20261107T141239/com.netease.cloudmusic.iot'
sys.path[:0]=[str(PROJECT/'scripts'),str(SEALED)]
from regenerate_logging import dex_types,DEX_SYSTEM_ANNOTATIONS
from smali_static_checks import definition,check
from platform_abi import contract
from release_contract import method_delta,outside_methods
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def require(ok,message):
    if not ok:raise ValueError(message)
require(Path(sys.executable).resolve()==Path('E:/WorkBuddy/resources/vendor/python/python.exe').resolve(),'Pinned Python')
old_path=SEALED/'compile-1pln8pf3/report.json'
require(sha(old_path)=='02de7685204c64c5ebe0da68fa799468f84623467c6885b5299a3e8d7ed9612f','Sealed compiler report')
old=json.loads(old_path.read_text(encoding='utf-8'));tools={k:Path(v['path']) for k,v in old['tools'].items()}
for k,p in tools.items():require(sha(p)==old['tools'][k]['sha256'],'Pinned tool: '+k)
patch=json.loads((ROOT/'patch.json').read_text(encoding='utf-8'))
work=Path(tempfile.mkdtemp(prefix='netease-request-',dir=PROJECT/'.work'))
for name in ['stubs','classes','dex','smali','assembly-src','assembled','logs','tmp','user-home','empty-sourcepath']:(work/name).mkdir()
env=os.environ.copy()
for k in ['JAVA_TOOL_OPTIONS','_JAVA_OPTIONS','JDK_JAVA_OPTIONS','CLASSPATH']:env.pop(k,None)
env.update({'TMP':str(work/'tmp'),'TEMP':str(work/'tmp'),'PYTHONDONTWRITEBYTECODE':'1',
            'JAVA_TOOL_OPTIONS':'-Djava.io.tmpdir='+str(work/'tmp')+' -Duser.home='+str(work/'user-home')+' -XX:-UsePerfData'})
sources=sorted((ROOT/'java').rglob('*.java'));stubs=sorted((ROOT/'stubs').rglob('*.java'))
inputs={str(p):sha(p) for p in sources+stubs+[Path(__file__),ROOT/'prepare_patch.py',ROOT/'patch.json',old_path]}
report={'status':'failed','scope':'NetEase request identity, invalidation and cache replay; no reliable playback position/state transport',
        'unitTestsRun':False,'applicationExecuted':False,'installed':False,'playerApkBuilt':False,
        'desktopIntegrated':False,'tools':old['tools'],'inputs':inputs,'commands':[]}
def run(label,args):
    argv=list(map(str,args));r=subprocess.run(argv,cwd=work,env=env,capture_output=True)
    (work/'logs'/(label+'.stdout.txt')).write_bytes(r.stdout);(work/'logs'/(label+'.stderr.txt')).write_bytes(r.stderr)
    report['commands'].append({'label':label,'argv':argv,'exitCode':r.returncode})
    require(r.returncode==0,label+' failed: '+str(work/'logs'/(label+'.stderr.txt')))
try:
    actual_abi={}
    for item in patch['compileOnlyStubs']:
        p=Path(item['host']);require(sha(p)==item['hostSha256'],'Installed ABI evidence changed')
        obj=definition(p.read_bytes());actual_abi[obj['owner']]=obj;inputs[str(p)]=sha(p)
    javac=[tools['javac'],'-encoding','UTF-8','--release','8','-proc:none','-sourcepath',work/'empty-sourcepath']
    run('compile-stubs',[*javac,'-cp',tools['android'],'-d',work/'stubs',*stubs])
    for p in sorted((work/'stubs').rglob('*.class')):
        stub=contract(p.read_bytes());actual=actual_abi[stub['owner']]
        for signature, member in stub['methods'].items():
            if signature.startswith('<'):continue
            require(signature in actual['methods'],'Stub member missing: '+signature)
            flags=actual['methods'][signature]['declaration'].split();stubflags=member['declaration'].split()
            require('public' in flags and ('static' in flags)==('static' in stubflags),'Stub ABI visibility/kind mismatch')
    report['compileOnlyAbiClasses']=sorted(actual_abi)
    run('compile-java',[*javac,'-cp',os.pathsep.join(map(str,[tools['android'],work/'stubs'])),'-d',work/'classes',*sources])
    classes=sorted((work/'classes').rglob('*.class'))
    run('javap',[tools['javap'],'-p','-s',*classes])
    run('d8',[tools['java'],'-cp',tools['d8'],'com.android.tools.r8.D8','--min-api','28','--lib',tools['android'],
              '--classpath',work/'stubs','--output',work/'dex',*classes])
    driver=old_path.parent/'driver';manifest=json.loads((SEALED/'manifest.json').read_text(encoding='utf-8'))
    for name in ['RuntimeDex.class','CandidateAssembler.class']:
        p=driver/name;item=next(x for x in manifest['artifacts'] if (SEALED/x['path']).resolve()==p.resolve())
        require(sha(p)==item['sha256'],'Sealed driver drift');inputs[str(p)]=sha(p)
    cp=os.pathsep.join(map(str,[tools['apktool'],driver]))
    owners=set();refs=set();generated={}
    for p in sorted((work/'dex').glob('*.dex')):
        found,referenced=dex_types(p);require(not owners&found,'Duplicate DEX class');owners|=found;refs|=referenced
        run('disassemble-'+p.stem,[tools['java'],'-cp',cp,'RuntimeDex',p,work/'smali'/p.stem])
    for p in sorted((work/'smali').rglob('*.smali')):
        obj=definition(p.read_bytes());generated[obj['owner']]=obj
        dest=work/'assembly-src'/(obj['owner'][1:-1]+'.smali');dest.parent.mkdir(parents=True,exist_ok=True);shutil.copyfile(p,dest)
    expected={'L'+p.relative_to(work/'classes').as_posix()[:-6]+';' for p in classes}
    require(expected<=owners and owners==set(generated) and not owners&set(actual_abi),'Generated closure/stub exclusion')
    platform={}
    with zipfile.ZipFile(tools['android']) as archive:
        for name in sorted(n for n in archive.namelist() if n.endswith('.class')):
            obj=contract(archive.read(name));platform[obj['owner']]=obj
    require(not refs-owners-set(platform)-set(actual_abi)-DEX_SYSTEM_ANNOTATIONS,'Unresolved generated dependency')
    host_contracts={};selected={owner:None for owner in generated}
    for item in patch['hosts']:
        p=Path(item['source']);require(sha(p)==item['sourceSha256'],'Host source evidence changed')
        inputs[str(p)]=sha(p);before=p.read_bytes();after=before
        for edit in item['methods']:
            pre=ROOT/edit['before'];post=ROOT/edit['after']
            require(sha(pre)==edit['beforeSha256'] and sha(post)==edit['afterSha256'],'Method patch drift')
            require(after.count(pre.read_bytes())==1,'Method patch occurrence')
            after=after.replace(pre.read_bytes(),post.read_bytes());inputs[str(pre)]=sha(pre);inputs[str(post)]=sha(post)
        require(hashlib.sha256(after).hexdigest()==item['candidateSha256'],'Host candidate digest')
        require(outside_methods(before)==outside_methods(after),'Changes outside methods')
        require({x['signature'] for x in method_delta(before,after)}=={x['signature'] for x in item['methods']},'Method set')
        obj=definition(after);host_contracts[obj['owner']]=obj
        selected[obj['owner']]=[x['signature'] for x in item['methods']]
        dest=work/'assembly-src'/(obj['owner'][1:-1]+'.smali');dest.parent.mkdir(parents=True,exist_ok=True);dest.write_bytes(after)
    # Inspect changed host methods against the already recovered nearby ABI, not all player DEX.
    nearby={}
    for p in sorted(EVIDENCE.rglob('*.smali')):
        obj=definition(p.read_bytes());nearby[obj['owner']]=obj;inputs[str(p)]=sha(p)
    report['staticChecks']=check({**platform,**nearby,**actual_abi,**host_contracts,**generated},selected)
    require(not report['staticChecks']['errors'] and not report['staticChecks']['unresolvedInheritedMembers'],'Static method/register gate')
    run('assemble-candidate',[tools['java'],'-cp',cp,'CandidateAssembler',work/'assembly-src',work/'assembled/candidate.dex'])
    assembled,_=dex_types(work/'assembled/candidate.dex')
    require(assembled==owners|set(host_contracts),'Assembly class inventory')
    require(all(sha(Path(p))==digest for p,digest in inputs.items()),'Evidence changed during check')
    report.update({'status':'passed','classCount':len(owners),'classes':sorted(owners),'hostCount':len(host_contracts),'methodCount':patch['methodsChanged'],
                   'candidateDex':{'path':str(work/'assembled/candidate.dex'),'sha256':sha(work/'assembled/candidate.dex')},
                   'stubInGeneratedDex':False,'inputsUnchanged':True,
                   'boundary':'Compiled author closure and exact seven method patches only; original surrounding ABI partly recovered. No full player APK, ART, authorized controller or playback verification.'})
except Exception as error:
    report['error']=str(error);raise
finally:
    p=work/'report.json';p.write_text(json.dumps(report,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
    summary={'status':report['status'],'report':str(p),'sha256':sha(p),'classCount':report.get('classCount'),
             'installed':False,'playerApkBuilt':False,'positionStateImplemented':False,'error':report.get('error')}
    (ROOT/'verification.json').write_text(json.dumps(summary,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
    print(json.dumps(summary,ensure_ascii=False))
