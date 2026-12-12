import ast, os, sys, re, json, zipfile, hashlib, subprocess
from pathlib import Path
from types import SimpleNamespace
from datetime import datetime
ROOT=Path(__file__).resolve().parent.parent
# The direct adapter only locates this one received 121 Full build.
import argparse
_direct_parser=argparse.ArgumentParser(add_help=False)
_direct_parser.add_argument('--direct121-input',type=Path)
_direct_parser.add_argument('--direct121-input-sha256')
_direct_parser.add_argument('--direct121-final-recovery',type=Path)
_direct_parser.add_argument('--direct121-final-recovery-sha256')
_direct_parser.add_argument('--direct131-input',type=Path)
_direct_parser.add_argument('--direct131-input-sha256')
_direct_cli,_direct_remaining=_direct_parser.parse_known_args(sys.argv[1:])
assert bool(_direct_cli.direct121_final_recovery) == bool(_direct_cli.direct121_final_recovery_sha256)
if _direct_cli.direct121_final_recovery:
 assert _direct_cli.direct121_input and not _direct_cli.direct131_input
direct=None
current131=None
if _direct_cli.direct131_input:
 assert not _direct_cli.direct121_input and _direct_cli.direct131_input_sha256 and not _direct_remaining
 assert Path.cwd()==ROOT and not sys.flags.optimize
 isolation_expected={'mode':'direct131'}
 input_isolation=None
 _handoff_cli=SimpleNamespace(profile='full')
elif _direct_cli.direct121_input:
 assert _direct_cli.direct121_input_sha256 and not _direct_remaining
 assert Path.cwd()==ROOT and not sys.flags.optimize
 isolation_expected={'mode':'direct121'}
 input_isolation=None
 _handoff_cli=SimpleNamespace(profile='full')
else:
 from isolation_entry import entry_preflight, entry_authority_arguments
 isolation_expected,remaining=entry_authority_arguments(sys.argv[1:])
 import argparse
 _handoff_parser=argparse.ArgumentParser(description="Original same-artifact verifier; AUDIT plus independently pinned authority required",
                                      usage="%(prog)s AUDIT [--profile full|sr|music] --isolation-mode required --isolation-authority PATH --isolation-authority-sha256 SHA")
 _handoff_parser.add_argument("--profile")
 _handoff_parser.add_argument("--handoff-request",type=Path)
 _handoff_parser.add_argument("--handoff-request-sha256")
 _handoff_cli,remaining=_handoff_parser.parse_known_args(remaining)
 if len(remaining)!=1: raise ValueError("Expected exactly one audit path")
 AUDIT=Path(remaining[0]).resolve()
 assert Path.cwd()==ROOT and AUDIT.parent==ROOT/'.work'
 assert not sys.flags.optimize, '禁止 -O，必须保留断言'
 if isolation_expected["mode"]=="required":
  from verification_handoff import verify_handoff
  if not _handoff_cli.handoff_request or not _handoff_cli.handoff_request_sha256:
   raise ValueError("Required verification needs an independently reviewed same-build handoff")
  input_isolation=verify_handoff(ROOT,AUDIT,_handoff_cli.handoff_request,_handoff_cli.handoff_request_sha256,
                                 isolation_expected["authority_path"],isolation_expected["authority_sha"])["inputIsolation"]
 else:
  if _handoff_cli.handoff_request or _handoff_cli.handoff_request_sha256: raise ValueError("Legacy cannot consume handoff")
  input_isolation=entry_preflight(ROOT,"verification",**isolation_expected)
config=json.loads((ROOT/'metadata/local-tools.json').read_text(encoding='utf-8'))
assert Path(sys.executable).resolve()==Path(config['python']).resolve()
toolroot=ROOT/config['toolRoot']
sys.dont_write_bytecode=True
sys.path.insert(0,str(ROOT/'scripts'))
sys.path.insert(0,str(toolroot/'scripts'))
from snapshot_log_methods import parse_methods
from aep_runtime import DexTools, canonical_smali
from regenerate_logging import smali, closure, PREFIX, dex_types
from release_contract import (load_plan,located,verify_versions,check_changes,check_historical_hosts,
                              check_feature_generation,check_logging_generation,verify_archive_changes,file_map, outside_methods,
                              removed_owners,compare_profile_classes, plan_profile, current_inputs)
from smali_static_checks import definition,check
from sr_read_only_inputs import resolve_inputs
from reference_inputs import resolve_inputs as resolve_reviewed_inputs
import legacy121_release

if _direct_cli.direct131_input:
 from direct131_inputs import load as load_direct131
 current131=load_direct131(_direct_cli.direct131_input,_direct_cli.direct131_input_sha256)
 AUDIT=current131.audit
 inv=current131.execution()
 plan_path=(Path(current131.plan_ref['path']) if getattr(current131,'fresh',False) else current131.path)
 plan,previous=current131.plan,current131.previous
 legacy121_build=False
 baseline=current131.baseline
 normalizer_source=baseline['normalizedSource']
 materialized=None
 decoded_root=(current131.decoded if getattr(current131,'r7',False) else ROOT/'target/decoded')
 metadata_input=(current131.metadata_path if getattr(current131,'r7',False) else ROOT/'metadata/aep.json')
