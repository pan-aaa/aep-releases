from pathlib import Path
import json,hashlib,subprocess,os,sys
ROOT=Path(__file__).resolve().parents[2]
P=Path(__file__).resolve().parent
sys.path.insert(0,str(ROOT/'scripts'))
from regenerate_logging import TOOL_HASHES
from release_contract import require
from smali_static_checks import definition,check
sha=lambda p:hashlib.sha256(p.read_bytes()).hexdigest()
cfg=json.loads((ROOT/'metadata/local-tools.json').read_text('utf-8'))
baseline=ROOT/'.work/feature-generation-08psqlzt'
old=json.loads((baseline/'report.json').read_text('utf-8'))
require(old['status']=='passed','Baseline generation not passed')
for item in old['generated']:
 path=ROOT/item['path'] if 'path' in item else None
# Compile against the actual previously generated feature classes and the actual SDK.
jdk=Path(cfg['jdk'])
tools={'java':jdk/'bin/java.exe','javac':jdk/'bin/javac.exe','android':Path(cfg['androidJar']),'d8':Path(cfg['sdk'])/'build-tools'/cfg['buildTools']/'lib/d8.jar','apktool':ROOT/cfg['apktoolJar']}
for key,path in tools.items():require(sha(path)==TOOL_HASHES[key],'Tool drift: '+key)
rel=Path('com/hozonauto/netahome/dockcard/media/LyricHost.java')
input_record=json.loads((P/'INPUT.json').read_text('utf-8'))
require(sha(ROOT/'target/java'/rel)==input_record['sha256'],'Production drift')
import tempfile
work=Path(tempfile.mkdtemp(prefix='verification-',dir=P))
for name in ['classes','dex','smali','logs','empty-sourcepath','tmp']:(work/name).mkdir()
env=os.environ.copy()
for key in ['JAVA_TOOL_OPTIONS','_JAVA_OPTIONS','JDK_JAVA_OPTIONS','CLASSPATH']:env.pop(key,None)
env.update({'JAVA_TOOL_OPTIONS':'-Djava.io.tmpdir='+str(work/'tmp')+' -XX:-UsePerfData','PYTHONDONTWRITEBYTECODE':'1'})
report={'status':'running','commands':[],'productionChanged':False,'runtimeVerified':False,'unitTestsRun':False}
def run(label,args):
 r=subprocess.run([str(x) for x in args],cwd=ROOT,env=env,capture_output=True)
 for suffix,value in [('stdout',r.stdout),('stderr',r.stderr)]:(work/'logs'/(label+'.'+suffix+'.txt')).write_bytes(value)
 report['commands'].append({'label':label,'exitCode':r.returncode,'argv':[str(x) for x in args]})
 (P/'VERIFICATION.json').write_text(json.dumps(report,ensure_ascii=False,indent=2),encoding='utf-8')
 require(r.returncode==0,label+' failed')
classpath=os.pathsep.join(map(str,[tools['android'],baseline/'classes',baseline/'stub-classes']))
run('compile',[tools['javac'],'-encoding','UTF-8','--release','8','-proc:none','-sourcepath',work/'empty-sourcepath','-cp',classpath,'-d',work/'classes',P/'java'/rel])
classes=sorted((work/'classes').rglob('*.class'))
run('d8',[tools['java'],'-cp',tools['d8'],'com.android.tools.r8.D8','--min-api','28','--lib',tools['android'],'--classpath',baseline/'classes','--classpath',baseline/'stub-classes','--output',work/'dex',*classes])
cp=os.pathsep.join(map(str,[tools['apktool'],baseline/'driver']))
run('readback',[tools['java'],'-cp',cp,'RuntimeDex',work/'dex/classes.dex',work/'smali'])
smalis=list((work/'smali').rglob('*.smali'))
parsed={definition(p.read_bytes())['owner']:definition(p.read_bytes()) for p in smalis}
expected={'Lcom/hozonauto/netahome/dockcard/media/LyricHost;','Lcom/hozonauto/netahome/dockcard/media/LyricHost$Rebind;'}
require(set(parsed)==expected,'Unexpected class scope')
# The existing nested Rebind class is included by javac; compare it to the pinned baseline.
import ast
from release_contract import canonical_class
sys.path.insert(0,str(ROOT/cfg['toolRoot']/'scripts'))
from aep_runtime import canonical_smali
baseline_config=json.loads((ROOT/'metadata/build-baseline.json').read_text('utf-8'))
node=next(n for n in ast.parse(baseline_config['normalizedSource']).body if isinstance(n,ast.FunctionDef) and n.name=='normalized')
import re
exec(compile(ast.Module(body=[node],type_ignores=[]),'pinned-normalizer','exec'))
for path in smalis:
 if path.name=='LyricHost$Rebind.smali':
  original=ROOT/'target/decoded/smali_classes3'/path.relative_to(work/'smali')
  require(canonical_class(path.read_bytes(),normalized,canonical_smali)==canonical_class(original.read_bytes(),normalized,canonical_smali),'Rebind semantic drift')
contracts={}
for path in (baseline/'smali').rglob('*.smali'):
 obj=definition(path.read_bytes());contracts[obj['owner']]=obj
result=check({**contracts,**parsed},{owner:None for owner in parsed})
report['staticCheck']=result
require(not result['errors'],'Static DEX instructions failed')
report.update({'status':'passed','classes':len(classes),'dexSha256':sha(work/'dex/classes.dex'),'candidateSha256':sha(P/'java'/rel),'baselineGenerationReportSha256':sha(baseline/'report.json'),'boundary':'SDK compile, D8, final DEX readback and instruction checks only; no runtime or complete ABI assembly claim.'})
require(sha(ROOT/'target/java'/rel)==input_record['sha256'],'Production changed')
(P/'VERIFICATION.json').write_text(json.dumps(report,ensure_ascii=False,indent=2),encoding='utf-8')
print(json.dumps({'status':report['status'],'classes':len(classes),'staticCheck':result},ensure_ascii=False))
