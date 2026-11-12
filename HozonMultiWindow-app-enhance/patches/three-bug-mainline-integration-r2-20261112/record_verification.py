"""Record exact production verification without approving a release."""
from pathlib import Path
import hashlib,json,sys
P=Path(__file__).resolve().parent;R=P.parent.parent
sys.dont_write_bytecode=True;sys.path.insert(0,str(R/'scripts'))
from reverify_release import inventory
from release_contract import load_plan,check_changes,check_feature_generation,check_historical_hosts,verify_versions
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def read(p):return json.loads(p.read_bytes())
assert not (P/'production-verification.json').exists()
received=read(P/'RECEPTION.json');assert received['status']=='generated-union-verified-host-gate-pending'
gate=read(P/'validation-host/REPORT.json')
assert gate['status']=='passed' and gate['strictDebugOnlyReadbackEqual'] and gate['exactSingleHostInvokeChange']
assert gate['selectedClasses']==147 and gate['generatedClasses']==146
assert all(row['exitCode']==0 for row in gate['commands'])
assert gate['sourceGenerationSha256']==received['generation']['sha256']
abi=read(P/'validation-host/SDK-ACTUAL-HOST-ABI.json')
assert not abi['errors'] and not abi['unresolvedInheritedMembers']
_,plan,history=load_plan(ready=False)
assert not plan['reviewed'] and plan['enhancementRevision']=='V2.0.20'
check_changes(plan,history);check_feature_generation(plan);check_historical_hosts(plan)
verify_versions(plan,read(R/'metadata/aep.json'))
before=read(P/'INPUTS-BEFORE.json');current=inventory()
delta={path for path in before.keys()|current.keys() if before.get(path)!=current.get(path)}
allowed={row['path'] for row in received['targets']}|set(received['expectedGeneration']['classes'])|{'metadata/aep.json','metadata/release-plan.json'}
assert delta<=allowed and not before.keys()-current.keys()
for row in received['targets']:assert sha(R/row['path'])==row['afterSha256']
result=dict(status='passed',revision='V2.0.20',featureClasses=146,combinedClasses=147,
    inputs=current,changedProductionFiles={p:dict(beforeSha256=before.get(p),afterSha256=current[p]) for p in sorted(delta)},
    featureGeneration=received['generation'],receptionSha256=sha(P/'RECEPTION.json'),
    combinedVerification=dict(path=(P/'validation-host/REPORT.json').relative_to(R).as_posix(),sha256=sha(P/'validation-host/REPORT.json')),
    exactGeneratedUnion=True,unitTestsRun=False,applicationSimulated=False,runtimeVerified=False,
    reviewedReleaseApproved=False,fullBuildStarted=False,sourceSwitchRepairIncluded=True,
    explicitlySelectedRecoveryIncluded=True,pauseMetadataRepairIncluded=True,minimalNullDiagnosticsIncluded=True,
    allLyricBlanksFixed=False,reason9Resolved=False,srRootCauseProven=False)
(P/'production-verification.json').write_text(json.dumps(result,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
print(json.dumps(dict(status='passed',changedInputs=len(delta),featureClasses=146,combinedClasses=147,releaseApproved=False)))