elif _direct_cli.direct121_input:
 from direct121_inputs import load as load_direct121
 if _direct_cli.direct121_final_recovery:
  from l121_ribbon_successor import load_final_recovery
  direct=load_final_recovery(_direct_cli.direct121_input,_direct_cli.direct121_input_sha256,_direct_cli.direct121_final_recovery,_direct_cli.direct121_final_recovery_sha256)
 else:
  direct=load_direct121(_direct_cli.direct121_input,_direct_cli.direct121_input_sha256)
 AUDIT=direct.audit
 inv=direct.execution()
 plan_path,plan,previous=direct.path,direct.plan,direct.previous
 legacy121_build=True
 compatibility=direct.compatibility
 normalizer_source=compatibility['normalizedSource']
 decoded_root=direct.decoded
 metadata_input=Path(direct.binding['metadata']['path'])
 materialized={'decodedRoot':decoded_root,'metadataPath':metadata_input}
 input_isolation={'protected':{direct.binding['previousApk']['path']:direct.binding['previousApk']['sha256']}}
else:
 inv=json.loads((AUDIT/'invocation.json').read_text(encoding='utf-8'))
 plan_path,plan,previous=load_plan(inv['releasePlan'])
 legacy121_build=legacy121_release.is_legacy121(plan)
 if legacy121_build:
  assert input_isolation is not None and isolation_expected['mode']=='required'
  compatibility=legacy121_release.compatibility_evidence(plan)
  normalizer_source=compatibility['normalizedSource']
  materialized=legacy121_release.materialized_input(plan)
  decoded_root=materialized['decodedRoot']
  metadata_input=materialized['metadataPath']
 else:
  baseline=json.loads((ROOT/'metadata/build-baseline.json').read_text(encoding='utf-8'))
  normalizer_source=baseline['normalizedSource']
  materialized=None
  decoded_root=ROOT/'target/decoded'
  metadata_input=ROOT/'metadata/aep.json'


def positive_smali_changes(plan):
    return [i for i in plan['allowedChanges'] if i['path'].endswith('.smali') and i['afterSha256'] is not None]


def canonical_class(data, normalized, canonical_smali):
    # DEX field_idx determines declaration order. Compare complete field blocks,
    # retaining each field's modifiers, type, initializer and annotations.
    owner, methods = parse_methods(data)
    lines = canonical_smali(outside_methods(data)).splitlines()
    remaining, fields, index = [], {}, 0
    while index < len(lines):
        line = lines[index]
        if not line.startswith('.field '):
            assert line != '.end field', ('Orphan field terminator', owner)
            remaining.append(line); index += 1; continue
        declaration = re.match(r'^\.field\s+(?:(?:public|private|protected|static|final|volatile|transient|synthetic|enum)\s+)*([^\s:]+):(\S+)(?:\s+=\s+.+)?$', line)
        assert declaration, ('Invalid field declaration', owner, line)
        key = declaration.group(1) + ':' + declaration.group(2)
        assert key not in fields, ('Duplicate field declaration', owner, key)
        block = [line]; index += 1
        if index < len(lines) and lines[index].startswith('.annotation '):
            depth = 0
            while index < len(lines) and lines[index] != '.end field':
                current = lines[index]
                assert not current.startswith(('.field ', '.class ', '.super ', '.implements ')), ('Unclosed field', owner, key)
                if current.startswith('.annotation '): depth += 1
                if current == '.end annotation': depth -= 1
                assert depth >= 0, ('Invalid field annotation', owner, key)
                block.append(current); index += 1
            assert index < len(lines) and depth == 0, ('Unclosed field annotation', owner, key)
            block.append(lines[index]); index += 1
        fields[key] = tuple(block)
    return owner, (tuple(remaining), fields), {key: normalized(value['text'], key)[0] for key, value in methods.items()}

node=next(n for n in ast.parse(normalizer_source).body if isinstance(n,ast.FunctionDef) and n.name=='normalized')
exec(compile(ast.Module(body=[node],type_ignores=[]),'pinned-release-normalizer','exec'))

# Keep the historical baseline bytes unchanged. Only const/4 spelling changes;
# retain its opcode, register, signed nibble value, and all other normalized rows.
_historical_normalized = normalized
_const4_literal = re.compile(r'^(const/4 [vp][0-9]+, )(-?(?:0x[0-9a-fA-F]+|0|[1-9][0-9]*))$')
_const16_literal = re.compile(r'^(const/16 [vp][0-9]+, )(-?(?:0x[0-9a-fA-F]+|0|[1-9][0-9]*))$')

def normalized(text, signature):
    result, padding = _historical_normalized(text, signature)
    rows = []
    for line in result.splitlines():
        matched = _const4_literal.fullmatch(line)
        if matched:
            literal = matched[2]
            value = int(literal, 16 if '0x' in literal else 10)
            if not -8 <= value <= 7:
                raise ValueError('const/4 literal outside signed nibble: ' + signature)
            line = matched[1] + str(value)
        elif line == 'const/16' or line.startswith('const/16 '):
            matched = _const16_literal.fullmatch(line)
            if not matched:
                raise ValueError('Invalid const/16 literal form: ' + signature)
            literal = matched[2]
            value = int(literal, 16 if '0x' in literal else 10)
            if not -32768 <= value <= 32767:
                raise ValueError('const/16 literal outside signed 16-bit range: ' + signature)
            line = matched[1] + str(value)
        rows.append(line)
    return '\n'.join(rows), padding

from scope_source import profile_selection
r7_adapter=(current131 if current131 and getattr(current131,'r7',False) else direct if direct and getattr(direct,'r7',False) else None)
if current131 and r7_adapter:
 maintained,features,dep=current131.sources(json.loads((ROOT/'out'/(inv['buildId']+'.json')).read_text(encoding='utf-8')))
elif current131:
 features,dep=current131.sources()
elif direct:
 maintained,features,dep=direct.sources(json.loads((ROOT/'out'/(inv['buildId']+'.json')).read_text(encoding='utf-8')))
elif legacy121_build:
 profile_selection(ROOT,_handoff_cli.profile,legacy121_selection=plan['selection'])
