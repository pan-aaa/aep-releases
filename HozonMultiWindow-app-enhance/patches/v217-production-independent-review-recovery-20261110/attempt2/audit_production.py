"""Independent read-only exact production acceptance checks; never applies/approves/builds."""
from pathlib import Path
import difflib,hashlib,json,sys

R=Path(__file__).resolve().parent;ROOT=Path('E:/muwindown/HozonMultiWindow-app-enhance')
H=ROOT/'patches/v217-mainline-integration-20261110'
CANDIDATE=ROOT/'patches/v216-health-follow-cover-sr-retain-r3-isolated-20261110';C=CANDIDATE/'candidate/project'
F=Path('E:/muwindown/HozonMultiWindow-app-enhance/patches/v216-cumulative-independent-review-20261110/finalaudit')
sys.dont_write_bytecode=True;sys.path.insert(0,str(ROOT/'scripts'))
from reverify_release import inventory
from release_contract import (file_map,method_delta,outside_methods,load_plan,check_changes,check_feature_generation,check_historical_hosts,verify_versions)
from snapshot_log_methods import parse_methods

def sha(p):
 h=hashlib.sha256()
 with Path(p).open('rb') as stream:
  for b in iter(lambda:stream.read(1048576),b''):h.update(b)
 return h.hexdigest()
def read(p):return json.loads(Path(p).read_bytes())
def save(name,data):
 p=R/name
 with p.open('x',encoding='utf-8') as out:json.dump(data,out,ensure_ascii=False,indent=2);out.write('\n')
def digest(s):return hashlib.sha256(s.encode()).hexdigest()

assert Path.cwd().resolve()==ROOT.resolve() and not sys.flags.optimize
assert not (R/'PRODUCTION-CHECK.json').exists()
assert (H/'production-verification.json').is_file(),'Wait for fixed actual mainline production receipt'
assert sha(F/'SHA256.json')=='94ebb4597face990ec35d27a2fd8f938b9f081ec5be6499cf5f471441b5c549b'
assert sha(F/'REVIEW.json')=='8d523df4b31a74b7f4dfa9cee6db2d10cff3ff59abd0b331d86381f049955b05'
assert sha(CANDIDATE/'SHA256.json')=='2d59cf0bd8f0156790cb0431d137c0fdc9fec4d991a30005d621b42b35f19d47'
received=read(H/'RECEPTION.json');receipt=read(H/'production-verification.json');before=read(H/'INPUTS-BEFORE.json');preflight=read(H/'APPLICATION-PREFLIGHT.json')
assert received['candidateAccepted'] and received['revision']==receipt['revision']=='V2.0.17'
assert received['candidateSealSha256']=='2d59cf0bd8f0156790cb0431d137c0fdc9fec4d991a30005d621b42b35f19d47'
assert receipt['status']=='passed' and receipt['receptionSha256']==sha(H/'RECEPTION.json')
assert not receipt['reviewedReleaseApproved'] and not receipt['fullBuildStarted'] and not receipt['runtimeVerified']
assert not receipt['srRecoveryProven'] and receipt['sourceFollowIncluded'] and receipt['pauseRetentionIncluded']
current=inventory();assert current==receipt['inputs']
oldfreeze=read(ROOT/'patches/lyrics-health-r7-next-20261110/FREEZE.json');assert before==oldfreeze['inputs']
save('INPUTS.json',current)
measured=read(F/'MEASURED.json');candidate_inputs={rel.removeprefix('candidate/project/'):row['sha256'] for rel,row in measured['files'].items() if rel.startswith('candidate/project/')}
expected_candidate={k:v for k,v in candidate_inputs.items() if k in current}
for rel,d in expected_candidate.items():
 if rel in {'metadata/aep.json','metadata/release-plan.json','metadata/local-tools.json'}:continue
 assert current[rel]==d,('Production differs from approved cumulative source/class/input',rel)
assert current['metadata/local-tools.json']==before['metadata/local-tools.json']
for name,h in [('scripts/verify_release.py','44d8f281090081749cb5bf414e8e8180d588dbb9aeef4a4191ea714c6ea798e8'),('metadata/build-baseline.json','34c0d15d6834e9f561ac93b6478a8b0c988d2fceed96d3925b4bf9bd0da83629')]:assert current[name]==h
# Derive exact read-only preflight rows rather than trusting the 74-row receipt alone.
actual_rows={e['target']:e for e in preflight['rows']};assert len(actual_rows)==len(preflight['rows'])
expected_rows={}
cg=read(CANDIDATE/'GENERATION.json');gf=read(C/cg['installed']['report']);generated={e['path']:e['sha256'] for e in gf['generated']};sources={e['path']:e['sha256'] for e in gf['sources']}
for rel,d in candidate_inputs.items():
 if not rel.startswith(('metadata/','scripts/','target/')):continue
 if before.get(rel)==d:continue
 action='exclude-isolated-tool-relocation' if rel=='metadata/local-tools.json' else 'regenerate-from-reviewed-java' if rel in generated else 'await-independent-review-and-exact-application'
 expected_rows[rel]=dict(before=before.get(rel),after=d,action=action)
