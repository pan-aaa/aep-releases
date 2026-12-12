"""本地唯一完整发行入口；保留原前置检查与全部 build_aep 阶段。"""
import os, sys, json, subprocess, hashlib, argparse
from pathlib import Path
from datetime import datetime
ROOT = Path(__file__).resolve().parent.parent
assert Path.cwd() == ROOT
assert not sys.flags.optimize, '禁止 -O，必须保留断言'
from release_contract import (load_plan, located, verify_versions, check_changes,
                              check_historical_hosts, check_feature_generation, check_logging_generation,
                              compare_profile_classes, plan_profile, current_inputs, comparison_record_path)
from source_layout import java_sources
from sr_read_only_inputs import resolve_inputs
from reference_inputs import resolve_inputs as resolve_reviewed_inputs
import legacy121_release
parser=argparse.ArgumentParser(description=__doc__)
parser.add_argument('--plan',default='metadata/release-plan.json')
parser.add_argument('--collect-accepted',type=Path,help='Post-acceptance four-file collection only; no build or verification')
parser.add_argument('--classify-physical',type=Path,help='Fixed accepted SR060000 physical classification only; never verified CURRENT or ledger')
parser.add_argument('--collection-acceptance-sha256')
parser.add_argument("--profile", help="Finite full/sr/music selection; prepare with the original scope_source first")
parser.add_argument('--producer-contract',type=Path)
parser.add_argument('--producer-contract-sha256')
parser.add_argument('--resume-isolation-handoff', type=Path)
parser.add_argument('--handoff-request-sha256')
parser.add_argument('--handoff-audit', type=Path)
parser.add_argument('--verify-existing-audit', help='原构建成功但最终核验失败的审计目录；不重新构建')
parser.add_argument('--verification-freeze', help='经审查的仅核验修复冻结收据')
from isolation_entry import entry_preflight, entry_authority_arguments, forwarded_arguments
if any(x.split('=',1)[0] in ('--collect-accepted','--classify-physical','--collection-acceptance-sha256') for x in sys.argv[1:]):
 isolation_expected,remaining={"mode":"collection-only","authority_path":None,"authority_sha":None},sys.argv[1:]
else:
 isolation_expected,remaining=entry_authority_arguments(sys.argv[1:])
cli=parser.parse_args(remaining)
from scope_source import profile_selection, profile_name
if cli.profile is not None: profile_name(cli.profile)
if cli.collect_accepted or cli.classify_physical or cli.collection_acceptance_sha256:
 if bool(cli.collect_accepted)==bool(cli.classify_physical) or not cli.collection_acceptance_sha256: parser.error("Choose exactly one collection disposition with external accepted record and fixed SHA")
 if cli.profile is not None or cli.producer_contract or cli.producer_contract_sha256 or cli.resume_isolation_handoff or cli.handoff_request_sha256 or cli.handoff_audit or cli.verify_existing_audit or cli.verification_freeze or '--plan' in remaining or any(x.startswith('--plan=') for x in remaining): parser.error("Collection conflicts with build/verify/profile/plan arguments")
 if isolation_expected["mode"]!="collection-only": parser.error("Collection uses its external acceptance, never a release/verification authority")
 from package_lifecycle import collect_accepted, collect_physical_sr060000
 operation=collect_accepted if cli.collect_accepted else collect_physical_sr060000
 acceptance=cli.collect_accepted if cli.collect_accepted else cli.classify_physical
 print(json.dumps(operation(ROOT,acceptance,cli.collection_acceptance_sha256),ensure_ascii=False,indent=2))
 sys.exit(0)
from package_lifecycle import guard_managed_writer
managed_writer_guard=guard_managed_writer(ROOT)
if cli.resume_isolation_handoff:
 if cli.profile is not None: parser.error("Resume uses its fixed handoff profile; do not override with --profile")
 from verification_handoff import resume_verification
 if isolation_expected["mode"]!="required" or not cli.handoff_audit or not cli.handoff_request_sha256:
  parser.error("Handoff resume requires audit, request SHA and required verification authority")
 sys.exit(resume_verification(ROOT,cli.handoff_audit,cli.resume_isolation_handoff,cli.handoff_request_sha256,
                              isolation_expected["authority_path"],isolation_expected["authority_sha"]))
if cli.handoff_audit or cli.handoff_request_sha256: parser.error("Incomplete handoff resume arguments")
input_isolation=entry_preflight(ROOT,"release",**isolation_expected)
if input_isolation:
 from verification_handoff import parent_release
 release_approval,release_facts=parent_release(ROOT,isolation_expected["authority_path"],isolation_expected["authority_sha"])