else:
 profile_selection(ROOT,_handoff_cli.profile,plan_path=inv['releasePlan'],config_path='metadata/feature-generation.json')
inputs=(current131.inputs if current131 else {'original':Path(direct.binding['stock']['path']),'previousApk':Path(direct.binding['previousApk']['path']),'authorProfile':Path(direct.command['argv'][direct.command['argv'].index('--author-profile')+1])} if direct else (resolve_reviewed_inputs(ROOT,"verification",isolation_expected["authority_path"],isolation_expected["authority_sha"],previous["apk"],previous_apk_path=plan.get("previousApkPath"),plan=plan) if input_isolation else resolve_inputs(plan,previous)))
profile_id=plan_profile(plan)
profile_build=profile_id!='full'

def decoded_file(value):
 if r7_adapter: return r7_adapter.decoded_file(value)
 if direct: return direct.decoded_file(value)
 relative=value.removeprefix('target/decoded/')
 return decoded_root/relative

def reviewed_before_file(row):
 relative=row['path'].removeprefix('target/decoded/')
 binding=current131.preimages[relative]
 assert row['beforeFile']==binding['planPath'] and row['beforeSha256']==binding['sha256']
 path=Path(binding['path'])
 assert path.is_file() and hashlib.sha256(path.read_bytes()).hexdigest()==binding['sha256']
 return path

if current131 and getattr(current131,'fresh',False):
 assert Path(inv['releasePlan']).resolve()==plan_path.resolve()
 assert current131.plan_ref['sha256']==inv['releasePlanSha256']==hashlib.sha256(plan_path.read_bytes()).hexdigest()
 assert json.loads(plan_path.read_text(encoding='utf-8'))==plan
else:
 assert hashlib.sha256(plan_path.read_bytes()).hexdigest()==inv['releasePlanSha256']
for k,v in inv['environment'].items(): os.environ[k]=v
record_path=ROOT/'out'/(inv['buildId']+'.json')
record=json.loads(record_path.read_text(encoding='utf-8'))
if current131 and getattr(current131,'fresh',False):
 assert record['id']==current131.build_id==inv['buildId']
 assert record['buildTime']==current131.build_time
 from aep import aep_name
 fresh_meta=json.loads(current131.metadata_path.read_text(encoding='utf-8'))
 fresh_label=tuple(fresh_meta['offlineAepLabel'][k] for k in ('application','model','productVersion'))
 assert record['aep']['file']==aep_name({'target':plan['target'],'buildTime':current131.build_time},fresh_label)
apk=ROOT/'out'/record['apk']
sha=lambda p:hashlib.sha256(p.read_bytes()).hexdigest()
assert sha(apk)==record['sha256'] and apk.stat().st_size==record['filesize']
VERIFY_AUDIT=(direct.verification_output if direct and getattr(direct,'final_recovery',None) else AUDIT)
if VERIFY_AUDIT != AUDIT: VERIFY_AUDIT.mkdir()
w=VERIFY_AUDIT/'final-extracted'; w.mkdir()
args=SimpleNamespace(java=Path(config['jdk'])/'bin/java.exe',javac=Path(config['jdk'])/'bin/javac.exe',apktool_jar=ROOT/config['apktoolJar'])
tools=DexTools(args,w)
classes,dexes,native={},[],[]
with zipfile.ZipFile(apk) as z:
 assert z.testzip() is None
 assert sorted(i['dex'] for i in record['runtime']['dex'])==sorted(n for n in z.namelist() if re.fullmatch(r'classes\d*\.dex',n))
 for item in record['runtime']['dex']:
  data=z.read(item['dex']); assert hashlib.sha256(data).hexdigest()==item['sha256']
  path=w/item['dex']; path.write_bytes(data)
  output=w/path.stem
  count=tools.disassemble(path,output)
  files=list(output.rglob('*.smali')); defined,_=dex_types(path)
  assert count==len(files)==len(defined)==item['classes']
  assert {parse_methods(f.read_bytes())[0] for f in files}==defined
  for f in files:
   owner,methods=parse_methods(f.read_bytes()); assert owner not in classes
   classes[owner]=(f,methods,item['dex'])
  dexes.append({'dex':item['dex'],'sha256':item['sha256'],'classes':count})
 with zipfile.ZipFile(inputs['original']) as stock:
  for name in stock.namelist():
   if name.startswith('lib/') and name.endswith('.so'):
    digest=hashlib.sha256(z.read(name)).hexdigest()
    assert hashlib.sha256(stock.read(name)).hexdigest()==digest
    native.append({'path':name,'sha256':digest,'originalUnchanged':True})
  for f in (decoded_root/'lib').rglob('*.so'):
   name=f.relative_to(decoded_root).as_posix()
   assert sha(f)==hashlib.sha256(z.read(name)).hexdigest()
if not direct and not current131:
 dep=json.loads((ROOT/'metadata/logging-generation-dependencies.json').read_text(encoding='utf-8'))
 check_logging_generation(plan)