assert actual_rows.keys()==expected_rows.keys()
for rel,e in expected_rows.items():
 a=actual_rows[rel];assert (a['beforeSha256'],a['afterSha256'],a['action'])==(e['before'],e['after'],e['action'])
 assert Path(a['candidatePath']).as_posix()==(C/rel).relative_to(ROOT).as_posix()
targets={e['target']:e for e in received['targets']};assert len(targets)==len(received['targets'])
assert set(targets)=={rel for rel,e in expected_rows.items() if e['action']=='await-independent-review-and-exact-application'}
for rel,e in targets.items():assert e['beforeSha256']==before.get(rel) and e['afterSha256']==current[rel]==candidate_inputs[rel]
delta={rel for rel in before.keys()|current.keys() if before.get(rel)!=current.get(rel)}
assert not before.keys()-current.keys()
allowed=set(targets)|set(generated)|{'metadata/release-plan.json','metadata/aep.json'}
assert delta<=allowed
assert receipt['changedProductionFiles']=={rel:dict(beforeSha256=before.get(rel),afterSha256=current[rel]) for rel in sorted(delta)}
assert receipt['preservedInputs']==len(current)-len(delta)
host_count=0;hunks=read(H/'HOST-APPLICATION-HUNKS.json');hunkmap={e['path']:e for e in hunks};assert len(hunkmap)==len(hunks)
for rel,row in actual_rows.items():
 if 'methods' not in row:continue
 host_count+=1;snapshot=H/'before-production'/rel;assert sha(snapshot)==before[rel]
 left=snapshot.read_bytes();right=(ROOT/rel).read_bytes()
 assert method_delta(left,right)==row['methods']==hunkmap[rel]['methods']
 assert digest(outside_methods(left))==row['outsideMethodsBeforeSha256'] and digest(outside_methods(right))==row['outsideMethodsAfterSha256']
 if outside_methods(left)!=outside_methods(right):
  assert rel.endswith('/MultiWindowDataManager$2.smali')
  assert outside_methods(right).replace('\n.field sSrDiagnosticRequest:J','',1)==outside_methods(left)
  assert '.field sSrDiagnosticRequest:J' not in outside_methods(left)
 a=left.decode().splitlines(keepends=True);b=right.decode().splitlines(keepends=True)
 changes=[op for op in difflib.SequenceMatcher(None,a,b,autojunk=False).get_opcodes() if op[0]!='equal']
 assert [list(x) for x in changes]==hunkmap[rel]['hunks']
assert host_count==8
for e in received['compileOnlyDependencies']:
 assert sha(ROOT/e['path'])==e['sha256']==candidate_inputs[e['path']]
 assert e['path'] not in current
 if e['beforeSha256'] is not None and e['beforeSha256']!=e['sha256']:assert sha(H/'before-dependencies'/e['path'])==e['beforeSha256']
# Actual installed generation must equal every approved source and generated hash.
gp=ROOT/receipt['featureGeneration']['report'];assert sha(gp)==receipt['featureGeneration']['sha256']
g=read(gp);assert g['status']=='passed' and g['installed'] and g['inputsUnchanged'] and not g['stubInDex']
assert {e['path']:e['sha256'] for e in g['sources']}==sources==received['expectedGeneration']['sourceSha256']
assert {e['path']:e['sha256'] for e in g['generated']}==generated==received['expectedGeneration']['generatedSha256']
assert len(sources)==34 and len(generated)==len(g['dexClasses'])==131
for rel,d in (sources|generated).items():assert current[rel]==d
for e in g['generated']:assert sha(ROOT/e['generatedPath'])==e['sha256']
assert all(e['exitCode']==0 for e in g['commands'])
combined_path=ROOT/receipt['combinedVerification']['report'];assert sha(combined_path)==receipt['combinedVerification']['sha256']
combined=read(combined_path);assert combined['status']=='passed' and combined['featureReportSha256']==sha(gp)
assert combined['checkedClasses']==280 and combined['reviewedScopeClasses']==280
assert not combined['staticChecks']['errors'] and not combined['staticChecks']['unresolvedInheritedMembers']
assert all(e['exitCode']==0 for e in combined['commands'])
assert all(sha(ROOT/rel)==d for rel,d in combined['inputs'].items())
assert sha(combined_path.with_name('combined.dex'))==combined['assembledDexSha256']=='58aa5a246f8af7347b5f63a37ae7b7658acaac77be39b46c2b918732224f5e30'
scope=read(F/'SELECTED-SCOPE.json');wanted={owner:dict(path=str(Path(path).relative_to(ROOT)),methods=None if owner in scope['primary'] else scope['incoming'][owner]) for owner,path in scope['sourceFiles'].items()}
actualscope={e['class']:e for e in received['hostVerificationScope']};assert len(actualscope)==280 and actualscope.keys()==wanted.keys()
for owner,e in actualscope.items():
 p=ROOT/e['path'];assert parse_methods(p.read_bytes())[0]==owner
 assert e['sha256']==current[e['path']]==sha(Path(scope['sourceFiles'][owner]))
 assert e['methods']==wanted[owner]['methods']