if cli.verify_existing_audit or cli.verification_freeze:
 if not (cli.verify_existing_audit and cli.verification_freeze):
  parser.error('同成品续验必须同时提供原审计目录和新核验冻结')
 from reverify_release import run
 sys.exit(run(cli.verify_existing_audit,cli.verification_freeze,cli.plan))
plan_path,plan,history=load_plan(cli.plan)
legacy121_build=legacy121_release.is_legacy121(plan)
materialized=legacy121_release.materialized_input(plan) if legacy121_build else None
decoded_root=materialized['decodedRoot'] if materialized else ROOT/'target/decoded'
metadata_input=materialized['metadataPath'] if materialized else ROOT/'metadata/aep.json'
if legacy121_build:
 profile_selection(ROOT,cli.profile,legacy121_selection=plan['selection'])
else:
 profile_selection(ROOT,cli.profile,plan_path=cli.plan,config_path="metadata/feature-generation.json")
inputs=(resolve_reviewed_inputs(ROOT,"release",isolation_expected["authority_path"],isolation_expected["authority_sha"],history["apk"],previous_apk_path=plan.get("previousApkPath"),plan=plan) if input_isolation else resolve_inputs(plan,history))
profile_id=plan_profile(plan)
profile_build=profile_id!='full'
config = json.loads((ROOT/'metadata/local-tools.json').read_text(encoding='utf-8'))
assert Path(sys.executable).resolve() == Path(config['python']).resolve(), '请使用配置的固定 Python'
producer_contract=None
if input_isolation:
 from verification_handoff import producer_module
 if not cli.producer_contract or not cli.producer_contract_sha256:
  parser.error('Required isolation needs independently pinned producer output contract')
 output_module=producer_module(ROOT,release_approval)
 producer_contract=output_module.load_contract(ROOT,cli.producer_contract,cli.producer_contract_sha256,
                                               release_approval,release_facts,fresh=True)
elif cli.producer_contract or cli.producer_contract_sha256:
 parser.error('Legacy cannot consume producer output contract')
if legacy121_build:
 assert input_isolation is not None and isolation_expected["mode"]=="required"
 assert producer_contract is not None
now = datetime.now().astimezone()
if legacy121_build:
 now=datetime.fromisoformat(plan['declaredBuildTime'])
 assert now.tzinfo is not None and now.utcoffset().total_seconds()==8*60*60
AUDIT = Path(producer_contract['audit']) if producer_contract else ROOT/'.work'/('release-'+now.strftime('%Y%m%dT%H%M%S%f')[:-3])
assert AUDIT.parent == ROOT/'.work'
AUDIT.mkdir()
sha = lambda p: hashlib.sha256(p.read_bytes()).hexdigest()
if legacy121_build:
 compatibility=legacy121_release.compatibility_evidence(plan)
 pre=compatibility['preflight']
 expected_compatibility=compatibility['compatibility']
 command_source=compatibility['command']
else:
 baseline=json.loads((ROOT/'metadata/build-baseline.json').read_text(encoding='utf-8'))
 pre=baseline['preflight']
 expected_compatibility=pre['compatibility']
toolroot = ROOT/config['toolRoot']
assert inputs['keystore'].is_file()
assert sha(inputs['keystore']) == pre['keystoreSha256']
assert sha(toolroot/'assets/platform-public.pem') == pre['platformPublicKeySha256']
assert sha(toolroot/'assets/platform-config.json') == pre['platformConfigSha256']
if legacy121_build:
 assert history['aep']['authorKeyFingerprint'] == pre['authorKeyFingerprint']
 assert history['runtime']['signature']['certificateSha256'] == [pre['certificateSha256']]
 assert inputs['previousApk'].stat().st_size == plan['comparisonBaseline']['apk']['size']
