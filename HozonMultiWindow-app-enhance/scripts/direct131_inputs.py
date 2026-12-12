"""One explicitly reviewed 131 Full locator. No DEX comparison algorithm."""
import hashlib, io, json, os, re
from pathlib import Path
ROOT=Path('E:/muwindown/HozonMultiWindow-app-enhance')
CONTROL=Path('E:/muwindown/.work/desktop-statusbar-parity/control/full')
BUILD='multiwindow-full-05.33.33-20261203-072224'
REVIEW_SHA='0d69d525c09793af234946071cb080e9bc290c5dc4b6cff57cdbdeca00b4bff8'
def sha(path): return hashlib.sha256(Path(path).read_bytes()).hexdigest()
def read(path): return json.loads(Path(path).read_text(encoding='utf-8'))
def bound(item):
 from producer_outputs import plain
 p=plain(item['path']);assert sha(p)==item['sha256'],str(p)
 return p
def encoded(v):return json.dumps(v,ensure_ascii=False,sort_keys=True)
def load(path,pin):
 from lyrics_r7_direct import matches, load as r7_load
 if matches(path, '131'):
  return r7_load(path, pin, '131')
 if Path(path)==Path('E:/muwindown/日志/分析/L双版优化接续/freeze-131/input.json'):
  return optimization_load(path,pin,'131')
 path=Path(path)
 if path==CONTROL/'131-full-final-inputs.json':
  assert sha(path)==pin
  return Inputs(path,read(path))
 match=re.fullmatch(r'131-full-final-inputs\.(multiwindow-full-05\.33\.33-\d{8}-\d{6})\.json',path.name)
 assert path.parent==CONTROL and match and sha(path)==pin
 return FreshInputs(path,read(path),pin,match.group(1))
