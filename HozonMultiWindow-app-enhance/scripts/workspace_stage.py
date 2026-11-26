"""Rebind an explicitly reviewed existing isolated stage; never approve, compile or copy a tree."""
import argparse,json,os,sys,uuid
from pathlib import Path
from phase_freeze import authority,plain,record,require,sha
from isolation_workspace import plan,seal,encoded,verify_tree,entry_binding
from input_scope import relative

def rebind(workspace,spec_path,expected_sha,proposal_path):
    root,spec_path,proposal_path=plain(workspace),plain(spec_path),plain(proposal_path)
    require(not spec_path.resolve().is_relative_to(root.resolve()) and sha(spec_path)==expected_sha,
            'External caller-pinned stage spec required')
    require(not proposal_path.resolve().is_relative_to(root.resolve()) and not proposal_path.exists(),
            'Fresh external proposal path required')
    spec=record(spec_path)
    require(set(spec)=={'schemaVersion','workspaceRoot','parentAuthority','parentPhase','priorReceiptSha256',
                        'priorEntrySha256','manifest','policy','phases','planSha256','phaseOutputs','evidence'},'Stage spec schema differs')
    require(spec['schemaVersion']==1 and spec['workspaceRoot']==str(root),'Stage root differs')
    parent=spec['parentAuthority']
    approved=authority(parent['path'],parent['sha256'],root,spec['parentPhase'])
    require(approved['toolBindings'].get(str(Path(__file__)))==sha(Path(__file__)),
            'Stage helper absent from caller-reviewed tool scope')
    receipt_path=root/'.isolation-receipt.json';binding_path=root/'.isolation-entry.json'
    require(sha(receipt_path)==spec['priorReceiptSha256'] and sha(binding_path)==spec['priorEntrySha256'],
            'Prior stage marker changed')
    old_receipt=record(receipt_path)
    require(old_receipt['scopeId']==approved['scopeId'] and old_receipt['planSha256']==approved['planSha256']
            and old_receipt['destination']==str(root) and record(binding_path)==entry_binding(old_receipt),
            'Prior marker not tied to actual caller authority')
    for key in ('manifest','policy'):
        item=spec[key];require(set(item)=={'path','sha256'} and sha(plain(item['path']))==item['sha256'],
                               'New stage manifest/policy differs from caller spec')
    require(spec['evidence'],'Actual stage evidence required')
    for item in spec['evidence']:
        require(set(item)=={'path','sha256'} and sha(plain(item['path']))==item['sha256'],'Stage evidence changed')
    # Plan reuses all root-role/path/hash/cross-phase guards. No output/input overlap exemption.
    current=plan(spec['manifest']['path'],spec['policy']['path'],spec['phases'],
                 root.parent/(approved['scopeId']+'-stage-check-'+uuid.uuid4().hex))
    current['destination']=str(root);current.pop('planSha256');current['planSha256']=seal(current)
    require(current['scopeId']==approved['scopeId'] and current['planSha256']==spec['planSha256'],
            'Caller did not pin exact new stage plan')
    require(current['planSha256']!=approved['planSha256'] or spec['phaseOutputs'],
            'Stage has no new inputs or observed outputs')
    for name,h in spec['phaseOutputs'].items():
        relative(name);require(name.split('/')[0] in ('.work','out') and sha(plain(root/name))==h,
                              'Stage output role/digest differs')
    verify_tree(root,current['copyFiles'],('.isolation-receipt.json','.isolation-entry.json',*spec['phaseOutputs']))
    current.update(status='materialized-not-release-approved',releaseApproved=False,built=False)
    old_receipt_bytes=receipt_path.read_bytes();old_binding_bytes=binding_path.read_bytes()
    temporary=[]
    try:
        require(sha(spec_path)==expected_sha,'Stage spec changed before marker update')
        for target,value in ((receipt_path,current),(binding_path,entry_binding(current))):
            pending=plain(target.with_name(target.name+'.stage-new'))
            require(not pending.exists(),'Stage marker staging exists')
            with pending.open('xb') as stream:stream.write(encoded(value))
            temporary.append(pending)
        os.replace(temporary[0],receipt_path);os.replace(temporary[1],binding_path)
        require(sha(spec_path)==expected_sha,'Stage spec changed during marker update')
        proposal={'schemaVersion':1,'status':'stage-rebound-awaiting-independent-freeze','decision':'proposal-only',
                  'reviewed':False,'workspaceRoot':str(root),'scopeId':current['scopeId'],
                  'parentAuthority':parent,'spec':{'path':str(spec_path),'sha256':expected_sha},
                  'manifest':spec['manifest'],'policy':spec['policy'],'planSha256':current['planSha256'],
                  'phaseOutputs':spec['phaseOutputs'],'evidence':spec['evidence'],
                  'receipt':{'path':str(receipt_path),'sha256':sha(receipt_path)},
                  'entry':{'path':str(binding_path),'sha256':sha(binding_path)},'releaseApproved':False}
        with proposal_path.open('xb') as stream:stream.write(encoded(proposal))
    except BaseException:
        # Small marker update only. On handled failure restore exact prior markers; no payload rewrite.
        for target,raw in ((receipt_path,old_receipt_bytes),(binding_path,old_binding_bytes)):
            pending=target.with_name(target.name+'.stage-restore')
            with pending.open('xb') as stream:stream.write(raw)
            os.replace(pending,target)
        raise
    return proposal

if __name__=='__main__':
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--workspace',type=Path,required=True)
    parser.add_argument('--spec',type=Path,required=True)
    parser.add_argument('--spec-sha256',required=True)
    parser.add_argument('--proposal',type=Path,required=True)
    args=parser.parse_args()
    try:print(json.dumps(rebind(args.workspace,args.spec,args.spec_sha256,args.proposal),ensure_ascii=False,indent=2))
    except (ValueError,OSError,KeyError) as error:parser.exit(2,'Stopped: '+str(error)+'\n')
