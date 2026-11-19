"""本地唯一完整发行入口；保留原前置检查与全部 build_aep 阶段。"""
import os, sys, json, subprocess, hashlib, argparse
from pathlib import Path
from datetime import datetime
ROOT = Path(__file__).resolve().parent.parent
assert Path.cwd() == ROOT
assert not sys.flags.optimize, '禁止 -O，必须保留断言'
from release_contract import (load_plan, located, verify_versions, check_changes,
                              check_historical_hosts, check_feature_generation)
parser=argparse.ArgumentParser(description=__doc__)
parser.add_argument('--plan',default='metadata/release-plan.json')
parser.add_argument('--verify-existing-audit', help='原构建成功但最终核验失败的审计目录；不重新构建')
parser.add_argument('--verification-freeze', help='经审查的仅核验修复冻结收据')
cli=parser.parse_args()
if cli.verify_existing_audit or cli.verification_freeze:
 if not (cli.verify_existing_audit and cli.verification_freeze):
  parser.error('同成品续验必须同时提供原审计目录和新核验冻结')
 from reverify_release import run
 sys.exit(run(cli.verify_existing_audit,cli.verification_freeze,cli.plan))
plan_path,plan,history=load_plan(cli.plan)
config = json.loads((ROOT/'metadata/local-tools.json').read_text(encoding='utf-8'))
assert Path(sys.executable).resolve() == Path(config['python']).resolve(), '请使用配置的固定 Python'
now = datetime.now().astimezone()
AUDIT = ROOT/'.work'/('release-'+now.strftime('%Y%m%dT%H%M%S%f')[:-3])
assert AUDIT.parent == ROOT/'.work'
AUDIT.mkdir()
sha = lambda p: hashlib.sha256(p.read_bytes()).hexdigest()
baseline = json.loads((ROOT/'metadata/build-baseline.json').read_text(encoding='utf-8'))
pre = baseline['preflight']
toolroot = ROOT/config['toolRoot']
assert (ROOT/'.local/app-enhance-signing.keystore').is_file()
assert sha(ROOT/'.local/app-enhance-signing.keystore') == pre['keystoreSha256']
assert sha(toolroot/'assets/platform-public.pem') == pre['platformPublicKeySha256']
assert sha(toolroot/'assets/platform-config.json') == pre['platformConfigSha256']
profile_bytes = (ROOT/'.local/aep/author-profile.json').read_bytes()
profile = json.loads(profile_bytes)
assert profile['author']['name'] == pre['authorDisplayName'] == 'Pan'
assert profile['author']['id'] == 'muwindown'
assert sha(ROOT/'.local/aep/author-profile.json') == pre['authorProfileSha256']
legacy_profile = profile_bytes.replace(b'"name": "Pan"', b'"name": "muwindown"')
assert hashlib.sha256(legacy_profile).hexdigest() == pre['legacyAuthorProfileSha256'] == '7074b57c5e236cb8ca81ceab622c9b9878b0f14d1980f9e587f7761d9eb89871', '仅允许已授权的显示名变化；公钥/id及其他字段必须保持原样'
assert sha(ROOT/config['apktoolJar']) == config['apktoolSha256']
meta = json.loads((ROOT/'metadata/aep.json').read_text(encoding='utf-8'))
assert meta['compatibility'] == pre['compatibility']
assert meta['enhancementId'] == pre['enhancementId'] and meta['activationMode'] == 'vin'
verify_versions(plan,meta)
assert sha(ROOT/'input/original.apk') == meta['compatibility']['stockApkSha256']
dep = json.loads((ROOT/'metadata/logging-generation-dependencies.json').read_text(encoding='utf-8'))
gen = located(plan['loggingGeneration']['directory'])
assert sha(gen/'report.json') == plan['loggingGeneration']['reportSha256']
r = json.loads((gen/'report.json').read_text(encoding='utf-8'))
assert len(r['dex_classes']) == 5 and all(c['exit_code'] == 0 for c in r['commands'])
assert r['inputs_unchanged'] and not r['stub_in_dex']
assert not r['added_classes_vs_manifest'] and not r['removed_classes_vs_manifest']
assert all(i['byte_equal'] for i in r['differences'])
for k in ('unresolved_host_to_logger_members','dex_unresolved_types'): assert not r[k]
for k in ('missing_logger_classes','unresolved_local_or_receiver_members','unresolved_external_classes'): assert not r['new_closure'][k]
checks = []
for i in dep['sources']:
 p=ROOT/i['path']; assert sha(p)==i['sha256'] and p.stat().st_size==i['size_bytes']
for i in dep['generated_smali']:
 p=ROOT/i['path']; generated=gen/'smali/classes'/p.relative_to(ROOT/'target/decoded/smali_classes2')
 assert sha(p)==i['sha256'] and p.read_bytes()==generated.read_bytes()
 checks.append({'path':i['path'],'sha256':sha(p),'generatedByteEqual':True})