hosts=json.loads((ROOT/'patches/logging-hosts/manifest.json').read_text(encoding='utf-8'))
paths=[decoded_file(i['path']) for i in dep['generated_smali']]+[decoded_file(i['path']) for i in hosts['files']]
paths += [decoded_file('smali_classes2/com/hozonauto/commonbase/base/BaseApplication.smali'),decoded_file('smali_classes2/com/hozonauto/multiwindow/App.smali')]
if not direct and not current131: features=check_feature_generation(plan)
paths += [decoded_file(i['path']) for i in features['generated']]
paths += [decoded_file(i['path']) for i in positive_smali_changes(plan)]
paths=list(dict.fromkeys(paths))
comparisons=[]
for path in paths:
 owner,source=parse_methods(path.read_bytes()); final_path,final,dex=classes[owner]
 assert source.keys()==final.keys()
 for signature in source:
  assert normalized(source[signature]['text'],signature)[0]==normalized(final[signature]['text'],signature)[0],(owner,signature)
 source_fields=[s for s in canonical_smali(path.read_text(encoding='utf-8')).splitlines() if s.startswith('.field ')]
 final_fields=[s for s in canonical_smali(final_path.read_text(encoding='utf-8')).splitlines() if s.startswith('.field ')]
 assert sorted(source_fields)==sorted(final_fields),owner
 assert canonical_class(path.read_bytes(),normalized,canonical_smali)==canonical_class(final_path.read_bytes(),normalized,canonical_smali),owner
 comparisons.append({'class':owner,'dex':dex,'final':str(final_path),'methods':len(source),'instructionsBranchesRegistersExceptionsAndFieldsMatch':True})
expected={smali((decoded_file(i['path']) if direct or r7_adapter else ROOT/i['path']).read_bytes())['owner'] for i in dep['generated_smali']}
actual={c for c in classes if c.startswith((PREFIX+'RoadTestLog',PREFIX+'SrLogStore'))}
logcat_delta=plan.get('diagnosticTransport')=='MWEnhance-logcat-v1'
assert actual==expected and len(actual)==(4 if logcat_delta else 5) and all(classes[c][2]=='classes2.dex' for c in actual)
collection={c:smali(classes[c][0].read_bytes()) for c in actual}
abi=smali(classes[PREFIX+'RoadTestReceiver;'][0].read_bytes())
with zipfile.ZipFile(config['androidJar']) as z:
 platform={'L'+n[:-6]+';' for n in z.namelist() if n.endswith('.class')}
cl=closure(collection,abi,platform)
for k in ('missing_logger_classes','unresolved_local_or_receiver_members','unresolved_external_classes'): assert not cl[k]
refs=[]
for h in hosts['files']:
 parsed=smali(classes[h['class']][0].read_bytes())
 for target,member in parsed['member_references']:
  if target.startswith((PREFIX+'RoadTestLog',PREFIX+'SrLogStore')):
   assert target in collection
   logger_definition=collection[target]; assert member in (logger_definition['methods'] if '(' in member else logger_definition['fields'])
   refs.append({'from':h['class'],'target':target,'member':member})
roots=[]
if logcat_delta:
 adapter=current131 if current131 else direct
 assert adapter is not None
 if r7_adapter:
  from lyrics_r7_direct import Inputs as R7Inputs, KIND as R7_KIND, input_path
  from l121_lyrics_feedback_direct import Inputs as FeedbackInputs, KIND as FEEDBACK_KIND, BINDING as FEEDBACK_BINDING
  if type(adapter) is FeedbackInputs:
   assert direct is adapter and adapter.binding['kind']==FEEDBACK_KIND
   assert adapter.path==FEEDBACK_BINDING and adapter.consumer=='1.2.1-full' and adapter.plan['featureProfile']=='full'
  else:
   assert type(adapter) is R7Inputs and adapter.binding['kind']==R7_KIND
   assert adapter.path==input_path(adapter.consumer) and adapter.plan['featureProfile']=='full'
  assert adapter.build_id==adapter.binding['buildId'] and adapter.build_time==adapter.binding['buildTime']
 elif current131 and getattr(current131,'fresh',False):
  from direct131_inputs import FreshInputs
  assert type(adapter) is FreshInputs and adapter.fresh is True
  assert adapter.build_id==adapter.binding['buildId']==adapter.review['buildId']
  assert adapter.path.name=='131-full-final-inputs.'+adapter.build_id+'.json'
  assert adapter.plan['previousRecord']['buildId']==adapter.previous['id']=='multiwindow-full-05.33.33-20261203-072224'
 elif adapter.binding['kind']!='finite-L-logcat-optimization-20261203':
  from l121_ribbon_successor import Inputs as RibbonSuccessorInputs
  if adapter.binding['kind']=='fresh-l121-ego-passive-diagnostics':
   from l121_ego_diagnostics import Inputs as EgoDiagnosticInputs
   assert direct is adapter and type(adapter) is EgoDiagnosticInputs
  else:
   assert direct is adapter and type(adapter) is RibbonSuccessorInputs and adapter.binding['kind']=='fresh-l121-default-on-ribbon-successor'
 adapter.logcat_final(classes)
 def number_field(text,name,kind,value):
  m=re.search(r'^\.field private static final '+name+':'+kind+r' = (-?0x[0-9a-f]+|\d+)[lL]?\s*$',text,re.M)
  assert m and int(m[1],0)==value,(name,m[1] if m else None)
 f10=classes[PREFIX+'RoadTestLog;'][0].read_text(encoding='utf-8')
 f10methods=classes[PREFIX+'RoadTestLog;'][1]
 f10offer=f10methods['ssLog(Ljava/lang/String;Ljava/lang/String;)V']['text']
 assert 'synchronized' not in f10methods['ssLog(Ljava/lang/String;Ljava/lang/String;)V']['declaration']
 assert 'monitor-enter' not in f10offer
 assert '->tryLock()Z' in f10offer and '->unpark(Ljava/lang/Thread;)V' in f10offer
 for forbidden in ('Ljava/io/', 'Ljava/nio/channels/', '->ssWrite(', '->lock()V', '->put(', '->wait(', '->join('):
  assert forbidden not in f10offer, forbidden
 for method in ('ssWrite(Ljava/lang/String;Ljava/lang/String;JJJJJ)V','writerLoop()V','writeHealth()V'):
  assert 'synchronized' not in f10methods[method]['declaration']
  assert 'monitor-enter' not in f10methods[method]['text']
  assert '->snapshot(' not in f10methods[method]['text']
 assert '->writerLoop()V' in f10 or any('->writerLoop()V' in classes[c][0].read_text(encoding='utf-8') for c in actual)
 for name,kind,value in [('QUEUE_CAPACITY','I',128),('QUEUE_MEMORY_BYTES','I',1048576),('MAX_RECORDS_PER_SECOND','I',256)]:
  number_field(f10,name,kind,value)