class Inputs:
 def __init__(self,path,binding):
  self.path,self.binding=path,binding
  assert binding['buildId']==BUILD
  assert binding['review']=={'path':str(CONTROL/'131-full-mainline-input-review.json'),'sha256':REVIEW_SHA}
  self.review=read(bound(binding['review']))
  assert self.review['buildId']==BUILD and self.review['reviewerThreadId']=='01a233ef-7539-72f3-abcc-913539563662'
  assert self.review['decision']=='accepted-for-exact-final-input-locator-implementation-and-static-closeout'
  for i in [self.review['candidateDelivery'],*self.review['candidateInputs']]:bound(i)
  self.plan=read(CONTROL/'131-full-release-plan.candidate.json')
  self.evidence=read(CONTROL/'131-full-input-evidence.candidate.json')
  self.command=read(CONTROL/'131-full-producer-command.candidate.json')
  self.contract=read(CONTROL/'131-full-producer-contract.candidate.json')
  self.audit=Path(self.evidence['audit']);assert self.audit.parent==ROOT/'.work'
  self.previous=read(bound(self.evidence['previousRecord']))
  assert self.previous['id']=='multiwindow-full-05.33.33-20261130-204000000'
  assert self.evidence['previousRecord']['sha256']=='b958417123fa66c32a36362cf032d6c528853fea6bce5ce79031e36d9418dcc4'
  assert self.plan['target']==self.previous['target']=='ep32-2.0.0' and self.plan['featureProfile']=='full'
  assert self.previous['originalApkSha256']=='28f517575a421f21753a8f26acd103cbffd86be9dc2fa1b2b9d038aa8e3e3811'
  assert self.contract['buildId']==BUILD and self.command['argv'][self.command['argv'].index('--build-id')+1]==BUILD
  self.inputs={'original':Path(self.evidence['stock']['path']),'previousApk':Path(self.evidence['previousApk']['path']),'authorProfile':ROOT/'.local/aep/author-profile.json'}
  for k in ('stock','previousApk'):
   assert Path(self.evidence[k]['path']).stat().st_size==self.evidence[k]['size']
  self.recovery=read(CONTROL/'131-full-two-additions-recovery.json')
  r=self.recovery
  assert r['review']=={'path':str(CONTROL/'131-full-two-generated-additions-mainline-review.json'),'sha256':'dc6d5f221a3f6aa2c26a1f2f73139d09c7813cb4258fc60febeedf034f8bd293'}
  addition_review=read(bound(r['review']))
  assert addition_review['buildId']==BUILD and addition_review['decision']=='accepted-exact-two-generated-additions-for-same-artifact-final-verification'
  for name,pin in binding['tools'].items():
   if name==str(Path(__file__)):
    assert pin==r['beforeSha256']==sha(bound(r['beforeSource'])) and sha(name)==r['afterSha256']
   else:assert sha(name)==pin,name
  before=bound(binding['releaseContractBefore'])
  assert sha(before)==self.review['historicalScriptTransition']['afterSha256']
  bound(self.review['historicalScriptTransition']['before'])
  self.baseline=read(bound(self.evidence['normalizer']['source']))
  assert hashlib.sha256(self.baseline['normalizedSource'].encode()).hexdigest()==self.evidence['normalizer']['textSha256']
  bound(self.evidence['metadata']['input'])
  bound(self.evidence['logging']['dependencies'])
  for i in self.plan['allowedChanges']:
   assert sha(i['beforeFile'])==i['beforeSha256'] and sha(ROOT/'target/decoded'/i['path'])==i['afterSha256']
   i['beforeFile']=Path(i['beforeFile']).relative_to(ROOT).as_posix()
  assert len(self.plan['allowedChanges'])==19 and self.plan['allowedArchiveChanges']==[]
  from release_contract import file_map
  old=file_map(self.previous)
  generation=read(bound(addition_review['generationReport']))
  record=read(ROOT/'out'/(BUILD+'.json'));actual=file_map(record)
  assert len(addition_review['exactAdditions'])==2
  for row in addition_review['exactAdditions']:
   assert row['beforeSha256'] is None and row['path'] not in old
   assert sha(ROOT/'target/decoded'/row['path'])==actual[row['path']]==row['afterSha256']
   assert row['generated'] in generation['generated'] and row['source'] in generation['sources']
   assert sha(ROOT/row['source']['path'])==row['source']['sha256']
   assert sha(ROOT/row['generated']['generatedPath'])==row['afterSha256']
   self.plan['allowedChanges'].append({'path':row['path'],'beforeSha256':None,'afterSha256':row['afterSha256']})
  assert {k for k in old.keys()|actual.keys() if old.get(k)!=actual.get(k)}=={i['path'] for i in self.plan['allowedChanges']}
  assert len(self.plan['allowedChanges'])==21
 def script_pin(self,script,expected,report_path):
  if script!='scripts/release_contract.py':return expected
  assert report_path==ROOT/'.work/feature-generation-endoyjli/report.json'
  assert sha(report_path)=='6cb46c4afe33b12a476c5c749b6e4bc4414c4695ad84ead317e8ae340e81ad06'
  assert expected==self.review['historicalScriptTransition']['before']['sha256']
  return self.binding['tools'][str(ROOT/script)]
 def sources(self):
  from release_contract import check_feature_generation,file_map
  features=check_feature_generation(self.plan,reviewed_script_pin=self.script_pin)
  dep=read(bound(self.evidence['logging']['dependencies']));old=file_map(self.previous)
  assert len(dep['generated_smali'])==5
  for i in self.evidence['logging']['rows']:
   q=bound(i);bound(i['java']);relative=q.relative_to(ROOT/'target/decoded').as_posix()
   assert i['sha256']==old[relative]==i['previousRecordInputSha256']==i['declaredSha256']
  assert {i['path'] for i in dep['generated_smali']}=={'target/decoded/'+Path(i['path']).relative_to(ROOT/'target/decoded').as_posix() for i in self.evidence['logging']['rows']}
  return features,dep
 def historical(self):
  from release_contract import check_historical_hosts,file_map,method_delta
  old=file_map(self.previous);overlays=[]
  for i in self.review['sixHistoricalHosts']:
   a=ROOT/'patches/logging-hosts'/i['path'];b=ROOT/'target/decoded'/i['path']
   assert sha(a)==i['snapshotSha256']==i['manifestSha256'] and sha(b)==i['currentSha256']
   assert old[i['path']]==i['previousRecordInputSha256']
   if i['unchangedSincePrevious']:assert sha(b)==old[i['path']]
   else:
    row=next(x for x in self.plan['allowedChanges'] if x['path']==i['path'])
    assert row['beforeSha256']==old[i['path']] and row['afterSha256']==sha(b)
   assert method_delta(a.read_bytes(),b.read_bytes())==i['snapshotToCurrentMethods']
   if sha(a)!=sha(b):overlays.append({'path':i['path'],'beforeSha256':sha(a),'afterSha256':sha(b),'methods':i['snapshotToCurrentMethods']})
  return check_historical_hosts(self.plan,reviewed_overlays=overlays)
 def exact_outside(self,owner,before,source,final):
  row=next((i for i in self.review['exactOutside'] if i['owner']==owner),None)
  if row:
   assert encoded(before)==encoded(row['fullOutsideBefore'])
   assert encoded(source)==encoded(final)==encoded(row['fullOutsideAfter'])
   bound(row['java']);bound(row['generationReport'])
  else:
   assert owner in self.review['strictUnchangedOutsideOwners']
   assert before==source==final,('Unreviewed outside change',owner)
 def metadata_identity(self,record,metadata):
  assert Path(metadata)==bound(self.evidence['metadata']['input'])
  receipt=read(self.audit/'producer-output.json');q=Path(receipt['workingRoot'])/'metadata.json'
  assert q.parent.parent==self.audit/'build-work'
  obj=read(metadata);assert read(q)==obj
  b=io.BytesIO();s=io.TextIOWrapper(b,encoding='utf-8',newline=None)
  s.write(json.dumps(obj,ensure_ascii=False,indent=2)+'\n');s.flush()
  assert q.read_bytes()==b.getvalue() and q.stat().st_size==self.evidence['metadata']['producerSerializationBytes']
  assert record['originalApkSha256']==self.evidence['stock']['acceptedSha256']
  assert sha(q)==record['metadataSha256']==self.evidence['metadata']['producerSerializationSha256']
 def execution(self):
  from producer_outputs import snapshot
  capture=read(self.audit/'direct131-execution-inputs.json')
  assert capture['buildId']==BUILD and capture['bindingSha256']==sha(self.path)
  assert capture['commandSha256']==sha(CONTROL/'131-full-producer-command.candidate.json')
  receipt=read(self.audit/'producer-output.json');assert receipt['buildSucceeded'] is True
  assert receipt['buildId']==BUILD and receipt['contractSha256']==sha(CONTROL/'131-full-producer-contract.candidate.json')
  assert receipt['workRoot']==str(self.audit/'build-work') and receipt['signRoot']==str(self.audit/'sign-work')
  work=Path(receipt['workingRoot']);assert work.parent==self.audit/'build-work' and work.name.startswith('aep-build-')
  assert read(work/'cleanup-retained.json')['buildSucceeded'] is True
  assert receipt['work']==snapshot(self.audit/'build-work',('aep-build.lock',)) and receipt['sign']==snapshot(self.audit/'sign-work')
  expected={str(ROOT/'.tools/app-enhance/scripts'/n) for n in ('producer_outputs.py','build_aep.py','sign_apk.py')}
  assert set(receipt['tools'])==expected
  for n,h in receipt['tools'].items():assert h==sha(n)==self.binding['tools'][n]
  lock=Path(receipt['releasedLockToVerify']);assert lock==self.audit/'build-work/aep-build.lock'
  import msvcrt
  with lock.open('r+b') as f:
   msvcrt.locking(f.fileno(),msvcrt.LK_NBLCK,1);f.seek(0);msvcrt.locking(f.fileno(),msvcrt.LK_UNLCK,1)
  for k,v in self.command['environment'].items():assert capture['environment'][k]==v
  assert capture['protectedHashes']==self.binding['protectedHashes']
  protected=dict(capture['protectedHashes']);key=str(Path(__file__))
  assert protected[key]==self.recovery['beforeSha256'] and sha(key)==self.recovery['afterSha256']
  protected[key]=self.recovery['afterSha256']
  return {'buildId':BUILD,'releasePlan':str(self.path),'releasePlanSha256':sha(self.path),'environment':capture['environment'],'protectedHashes':protected,'outBefore':capture['outBefore']}
