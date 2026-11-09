"""Approve, freeze, or check the complete implemented V2.0.12 scope; never build or access a vehicle."""
from pathlib import Path
import argparse
import hashlib
import json
import subprocess
import sys

HERE=Path(__file__).resolve().parent
ROOT=HERE.parents[1]
sys.path.insert(0,str(ROOT/'scripts'))
from release_contract import (read_json,sha,require,load_plan,check_changes,check_feature_generation,
                             check_historical_hosts,verify_versions)
from reverify_release import inventory

parser=argparse.ArgumentParser();group=parser.add_mutually_exclusive_group(required=True)
group.add_argument('--approve',action='store_true');group.add_argument('--freeze',action='store_true');group.add_argument('--check',action='store_true')
args=parser.parse_args()
destination=HERE/'FREEZE.json'
if args.check:
    frozen=read_json(destination)
    require(frozen['frozen'] and frozen['revision']=='V2.0.12','Unexpected freeze')
    require(inventory()==frozen['inputs'],'Frozen production changed')
    for path,expected in frozen['evidence'].items():
        require(sha(ROOT/path)==expected,'Frozen evidence changed: '+path)
else:
    require(not destination.exists(),'Preserve the existing freeze')
    receipt=read_json(HERE/'production-verification.json')
    require(receipt['status']=='passed' and receipt['sodaSmallCardRepairIncluded']
            and receipt['neteaseAvailabilityDiagnosticsIncluded'],'Integrated checks incomplete')
    generated=read_json(ROOT/receipt['featureGeneration']['report'])
    require(receipt['featureClasses']==len(generated['dexClasses'])==94,'Unexpected complete feature closure')
    plan_path,plan,history=load_plan(ready=False)
    require(plan['enhancementRevision']=='V2.0.12','Unexpected revision')
    check_changes(plan,history);check_feature_generation(plan);check_historical_hosts(plan)
    verify_versions(plan,read_json(ROOT/'metadata/aep.json'))
    approval_path=HERE/'REVIEW-RECEIPT.json'
    if args.approve:
        require(plan['reviewed'] is False and (not approval_path.exists()
                or read_json(approval_path)['status']=='superseded'),'Already approved')
        independent=read_json(HERE/'INDEPENDENT-REVIEW.json')
        require(independent['status']=='passed','Independent review incomplete')
        require(all(sha(ROOT/path)==expected for path,expected in independent['artifacts'].items()),'Independent review bytes changed')
        require(all(sha(ROOT/path)==expected for path,expected in independent['inputs'].items()),'Independently reviewed inputs changed')
        current=inventory();baseline=read_json(HERE/'SODA-INTEGRATION.json')['inputsBefore']
        delta={p for p in baseline.keys()|current.keys() if baseline.get(p)!=current.get(p)}
        require(delta==set(receipt['changedProductionFiles']),'Integration scope changed')
        require(all(current[p]==item['afterSha256'] for p,item in receipt['changedProductionFiles'].items()),'Integration receipt stale')
        plan['reviewed']=True
        newline='\r\n' if b'\r\n' in plan_path.read_bytes() else '\n'
        plan_path.write_bytes((json.dumps(plan,ensure_ascii=False,indent=2)+'\n').replace('\n',newline).encode('utf-8'))
        approval={'status':'passed','review':{'path':(HERE/'REVIEW.md').relative_to(ROOT).as_posix(),'sha256':sha(HERE/'REVIEW.md')},
            'reviewType':'existing acceptance chat standards/spec review plus mainline; no new agents',
            'independentReview':independent,
            'productionVerificationSha256':sha(HERE/'production-verification.json'),'inputs':inventory(),
            'runtimeVerified':False,'unitTestsRun':False}
        approval_path.write_text(json.dumps(approval,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
        print(json.dumps({'status':'approved_for_authorized_phase_build','planSha256':sha(plan_path),'approvalSha256':sha(approval_path)}))
        sys.exit(0)
    require(plan['reviewed'] is True,'Review not approved')
    approval=read_json(approval_path)
    require(approval['status']=='passed' and inventory()==approval['inputs'],'Approved inputs changed')
    require(sha(ROOT/approval['review']['path'])==approval['review']['sha256'],'Review changed')
    source_commit=subprocess.check_output(['git','rev-parse','HEAD'],cwd=ROOT,text=True).strip()
    values=inventory()
    evidence={p.relative_to(ROOT).as_posix():sha(p) for p in sorted(HERE.rglob('*')) if p.is_file()}
    for path,expected in approval['independentReview']['artifacts'].items():
        require(sha(ROOT/path)==expected,'Independent review changed before freeze')
        evidence[path]=expected
    for path in [plan['featureGeneration']['report'],plan['loggingGeneration']['directory']+'/report.json',receipt['combinedVerification']['report']]:
        evidence[path]=sha(ROOT/path)
    frozen={'frozen':True,'revision':'V2.0.12','project':str(ROOT),'sourceCommit':source_commit,
        'inputs':values,'inputSetSha256':hashlib.sha256(json.dumps(values,sort_keys=True,separators=(',',':')).encode()).hexdigest(),
        'evidence':evidence,'buildOwnerThread':'01a1b52c-b023-7ea1-a393-445e36c96569',
        'sourcePickerIncluded':True,'offlineMusicDiagnosticsIncluded':True,
        'sodaSmallCardRepairIncluded':True,'neteaseAvailabilityDiagnosticsIncluded':True,
        'turnDiagnosticsIncluded':True,'collectionStageDiagnosticsIncluded':True,'newLampBehaviorIncluded':False,
        'thirdPartyCompatibleSessionsIncluded':True,'thirdPartyEmpiricalLyricsIncluded':True,
        'thirdPartyFullLyricsComplete':False,
        'strictNativeComplete':False,'runtimeVerified':False,'fullBuildStarted':False,
        'rule':'No writes to production or frozen evidence until sole release completes or coordinator explicitly thaws.'}
    destination.write_text(json.dumps(frozen,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
print(json.dumps({'status':'passed' if args.check else 'frozen','freeze':str(destination),
    'freezeSha256':sha(destination),'inputSetSha256':frozen['inputSetSha256'],'inputCount':len(frozen['inputs'])}))