profile_bytes = inputs['authorProfile'].read_bytes()
profile = json.loads(profile_bytes)
assert profile['author']['name'] == pre['authorDisplayName'] == 'Pan'
assert profile['author']['id'] == 'muwindown'
assert sha(inputs['authorProfile']) == pre['authorProfileSha256']
legacy_profile = profile_bytes.replace(b'"name": "Pan"', b'"name": "muwindown"')
assert hashlib.sha256(legacy_profile).hexdigest() == pre['legacyAuthorProfileSha256'] == '7074b57c5e236cb8ca81ceab622c9b9878b0f14d1980f9e587f7761d9eb89871', '仅允许已授权的显示名变化；公钥/id及其他字段必须保持原样'
assert sha(ROOT/config['apktoolJar']) == config['apktoolSha256']
meta = json.loads(metadata_input.read_text(encoding='utf-8'))
assert meta['compatibility'] == expected_compatibility
assert meta['enhancementId'] == (plan['enhancementId'] if (profile_build or legacy121_build) else pre['enhancementId']) and meta['activationMode'] == 'vin'
if not profile_build and not legacy121_build:
 assert meta['enhancementId'] == pre['enhancementId'] and meta['activationMode'] == 'vin'
verify_versions(plan,meta)
if legacy121_build:
 assert meta['compatibility'] == expected_compatibility
else:
 assert sha(inputs['original']) == meta['compatibility']['stockApkSha256']
if profile_build and not legacy121_build:
 assert sha(inputs['previousApk']) == history['sha256'] and inputs['previousApk'].stat().st_size == history['filesize']
if legacy121_build:
 assert inputs['previousApk'].stat().st_size == plan['comparisonBaseline']['apk']['size']
dep = json.loads((ROOT/'metadata/logging-generation-dependencies.json').read_text(encoding='utf-8'))
gen = located(plan['loggingGeneration']['directory'])
assert sha(gen/'report.json') == plan['loggingGeneration']['reportSha256']
r = check_logging_generation(plan)
assert len(r['dex_classes']) == 5 and all(c['exit_code'] == 0 for c in r['commands'])
assert r['inputs_unchanged'] and not r['stub_in_dex']
assert not r['added_classes_vs_manifest'] and not r['removed_classes_vs_manifest']
assert all(i['byte_equal'] for i in r['differences'])
for k in ('unresolved_host_to_logger_members','dex_unresolved_types'): assert not r[k]
for k in ('missing_logger_classes','unresolved_local_or_receiver_members','unresolved_external_classes'): assert not r['new_closure'][k]
checks = []
for i in dep['sources']:
 p=located(i['path']); assert sha(p)==i['sha256'] and p.stat().st_size==i['size_bytes']
for i in dep['generated_smali']:
 p=located(i['path']); generated=gen/'smali/classes'/Path(i['path']).relative_to('target/decoded/smali_classes2')
 assert sha(p)==i['sha256'] and p.read_bytes()==generated.read_bytes()
 checks.append({'path':i['path'],'sha256':sha(p),'generatedByteEqual':True})
current_map=current_inputs(decoded_root)
changed=check_changes(plan,history,current_map,decoded_root=decoded_root if legacy121_build else None)
oem_comparison=(legacy121_release.validate_oem_selection(ROOT,plan,current_map,phase='release') if legacy121_build else None)
feature_generation=check_feature_generation(plan)
protected,host_overlays=check_historical_hosts(plan)
if input_isolation: protected.update(input_isolation["protected"])
for p in (inputs['original'],metadata_input,plan_path,ROOT/'metadata/local-tools.json',located(plan['featureGeneration']['report']),gen/'report.json'):
 protected[str(p)]=sha(p)
protected_project_files=list((ROOT/'scripts').glob('*.py'))+[ROOT/'metadata/logging-generation-dependencies.json',ROOT/'metadata/source-layout.json',ROOT/'metadata/feature-profiles.json',ROOT/'metadata/profile-source-inventory.json']+java_sources("all")
if legacy121_build:
 protected_project_files += [Path(compatibility['preflightPath']),Path(compatibility['metadataPath'])]
else:
 protected_project_files.append(ROOT/'metadata/build-baseline.json')
for p in protected_project_files:
 protected[str(p)]=sha(p)
# Protect every build input and authoritative feature source against concurrent edits.
for i in feature_generation['sources']+feature_generation['generated']:
 p=located(i['path']); protected[str(p)]=sha(p)
for p in decoded_root.rglob('*'):
 if p.is_file() and not any(x in {'build','dist','__pycache__'} for x in p.relative_to(decoded_root).parts): protected[str(p)]=sha(p)
if profile_build or legacy121_build:
 prior_record=inputs.get('previousRecord') or comparison_record_path(plan)
 for p in [inputs['keystore'],inputs['authorProfile'],inputs['previousApk'],prior_record]+list((toolroot/'scripts').glob('*'))+list((toolroot/'assets').rglob('*')):
  if p.is_file(): protected[str(p)]=sha(p)