def capture_before(path,pin):
 from lyrics_r7_direct import matches, capture_before as r7_capture_before
 if matches(path, '131'):
  return r7_capture_before(path, pin, '131')
 if Path(path)==Path('E:/muwindown/日志/分析/L双版优化接续/freeze-131/input.json'):
  return optimization_capture(path,pin,'131')
 x=load(path,pin);assert not x.audit.exists()
 for k,v in x.command['environment'].items():assert os.environ.get(k)==v,k
 for n,h in x.binding['protectedHashes'].items():assert sha(n)==h,n
 build_id=getattr(x,'build_id',BUILD)
 for suffix in ('.apk','.json','.aep.json'):assert not (ROOT/'out'/(build_id+suffix)).exists()
 from aep import aep_name
 meta=read(x.metadata_path if isinstance(x,FreshInputs) else ROOT/'metadata/aep.json')
 label=tuple(meta['offlineAepLabel'][k] for k in ('application','model','productVersion'))
 build_time=x.build_time if isinstance(x,FreshInputs) else x.contract['buildTime']
 name=aep_name({'target':x.plan['target'],'buildTime':build_time},label)
 assert not (ROOT/'out'/name).exists()
 out={q.relative_to(ROOT/'out').as_posix():{'size':q.stat().st_size,'mtimeNs':q.stat().st_mtime_ns} for q in (ROOT/'out').rglob('*') if q.is_file()}
 x.audit.mkdir();(x.audit/'temp').mkdir()
 command_path=x.command_ref['path'] if isinstance(x,FreshInputs) else CONTROL/'131-full-producer-command.candidate.json'
 value={'buildId':build_id,'bindingSha256':pin,'commandSha256':sha(command_path),'environment':{k:os.environ[k] for k in x.command['environment']},'protectedHashes':x.binding['protectedHashes'],'outBefore':out}
 with (x.audit/'direct131-execution-inputs.json').open('x',encoding='utf-8') as f:json.dump(value,f,ensure_ascii=False,indent=2)
