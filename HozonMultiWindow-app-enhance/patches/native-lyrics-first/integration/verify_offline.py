"""Compile and statically inspect the strict lifecycle delta; never run application/test code."""
from pathlib import Path
import hashlib, json, os, shutil, subprocess, sys, tempfile, zipfile
ROOT = Path(__file__).resolve().parent
PROJECT = ROOT.parents[2]
SEALED = PROJECT.parent / 'specs/enhancement-roadmap/parallel-20261107/lyrics'
sys.path[:0] = [str(PROJECT / 'scripts'), str(SEALED)]
from regenerate_logging import dex_types, DEX_SYSTEM_ANNOTATIONS
from smali_static_checks import definition, check
from platform_abi import contract
from release_contract import method_delta, outside_methods

def sha(p): return hashlib.sha256(p.read_bytes()).hexdigest()
def require(ok, reason):
    if not ok: raise ValueError(reason)

require(Path(sys.executable).resolve() == Path('E:/WorkBuddy/resources/vendor/python/python.exe').resolve(), 'Pinned Python')
old_path = SEALED / 'compile-1pln8pf3/report.json'
require(sha(old_path) == '02de7685204c64c5ebe0da68fa799468f84623467c6885b5299a3e8d7ed9612f', 'Sealed compile report drift')
old = json.loads(old_path.read_text(encoding='utf-8'))
require(old['status'] == 'passed', 'Sealed compile did not pass')
tools = {name: Path(v['path']) for name, v in old['tools'].items()}
for name, path in tools.items(): require(sha(path) == old['tools'][name]['sha256'], 'Tool drift: '+name)
work = Path(tempfile.mkdtemp(prefix='strict-lifecycle-', dir=PROJECT / '.work'))
for name in ['classes', 'dex', 'smali', 'hosts', 'assembly-src', 'assembled', 'logs', 'tmp', 'user-home', 'empty-sourcepath']:
    (work / name).mkdir()
env = os.environ.copy()
for name in ['JAVA_TOOL_OPTIONS','_JAVA_OPTIONS','JDK_JAVA_OPTIONS','CLASSPATH']: env.pop(name, None)
env.update({'JAVA_TOOL_OPTIONS': '-Djava.io.tmpdir='+str(work/'tmp')+' -Duser.home='+str(work/'user-home')+' -XX:-UsePerfData',
            'TMP':str(work/'tmp'), 'TEMP':str(work/'tmp'), 'PYTHONDONTWRITEBYTECODE':'1'})
sources = sorted((ROOT / 'java').rglob('*.java'))
inputs = {str(p):sha(p) for p in sources + [Path(__file__), ROOT/'prepare_hosts.py', ROOT/'host-patches/manifest.json',
                                         ROOT/'host-baseline-delta.json', ROOT/'qq-source-import.json', old_path]}
report = {'status':'failed', 'scope':'strict lifecycle + metadata/Session fence + conditional NetEase MediaSession transport and binding',
          'unitTestsRun':False, 'applicationExecuted':False, 'productionIntegrated':False, 'runtime':'unverified',
          'tools':old['tools'], 'inputs':inputs, 'commands':[]}
def run(label, args):
    argv = list(map(str,args))
    result = subprocess.run(argv,cwd=work,env=env,capture_output=True)
    (work/'logs'/(label+'.stdout.txt')).write_bytes(result.stdout)
    (work/'logs'/(label+'.stderr.txt')).write_bytes(result.stderr)
    report['commands'].append({'label':label,'argv':argv,'exitCode':result.returncode})
    require(result.returncode == 0, label+' failed; '+str(work/'logs'/(label+'.stderr.txt')))
