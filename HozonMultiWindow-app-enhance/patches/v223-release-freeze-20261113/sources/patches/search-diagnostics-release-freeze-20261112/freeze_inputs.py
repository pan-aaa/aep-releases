"""Approve and freeze the exact independently reviewed V222 production inputs."""
from pathlib import Path
import argparse
import hashlib
import json
import subprocess
import sys

P=Path(__file__).resolve().parent
R=P.parents[1]
I=R/'patches/search-diagnostics-mainline-20261112'
V=R/'patches/search-diagnostics-production-independent-review-20261112'
sys.path.insert(0,str(R/'scripts'))
from reverify_release import inventory
from release_contract import (load_plan,check_changes,check_feature_generation,
                              check_historical_hosts,verify_versions)
sha=lambda p:hashlib.sha256(p.read_bytes()).hexdigest()
read=lambda p:json.loads(p.read_bytes())
def save(name,value):
    with (P/name).open('x',encoding='utf-8',newline='\n') as stream:
        json.dump(value,stream,ensure_ascii=False,indent=2);stream.write('\n')
parser=argparse.ArgumentParser(description=__doc__)
mode=parser.add_mutually_exclusive_group(required=True)
for name in ('approve','freeze','check'):mode.add_argument('--'+name,action='store_true')
parser.add_argument('--review-result-sha')
parser.add_argument('--review-seal-sha')
args=parser.parse_args()
assert Path.cwd().resolve()==R and not sys.flags.optimize
assert sha(I/'PRODUCTION-SNAPSHOT.json')=='6aa8275bbd40c28f40218cf61b3d320515c32be070d4839626a83923c82ff38a'
snapshot=read(I/'PRODUCTION-SNAPSHOT.json')
_,plan,history=load_plan(ready=False)
assert plan['enhancementRevision']=='V2.0.22' and len(plan['allowedChanges'])==212
check_changes(plan,history);check_feature_generation(plan);check_historical_hosts(plan)
verify_versions(plan,read(R/'metadata/aep.json'))
if args.approve:
    assert args.review_result_sha and args.review_seal_sha
    assert not (P/'REVIEW-RECEIPT.json').exists() and not (P/'FREEZE.json').exists()
    assert sha(V/'RESULT.json')==args.review_result_sha
    assert sha(V/'SEAL.json')==args.review_seal_sha
    seal=read(V/'SEAL.json')
    assert sha(V/'MANIFEST.json')==seal['manifestSha256']
    manifest=read(V/'MANIFEST.json')['files']
    assert isinstance(manifest,dict)
    for name,expected in manifest.items():assert sha(V/name)==expected,name
    result=read(V/'RESULT.json')
    assert result['mayApproveNewFreeze'] is True
    assert result['status']=='passed-may-approve-new-freeze'
    assert result['findings']==dict(standards=0,spec=0)
    assert result['productionInputs']==14679 and result['productionChangesFromV221']==16
    assert result['cumulativeWhitelist']==212 and result['strictOwnerIncluded'] is False
    assert not plan['reviewed'] and inventory()==snapshot['inputs']
    before=inventory()
    plan['reviewed']=True
    (R/'metadata/release-plan.json').write_text(json.dumps(plan,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
    after=inventory()
    assert {name for name in before.keys()|after.keys() if before.get(name)!=after.get(name)}=={'metadata/release-plan.json'}
    evidence={str(path.relative_to(R)):sha(path) for path in [
        V/'RESULT.json',V/'MANIFEST.json',V/'SEAL.json',
        I/'PRODUCTION-SNAPSHOT.json',I/'MANIFEST.json',I/'SEAL.json',
        I/'validation-candidate/REPORT.json',I/'OFFLINE-REPORT.json',
        R/plan['featureGeneration']['report']]}
    save('REVIEW-RECEIPT.json',dict(status='approved',revision='V2.0.22',
        inputs=after,evidence=evidence,fullBuildStarted=False,runtimeVerified=False,
        deviceDeploymentApproved=False))
    print(json.dumps(dict(status='approved',inputs=len(after),receiptSha256=sha(P/'REVIEW-RECEIPT.json'))))
else:
    approval=read(P/'REVIEW-RECEIPT.json')
    assert plan['reviewed'] and approval['status']=='approved'
    values=inventory()
    assert values==approval['inputs']
    assert all(sha(R/name)==expected for name,expected in approval['evidence'].items())
    if args.freeze:
        evidence=dict(approval['evidence'])
        for path in (P/'REVIEW-RECEIPT.json',Path(__file__)):
            evidence[path.relative_to(R).as_posix()]=sha(path)
        frozen=dict(frozen=True,revision='V2.0.22',inputs=values,
            inputSetSha256=hashlib.sha256(json.dumps(values,sort_keys=True,separators=(',',':')).encode()).hexdigest(),
            sourceCommit=subprocess.check_output(['git','rev-parse','HEAD'],cwd=R,text=True).strip(),
            evidence=evidence,buildOwnerThread='01a1b52c-b023-7ea1-a393-445e36c96569',
            rootOnlyWriter=True,runtimeVerified=False,fullBuildStarted=False,deviceDeploymentApproved=False)
        save('FREEZE.json',frozen)
    else:
        frozen=read(P/'FREEZE.json')
        assert frozen['frozen'] and frozen['revision']=='V2.0.22' and frozen['inputs']==values
        assert all(sha(R/name)==expected for name,expected in frozen['evidence'].items())
        assert frozen['inputSetSha256']==hashlib.sha256(json.dumps(values,sort_keys=True,separators=(',',':')).encode()).hexdigest()
    print(json.dumps(dict(status='frozen' if args.freeze else 'passed',inputs=len(values),freezeSha256=sha(P/'FREEZE.json'))))