class FreshInputs(Inputs):
 """One build-id-shaped direct131 input, reviewed in the original input schema."""
 PREPARATION=Path('E:/muwindown/日志/分析/L实施准备/131出包准备')
 PROJECTION_NAME='131-source-delta-successor-projection-r3.json'
 REQUIRED_INPUTS=('plan','evidence','producer-command','producer-contract','logcat-assertions')
 def __init__(self,path,binding,pin,build_id):
  assert path==CONTROL/('131-full-final-inputs.'+build_id+'.json') and sha(path)==pin
  assert re.fullmatch(r'multiwindow-full-05\.33\.33-\d{8}-\d{6}',build_id)
  assert set(binding)=={'buildId','review','tools','protectedHashes','releaseContractBefore','metadata','toolTransitions','candidatePlanTransform','executionApproved'}
  assert binding['buildId']==build_id and binding['executionApproved'] is True
  self.path,self.binding,self.build_id,self.fresh=path,binding,build_id,True
  assert set(binding['review'])=={'path','sha256'}
  review_path=Path(binding['review']['path'])
  assert review_path==CONTROL/('131-full-mainline-input-review.'+build_id+'.json')
  self.review=read(bound(binding['review']))
  required_review={'schemaVersion','kind','reviewerThreadId','host','date','buildId','candidateDelivery','candidateInputs','decision','buildApproved','captureApproved','exactOutside','strictUnchangedOutsideOwners','historicalScriptTransition','sixHistoricalHosts','locatorScope','next','noBusinessSourceOrRegenerationChanges','vehicleTested'}
  assert set(self.review)==required_review
  assert self.review['kind']=='independent-exact-131-full-input-and-structure-review'
  assert self.review['buildId']==build_id and self.review['reviewerThreadId']=='01a233ef-7539-72f3-abcc-913539563662'
  assert self.review['decision']=='accepted-for-exact-final-input-locator-implementation-and-static-closeout'
  assert self.review['buildApproved'] is True and self.review['captureApproved'] is True
  assert len(self.review['sixHistoricalHosts'])==6
  bound(self.review['candidateDelivery'])
  refs=self.review['candidateInputs'];assert isinstance(refs,list) and len(refs)>=6
  self.candidate_refs={Path(x['path']).name:x for x in refs}
  assert len(self.candidate_refs)==len(refs)
  for x in refs:bound(x)
  names={
   'plan':'131-full-release-plan.'+build_id+'.candidate.json',
   'evidence':'131-full-input-evidence.'+build_id+'.candidate.json',
   'producer-command':'131-full-producer-command.'+build_id+'.candidate.json',
   'producer-contract':'131-full-producer-contract.'+build_id+'.candidate.json',
   'logcat-assertions':'131-full-logcat-assertions.'+build_id+'.json',
  }
  for role,name in names.items():assert name in self.candidate_refs,role
  projection_ref=self.candidate_refs[self.PROJECTION_NAME]
  assert Path(projection_ref['path'])==self.PREPARATION/self.PROJECTION_NAME
  self.projection_ref=projection_ref;self.projection=read(bound(projection_ref))
  self.plan_ref=self.candidate_refs[names['plan']];self.evidence_ref=self.candidate_refs[names['evidence']]
  self.command_ref=self.candidate_refs[names['producer-command']];self.contract_ref=self.candidate_refs[names['producer-contract']]
  self.logcat_assertions_ref=self.candidate_refs[names['logcat-assertions']]
  self.plan=read(bound(self.plan_ref));self.evidence=read(bound(self.evidence_ref))
  self.command=read(bound(self.command_ref));self.contract=read(bound(self.contract_ref))
  assert self.plan['reviewed'] is True and self.plan['featureProfile']=='full'
  assert self.plan['target']=='ep32-2.0.0' and self.plan['activationMode']=='vin'
  assert self.plan['enhancementId']=='com.hozonauto.multiwindow' and self.plan['productVersion']=='V1.3.1'
  assert self.plan['enhancementRevision']=='l-logcat-navsnapshot-music-20261203'
  self.audit=Path(self.contract['audit']);assert self.audit.parent==ROOT/'.work'
  assert set(self.contract)=={'schemaVersion','kind','scopeId','workspaceRoot','buildId','audit','releaseAuthority','tools','review','framework'}
  assert self.contract['buildId']==build_id and 'buildTime' not in self.contract
  argv=self.command['argv']
  def arg(flag):
   assert argv.count(flag)==1 and argv.index(flag)+1<len(argv),flag
   return argv[argv.index(flag)+1]
  assert arg('--build-id')==build_id
  self.build_time=arg('--build-time')
  from datetime import datetime
  instant=datetime.strptime(self.build_time,'%Y-%m-%d %H:%M:%S')
  assert instant.strftime('%Y%m%d-%H%M%S')==re.search(r'-(\d{8}-\d{6})$',build_id)[1]
  assert Path(arg('--producer-contract'))==Path(self.contract_ref['path'])
  assert arg('--producer-contract-sha256')==self.contract_ref['sha256']
  for key in ('AEP_KEYTOOL','AEP_JAVA','AEP_JAVAC','JAVA_TOOL_OPTIONS'):
   assert key in self.command['environment']
  assert self.command['environment']['JAVA_TOOL_OPTIONS']=='-Dfile.encoding=UTF-8'
  assert self.contract['audit']==str(self.audit)
  assert self.evidence['buildId']==build_id
  assert self.evidence['producerContract']=={'path':self.contract_ref['path'],'sha256':self.contract_ref['sha256']}
  self.previous=read(bound(self.evidence['previousRecord']))
  assert self.previous['id']=='multiwindow-full-05.33.33-20261203-072224'
  assert self.evidence['previousRecord']['sha256']=='a593403069842eab86824d7c2037236e13778aac5f6a2974d9c270104670dd9c'
  assert self.evidence['previousApk']['acceptedSha256']==self.previous['sha256']=='53a7074120afe4dd1d46548abd2fe5393af57f352d2a5abf05619a59bb07eb80'
  plan_previous=self.plan['previousRecord']
  assert plan_previous['buildId']==self.previous['id'] and plan_previous['sha256']==self.evidence['previousRecord']['sha256']
  assert (ROOT/plan_previous['path']).resolve()==Path(self.evidence['previousRecord']['path']).resolve()
  assert (ROOT/self.plan['previousApkPath']).resolve()==Path(self.evidence['previousApk']['path']).resolve()
  assert self.contract['buildId']==build_id
  self.inputs={'original':Path(self.evidence['stock']['path']),'previousApk':Path(self.evidence['previousApk']['path']),'authorProfile':ROOT/'.local/aep/author-profile.json'}
  for key in ('stock','previousApk'):assert Path(self.evidence[key]['path']).stat().st_size==self.evidence[key]['size']
  self.metadata_path=bound(self.evidence['metadata']['input'])
  assert self.metadata_path==ROOT/'metadata/aep.json'
  self.baseline=read(bound(self.evidence['normalizer']['source']))
  assert hashlib.sha256(self.baseline['normalizedSource'].encode()).hexdigest()==self.evidence['normalizer']['textSha256']
  transition=self.review['historicalScriptTransition']
  assert transition['path']=='scripts/release_contract.py'
  assert sha(bound(transition['before']))==transition['before']['sha256']
  assert sha(bound(binding['releaseContractBefore']))==transition['afterSha256']
  plan_delta=self.plan['featureGenerationDelta'];parent_delta=self.projection['parentSourceDelta']
  assert set(plan_delta)=={'path','sha256'}
  assert Path(parent_delta['path']).resolve()==(ROOT/plan_delta['path']).resolve()
  assert parent_delta['sha256']==plan_delta['sha256']
  raw_rows=self.projection['beforeRawBindings'];self.preimages={}
  for row in raw_rows:
   rel=row['targetPath'].removeprefix('target/decoded/')
   p=Path(row['rawPath'])
   ref=str(p.relative_to(ROOT).as_posix()) if p.is_relative_to(ROOT) else str(p)
   self.preimages[rel]={'path':p,'sha256':row['beforeSha256'],'planPath':ref}
  turn_preimages={'smali_classes3/com/hozonauto/multiwindow/roadtest/TurnDiagnostics$Entry.smali': '999b40192385814fb10ce42ab945f6110b9bfa8ab1980a801a243ef84a7f3830', 'smali_classes3/com/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrEntry.smali': '521a576a95fa6c6473d2a3f6eb64787972936b2c2b9f9afc52c24138052b499a', 'smali_classes3/com/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrObservationEntry.smali': '080e8b66e810fa36f7ca68d2d6bae3e34450eff56a4c99e3bb6d1b72e312eb78', 'smali_classes3/com/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrPositionEntry.smali': 'ff4d0e2a22a1207a84a9f8898d10e46ce1dad922b05b5e94a8cf88dabe71123e'}
  assert len(self.preimages)==22
  assert set(self.preimages)=={x['path'] for x in self.plan['allowedChanges'] if x['beforeSha256'] is not None}
  assert {p for p in self.preimages if '/TurnDiagnostics$' in p}==set(turn_preimages)
  for p,pin in turn_preimages.items():assert self.preimages[p]['sha256']==pin
  for name,pin in binding['tools'].items():assert sha(name)==pin,name
 def script_pin(self,script,expected,report_path):
  if script=='scripts/source_layout.py':
   assert report_path==ROOT/'.work/feature-generation-endoyjli/report.json'
   assert expected=='5cfcc679c80bf50199170b927b96c4a876ebcb9b5f940c6260cccad19458881e'
   assert self.plan['featureProfile']=='full'
   transition=self.review['locatorScope']['sourceLayoutResolverTransition']
   assert set(transition)=={'target','before','candidate','writeGuardAndReadbackExitCode','afterBytes','afterSha256'}
   assert Path(transition['target'])==ROOT/script
   matches=[row for row in self.binding['toolTransitions'] if Path(row['target'])==ROOT/script]
   assert len(matches)==1 and matches[0]==transition
   before=transition['before'];candidate=transition['candidate']
   assert set(before)=={'bytes','sha256','rawPath'} and before['sha256']==expected
   assert sha(before['rawPath'])==expected and Path(before['rawPath']).stat().st_size==before['bytes']
   assert set(candidate)=={'path','bytes','sha256'}
   approved=self.binding['tools'][str(ROOT/script)]
   assert transition['writeGuardAndReadbackExitCode']==0
   assert candidate['sha256']==transition['afterSha256']==approved and approved!=expected
   assert candidate['bytes']==transition['afterBytes']==(ROOT/script).stat().st_size
   assert Path(candidate['path']).stat().st_size==candidate['bytes'] and sha(candidate['path'])==approved
   assert sha(ROOT/script)==approved
   return approved
  if script!='scripts/release_contract.py':return expected
  transition=self.review['historicalScriptTransition']
  assert report_path==ROOT/'.work/feature-generation-endoyjli/report.json'
  assert expected==transition['before']['sha256']
  return self.binding['tools'][str(ROOT/script)]
 def sources(self):
  from release_contract import check_feature_generation,file_map
  features=check_feature_generation(self.plan,reviewed_script_pin=self.script_pin,
      reviewed_source_delta=self.plan['featureGenerationDelta'],
      reviewed_successor_projection={'reference':self.projection_ref,'value':self.projection})
  dep=read(bound(self.evidence['logging']['dependencies']))
  assert len(dep['generated_smali'])==4
  for item in dep['generated_smali']:
   p=ROOT/'target/decoded'/item['path'].removeprefix('target/decoded/')
   assert sha(p)==item['sha256']
  return features,dep
 def logcat_final(self,classes):
  rows=read(bound(self.logcat_assertions_ref))
  assert isinstance(rows,list) and rows
  for row in rows:
   p,methods,_=classes[row['owner']];text=p.read_text(encoding='utf-8')
   for token in row['required']:assert token in text,(row['owner'],token)
   for token in row['forbidden']:assert token not in text,(row['owner'],token)
   for name in row['requiredMethods']:assert name in methods,(row['owner'],name)
  road=classes['Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;'][1]
  assert '.catch' in road['ssSystemLog(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)Z']['text']
  writer=road['systemWrite(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;JJJJJ)Z']['text']
  assert '->codePointAt(I)I' in road['systemChunkEnd(Ljava/lang/String;II)I']['text']
  assert '->charCount(I)I' in road['systemChunkEnd(Ljava/lang/String;II)I']['text']
  assert '->println(ILjava/lang/String;Ljava/lang/String;)I' in writer and '->tryLock()Z' in writer and '.catch' in writer
 def execution(self):
  from producer_outputs import snapshot
  capture=read(self.audit/'direct131-execution-inputs.json')
  assert capture['buildId']==self.build_id and capture['bindingSha256']==sha(self.path)
  assert capture['commandSha256']==sha(bound(self.command_ref))
  receipt=read(self.audit/'producer-output.json')
  assert set(receipt)=={'schemaVersion','kind','decision','reviewed','contractSha256','buildId','buildSucceeded','workRoot','workingRoot','signRoot','tools','work','sign','releasedLockToVerify','runtimeVerified'}
  assert receipt['kind']=='original-build-producer-receipt' and receipt['buildSucceeded'] is True
  assert receipt['buildId']==self.build_id and receipt['contractSha256']==self.contract_ref['sha256']
  assert receipt['workRoot']==str(self.audit/'build-work') and receipt['signRoot']==str(self.audit/'sign-work')
  work=Path(receipt['workingRoot']);assert work.parent==self.audit/'build-work' and work.name.startswith('aep-build-')
  assert read(work/'cleanup-retained.json')['buildSucceeded'] is True
  assert receipt['work']==snapshot(self.audit/'build-work',('aep-build.lock',)) and receipt['sign']==snapshot(self.audit/'sign-work')
  expected={str(ROOT/'.tools/app-enhance/scripts'/n) for n in ('producer_outputs.py','build_aep.py','sign_apk.py')}
  assert set(receipt['tools'])==expected
  for name,pin in receipt['tools'].items():assert pin==sha(name)==self.binding['tools'][name]
  lock=Path(receipt['releasedLockToVerify']);assert lock==self.audit/'build-work/aep-build.lock'
  import msvcrt
  with lock.open('r+b') as f:
   msvcrt.locking(f.fileno(),msvcrt.LK_NBLCK,1);f.seek(0);msvcrt.locking(f.fileno(),msvcrt.LK_UNLCK,1)
  assert capture['protectedHashes']==self.binding['protectedHashes']
  for name,pin in self.binding['protectedHashes'].items():assert sha(name)==pin,name
  assert capture['environment']==self.command['environment']
  return {'buildId':self.build_id,'buildTime':self.build_time,'releasePlan':str(self.plan_ref['path']),'releasePlanSha256':self.plan_ref['sha256'],'environment':capture['environment'],'protectedHashes':capture['protectedHashes'],'outBefore':capture['outBefore']}