try:
    preparation = json.loads((ROOT.parent/'preparation.json').read_text(encoding='utf-8'))
    imports = json.loads((ROOT/'qq-source-import.json').read_text(encoding='utf-8'))
    require(sha(Path(imports['report'])) == imports['sha256'], 'QQ report drift')
    for item in imports['files']:
        require(sha(ROOT/item['destination']) == item['sha256'] == sha(Path(item['source'])), 'QQ source drift')
    extra = json.loads((ROOT/'host-patches/manifest.json').read_text(encoding='utf-8'))
    host_contracts = {}; selected = {}; host_delta = []
    for item in preparation['hosts']:
        before = PROJECT/item['beforeFile']; candidate = PROJECT/item['candidateFile']
        require(sha(before) == item['beforeSha256'] and sha(candidate) == item['afterSha256'], 'Host preparation drift')
        require((PROJECT/'target/decoded'/item['path']).read_bytes() == before.read_bytes(), 'Production host drift')
        raw = candidate.read_bytes()
        for edit in extra['methods']:
            if edit['path'] != item['path']: continue
            pre = ROOT/edit['before']; post = ROOT/edit['after']
            require(sha(pre)==edit['beforeSha256'] and sha(post)==edit['afterSha256'], 'Method delta drift')
            require(raw.count(pre.read_bytes())==1, 'Method input mismatch')
            raw = raw.replace(pre.read_bytes(),post.read_bytes())
            inputs[str(pre)] = sha(pre); inputs[str(post)] = sha(post)
        require(outside_methods(raw)==outside_methods(before.read_bytes()), 'Changes outside host methods')
        delta = method_delta(before.read_bytes(),raw)
        require({m['signature'] for m in delta}=={m['signature'] for m in item['methods']}, 'Unexpected host method set')
        obj = definition(raw); owner = obj['owner']; host_contracts[owner]=obj
        selected[owner] = [m['signature'] for m in delta]
        host_delta.append({'path':item['path'],'methods':delta})
        dest = work/'hosts'/(owner[1:-1]+'.smali'); dest.parent.mkdir(parents=True,exist_ok=True); dest.write_bytes(raw)
        inputs[str(before)]=sha(before); inputs[str(candidate)]=sha(candidate)
    run('compile-java',[tools['javac'],'-encoding','UTF-8','--release','8','-proc:none','-sourcepath',work/'empty-sourcepath',
                        '-cp',tools['android'],'-d',work/'classes',*sources])
    classes = sorted((work/'classes').rglob('*.class'))
    run('javap',[tools['javap'],'-p','-s',*classes])
    run('d8',[tools['java'],'-cp',tools['d8'],'com.android.tools.r8.D8','--min-api','28','--lib',tools['android'],
              '--output',work/'dex',*classes])
    driver = old_path.parent/'driver'
    manifest = json.loads((SEALED/'manifest.json').read_text(encoding='utf-8'))
    for name in ['RuntimeDex.class','CandidateAssembler.class']:
        p = driver/name
        artifact = next(a for a in manifest['artifacts'] if (SEALED/a['path']).resolve()==p.resolve())
        require(sha(p)==artifact['sha256'],'Sealed driver drift'); inputs[str(p)]=sha(p)
    cp = os.pathsep.join(map(str,[tools['apktool'],driver]))
    owners=set(); refs=set(); parsed={}
    for dex in sorted((work/'dex').glob('*.dex')):
        defined, referenced = dex_types(dex); require(not owners&defined,'Duplicate DEX types')
        owners |= defined; refs |= referenced
        run('disassemble-'+dex.stem,[tools['java'],'-cp',cp,'RuntimeDex',dex,work/'smali'/dex.stem])
    for p in sorted((work/'smali').rglob('*.smali')):
        obj=definition(p.read_bytes());parsed[obj['owner']]=obj;selected[obj['owner']]=None
    expected={'L'+p.relative_to(work/'classes').as_posix()[:-6]+';' for p in classes}
    require(expected<=owners and owners==set(parsed),'Java/DEX closure mismatch')
    platform={}
    with zipfile.ZipFile(tools['android']) as archive:
        for name in sorted(n for n in archive.namelist() if n.endswith('.class')):
            obj=contract(archive.read(name));platform[obj['owner']]=obj
    require(not refs-owners-set(platform)-DEX_SYSTEM_ANNOTATIONS,'Unresolved Java dependency')
    abi_path=old_path.parent/'host-abi-inputs.json'
    require(sha(abi_path)==old['hostAbiInputs']['sha256'],'Sealed host ABI inventory drift')
    abi=json.loads(abi_path.read_text(encoding='utf-8'));host_abi={}
    approved = json.loads((ROOT/'host-baseline-delta.json').read_text(encoding='utf-8'))
    require(approved['commit'] == '78a1d3f7f74b84a525a44961a1117b5d6a600ce0' and len(approved['files']) == 3,
            'Unexpected baseline delta')
    for item in approved['files']:
        require(abi[item['path']] == item['sealedSha256'], 'Baseline preimage mismatch')
        p=Path(item['path']);relative=p.relative_to(PROJECT.parent).as_posix()
        committed=subprocess.run(['git','show',approved['commit']+':'+relative],cwd=PROJECT.parent,capture_output=True,check=True).stdout
        require(hashlib.sha256(committed).hexdigest()==item['committedBlobSha256'], 'Committed baseline drift')
        require(p.read_bytes().replace(b'\r\n',b'\n')==committed.replace(b'\r\n',b'\n'), 'Uncommitted production delta')
        abi[item['path']] = item['currentSha256']
    report['hostBaselineDelta'] = approved
    for name, digest in abi.items():
        p=Path(name);require(sha(p)==digest,'Production ABI drift: '+name)
        obj=definition(p.read_bytes());host_abi[obj['owner']]=obj
    # Metadata snapshot now reflects directly on the immutable HzMediaInfo parcel.
    parcel=host_abi['Lof/mediaserver/hz/HzMediaInfo;']
    required=['getSourceType()I','getId()Ljava/lang/String;','getTitle()Ljava/lang/String;',
              'getArtist()Ljava/lang/String;','getAlbum()Ljava/lang/String;','getDuration()I']
    require(all(m in parcel['methods'] and 'public' in parcel['methods'][m]['declaration'].split() for m in required),
            'HzMediaInfo public getter ABI')
    report['reflectionContracts']={'Lof/mediaserver/hz/HzMediaInfo;':required}
    report['staticChecks']=check({**platform,**host_abi,**host_contracts,**parsed},selected)
    require(not report['staticChecks']['errors'] and not report['staticChecks']['unresolvedInheritedMembers'],'Static ABI/register gate')
    for folder in [work/'smali',work/'hosts']:
        for p in sorted(folder.rglob('*.smali')):
            obj=definition(p.read_bytes());dest=work/'assembly-src'/(obj['owner'][1:-1]+'.smali')
            dest.parent.mkdir(parents=True,exist_ok=True);shutil.copyfile(p,dest)
    run('assemble-hosts',[tools['java'],'-cp',cp,'CandidateAssembler',work/'assembly-src',work/'assembled/candidate.dex'])
    assembled,_=dex_types(work/'assembled/candidate.dex')
    require(assembled==owners|set(host_contracts),'Assembled class inventory mismatch')
    require(all(sha(Path(p))==digest for p,digest in inputs.items()),'Input drift during verification')
    report.update({'status':'passed','classCount':len(owners),'classes':sorted(owners),'hostDelta':host_delta,
                   'hostAbiInputsVerified':len(abi),'candidateDex':{'path':str(work/'assembled/candidate.dex'),'sha256':sha(work/'assembled/candidate.dex')},
                   'inputsUnchanged':True})
except Exception as error:
    report['error']=str(error)
    raise
finally:
    path=work/'report.json';path.write_text(json.dumps(report,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
    summary={'status':report['status'],'report':str(path),'sha256':sha(path),'classCount':report.get('classCount'),
             'productionIntegrated':False,'runtime':'unverified','error':report.get('error')}
    (ROOT/'verification.json').write_text(json.dumps(summary,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
    print(json.dumps(summary,ensure_ascii=False))