surface=received['actualFrameworkSurface'];assert sha(ROOT/surface['path'])==surface['sha256']=='ee2539439af0fad957b84d61abccc15999477da3824ae0dbfdad3225d2c767c0'
# Preserve every trusted old historical preimage while adding only exact new overlays.
plan_path,plan,history=load_plan(ready=False);assert not plan['reviewed'] and plan['enhancementRevision']=='V2.0.17'
oldplan=read(H/'before-production/metadata/release-plan.json');assert oldplan['reviewed'] and oldplan['enhancementRevision']=='V2.0.16'
assert plan['previousRecord']==oldplan['previousRecord'] and plan['loggingGeneration']==oldplan['loggingGeneration']
for key in set(plan)|set(oldplan):
 if key not in {'reviewed','enhancementRevision','featureGeneration','allowedChanges'}:assert plan[key]==oldplan[key],key
oldallowed={e['path']:e for e in oldplan['allowedChanges']};newallowed={e['path']:e for e in plan['allowedChanges']}
assert oldallowed.keys()<=newallowed.keys()
for rel,e in oldallowed.items():
 n=newallowed[rel];assert e['beforeSha256']==n['beforeSha256']
 if 'beforeFile' in e:assert n['beforeFile']==e['beforeFile'] and sha(ROOT/n['beforeFile'])==e['beforeSha256']
oldmap=file_map(history)
for rel,e in newallowed.items():
 if e['beforeSha256'] is not None and rel.endswith('.smali'):
  assert e['beforeFile']==received['productionPreimages']['target/decoded/'+rel]
  assert sha(ROOT/e['beforeFile'])==oldmap[rel]==e['beforeSha256']
changed=check_changes(plan,history,current={k.removeprefix('target/decoded/'):v for k,v in current.items() if k.startswith('target/decoded/')})
actualgen=check_feature_generation(plan);protected,overlays=check_historical_hosts(plan)
assert len(actualgen['generated'])==131
meta=read(ROOT/'metadata/aep.json');oldmeta=read(H/'before-production/metadata/aep.json')
assert meta['description']==received['approvedDescription'];verify_versions(plan,meta)
assert {k for k in meta if meta[k]!=oldmeta[k]}=={'description'}
assert meta['activationMode']=='vin' and meta['enhancementId']==oldmeta['enhancementId']
assert '不宣称已解决SR渲染故障' in meta['description'] and 'V2.0.17' in meta['description']
assert inventory()==current
save('PRODUCTION-CHECK.json',dict(status='passed-independent-exact-production',revision='V2.0.17',inputCount=len(current),changedFiles=len(delta),preservedFiles=len(current)-len(delta),targets=len(targets),preflightRows=len(actual_rows),hostFiles=host_count,sourceCount=34,generatedClasses=131,scopeClasses=280,compileOnlyDependencies=len(received['compileOnlyDependencies']),actualCombinedDexSha256=combined['assembledDexSha256'],exactMatchesPreviouslyIndependentlyReadBackFinalDex=True,historicalPreimagesExact=True,releasePlanChanges=len(changed),historicalOverlays=overlays,identityAndActivationUnchanged=True,originalCheckerAndNormalizerUnchanged=True,isolatedLocalToolsNotApplied=True,productionGenerationActuallyInstalled=True,productionFinalizerActualResultBound=True,productionVerificationSha256=sha(H/'production-verification.json'),receptionSha256=sha(H/'RECEPTION.json'),inputsUnchanged=True,productionWrites=False,fullBuildStarted=False,runtimeVerified=False))
print(json.dumps(read(R/'PRODUCTION-CHECK.json')),flush=True)