else:
 roots=[]
 newroot='/storage/emulated/0/Download/zq-log/Mutwindown'
 for cls,method in [('RoadTestLog','ssWrite(Ljava/lang/String;Ljava/lang/String;JJJJJ)V'),('SrLogStore','append(Ljava/lang/String;)V')]:
  text=classes[PREFIX+cls+';'][0].read_text(encoding='utf-8'); body=classes[PREFIX+cls+';'][1][method]['text']
  assert re.search(r'\.field private static final DIR:Ljava/lang/String; = "'+re.escape(newroot)+'"',text)
  assert newroot in body and '/sdcard/' not in text
  assert '->getCanonicalFile()Ljava/io/File;' in body
  roots.append({'class':PREFIX+cls+';','fieldAndWriterRoot':newroot,'canonicalProtectionRetained':True})
 def number_field(text,name,kind,value):
  m=re.search(r'^\.field private static final '+name+':'+kind+r' = (-?0x[0-9a-f]+|\d+)[lL]?\s*$',text,re.M)
  assert m and int(m[1],0)==value,(name,m[1] if m else None)
 f10=classes[PREFIX+'RoadTestLog;'][0].read_text(encoding='utf-8')
 f1=classes[PREFIX+'SrLogStore;'][0].read_text(encoding='utf-8')
 for text,name,kind,value in [(f10,'MAX_BYTES','J',10000000),(f10,'MAX_FILES','I',3),(f1,'VOLUME','J',10000000),(f1,'MAX_FILES','I',5),(f1,'AGE','J',259200000)]: number_field(text,name,kind,value)
 f10methods=classes[PREFIX+'RoadTestLog;'][1]
 f10write=f10methods['ssWrite(Ljava/lang/String;Ljava/lang/String;JJJJJ)V']['text']
 # File checks moved from the public entry to the sole writer. Verify both sides
 # of that boundary in the final APK; retain the original file-policy checks below.
 f10offer=f10methods['ssLog(Ljava/lang/String;Ljava/lang/String;)V']['text']
 assert 'synchronized' not in f10methods['ssLog(Ljava/lang/String;Ljava/lang/String;)V']['declaration']
 assert 'monitor-enter' not in f10offer
 assert '->tryLock()Z' in f10offer and '->unpark(Ljava/lang/Thread;)V' in f10offer
 for forbidden in ('Ljava/io/', 'Ljava/nio/channels/', '->ssWrite(', '->lock()V', '->put(', '->wait(', '->join('):
  assert forbidden not in f10offer, forbidden
 for method in ('ssWrite(Ljava/lang/String;Ljava/lang/String;JJJJJ)V','writerLoop()V','writeHealth()V'):
  assert 'synchronized' not in f10methods[method]['declaration']
  assert 'monitor-enter' not in f10methods[method]['text']
  assert '->snapshot(' not in f10methods[method]['text']
 assert '->writerLoop()V' in f10 or any('->writerLoop()V' in classes[c][0].read_text(encoding='utf-8') for c in actual)
 for name,kind,value in [('QUEUE_CAPACITY','I',128),('QUEUE_MEMORY_BYTES','I',1048576),('MAX_RECORDS_PER_SECOND','I',256)]:
  number_field(f10,name,kind,value)
 f1write=classes[PREFIX+'SrLogStore;'][1]['append(Ljava/lang/String;)V']['text']
 for token in ('"yyyyMMdd-HHmm"','"mutwindown-"','".log"','"%02d"','"-"','0x989680'):
  assert token in f10write,token
 for token in ('"yyyyMMdd-HHmmss"','"sr_full_log_"','".txt"','"%02d"','"-"','0x989680','0xf731400'):
  assert token in f1write,token
 owned=classes[PREFIX+'RoadTestLog;'][1]['owned(Ljava/io/File;Ljava/io/File;)Z']['text']
 assert 'mutwindown-[0-9]{8}-[0-9]{4}' in owned
 assert 'mutwindown_1.log' not in f10 and 'mutwindown_2.log' not in f10
# Existing SR enhancement assertions apply to full/SR. Music restores OEM
# methods; its exact reviewed hosts and final canonical equality are checked.
if profile_id != "music-enhancement":
 helper=classes['Lcom/hozonauto/adas/DrivingStatusHelper;'][1]['updateNnpState(I)V']['text']
 assert helper.index('->sNnpState:I')<helper.index('->callBackState(II)V')
 assert not re.search(r'sput[^\n]*->sNnpState:I',classes['Lcom/hozonauto/adas/view/AdasNnpView;'][0].read_text(encoding='utf-8'))
 for owner,signature in [('Lcom/hozonauto/sr/unity/data/EnvironmentData;','makeDecisionPts()V'),('Lcom/hozonauto/sr/util/SrUnityHelper;','sendSRData(Lap_datatype_package/datatypes/ics/IDT_ADAS_Dataproperties_Struct;)V')]:
  assert re.search(r'const/4 v4, 0x3\s+if-ne v2, v4,',classes[owner][1][signature]['text'])
assert re.search(r'const/4 v5, 0x3\s+if-ne v1, v5,',classes[PREFIX+'RoadTestLog;'][1]['ssLogGate(Ljava/lang/String;)V']['text'])
current_map=current_inputs(decoded_root)
if r7_adapter:
 changed=r7_adapter.check_changes(current_map,record)