# The author key is consumed by the pinned AEP tool only; its public key pairing is verified there.
if producer_contract:
 protected[str(cli.producer_contract)]=cli.producer_contract_sha256
 protected[producer_contract['review']['path']]=producer_contract['review']['sha256']
 protected[producer_contract['framework']['path']]=producer_contract['framework']['sha256']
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
static_bytes={}
for directory in decoded_root.glob('smali*'):
 if directory.is_dir():
  for p in directory.rglob('*.smali'):
   item=definition(p.read_bytes()); assert item['owner'] not in static_collection; static_collection[item['owner']]=item
   static_bytes[item['owner']]=p
checked={i['class']:None for i in feature_generation['generated']}
for i in plan['allowedChanges']:
 if i['path'].endswith('.smali') and i['beforeSha256'] is not None and i['afterSha256'] is not None:
  source_path=decoded_root/i['path'].removeprefix('target/decoded/')
  item=definition(source_path.read_bytes())
  checked[item['owner']]=(None if legacy121_build else {m['signature'] for m in i['methods']})
static_result=check(static_collection,checked)
static_result['profile']=compare_profile_classes(plan,static_bytes,lambda path: path.read_bytes())
(AUDIT/'static-checks.json').write_text(json.dumps(static_result,ensure_ascii=False,indent=2),encoding='utf-8')
assert not static_result['errors'], '静态检查失败，见 static-checks.json'
(AUDIT/'integration-result.json').write_text(json.dumps({'at':datetime.now().astimezone().isoformat(timespec='milliseconds'),'generation':str(gen),'featureGeneration':plan['featureGeneration'],'commands':r['commands'],'fiveClasses':checks,'protectedHashes':protected,'historicalSixHostSnapshotsUnchanged':True,'authorizedHostOverlays':host_overlays,'exactAllowedInputChanges':changed,'oemSelectionComparison':oem_comparison,'incrementalComparison':{'role':'accepted-enhanced-to-candidate','record':str(inputs.get('previousRecord') or comparison_record_path(plan)) if legacy121_build else history['id'],'changedInputs':len(changed)},'staticChecks':static_result},ensure_ascii=False,indent=2),encoding='utf-8')
now=datetime.now().astimezone()
build_prefix={'full':'multiwindow-05.33.33-','sr-sample':'multiwindow-sr-sample-05.33.33-','music-enhancement':'multiwindow-music-05.33.33-'}[profile_id]
build_id=build_prefix+now.strftime('%Y%m%d-%H%M%S%f')[:-3]
if producer_contract: build_id=producer_contract['buildId']
if legacy121_build:
 assert build_id==plan['buildId'] and build_id!=history['id']
from package_lifecycle import bind_build
bind_build(ROOT,build_id)
if legacy121_build:
 assert Path(command_source[0]).resolve()==Path(config['python']).resolve()
 assert Path(command_source[1]).resolve()==(toolroot/'scripts/build_aep.py').resolve()
 command=[config['python'],'-X','utf8','-B',str(toolroot/'scripts/build_aep.py')]+command_source[2:]
else:
 command=[config['python'],'-X','utf8','-B',str(toolroot/'scripts/build_aep.py')]+baseline['command'][2:]
replacements={'--decoded':str(decoded_root),'--metadata':str(metadata_input),'--original-apk':str(inputs['original']),
              '--build-id':build_id,'--build-time':now.strftime('%Y-%m-%d %H:%M:%S'),'--target':history['target'],
              '--apktool-jar':str(ROOT/config['apktoolJar']),'--java':env['AEP_JAVA'],'--javac':env['AEP_JAVAC'],
              '--apksigner':str(bt/'apksigner.bat'),'--aapt':str(bt/'aapt.exe'),'--zipalign':str(bt/'zipalign.exe'),
              '--output-dir':str(ROOT/'out'),'--work-dir':str(ROOT/'.work')}
if legacy121_build:
 assert history['target']==plan['comparisonBaseline']['releaseTarget']=='stock-30814'
else:
 assert history['target']=='ep32-2.0.0'
for flag,value in replacements.items(): command[command.index(flag)+1]=value
if command.count('--platform-config')==1:
 command[command.index('--platform-config')+1]=str(toolroot/'assets/platform-config.json')
else:
 assert command.count('--platform-config')==0
 command += ['--platform-config',str(toolroot/'assets/platform-config.json')]
