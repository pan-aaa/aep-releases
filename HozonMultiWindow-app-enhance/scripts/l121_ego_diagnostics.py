"""One exact L121 passive diagnostic successor; original producer/final gates remain authoritative."""
from pathlib import Path
import copy,json,hashlib,os,re
from l121_ribbon_successor import Inputs as RibbonInputs, selection_successor as ribbon_selection
ROOT=Path('E:/muwindown/HozonMultiWindow-app-enhance')
ASSEMBLY=Path('E:/muwindown/.work/desktop-statusbar-parity/out/full-statusbar-r5-20261202')
FRESH=Path('E:/muwindown/日志/分析/车模灯效/实施准备/121诊断出包-20261206-historical-binding-successor/input.json')
KIND='fresh-l121-ego-passive-diagnostics'
LINK_FRESH=Path('E:/muwindown/日志/分析/L实施准备/121联动修复-20261206/input.json')
LINK_CONTRACT={'path':'E:/muwindown/日志/分析/L实施准备/121联动修复-20261206/A-only-preparation/a-consumer-contract.json','sha256':'8d87ed3b67b7d1410ae1b271e100a804da84b2f366409127ef3c1fde7e15cc4a'}

def link_contract(selection):
 if len(selection['diagnostics'])==5:return None
 c=read(bound(LINK_CONTRACT))
 accepted=read(bound(c['acceptedSelection']))
 expected=copy.deepcopy(accepted);expected['diagnostics']+=c['newRows']
 assert selection==expected and len(c['newRows'])==33
 assert sum(row['generated'] for row in c['newRows'])==26
 assert c['expectedGeneratedCount']==315 and c['expectedFreshDelta']==33
 for item in c['acceptedSourceManifests']:bound(item)
 return c

def sha(p):return hashlib.sha256(Path(p).read_bytes()).hexdigest()
def read(p):return json.loads(Path(p).read_text(encoding='utf-8-sig'))
def bound(x):
 from producer_outputs import plain
 p=plain(x['path']);assert sha(p)==x['sha256'],str(p);return p

def selection_successor(b):
 import package_inputs_legacy121 as package
 assert b['kind']==KIND
 linked=link_contract(b)
 assert len(b['diagnostics'])==(38 if linked else 5)
 result=copy.deepcopy(ribbon_selection(b['inheritedRibbon']))
 stock=package.stock_inventory();expected=set()
 for row in b['diagnostics']:
  path=row['path'];assert path.startswith('target/decoded/') and path.endswith('.smali') and path not in expected
  expected.add(path);rel=path.removeprefix('target/decoded/');source=bound(row['provider'])
  assert sha(source)==row['afterSha256']
  existing=[x for x in result['operations'] if x['path']==path]
  assert len(existing)<=1
  if existing:
   assert existing[0]['afterSha256']==row['selectedBeforeSha256']
   for seq in [result['data']['changes']['changes'],*[result['data']['components'][k] for k in ('decodedOperations','sourceOnlyOperations','generated')]]:
    for item in seq:
     if item['path']==path:item['afterSha256']=row['afterSha256']
  else:
   assert stock.get(rel)==row['selectedBeforeSha256']
   operation={'path':path,'action':'add' if rel not in stock else 'edit','beforeSha256':stock.get(rel),'afterSha256':row['afterSha256']}
   result['data']['changes']['changes'].append(operation)
   result['data']['components']['generated' if row['generated'] else 'decodedOperations'].append(copy.deepcopy(operation))
  if row['generated']:
   assert path not in result['data']['generatedTargets'];result['data']['generatedTargets'][path]=row['afterSha256']
  else:assert path not in result['data']['generatedTargets']
  result['providers'][path.casefold()]={'targetPath':path,'source':{'path':str(source.relative_to(ROOT)).replace(chr(92),'/'),'sha256':row['afterSha256']}}
 result['operations']=result['data']['changes']['changes']
 assert len(result['data']['generatedTargets'])==(315 if linked else 289)
 assert package.triples(result['operations'])==package.triples(sum([result['data']['components'][k] for k in ('decodedOperations','sourceOnlyOperations','generated')],[]))
 result['successor']=b
 return result

def load(path,pin):
 path=Path(path);assert path in (FRESH,LINK_FRESH) and sha(path)==pin
 return Inputs(path,read(path))