elif legacy121_build:
 changed=check_changes(plan,previous,current_map,record_inputs=file_map(record),decoded_root=decoded_root)
else:
 changed=check_changes(plan,previous,file_map(record),reviewed_preimages=(current131.preimages if current131 and getattr(current131,'fresh',False) else None))
oem_comparison=(r7_adapter.oem(maintained,current_map) if r7_adapter else direct.oem(maintained,current_map) if direct else legacy121_release.validate_oem_selection(ROOT,plan,current_map,phase='verification') if legacy121_build else None)
historical_protected,host_overlays=(r7_adapter.historical(hosts) if r7_adapter else current131.historical() if current131 else direct.historical(hosts) if direct else check_historical_hosts(plan))
assert all(sha(Path(path))==expected for path,expected in historical_protected.items())
feature_owners={i['class'] for i in features['generated']}
assert feature_owners<=classes.keys() and all(classes[c][2]==(r7_adapter.partition(c,features) if r7_adapter else direct.partition(c,features) if direct else 'classes3.dex') for c in feature_owners)
# Read the previous signed APK anew using exactly the same API/opcodes/options.
previous_apk=inputs['previousApk']
if legacy121_build:
 assert previous_apk==Path(plan['comparisonBaseline']['apk']['path'])
 assert previous_apk.stat().st_size==plan['comparisonBaseline']['apk']['size']==previous['filesize']
 assert input_isolation['protected'].get(str(previous_apk))==plan['comparisonBaseline']['apk']['sha256']
else:
 assert sha(previous_apk)==previous['sha256'] and previous_apk.stat().st_size==previous['filesize']
previous_root=VERIFY_AUDIT/'previous-extracted'; previous_root.mkdir()
old_classes={}
with zipfile.ZipFile(previous_apk) as archive:
 assert archive.testzip() is None
 for name in archive.namelist():
  if re.fullmatch(r'classes\d*\.dex',name):
   path=previous_root/name; path.write_bytes(archive.read(name)); output=previous_root/path.stem
   count=tools.disassemble(path,output); files=list(output.rglob('*.smali'))
   defined,_=dex_types(path); assert count==len(files)==len(defined)
   for p in files:
    owner,_=parse_methods(p.read_bytes()); assert owner not in old_classes
    old_classes[owner]=(p,name)
allowed_owners={parse_methods(decoded_file(i['path']).read_bytes())[0]:i for i in positive_smali_changes(plan)}
removed=(r7_adapter.removed_owners() if r7_adapter else removed_owners(plan,reviewed_preimages=(current131.preimages if current131 and getattr(current131,'fresh',False) else None)))
assert old_classes.keys()-classes.keys()==removed.keys(), 'Unexpected removal of previous classes'
if not profile_build and not logcat_delta:
 assert not (old_classes.keys()-classes.keys()), 'Previous classes were removed'
profile_checks=(r7_adapter.compare_profile_classes(classes,lambda entry: entry[0].read_bytes()) if r7_adapter else compare_profile_classes(plan,classes,lambda entry: entry[0].read_bytes(),reviewed_preimages=(current131.preimages if current131 and getattr(current131,'fresh',False) else None)))
assert classes.keys()-old_classes.keys()==feature_owners-old_classes.keys(), 'Unexpected added final class'
final_differences=[]
semantic_preimages=[]
semantic_method_sets={}
for owner,(old_path,old_dex) in old_classes.items():
 if owner in removed:
  expected_partition=removed[owner]['path'].split('/',1)[0].replace('smali_','')+'.dex'
  assert old_dex==expected_partition, ('Excluded owner partition differs',owner)
  removed_row=removed[owner]
  preimage=(reviewed_before_file(removed_row) if current131 and getattr(current131,'fresh',False) else located(removed_row['beforeFile']))
  assert canonical_class(preimage.read_bytes(),normalized,canonical_smali)==canonical_class(old_path.read_bytes(),normalized,canonical_smali), ('Excluded class differs from signed previous DEX',owner)
  continue
 final_path,_,final_dex=classes[owner]
 assert old_dex==final_dex, ('DEX partition moved',owner)
 old_c=canonical_class(old_path.read_bytes(),normalized,canonical_smali)
 new_c=canonical_class(final_path.read_bytes(),normalized,canonical_smali)
 if (legacy121_build or current131 is not None) and owner in allowed_owners:
  entry=allowed_owners[owner]
  source_c=canonical_class(decoded_file(entry['path']).read_bytes(),normalized,canonical_smali)
  actual_methods={s for s in old_c[2].keys()|new_c[2].keys() if old_c[2].get(s)!=new_c[2].get(s)}
  expected_methods={s for s in old_c[2].keys()|source_c[2].keys()
                    if old_c[2].get(s)!=source_c[2].get(s)}
  assert actual_methods==expected_methods, ('Final method set differs from the pinned after source',owner,
                                             sorted(actual_methods),sorted(expected_methods))
  assert new_c==source_c, ('Final class differs from the pinned after source',owner)
  if current131: current131.exact_outside(owner,old_c[1],source_c[1],new_c[1])
  elif direct: direct.exact_outside(owner,old_c[1],source_c[1],new_c[1])
  else:
   assert old_c[1]==source_c[1]==new_c[1], ('Class outside methods differs from signed baseline',owner)
  semantic_method_sets[owner]=sorted(expected_methods)
  if entry.get('beforeFile') and not r7_adapter:
   preimage=(reviewed_before_file(entry) if current131 and getattr(current131,'fresh',False) else located(entry['beforeFile']))
   assert canonical_class(preimage.read_bytes(),normalized,canonical_smali)==old_c, ('Preimage differs from previous signed DEX',owner)
  else:
   dex_evidence=next(i for i in previous['runtime']['dex'] if i['dex']==old_dex)
   semantic_preimages.append({'class':owner,'sourcePath':entry['path'],
                              'sourceBeforeSha256':entry['beforeSha256'],
                              'sourceBeforeShaRole':'accepted comparison record inputFilesSha256',
                              'sourceBytesRecovered':bool(r7_adapter),
                              'signedBaselineApk':str(previous_apk),
                              'signedBaselineApkSha256':plan['comparisonBaseline']['apk']['sha256'],
                              'dex':old_dex,'dexSha256':dex_evidence['sha256'],
                              'disassembledClassPath':str(old_path),
                              'disassembledClassSha256':hashlib.sha256(old_path.read_bytes()).hexdigest()})
  if old_c!=new_c:
   final_differences.append({'class':owner,'methods':sorted(actual_methods)})
 elif old_c!=new_c:
  assert owner in allowed_owners, ('Unexpected final class change',owner)
  entry=allowed_owners[owner]
  expected_methods={i['signature'] for i in entry['methods']}
  actual_methods={s for s in old_c[2].keys()|new_c[2].keys() if old_c[2].get(s)!=new_c[2].get(s)}
  assert actual_methods<=expected_methods, ('Unexpected final method change',owner,actual_methods-expected_methods)
  preimage=located(entry['beforeFile'])
  assert canonical_class(preimage.read_bytes(),normalized,canonical_smali)==old_c, ('Preimage differs from previous signed DEX',owner)
  final_differences.append({'class':owner,'methods':sorted(actual_methods)})