# Two finite L optimization successors, consumed by the existing direct entry points.
OPT_CONTROL=Path('E:/muwindown/日志/分析/L双版优化接续')
OPT_BUILDS={'121':'multiwindow-full-stock30814-20261203-203620',
            '131':'multiwindow-full-05.33.33-20261203-203720'}

def optimization_load(path,pin,version):
 path=Path(path)
 assert version in OPT_BUILDS and path==OPT_CONTROL/('freeze-'+version)/'input.json' and sha(path)==pin
 return OptimizationInputs(path,read(path),version)

class OptimizationInputs:
 def __init__(self,path,b,version):
  from release_contract import file_map
  self.path,self.binding,self.version=path,b,version
  assert b['kind']=='finite-L-logcat-optimization-20261203' and b['buildId']==OPT_BUILDS[version]
  assert b['executionApproved'] is False and b['mainlineMustAcceptFreezeBeforeExecution'] is True
  self.plan=read(bound(b['plan']));self.previous=read(bound(b['previousRecord']))
  assert self.plan['buildId']==b['buildId'] and self.plan['diagnosticTransport']=='MWEnhance-logcat-v1'
  assert self.previous['id']=={'121':'multiwindow-full-stock30814-20261202-214124','131':'multiwindow-full-05.33.33-20261203-072224'}[version]
  self.command=read(bound(b['producerCommand']));self.contract=read(bound(b['producerContract']))
  self.audit=Path(self.contract['audit']);assert self.audit.parent==ROOT/'.work'
  self.decoded=Path(b['decodedRoot']);self.baseline=read(bound(b['normalizer']))
  self.compatibility={'preflight':self.baseline['preflight'],'compatibility':self.baseline['preflight']['compatibility'],'normalizedSource':self.baseline['normalizedSource']}
  for name,pin in b['tools'].items():assert sha(name)==pin,name
  self.inputs={'original':Path(b['stock']['path']),'previousApk':Path(b['previousApk']['path']),'authorProfile':ROOT/'.local/aep/author-profile.json'}
  for key in ('stock','previousApk'):assert Path(b[key]['path']).stat().st_size==b[key]['size']
  assert b['previousApk']['sha256']==self.previous['sha256'] and b['previousApk']['size']==self.previous['filesize']
  assert self.contract['buildId']==b['buildId'] and self.command['argv'][self.command['argv'].index('--build-id')+1]==b['buildId']
  old=file_map(self.previous);expected=read(bound(b['expectedInputs']))
  rows={x['path']:x for x in self.plan['allowedChanges']}
  assert {k for k in old.keys()|expected.keys() if old.get(k)!=expected.get(k)}==rows.keys()
  assert len(rows)==(20 if version=='121' else 17)
  for name,row in rows.items():
   assert row['beforeSha256']==old.get(name) and row['afterSha256']==expected.get(name)
   p=self.decoded/name
   assert (sha(p) if p.exists() else None)==row['afterSha256']
   assert sha(ROOT/row['beforeFile'])==row['beforeSha256']
  assert sha(bound(b['metadata']))==self.contract['input']['metadata']['sha256']
  assert b['featureGenerationDelta']==self.plan['featureGenerationDelta']

 def script_pin(self,script,expected,report):
  assert report==ROOT/'.work/feature-generation-endoyjli/report.json'
  return self.binding['tools'][str(ROOT/script)] if script=='scripts/release_contract.py' else expected

 def sources(self,record=None):
  from release_contract import check_feature_generation,file_map
  features=check_feature_generation(self.plan if self.version=='131' else read(bound(self.binding['shared131Plan'])),
      reviewed_script_pin=self.script_pin,reviewed_source_delta=self.binding['featureGenerationDelta'])
  dep=read(bound(self.binding['loggerSelection']))
  assert len(dep['generated_smali'])==4
  for item in dep['generated_smali']:assert sha(self.decoded/item['path'].removeprefix('target/decoded/'))==item['sha256']
  if self.version=='131':return features,dep
  import package_inputs_legacy121 as package
  maintained=package.load_profile(ROOT,'full',{'path':package.CURRENT,'sha256':self.binding['selection']['sha256']})
  selected=read(bound(self.binding['generatedTargets']));generated=[]
  assert len(selected)==284
  for path,pin in selected.items():
   p=self.decoded/path.removeprefix('target/decoded/');assert sha(p)==pin
   from snapshot_log_methods import parse_methods
   generated.append({'path':path,'class':parse_methods(p.read_bytes())[0],'sha256':pin})
   if record is not None:assert file_map(record)[path.removeprefix('target/decoded/')]==pin
  return maintained,{'generated':generated},dep

 def decoded_file(self,value):
  relative=value.removeprefix('target/decoded/')
  return self.decoded/self.binding.get('hostLocators',{}).get(relative,relative)

 def exact_outside(self,owner,before,source,final):
  # Structures derive from preserved raw before/after files, not just their field names.
  from aep_runtime import canonical_smali
  import release_contract as rc
  entries=read(bound(self.binding['outsideStructures']))
  row=next(x for x in entries if x['owner']==owner)
  def encode(x):return json.dumps(x,ensure_ascii=False,sort_keys=True)
  assert encode(before)==encode(row['before']) and encode(source)==encode(final)==encode(row['after']),owner
  assert sha(ROOT/row['beforeFile'])==row['beforeSha256']
  assert sha(self.decoded/row['path'])==row['afterSha256']

 def historical(self,hosts=None):
  protected={};rows=self.binding['historicalHosts']
  assert len(rows)==6
  for row in rows:
   assert sha(self.decoded/row['path'])==row['assemblySha256']==file_map_local(self.previous)[row['path']]
   protected[str(self.decoded/row['path'])]=row['assemblySha256']
   q=ROOT/'patches/logging-hosts'/row['snapshotPath'];assert sha(q)==row['snapshotSha256'];protected[str(q)]=row['snapshotSha256']
  return protected,[]

 def oem(self,maintained,current):
  import legacy121_release as legacy
  return legacy.validate_oem_selection_inputs(self.decoded.parent.parent,self.plan,current,{'profile':'full'},Path(self.binding['selection']['path']))

 def partition(self,owner,features):
  path=next(x['path'] for x in features['generated'] if x['class']==owner).removeprefix('target/decoded/').split('/')[0]
  return ('classes' if path=='smali' else path.replace('smali_',''))+'.dex'

 def metadata_identity(self,record,metadata):
  import io
  assert Path(metadata)==bound(self.binding['metadata'])
  receipt=read(self.audit/'producer-output.json');q=Path(receipt['workingRoot'])/'metadata.json'
  obj=read(metadata);buffer=io.BytesIO();stream=io.TextIOWrapper(buffer,encoding='utf-8',newline=None)
  stream.write(json.dumps(obj,ensure_ascii=False,indent=2)+'\n');stream.flush()
  assert read(q)==obj and q.read_bytes()==buffer.getvalue() and sha(q)==record['metadataSha256']
  assert record['originalApkSha256']==self.binding['stock']['sha256']
  self.metadata_verification={'input':self.binding['metadata'],'producer':{'path':str(q),'sha256':sha(q)},'exactSerializedBytesEqual':True}

 def resources(self,record,apk):
  import zipfile
  receipt=read(self.audit/'producer-output.json')
  assert Path(record['resourcePreservation']['path'])==Path(receipt['workingRoot'])/'resource-preservation.json'
  fact=read(bound(record['resourcePreservation']));expected=read(bound(self.binding['archiveExpectation']))
  assert fact['buildId']==self.binding['buildId'] and fact['profile']=='full'
  assert fact['contract']['sha256']==self.binding['resources']['sha256']
  assert fact['newThirteenUnchanged'] and fact['manifestExactStock'] and fact['unselectedPayloadsUnchanged']
  assert fact['layoutOverlay']['compiledLayoutSha256']==expected['compiledLayoutSha256']
  assert {'apktool','signature','zipalign16K','finalApkRuntime','aepCreateSelfCheck','aepStructure'}<=set(record['checks'])
  with zipfile.ZipFile(apk) as archive:
   assert sorted(n for n in archive.namelist() if n.startswith('res/') and not n.endswith('/'))==expected['resourceMemberSet']
   for name,pin in expected['expectedResourcePayloads'].items():assert hashlib.sha256(archive.read(name)).hexdigest()==pin,name

 def logcat_final(self,classes):
  from snapshot_log_methods import parse_methods
  rows=read(bound(self.binding['logcatAssertions']))
  for row in rows:
   p,methods,_=classes[row['owner']];text=p.read_text(encoding='utf-8')
   for token in row['required']:assert token in text,(row['owner'],token)
   for token in row['forbidden']:assert token not in text,(row['owner'],token)
   for name in row['requiredMethods']:assert name in methods,(row['owner'],name)
  road=classes['Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;'][1]
  assert '.catch' in road['ssSystemLog(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)Z']['text']
  writer=road['systemWrite(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;JJJJJ)Z']['text']
  assert '->codePointAt(I)I' in road['systemChunkEnd(Ljava/lang/String;II)I']['text']
  assert '->charCount(I)I' in road['systemChunkEnd(Ljava/lang/String;II)I']['text']
  assert '->println(ILjava/lang/String;Ljava/lang/String;)I' in writer and '->tryLock()Z' in writer and '.catch' in writer

 def execution(self):
  from producer_outputs import snapshot,_legacy121_tool_paths
  capture=read(self.audit/('direct'+self.version+'-execution-inputs.json'))
  assert capture['buildId']==self.binding['buildId'] and capture['bindingSha256']==sha(self.path)
  assert capture['commandSha256']==sha(bound(self.binding['producerCommand']))
  r=read(self.audit/'producer-output.json');assert r['kind']=='original-build-producer-receipt' and r['buildSucceeded'] is True
  assert r['buildId']==self.binding['buildId'] and r['contractSha256']==sha(bound(self.binding['producerContract']))
  assert r['workRoot']==str(self.audit/'build-work') and r['signRoot']==str(self.audit/'sign-work')
  work=Path(r['workingRoot']);assert work.parent==self.audit/'build-work' and work.name.startswith('aep-build-')
  assert read(work/'cleanup-retained.json')['buildSucceeded'] is True
  assert r['work']==snapshot(self.audit/'build-work',('aep-build.lock',)) and r['sign']==snapshot(self.audit/'sign-work')
  expected={str(ROOT/'.tools/app-enhance/scripts'/n) for n in ('producer_outputs.py','build_aep.py','sign_apk.py')}
  expected|=_legacy121_tool_paths(self.command['argv'])
  assert set(r['tools'])==expected
  for name,pin in r['tools'].items():assert sha(name)==pin==self.binding['tools'][name]
  lock=Path(r['releasedLockToVerify']);assert lock==self.audit/'build-work/aep-build.lock'
  import msvcrt
  with lock.open('r+b') as f:
   msvcrt.locking(f.fileno(),msvcrt.LK_NBLCK,1);f.seek(0);msvcrt.locking(f.fileno(),msvcrt.LK_UNLCK,1)
  assert capture['protectedHashes']==self.binding['protectedHashes']
  assert capture['environment']==self.command['environment']
  return {'buildId':self.binding['buildId'],'releasePlan':str(self.path),'releasePlanSha256':sha(self.path),'environment':capture['environment'],'protectedHashes':capture['protectedHashes'],'outBefore':capture['outBefore']}