class Inputs(RibbonInputs):
 def __init__(self,path,b):
  from release_contract import file_map
  self.path,self.binding,self.final_recovery=path,b,None
  linked=link_contract(b['selectionSuccessor']);assert (Path(path)==LINK_FRESH)==(linked is not None)
  if linked:assert b['historicalHosts']==linked['historicalHosts']
  assert b['kind']==KIND and re.fullmatch(r'multiwindow-full-stock30814-20261206-[0-9]{6}-diagnostic',b['buildId'])
  self.plan=read(bound(b['plan']));self.previous=read(bound(b['previousRecord']))
  assert self.previous['id']=='multiwindow-full-stock30814-20261202-214124'
  self.command=read(bound(b['producerCommand']));self.contract=read(bound(b['producerContract']))
  self.audit=Path(self.contract['audit']);self.decoded=Path(b['decodedRoot'])
  assert self.audit.parent==ROOT/'.work' and self.decoded==ASSEMBLY/'target/decoded'
  assert self.contract['buildId']==self.plan['buildId']==b['buildId']
  assert self.command['argv'][self.command['argv'].index('--build-id')+1]==b['buildId']
  assert self.command['argv'][self.command['argv'].index('--build-time')+1]==self.plan['buildTime']
  assert self.plan['diagnosticTransport']=='MWEnhance-logcat-v1' and self.plan['featureProfile']=='full'
  self.maintained=selection_successor(b['selectionSuccessor'])
  self.baseline=read(bound(b['normalizer']));self.compatibility={'preflight':self.baseline['preflight'],'compatibility':self.baseline['preflight']['compatibility'],'normalizedSource':self.baseline['normalizedSource']}
  for n,h in b['tools'].items():assert sha(n)==h,n
  formal=read(bound(b['currentFormalRecord']));assert formal['id']==('multiwindow-full-stock30814-20261206-113449-diagnostic' if linked else 'multiwindow-full-stock30814-20261204-153845')
  if linked:assert b['currentFormalRecord']==linked['acceptedBaselineRecord'] and b['currentFormalApk']==linked['acceptedBaselineApk']
  assert b['currentFormalApk']['sha256']==formal['sha256'] and Path(b['currentFormalApk']['path']).stat().st_size==formal['filesize']
  expected=read(bound(b['expectedInputs']));prior=file_map(formal)
  delta={x['path'].removeprefix('target/decoded/'):x for x in (linked['newRows'] if linked else b['selectionSuccessor']['diagnostics'])}
  if linked:
   for row in b['selectionSuccessor']['diagnostics'][:5]:assert prior.get(row['path'].removeprefix('target/decoded/'))==row['afterSha256']
  assert {p for p in prior.keys()|expected.keys() if prior.get(p)!=expected.get(p)}==delta.keys()
  for p,row in delta.items():assert prior.get(p)==row['selectedBeforeSha256'] and expected[p]==row['afterSha256']
  old=file_map(self.previous);changes={x['path']:x for x in self.plan['allowedChanges']}
  assert {p for p in old.keys()|expected.keys() if old.get(p)!=expected.get(p)}==changes.keys()
  for p,row in changes.items():
   assert row['beforeSha256']==old.get(p) and row['afterSha256']==expected.get(p)
   live=self.decoded/p;assert (sha(live) if live.exists() else None)==row['afterSha256'],p
  assert self.plan['comparisonBaseline']['apk']==b['previousApk']
  bound(b['metadata']);bound(b['resources']);bound(b['diagnosticSource']);bound(b['generation'])

 def sources(self,record):
  from release_contract import file_map
  from snapshot_log_methods import parse_methods
  expected=read(bound(self.binding['expectedInputs']));assert file_map(record)==expected
  assert record['buildTime']==self.plan['buildTime'] and record['id']==self.binding['buildId']
  generated=[]
  for path,pin in self.maintained['data']['generatedTargets'].items():
   source=self.decoded_file(path);assert sha(source)==pin==expected[path.removeprefix('target/decoded/')]
   generated.append({'path':path,'class':parse_methods(source.read_bytes())[0],'sha256':pin})
  assert len(generated)==(315 if self.path==LINK_FRESH else 289)
  dep=read(bound(self.binding['loggerSelection']));assert len(dep['generated_smali'])==4
  for x in dep['generated_smali']:assert sha(self.decoded_file(x['path']))==x['sha256']
  return self.maintained,{'generated':generated},dep

 def oem(self,maintained,current):
  from legacy121_release import validate_oem_selection_inputs
  assert maintained==self.maintained
  return validate_oem_selection_inputs(ASSEMBLY,self.plan,current,{'profile':'full'},ROOT/self.plan['selection']['path'],maintained_successor=maintained,successor_binding=self.binding['selectionSuccessor'])

 def exact_outside(self,owner,before,source,final):
  if self.path==LINK_FRESH:
   contract=read(bound(LINK_CONTRACT))
   matches=[row for row in contract['outsideStructures'] if row['owner']==owner]
   assert len(matches)<=1
   if matches:
    def packed(value):return [list(value[0]),{key:list(block) for key,block in value[1].items()}]
    row=matches[0]
    assert packed(before)==row['before'] and packed(source)==packed(final)==row['after'],('Exact A structure differs',owner)
    return
  inherited=read(bound(self.binding['outsideStructures']))
  if any(row['owner']==owner for row in inherited):
   return super().exact_outside(owner,before,source,final)
  assert before==source==final,('Unexpected class/field/annotation change',owner)

 def logcat_final(self,classes):
  super().logcat_final(classes)
  from snapshot_log_methods import parse_methods
  owner='Lcom/hozonauto/multiwindow/roadtest/EgoLightProbe;';p,methods,part=classes[owner]
  assert part=='classes3.dex'
  text=p.read_text(encoding='utf8')
  assert not any(s.split('(')[0].endswith('131') for s in methods)
  assert 'logging_enabled=true' in text and 'rgb_default_configured=false' in text and 'rendered=unknown' in text
  assert '->ssLog(Ljava/lang/String;Ljava/lang/String;)V' in methods['emit(IIJLjava/lang/String;)V']['text']
  assert not any(token in text for token in ('Ljava/io/','setIntProperty','setProperty','SendMsgToUnity','EgoLightArbiter'))
  for row in self.binding['selectionSuccessor']['diagnostics'][:5]:
   if row['generated']:continue
   owner=read(bound(self.binding['integrationManifest']))['ownerByPath'][row['path']]
   body=classes[owner][0].read_text(encoding='utf8')
   for signature in row['calls']:assert 'Lcom/hozonauto/multiwindow/roadtest/EgoLightProbe;->'+signature in body