if r7_adapter: r7_adapter.resources(record,apk)
elif direct: direct.resources(record,apk)
archive_changes=verify_archive_changes(plan,previous_apk,apk)
all_definitions={owner:definition(item[0].read_bytes()) for owner,item in classes.items()}
checked={owner:None for owner in feature_owners}
for owner,entry in allowed_owners.items():
 if entry['beforeSha256'] is not None:
  checked[owner]=(set(semantic_method_sets[owner]) if legacy121_build or r7_adapter
                  else {m['signature'] for m in entry['methods']})
final_static=check(all_definitions,checked)
if profile_build:
 final_static['profile']=profile_checks
 final_static['removedOwners']=sorted(removed)
assert not final_static['errors'],final_static['errors']
(VERIFY_AUDIT/'final-feature-static-checks.json').write_text(json.dumps(final_static,ensure_ascii=False,indent=2),encoding='utf-8')
if legacy121_build:
 compatibility=(direct.compatibility if direct else legacy121_release.compatibility_evidence(plan))
 pre=compatibility['preflight']
 expected_compatibility=compatibility['compatibility']
else:
 pre=baseline['preflight']
 expected_compatibility=pre['compatibility']
meta=json.loads(metadata_input.read_text(encoding='utf-8'))
assert meta['compatibility']==expected_compatibility
verify_versions(plan,meta)
if legacy121_build:
 assert record['originalApkSha256']==plan['stockApkSha256'], '121 producer record stock APK differs from the pinned OEM input'
 if direct: direct.metadata_identity(record,metadata_input)
 else:
  assert record['metadataSha256']==sha(metadata_input), '121 producer record metadata differs from the accepted Full assembly pin'
if current131: current131.metadata_identity(record,metadata_input)
assert record['aep']['authorKeyFingerprint']==pre['authorKeyFingerprint']
assert record['runtime']['signature']['certificateSha256']==[pre['certificateSha256']]
assert record['target']==(plan['comparisonBaseline']['releaseTarget'] if legacy121_build else 'ep32-2.0.0') and record['aep']['activationMode']=='vin' and record['aep']['enhancementId']==(plan['enhancementId'] if (profile_build or legacy121_build) else pre['enhancementId'])
if not profile_build and not legacy121_build:
 assert record['target']==(plan['comparisonBaseline']['releaseTarget'] if legacy121_build else 'ep32-2.0.0') and record['aep']['activationMode']=='vin' and record['aep']['enhancementId']==pre['enhancementId']
if r7_adapter:
 assert current_map==file_map(record)==r7_adapter.expected, 'r7 materialized decoded input map differs from the producer record'
elif legacy121_build:
 assert current_map==file_map(record), '121 current decoded input map differs from the producer record'
else:
 for path in (ROOT/'target/decoded').rglob('*'):
  if path.is_file() and not any(p in {'build','dist','__pycache__'} for p in path.relative_to(ROOT/'target/decoded').parts):
   assert sha(path)==record['inputFilesSha256'][str(path.relative_to(ROOT/'target/decoded'))],str(path)