def file_map_local(record):
 from release_contract import file_map
 return file_map(record)

def optimization_capture(path,pin,version):
 x=optimization_load(path,pin,version)
 assert not x.audit.exists()
 for k,v in x.command['environment'].items():assert os.environ.get(k)==v,k
 for n,h in x.binding['protectedHashes'].items():assert sha(n)==h,n
 for suffix in ('.apk','.json','.aep.json'):assert not (ROOT/'out'/(x.binding['buildId']+suffix)).exists()
 from aep import aep_name
 meta=read(bound(x.binding['metadata']));label=tuple(meta['offlineAepLabel'][k] for k in ('application','model','productVersion'))
 assert not (ROOT/'out'/aep_name({'target':x.plan['target'],'buildTime':x.contract['buildTime']},label)).exists()
 out={p.relative_to(ROOT/'out').as_posix():{'size':p.stat().st_size,'mtimeNs':p.stat().st_mtime_ns} for p in (ROOT/'out').rglob('*') if p.is_file()}
 x.audit.mkdir();(x.audit/'temp').mkdir()
 value={'buildId':x.binding['buildId'],'bindingSha256':pin,'commandSha256':sha(bound(x.binding['producerCommand'])),'environment':x.command['environment'],'protectedHashes':x.binding['protectedHashes'],'outBefore':out}
 with (x.audit/('direct'+version+'-execution-inputs.json')).open('x',encoding='utf-8') as f:json.dump(value,f,ensure_ascii=False,indent=2)

if __name__=='__main__':
 import argparse
 p=argparse.ArgumentParser();p.add_argument('--input',type=Path,required=True);p.add_argument('--sha256',required=True);p.add_argument('--capture-before-producer',action='store_true',required=True);a=p.parse_args()
 capture_before(a.input,a.sha256)