changed=check_changes(plan,history)
feature_generation=check_feature_generation(plan)
protected,host_overlays=check_historical_hosts(plan)
for p in (ROOT/'input/original.apk',ROOT/'metadata/aep.json',plan_path,ROOT/'metadata/local-tools.json',located(plan['featureGeneration']['report']),gen/'report.json'):
 protected[str(p)]=sha(p)
for p in list((ROOT/'scripts').glob('*.py'))+[ROOT/'metadata/build-baseline.json',ROOT/'metadata/logging-generation-dependencies.json']:
 protected[str(p)]=sha(p)
# Protect every build input and authoritative feature source against concurrent edits.
for i in feature_generation['sources']+feature_generation['generated']:
 p=located(i['path']); protected[str(p)]=sha(p)
for p in (ROOT/'target/decoded').rglob('*'):
 if p.is_file() and not any(x in {'build','dist','__pycache__'} for x in p.relative_to(ROOT/'target/decoded').parts): protected[str(p)]=sha(p)
for name in ('temp','java-home','cache','home'): (AUDIT/name).mkdir()
env=os.environ.copy()
for key in ('TMP','TEMP','TMPDIR'): env[key]=str(AUDIT/'temp')
for key in ('HOME','USERPROFILE','ANDROID_USER_HOME','ANDROID_SDK_HOME'): env[key]=str(AUDIT/'home')
for key in ('XDG_CACHE_HOME','LOCALAPPDATA','APPDATA','PYTHONPYCACHEPREFIX'): env[key]=str(AUDIT/'cache')
jdk=Path(config['jdk']); sdk=Path(config['sdk']); bt=sdk/'build-tools'/config['buildTools']
env.update({'JAVA_HOME':str(jdk),'ANDROID_HOME':str(sdk),'ANDROID_SDK_ROOT':str(sdk),'PYTHONDONTWRITEBYTECODE':'1','PYTHONUTF8':'1','JAVA_TOOL_OPTIONS':'-Djava.io.tmpdir='+str(AUDIT/'temp')+' -Duser.home='+str(AUDIT/'java-home')+' -Dfile.encoding=UTF-8 -XX:-UsePerfData -Xms32m -Xmx512m','AEP_JAVA':str(jdk/'bin/java.exe'),'AEP_JAVAC':str(jdk/'bin/javac.exe'),'AEP_KEYTOOL':str(jdk/'bin/keytool.exe')})
env['PATH']=os.pathsep.join([str(jdk/'bin'),str(bt),str(Path(config['python']).parent),env.get('PATH','')])
for key in ('_JAVA_OPTIONS','JDK_JAVA_OPTIONS','CLASSPATH'): env.pop(key,None)
versions={}
for label,command in [('python',[config['python'],'-B','--version']),('java',[env['AEP_JAVA'],'-version']),('javac',[env['AEP_JAVAC'],'-version']),('aapt',[str(bt/'aapt.exe'),'version']),('apksigner',[str(bt/'apksigner.bat'),'version']),('apktool',[env['AEP_JAVA'],'-jar',str(ROOT/config['apktoolJar']),'--version'])]:
 result=subprocess.run(command,cwd=ROOT,env=env,capture_output=True)
 versions[label]={'command':command,'exitCode':result.returncode,'output':(result.stdout+result.stderr).decode('utf-8',errors='replace')}
 assert result.returncode==0
versions['sdkSourceProperties']=(bt/'source.properties').read_text(encoding='utf-8')
(AUDIT/'tool-versions.json').write_text(json.dumps({'at':datetime.now().astimezone().isoformat(timespec='milliseconds'),'sysExecutable':sys.executable,'resolvedPython':str(Path(sys.executable).resolve()),'pythonVersion':sys.version,'versions':versions},ensure_ascii=False,indent=2),encoding='utf-8')
from smali_static_checks import definition,check
static_collection={}
for directory in (ROOT/'target/decoded').glob('smali*'):
 if directory.is_dir():
  for p in directory.rglob('*.smali'):
   item=definition(p.read_bytes()); assert item['owner'] not in static_collection; static_collection[item['owner']]=item
checked={i['class']:None for i in feature_generation['generated']}
for i in plan['allowedChanges']:
 if i['path'].endswith('.smali') and i['beforeSha256'] is not None:
  item=definition((ROOT/'target/decoded'/i['path']).read_bytes()); checked[item['owner']]={m['signature'] for m in i['methods']}
