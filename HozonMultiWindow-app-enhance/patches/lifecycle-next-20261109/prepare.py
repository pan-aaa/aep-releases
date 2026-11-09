"""Preview or apply the sealed receiver candidate after a grounded review decision."""
from pathlib import Path
import argparse
import hashlib
import json
import sys
import tempfile

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[1]
CANDIDATE = ROOT.parent/'specs/enhancement-roadmap/parallel-20261107/broadcast-ui/receiver-lifecycle-20261109'
sys.path.insert(0,str(ROOT/'scripts'))
from release_contract import (read_json,sha,require,method_delta,outside_methods,digest,
    check_changes,check_feature_generation,check_historical_hosts,verify_versions,file_map)
from reverify_release import inventory
import snapshot_log_methods

EXPECTED_SEAL = '0ddb5910c5e696c86e9d5104ce7c7d134a657e8e8872534b7b48ea6f380a8cca'
FROZEN = ROOT/'patches/theme-next-20261109/FREEZE.json'
EXPECTED_FREEZE = 'b13098b04327e79883de348421b3eaaa3487a4bcc3561d1ff669d6ba09f93447'

def json_bytes(value, previous=None):
    newline = '\r\n' if previous and b'\r\n' in previous else '\n'
    return (json.dumps(value,ensure_ascii=False,indent=2)+'\n').replace('\n',newline).encode('utf-8')

def calculate():
    cfg = read_json(ROOT/'metadata/local-tools.json')
    require(Path(sys.executable).resolve()==Path(cfg['python']).resolve(),'Use fixed Python')
    require(sha(FROZEN)==EXPECTED_FREEZE,'V212 freeze changed')
    frozen = read_json(FROZEN)
    before = inventory()
    require(before==frozen['inputs'],'Production no longer equals V212 freeze')
    seal = CANDIDATE/'SHA256.json'
    require(sha(seal)==EXPECTED_SEAL,'Candidate seal differs')
    sealed = read_json(seal)
    for relative,expected in sealed.items():
        require(sha(CANDIDATE/relative)==expected,'Candidate changed: '+relative)
    checked = read_json(CANDIDATE/'CHECK.json')
    require(checked['status']=='passed' and checked['productionUnchanged'],'Candidate verification failed')
    require(not checked['staticChecks']['errors'] and not checked['staticChecks']['unresolvedInheritedMembers'],'Candidate ABI failed')
    changes = {}
    for host in checked['hosts']:
        relative='target/decoded/'+host['path']
        require(before[relative]==host['beforeSha256'],'Candidate host drift')
        changes[relative]=(CANDIDATE/'candidate'/host['path']).read_bytes()
        require(digest(changes[relative])==host['candidateSha256'],'Candidate bytes changed')
        require({m['signature'] for m in method_delta((ROOT/relative).read_bytes(),changes[relative])}==set(host['changedMethods']),'Method scope changed')
    plan=read_json(ROOT/'metadata/release-plan.json')
    require(plan['reviewed'] is True and plan['enhancementRevision']=='V2.0.12','Not the approved V212 plan')
    history=read_json(ROOT/plan['previousRecord']['path'])
    require(sha(ROOT/plan['previousRecord']['path'])==plan['previousRecord']['sha256'],'Historic record changed')
    check_changes(plan,history)
    check_feature_generation(plan)
    check_historical_hosts(plan)
    plan['reviewed']=False
    plan['enhancementRevision']='V2.0.13'
    for item in plan['allowedChanges']:
        relative='target/decoded/'+item['path']
        if relative not in changes:
            continue
        require(item['beforeSha256']==file_map(history)[item['path']],'Historic host baseline differs')
        left=(ROOT/item['beforeFile']).read_bytes()
        right=changes[relative]
        require(digest(left)==item['beforeSha256'],'Historic preimage changed')
        item['afterSha256']=digest(right)
        item['methods']=method_delta(left,right)
        item['outsideMethodsBeforeSha256']=digest(outside_methods(left).encode())
        item['outsideMethodsAfterSha256']=digest(outside_methods(right).encode())
    require(all(relative[len('target/decoded/'):] in {i['path'] for i in plan['allowedChanges']} for relative in changes),'Host absent from cumulative contract')
    changes['metadata/release-plan.json']=json_bytes(plan,(ROOT/'metadata/release-plan.json').read_bytes())
    meta=read_json(ROOT/'metadata/aep.json')
    description=meta['description'].splitlines()
    require(description[1].startswith('【增强修订】V2.0.12'),'Unexpected metadata revision')
    description[1]='【增强修订】V2.0.13（广播接收器生命周期修复，保留歌词主题色与既有功能）'
    description.insert(2,'【生命周期】ROADTEST接收器由当前Activity持有并在销毁时释放；重复初始化先释放旧注册，旧Activity销毁不影响新实例，旧接收器回调不再执行命令。保留既有八命令、权限方式与换边广播；实车生命周期与布局效果待验。')
    meta['description']='\n'.join(description)
    verify_versions(plan,meta)
    changes['metadata/aep.json']=json_bytes(meta,(ROOT/'metadata/aep.json').read_bytes())
    old_root=snapshot_log_methods.ROOT
    with tempfile.TemporaryDirectory(prefix='lifecycle-snapshot-',dir=ROOT/'.work') as temporary:
        overlay=Path(temporary)
        for relative in snapshot_log_methods.SCOPE:
            destination=overlay/relative
            destination.parent.mkdir(parents=True,exist_ok=True)
            destination.write_bytes(changes.get('target/decoded/'+relative,(ROOT/'target/decoded'/relative).read_bytes()))
        try:
            snapshot_log_methods.ROOT=overlay
            snapshot=snapshot_log_methods.capture()
        finally:
            snapshot_log_methods.ROOT=old_root
    # The historical-host manifest binds metadata/logging-method-snapshot.json.
    # Keep that preimage immutable; record the current overlay separately.
    current_snapshot=json_bytes(snapshot)
    planned=dict(before)
    planned.update({p:digest(data) for p,data in changes.items()})
    require({p for p in before if planned[p]!=before[p]}==set(changes),'Expected four real changes')
    require(len(changes)==4 and len(planned)==14580,'Input inventory changed')
    return before,planned,changes,current_snapshot

