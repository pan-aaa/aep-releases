from pathlib import Path
import json,hashlib,subprocess,os,sys,tempfile
ROOT=Path(__file__).resolve().parents[2];P=Path(__file__).resolve().parent
sys.path.insert(0,str(ROOT/'scripts'))
from regenerate_logging import TOOL_HASHES
from release_contract import require
from smali_static_checks import definition,check
sha=lambda p:hashlib.sha256(p.read_bytes()).hexdigest()
cfg=json.loads((ROOT/'metadata/local-tools.json').read_text('utf-8'));baseline=ROOT/'.work/feature-generation-08psqlzt'
inputs=json.loads((P/'INPUT.json').read_text('utf-8'))['inputs']
for item in inputs:require(sha(ROOT/item['path'])==item['sha256'],'Input drift')
jdk=Path(cfg['jdk']);tools={'java':jdk/'bin/java.exe','javac':jdk/'bin/javac.exe','android':Path(cfg['androidJar']),'d8':Path(cfg['sdk'])/'build-tools'/cfg['buildTools']/'lib/d8.jar','apktool':ROOT/cfg['apktoolJar']}
for key,path in tools.items():require(sha(path)==TOOL_HASHES[key],'Tool drift '+key)
work=Path(tempfile.mkdtemp(prefix='verification-',dir=P))
for name in ['classes','dex','smali','logs','empty-sourcepath','tmp','readback']:(work/name).mkdir()
report={'status':'running','productionChanged':False,'runtimeVerified':False,'unitTestsRun':False,'commands':[],'work':str(work.relative_to(ROOT))}
env=os.environ.copy()
for key in ['JAVA_TOOL_OPTIONS','_JAVA_OPTIONS','JDK_JAVA_OPTIONS','CLASSPATH']:env.pop(key,None)
env['JAVA_TOOL_OPTIONS']='-Djava.io.tmpdir='+str(work/'tmp')+' -XX:-UsePerfData'
def run(label,args):
 r=subprocess.run([str(x) for x in args],cwd=ROOT,env=env,capture_output=True)
 for suffix,value in [('stdout',r.stdout),('stderr',r.stderr)]:(work/'logs'/(label+'.'+suffix+'.txt')).write_bytes(value)
 report['commands'].append({'label':label,'exitCode':r.returncode,'argv':[str(x) for x in args]})
 (P/'VERIFICATION.json').write_text(json.dumps(report,ensure_ascii=False,indent=2),encoding='utf-8')
 require(r.returncode==0,label+' failed')
classpath=os.pathsep.join(map(str,[tools['android'],baseline/'classes',baseline/'stub-classes']))
intro=ROOT/'patches/lyric-intro-status-20261109/java/com/hozonauto/netahome/dockcard/media/LyricHost.java'
sources=[*sorted((P/'java').rglob('*.java')),intro]
run('compile',[tools['javac'],'-encoding','UTF-8','--release','8','-proc:none','-sourcepath',work/'empty-sourcepath','-cp',classpath,'-d',work/'classes',*sources])
classes=sorted((work/'classes').rglob('*.class'))
run('d8',[tools['java'],'-cp',tools['d8'],'com.android.tools.r8.D8','--min-api','28','--lib',tools['android'],'--classpath',baseline/'classes','--classpath',baseline/'stub-classes','--output',work/'dex',*classes])
cp=os.pathsep.join(map(str,[tools['apktool'],baseline/'driver']))
run('readback',[tools['java'],'-cp',cp,'RuntimeDex',work/'dex/classes.dex',work/'smali'])
parsed={}
for path in (work/'smali').rglob('*.smali'):
 obj=definition(path.read_bytes());parsed[obj['owner']]=obj
owners={'L'+p.relative_to(work/'classes').as_posix()[:-6]+';' for p in classes}
require(set(parsed)==owners,'DEX class closure differs')
contracts={}
for path in (baseline/'smali').rglob('*.smali'):
 obj=definition(path.read_bytes());contracts[obj['owner']]=obj
report['staticChecks']=check({**contracts,**parsed},{owner:None for owner in parsed})
require(not report['staticChecks']['errors'],'Instruction check errors')
cp2=os.pathsep.join(map(str,[tools['apktool'],ROOT/'.work/media-integration-check-dayihdxe/driver']))
run('assemble',[tools['java'],'-cp',cp2,'CandidateAssembler',work/'smali',work/'assembled.dex'])
run('assembled-readback',[tools['java'],'-cp',cp,'RuntimeDex',work/'assembled.dex',work/'readback'])
readback={definition(path.read_bytes())['owner'] for path in (work/'readback').rglob('*.smali')}
require(readback==owners,'Assembled class closure differs')
for item in inputs:require(sha(ROOT/item['path'])==item['sha256'],'Production drift')
report.update({'status':'passed','sourceCount':len(sources),'classCount':len(classes),'assembledDexSha256':sha(work/'assembled.dex'),'boundary':'Four source candidates compiled together against actual SDK and frozen feature classes, D8 and isolated assembly; unresolved platform ancestors remain explicitly listed; no full host ABI or ART/device claim.'})
(P/'VERIFICATION.json').write_text(json.dumps(report,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
print(json.dumps({'status':report['status'],'classes':len(classes),'counts':report['staticChecks']['counts'],'unresolved':len(report['staticChecks']['unresolvedInheritedMembers'])}))