static_result=check(static_collection,checked)
(AUDIT/'static-checks.json').write_text(json.dumps(static_result,ensure_ascii=False,indent=2),encoding='utf-8')
assert not static_result['errors'], '静态检查失败，见 static-checks.json'
(AUDIT/'integration-result.json').write_text(json.dumps({'at':datetime.now().astimezone().isoformat(timespec='milliseconds'),'generation':str(gen),'featureGeneration':plan['featureGeneration'],'commands':r['commands'],'fiveClasses':checks,'protectedHashes':protected,'historicalSixHostSnapshotsUnchanged':True,'authorizedHostOverlays':host_overlays,'exactAllowedInputChanges':changed,'staticChecks':static_result},ensure_ascii=False,indent=2),encoding='utf-8')
now=datetime.now().astimezone()
build_id='multiwindow-05.33.33-'+now.strftime('%Y%m%d-%H%M%S%f')[:-3]
command=[config['python'],'-X','utf8','-B',str(toolroot/'scripts/build_aep.py')]+baseline['command'][2:]
replacements={'--build-id':build_id,'--build-time':now.strftime('%Y-%m-%d %H:%M:%S'),'--target':history['target'],'--apktool-jar':str(ROOT/config['apktoolJar']),'--java':env['AEP_JAVA'],'--javac':env['AEP_JAVAC'],'--apksigner':str(bt/'apksigner.bat'),'--aapt':str(bt/'aapt.exe'),'--zipalign':str(bt/'zipalign.exe'),'--output-dir':str(ROOT/'out'),'--work-dir':str(ROOT/'.work')}
assert history['target']=='ep32-2.0.0'
for flag,value in replacements.items(): command[command.index(flag)+1]=value
command += ['--platform-config',str(toolroot/'assets/platform-config.json')]
before={p.name:{'size':p.stat().st_size,'mtimeNs':p.stat().st_mtime_ns} for p in (ROOT/'out').iterdir() if p.is_file()}
keys=set(pre['environment'])|{'PATH','AEP_JAVA','AEP_JAVAC','AEP_KEYTOOL','TMP','TEMP','TMPDIR','HOME','USERPROFILE','ANDROID_USER_HOME','ANDROID_SDK_HOME','XDG_CACHE_HOME','LOCALAPPDATA','APPDATA','PYTHONDONTWRITEBYTECODE','PYTHONUTF8','PYTHONPYCACHEPREFIX','JAVA_TOOL_OPTIONS'}
inv={'startedAt':now.isoformat(timespec='milliseconds'),'cwd':str(ROOT),'buildId':build_id,'releasePlan':cli.plan,'releasePlanSha256':sha(plan_path),'command':command,'environment':{k:env[k] for k in keys},'outBefore':before,'identityPreflight':'既有公钥/配置/profile/keystore摘要连续；最终签名和作者配对由完整入口验证','protectedHashes':protected,'cleanup':'retained','sysExecutable':sys.executable,'resolvedPython':str(Path(sys.executable).resolve())}
with (AUDIT/'invocation.json').open('x',encoding='utf-8') as f: json.dump(inv,f,ensure_ascii=False,indent=2)
print(now.isoformat(timespec='milliseconds')+' 唯一完整入口 '+build_id+' 审计 '+str(AUDIT),flush=True)
with (AUDIT/'build-console.log').open('xb') as output:
 result=subprocess.run(command,cwd=ROOT,env=env,stdout=output,stderr=subprocess.STDOUT)
artifacts=[{'path':str(p),'sha256':sha(p),'size':p.stat().st_size} for p in (ROOT/'out').iterdir() if p.is_file() and p.name not in before]
unchanged=all((ROOT/'out'/n).stat().st_size==i['size'] and (ROOT/'out'/n).stat().st_mtime_ns==i['mtimeNs'] for n,i in before.items())
report={'endedAt':datetime.now().astimezone().isoformat(timespec='milliseconds'),'buildId':build_id,'exitCode':result.returncode,'artifacts':artifacts,'historicalOutUnchanged':unchanged,'protectedHostsUnchanged':all(sha(Path(p))==v for p,v in protected.items()),'cleanup':'retained','cleanupRetried':False,'entryRerun':False,'runtimeVerified':False}
(AUDIT/'build-result.json').write_text(json.dumps(report,ensure_ascii=False,indent=2),encoding='utf-8')
print(json.dumps(report,ensure_ascii=False,indent=2),flush=True)
if result.returncode: sys.exit(result.returncode)
assert unchanged and report['protectedHostsUnchanged']
with (AUDIT/'verify-console.log').open('xb') as output:
 verified=subprocess.run([config['python'],'-X','utf8','-B',str(ROOT/'scripts/verify_release.py'),str(AUDIT)],cwd=ROOT,env=env,stdout=output,stderr=subprocess.STDOUT)
(AUDIT/'entry-result.json').write_text(json.dumps({'at':datetime.now().astimezone().isoformat(timespec='milliseconds'),'buildId':build_id,'buildExitCode':result.returncode,'finalVerificationExitCode':verified.returncode,'exitCode':verified.returncode,'cleanup':'retained','runtimeVerified':False},ensure_ascii=False,indent=2),encoding='utf-8')
print(datetime.now().astimezone().isoformat(timespec='milliseconds')+' 最终验证 exitCode='+str(verified.returncode)+' 审计 '+str(AUDIT),flush=True)
sys.exit(verified.returncode)