if profile_build or legacy121_build:
 for flag,value in [('--author-key',inputs['authorKey']),('--author-profile',inputs['authorProfile']),
                    ('--existing-keystore',inputs['keystore'])]:
  if command.count(flag)==1: command[command.index(flag)+1]=str(value)
  else:
   assert command.count(flag)==0
   command += [flag,str(value)]
if producer_contract:
 command[command.index('--work-dir')+1]=str(AUDIT/'build-work')
 command[command.index('--original-apk')+1]=str(inputs['original'])
 for flag,value in [('--author-key',inputs['authorKey']),('--author-profile',inputs['authorProfile']),
                    ('--existing-keystore',inputs['keystore'])]:
  if flag in command: command[command.index(flag)+1]=str(value)
  else: command += [flag,str(value)]
 command += ['--sign-work-dir',str(AUDIT/'sign-work'),'--producer-receipt',str(AUDIT/'producer-output.json'),
             '--producer-contract-sha256',cli.producer_contract_sha256,
             '--framework-source',producer_contract['framework']['path'],
             '--framework-sha256',producer_contract['framework']['sha256']]
 if legacy121_build:
  if '--producer-contract' not in command:
   command += ['--producer-contract',str(cli.producer_contract)]
  resource_path=inputs['legacy121Resources']
  authorized_resource,resource_sha=legacy121_release.require_authorized_input(
      resource_path,phase='release',workspace=ROOT)
  assert authorized_resource==resource_path and resource_sha==inputs['legacy121ResourcesSha256']
  command += ['--legacy121-profile','full' if profile_id=='full' else 'sr',
              '--legacy121-maintenance-root',str(legacy121_release.MAINTENANCE_ROOT),
              '--legacy121-resources-sha256',resource_sha]
 prior_record=inputs.get('previousRecord') or comparison_record_path(plan)
 for p in (inputs['keystore'],inputs['authorProfile'],inputs['previousApk'],prior_record):
  protected[str(p)]=sha(p)
before={p.name:{'size':p.stat().st_size,'mtimeNs':p.stat().st_mtime_ns} for p in (ROOT/'out').iterdir() if p.is_file()}
keys=set(pre['environment'])|{'PATH','AEP_JAVA','AEP_JAVAC','AEP_KEYTOOL','TMP','TEMP','TMPDIR','HOME','USERPROFILE','ANDROID_USER_HOME','ANDROID_SDK_HOME','XDG_CACHE_HOME','LOCALAPPDATA','APPDATA','PYTHONDONTWRITEBYTECODE','PYTHONUTF8','PYTHONPYCACHEPREFIX','JAVA_TOOL_OPTIONS'}
inv={'startedAt':now.isoformat(timespec='milliseconds'),'cwd':str(ROOT),'buildId':build_id,'releasePlan':cli.plan,'releasePlanSha256':sha(plan_path),'command':command,'environment':{k:env[k] for k in keys},'outBefore':before,'inputIsolation':input_isolation,'identityPreflight':'既有公钥/配置/profile/keystore摘要连续；最终签名和作者配对由完整入口验证','protectedHashes':protected,'cleanup':'retained','sysExecutable':sys.executable,'resolvedPython':str(Path(sys.executable).resolve())}
if producer_contract: inv['producerOutputContract']={'path':str(cli.producer_contract),'sha256':cli.producer_contract_sha256}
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
if input_isolation:
 from verification_handoff import write_request
 handoff=write_request(ROOT,AUDIT,isolation_expected["authority_path"],isolation_expected["authority_sha"])
 print(json.dumps(handoff,ensure_ascii=False,indent=2),flush=True)
 sys.exit(75)  # Build succeeded; independent verification review is pending, no rebuild.
with (AUDIT/'verify-console.log').open('xb') as output:
 verified=subprocess.run([config['python'],'-X','utf8','-B',str(ROOT/'scripts/verify_release.py'),str(AUDIT)]+forwarded_arguments(input_isolation),cwd=ROOT,env=env,stdout=output,stderr=subprocess.STDOUT)
(AUDIT/'entry-result.json').write_text(json.dumps({'at':datetime.now().astimezone().isoformat(timespec='milliseconds'),'buildId':build_id,'buildExitCode':result.returncode,'finalVerificationExitCode':verified.returncode,'exitCode':verified.returncode,'cleanup':'retained','runtimeVerified':False},ensure_ascii=False,indent=2),encoding='utf-8')
print(datetime.now().astimezone().isoformat(timespec='milliseconds')+' 最终验证 exitCode='+str(verified.returncode)+' 审计 '+str(AUDIT),flush=True)
sys.exit(verified.returncode)