def capture_before(path,pin):
 x=load(path,pin)
 review=read(bound(x.binding['executionReview']))
 assert review['decision']=='accepted-l121-ego-diagnostic-original-producer-and-final'
 assert review['reviewerThreadId']=='01a233ef-7539-72f3-abcc-913539563662'
 assert review['executorThreadId']!='01a233ef-7539-72f3-abcc-913539563662'
 assert review['freezeRecipeSha256']==x.binding['freezeRecipe']['sha256']
 bound(x.binding['freezeRecipe'])
 assert review['integrationManifestSha256']==x.binding['integrationManifest']['sha256']
 assert x.audit.is_dir() and {p.name for p in x.audit.iterdir()}=={'temp'}
 assert {k:os.environ.get(k) for k in x.command['environment']}==x.command['environment']
 for n,h in x.binding['protectedHashes'].items():assert sha(n)==h,n
 from aep import aep_name
 meta=read(bound(x.binding['metadata']));label=tuple(meta['offlineAepLabel'][k] for k in ('application','model','productVersion'))
 names=[x.binding['buildId']+s for s in ('.apk','.json','.aep.json')]+[aep_name({'target':x.plan['target'],'buildTime':x.plan['buildTime']},label)]
 assert not any((ROOT/'out'/n).exists() for n in names)
 out={p.relative_to(ROOT/'out').as_posix():{'size':p.stat().st_size,'mtimeNs':p.stat().st_mtime_ns} for p in (ROOT/'out').rglob('*') if p.is_file()}
 value={'kind':'fresh121-before-producer','buildId':x.binding['buildId'],'bindingSha256':pin,'commandSha256':x.binding['producerCommand']['sha256'],'protectedHashes':x.binding['protectedHashes'],'environment':x.command['environment'],'outBefore':out}
 with (x.audit/'direct121-execution-inputs.json').open('x',encoding='utf8') as f:json.dump(value,f,ensure_ascii=False,indent=2)