parser=argparse.ArgumentParser()
mode=parser.add_mutually_exclusive_group(required=True)
mode.add_argument('--preview',action='store_true')
mode.add_argument('--apply',action='store_true')
args=parser.parse_args()
before,planned,changes,current_snapshot=calculate()
receipt={'status':'preview_verified','revision':'V2.0.13','candidateManifestSha256':EXPECTED_SEAL,
    'supersedesFreeze':{'path':FROZEN.relative_to(ROOT).as_posix(),'sha256':EXPECTED_FREEZE},
    'changes':{p:{'beforeSha256':before[p],'afterSha256':planned[p]} for p in changes},
    'plannedInputsSha256':hashlib.sha256(json.dumps(planned,sort_keys=True,separators=(',',':')).encode()).hexdigest(),
    'preservedInputs':len(before)-len(changes),'runtimeVerified':False,'unitTestsRun':False,
    'productionWrites':False,'independentReviewRequired':True,
    'currentLoggingSnapshot':{'path':(HERE/'CURRENT-LOGGING-METHODS.json').relative_to(ROOT).as_posix(),
        'sha256':digest(current_snapshot)},
    'historicalLoggingSnapshotPreserved':True}
if args.preview:
    for relative,data in changes.items():
        path=HERE/'preview'/relative
        path.parent.mkdir(parents=True,exist_ok=True)
        path.write_bytes(data)
    (HERE/'preview-current-log-snapshot.json').write_bytes(current_snapshot)
    (HERE/'PREVIEW.json').write_bytes(json_bytes(receipt))
else:
    require(not (HERE/'RECEPTION.json').exists(),'Preserve prior integration')
    review=read_json(HERE/'REVIEW-DECISION.json')
    require(review['status']=='passed' and review['candidateManifestSha256']==EXPECTED_SEAL,'Review absent or wrong candidate')
    require(review['standards']=='passed' and review['spec']=='passed' and not review['blockers'],'Review blockers unresolved')
    require(review['reviewerThread']=='01a1b52c-b023-7ea1-a393-445e36c96569','Unexpected independent reviewer')
    require(sha(CANDIDATE/'REVIEW.md')==review['reviewSha256'],'Review changed')
    require(inventory()==before,'Inputs changed during preparation')
    for relative,data in changes.items():
        snapshot=HERE/'before'/relative
        snapshot.parent.mkdir(parents=True,exist_ok=True)
        snapshot.write_bytes((ROOT/relative).read_bytes())
    written=[]
    try:
        for relative,data in changes.items():
            (ROOT/relative).write_bytes(data)
            written.append(relative)
        require(inventory()==planned,'Applied inputs differ')
        plan=read_json(ROOT/'metadata/release-plan.json')
        check_changes(plan,read_json(ROOT/plan['previousRecord']['path']))
        check_feature_generation(plan)
        check_historical_hosts(plan)
        require(snapshot_log_methods.capture()==json.loads(current_snapshot),'Applied snapshot differs')
    except BaseException:
        for relative in reversed(written):
            (ROOT/relative).write_bytes((HERE/'before'/relative).read_bytes())
        raise
    receipt.update(status='integrated_full_verification_pending',productionWrites=True,review=review,inputsBefore=before,inputs=planned)
    (HERE/'CURRENT-LOGGING-METHODS.json').write_bytes(current_snapshot)
    (HERE/'RECEPTION.json').write_bytes(json_bytes(receipt))
print(json.dumps({'status':receipt['status'],'changes':len(changes),'preservedInputs':receipt['preservedInputs'],
    'productionWrites':receipt['productionWrites'],'plannedInputsSha256':receipt['plannedInputsSha256']}))
