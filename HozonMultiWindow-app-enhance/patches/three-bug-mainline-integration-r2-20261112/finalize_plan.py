"""Bind the generated union and exact cumulative overlays; final approval stays false."""
from pathlib import Path
import argparse,hashlib,json,sys
P=Path(__file__).resolve().parent;R=P.parent.parent
sys.dont_write_bytecode=True;sys.path.insert(0,str(R/'scripts'))
from release_contract import file_map,method_delta,outside_methods,check_changes,check_historical_hosts,check_feature_generation,verify_versions
from reverify_release import inventory
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def read(p):return json.loads(p.read_bytes())
def write(p,d):p.write_text(json.dumps(d,ensure_ascii=False,indent=2)+'\n',encoding='utf-8',newline='\n')
parser=argparse.ArgumentParser();parser.add_argument('--generation',required=True);args=parser.parse_args()
received=read(P/'RECEPTION.json');assert received['status']=='sources-applied-generation-pending'
gp=R/args.generation;g=read(gp)
assert g['status']=='passed' and g['installed'] and g['inputsUnchanged'] and not g['stubInDex']
assert all(row['exitCode']==0 for row in g['commands'])
accepted=read(P/'EXPECTED-GENERATION.json')
expected_sources=accepted['sources'];expected_classes=accepted['classes']
assert {row['path']:row['sha256'] for row in g['sources']}==expected_sources
assert {row['path']:row['sha256'] for row in g['generated']}==expected_classes
assert len(expected_sources)==36 and len(expected_classes)==146
assert all(sha(R/path)==digest for path,digest in {**expected_sources,**expected_classes}.items())
before=read(P/'INPUTS-BEFORE.json');current=inventory()
allowed={row['path'] for row in received['targets']}|set(expected_classes)|{'metadata/aep.json','metadata/release-plan.json'}
delta={p for p in before.keys()|current.keys() if before.get(p)!=current.get(p)}
assert delta<=allowed and not before.keys()-current.keys()
plan=read(R/'metadata/release-plan.json');assert not plan['reviewed'] and plan['enhancementRevision']=='V2.0.20'
history=read(R/plan['previousRecord']['path']);assert sha(R/plan['previousRecord']['path'])==plan['previousRecord']['sha256']
old=file_map(history);listed={row['path']:row for row in plan['allowedChanges']}
assert len(listed)==len(plan['allowedChanges'])
for path in sorted(delta):
 if not path.startswith('target/decoded/'):continue
 relative=path.removeprefix('target/decoded/')
 if relative not in listed:
  row=dict(path=relative,beforeSha256=old.get(relative),afterSha256=current[path])
  if old.get(relative) is not None:
   preimage=P/'before-production'/path;assert sha(preimage)==old[relative]
   row['beforeFile']=preimage.relative_to(R).as_posix()
  plan['allowedChanges'].append(row);listed[relative]=row
for row in plan['allowedChanges']:
 after=R/'target/decoded'/row['path'];row['afterSha256']=sha(after)
 if row['beforeSha256'] is not None and after.suffix=='.smali':
  left=(R/row['beforeFile']).read_bytes();right=after.read_bytes()
  assert hashlib.sha256(left).hexdigest()==row['beforeSha256']
  row['methods']=method_delta(left,right)
  row['outsideMethodsBeforeSha256']=hashlib.sha256(outside_methods(left).encode()).hexdigest()
  row['outsideMethodsAfterSha256']=hashlib.sha256(outside_methods(right).encode()).hexdigest()
plan['featureGeneration']=dict(report=args.generation,sha256=sha(gp))
check_changes(plan,history);check_feature_generation(plan);check_historical_hosts(plan)
meta=read(R/'metadata/aep.json');assert meta['description']==received['approvedDescription'];verify_versions(plan,meta)
write(R/'metadata/release-plan.json',plan)
received['generation']=plan['featureGeneration'];received['status']='generated-union-verified-host-gate-pending'
received['expectedGeneration']=dict(sources=expected_sources,classes=expected_classes)
write(P/'RECEPTION.json',received)
print(json.dumps(dict(status=received['status'],changedInputs=len(delta),featureClasses=len(expected_classes),releaseApproved=False)))