assert all(sha(Path(p))==v for p,v in inv['protectedHashes'].items())
aep=ROOT/'out'/record['aep']['file']
assert sha(aep)==record['aep']['sha256'] and aep.stat().st_size==record['aep']['filesize']
assert record['aep']['payloadVerified'] and record['aep']['apkSignatureVerified']
command=[config['python'],'-X','utf8','-B',str(toolroot/'scripts/aep.py'),'verify',str(aep),'--mode','structure','--include-header','--work-dir',str(VERIFY_AUDIT/'temp')]
result=subprocess.run(command,cwd=ROOT,capture_output=True)
(VERIFY_AUDIT/'aep-structure.stdout.json').write_bytes(result.stdout)
(VERIFY_AUDIT/'aep-structure.stderr.txt').write_bytes(result.stderr)
assert result.returncode==0
structure=json.loads(result.stdout)
assert structure['headerVerified'] and structure['loaderSchemaVerified']
profile_bytes=inputs['authorProfile'].read_bytes()
profile=json.loads(profile_bytes)
assert sha(inputs['authorProfile'])==pre['authorProfileSha256']
assert profile['author']['name']==pre['authorDisplayName']=='Pan'
assert profile['author']['id']=='muwindown'
assert hashlib.sha256(profile_bytes.replace(b'"name": "Pan"',b'"name": "muwindown"')).hexdigest()==pre['legacyAuthorProfileSha256']
assert structure['metadata']['author']==profile['author']
assert record['aep']['authorProfileSha256']==pre['authorProfileSha256']
assert not structure['payloadVerified'] and not structure['envelopeVerified'] and not structure['apkSignatureVerified']
assert all((ROOT/'out'/n).stat().st_size==i['size'] and (ROOT/'out'/n).stat().st_mtime_ns==i['mtimeNs'] for n,i in inv['outBefore'].items())
artifacts=[{'path':str(p),'size':p.stat().st_size,'sha256':sha(p)} for p in (apk,aep,record_path,ROOT/'out'/(inv['buildId']+'.aep.json'))]
report={'at':datetime.now().astimezone().isoformat(timespec='milliseconds'),'exitCode':0,'finalApk':str(apk),'sha256':sha(apk),'size':apk.stat().st_size,'allDexExtracted':dexes,'comparisons':comparisons,'bothCanonicalRootsInFinalApk':roots,'fiveLoggerClasses':sorted(actual),'finalLoggerClosure':cl,'hostToLoggerReferences':refs,'loggingConstantsAndNamingVerified':True,'businessV201Preserved':True,'exactAllowedInputChanges':sorted(changed),'previousRelease':previous['id'],'finalFeatureClasses':sorted(feature_owners),'allDexDifferencesFromPrevious':final_differences,'finalArchiveChanges':archive_changes,'finalFeatureStaticChecks':final_static,'nativeLibrariesUnchanged':native,'identityAndCompatibilityUnchanged':True,'historicalSixHostSnapshotsUnchanged':True,'authorizedHostOverlays':host_overlays,'buildChecks':record['checks'],'runtime':record['runtime'],'aepCreate':record['aep'],'independentStructureExitCode':result.returncode,'independentStructure':structure,'historicalOutUnchanged':True,'artifacts':artifacts,'runtimeVerified':False,'boundary':'仅静态生成/编译/最终APK/签名/运行库及AEP检查；未运行单元测试、ART/设备/Unity/轮转/多进程/磁盘故障/时间回拨/冲突耗尽/生命周期/同步I/O性能、AEP full信封解密。未推车安装发布提交；路径替换竞态及跨线程非原子快照仍存在。'}
if logcat_delta:
 report['diagnosticTransport']='MWEnhance-logcat-v1'
 report['fourLoggerClasses']=report.pop('fiveLoggerClasses')
 report['logcatSinkFinalChecks']=True
 report['sourceGenerationDelta']=plan['featureGenerationDelta']
 report['boundary']='离线生成/最终APK/签名/运行库及AEP结构检查；未单元测试、ART/设备/实车或性能实测，logcat为有界易失缓冲，AEP full信封解密未验。'
if legacy121_build:
 report.update({'materializedDecodedRoot':str(decoded_root),
                'pinnedMetadata':{'path':str(metadata_input),'sha256':hashlib.sha256(metadata_input.read_bytes()).hexdigest()},
                'currentInputMapEqualsProducerRecord':True,
                'signedApkSemanticPreimages':semantic_preimages,
                'verifiedMethodSets':semantic_method_sets})
if current131:
 report['direct131InputBinding']={'path':str(current131.path),'sha256':sha(current131.path),'review':current131.binding['executionReview' if r7_adapter else 'review']}
 report['metadataInputIdentity']=current131.binding['metadata']
if direct:
 report['direct121InputBinding']={'path':str(direct.path),'sha256':sha(direct.path)}
 report['historicalSixHostSnapshotsUnchanged']=False
 report['received121HostSourceBindings']=direct.binding['historicalHosts']
 report['oemSelectionComparison']=oem_comparison
 report['metadataInputIdentity']=direct.metadata_verification
if r7_adapter:
 report['r7DirectInputBinding']={'path':str(r7_adapter.path),'sha256':sha(r7_adapter.path),'executionReview':r7_adapter.binding['executionReview']}
 report['materializedDecodedRoot']=str(decoded_root)
 report['currentInputMapEqualsProducerRecord']=True
 report['oemSelectionComparison']=oem_comparison
 report['metadataInputIdentity']=r7_adapter.metadata_verification
 report['historicalSixHostSnapshotsUnchanged']=True
if profile_build and not legacy121_build:
 report['identityAndCompatibilityUnchanged']=False
 report['sampleIdentity' if profile_id=='sr-sample' else 'profileIdentity']={'enhancementId':plan['enhancementId'],'previousEnhancementId':previous['aep']['enhancementId'],
                           'originalAuthorSignerAndCompatibilityRetained':True,'vinModeRetained':True}
if direct and getattr(direct,'final_recovery',None):
 report['verificationRecovery']={'control':direct.final_recovery['_control'],'originalAudit':str(AUDIT),'verificationOutput':str(VERIFY_AUDIT),'originalInputAndCaptureRetained':True,'originalFailedFinalExitCode':1,'newProducerExecuted':False}
(VERIFY_AUDIT/'final-verification.json').write_text(json.dumps(report,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
print(json.dumps({k:report[k] for k in ('at','exitCode','allDexExtracted','loggingConstantsAndNamingVerified','businessV201Preserved','exactAllowedInputChanges','identityAndCompatibilityUnchanged','historicalSixHostSnapshotsUnchanged','buildChecks','independentStructureExitCode','artifacts','runtimeVerified')},ensure_ascii=False,indent=2),flush=True)
