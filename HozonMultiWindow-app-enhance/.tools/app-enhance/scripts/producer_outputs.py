"""Bound original-producer output receipts. No build, approval or broad work-tree discovery."""
import hashlib,json,os,re,stat
from pathlib import Path

def require(ok,why):
    if not ok:raise ValueError(why)

def encoded(value):return (json.dumps(value,ensure_ascii=False,sort_keys=True,indent=2)+'\n').encode('utf-8')
def digest(path):
    with Path(path).open('rb') as stream:return hashlib.file_digest(stream,'sha256').hexdigest()
def seal(value):return hashlib.sha256(encoded(value)).hexdigest()
def record(path):return json.loads(Path(path).read_text(encoding='utf-8'))

def plain(path):
    path=Path(path)
    require(path.is_absolute() and '..' not in path.parts,'Absolute non-traversing output path required')
    for p in (path,*path.parents):
        if p.exists() or p.is_symlink():
            require(not p.is_symlink() and not getattr(p,'is_junction',lambda:False)()
                    and not getattr(p.lstat(),'st_file_attributes',0)&stat.FILE_ATTRIBUTE_REPARSE_POINT,
                    'Linked producer output path refused')
    return path

def snapshot(root,skip=()):
    root=plain(root);require(root.is_dir(),'Exact producer root missing')
    files={};directories=[]
    for directory,dirs,names in os.walk(root,followlinks=False):
        plain(directory)
        for name in dirs:
            p=plain(Path(directory)/name);directories.append(p.relative_to(root).as_posix())
        for name in names:
            p=plain(Path(directory)/name);rel=p.relative_to(root).as_posix()
            require(not any(c in rel for c in ':*?[]'),'Invalid producer filename')
            if rel not in skip:files[rel]={'sha256':digest(p),'size':p.stat().st_size}
    return {'files':dict(sorted(files.items())),'directories':sorted(directories)}

def load_contract(workspace,path,expected_sha,approved,facts,fresh=False):
    root,path=plain(workspace),plain(path)
    require(not path.resolve().is_relative_to(root.resolve()) and digest(path)==expected_sha,
            'Externally pinned producer contract required')
    value=record(path)
    require(set(value)=={'schemaVersion','kind','scopeId','workspaceRoot','buildId','audit',
                         'releaseAuthority','tools','review','framework'},'Producer contract schema differs')
    require(value['schemaVersion']==1 and value['kind']=='original-build-output-scope'
            and value['scopeId']==approved['scopeId'] and value['workspaceRoot']==str(root),'Producer scope/root differs')
    authority=value['releaseAuthority']
    require(set(authority)=={'path','sha256'} and digest(plain(authority['path']))==authority['sha256'],
            'Producer release authority drifted')
    # Both actual file and caller-validated approval must be identical, not only a parent hash shape.
    require(record(authority['path'])==approved,'Producer release approval differs')
    require(value['tools']==approved['toolBindings'],'Producer tools differ from release review')
    for name,h in value['tools'].items():require(digest(plain(name))==h,'Producer reviewed tool changed')
    require(str(Path(__file__)) in value['tools'],'Producer helper absent from reviewed tool scope')
    framework=value['framework']
    require(set(framework)=={'path','sha256'} and plain(framework['path'])==plain(approved['referenceRoot'])/'.work/framework/1.apk'
            and digest(framework['path'])==framework['sha256'],'Exact reviewed framework input changed')
    require(re.fullmatch('[A-Za-z0-9._-]+',value['buildId']) and value['buildId'] not in ('.','..'), 'Invalid producer build ID')
    audit=plain(value['audit'])
    require(audit.parent==root/'.work' and re.fullmatch('release-[A-Za-z0-9_-]+',audit.name),
            'Only exact direct release audit root may be approved')
    if fresh:require(not audit.exists(),'Producer audit already exists; do not reuse')
    binding=value['review'];require(set(binding)=={'path','sha256'},'Producer review binding differs')
    rp=plain(binding['path'])
    require(not rp.resolve().is_relative_to(root.resolve()) and digest(rp)==binding['sha256'],
            'External producer review fact changed')
    review=record(rp);subject=dict(value);subject.pop('review')
    require(set(review)=={'schemaVersion','kind','decision','subjectSha256','builderId','reviewerId','parent','tools'},
            'Producer review fact schema differs')
    require(review['schemaVersion']==1 and review['kind']=='independent-output-scope-review'
            and review['decision']=='accepted' and review['subjectSha256']==seal(subject)
            and review['parent']==approved['reviewEvidence'] and review['tools']==approved['toolBindings'],
            'Producer scope lacks matching independent review fact')
    require(review['builderId']==facts[0]['builderId'] and review['reviewerId']!=review['builderId']
            and review['reviewerId'] in facts[0]['allowedReviewers'],'Producer builder cannot self-approve output scope')
    return value

def validate_arguments(args):
    """Original build tool calls before creating any owned output."""
    required=(args.producer_receipt,args.producer_contract_sha256,args.sign_work_dir,args.framework_source,args.framework_sha256)
    if not any(required):return
    require(all(required),'Incomplete original producer receipt arguments')
    receipt,work,sign=plain(args.producer_receipt),plain(args.work_dir),plain(args.sign_work_dir)
    audit=receipt.parent
    require(receipt.name=='producer-output.json' and work==audit/'build-work' and sign==audit/'sign-work'
            and audit.parent.name=='.work' and audit.name.startswith('release-'),'Original producer output layout differs')
    require(plain(args.output_dir)==audit.parent.parent/'out','Producer artifact root differs')
    require(re.fullmatch('[0-9a-f]{64}',args.producer_contract_sha256),'Producer contract digest required')
    require(args.existing_keystore and plain(args.existing_keystore).is_file(),
            'Producer requires existing keystore; creation disabled')
    require(plain(args.framework_source).is_file() and digest(args.framework_source)==args.framework_sha256,
            'Original producer framework input differs')
    require(not work.exists() and not sign.exists() and not receipt.exists(),'Producer output root already exists')

def seed_framework(args):
    if not args.producer_receipt:return
    source=plain(args.framework_source)
    require(digest(source)==args.framework_sha256,'Framework changed before original build')
    target=plain(args.work_dir/'framework/1.apk');target.parent.mkdir()
    with source.open('rb') as incoming,target.open('xb') as outgoing:
        import shutil
        shutil.copyfileobj(incoming,outgoing)
    require(digest(target)==args.framework_sha256 and digest(source)==args.framework_sha256,'Framework copy/source changed')

def _legacy121_tool_paths(command):
    """Derive the executing version source set from explicit original CLI inputs."""
    values=list(map(str,command))
    flags=('--legacy121-profile','--legacy121-maintenance-root','--legacy121-resources-sha256')
    if not any(flag in values for flag in flags):return set()
    require(all(values.count(flag)==1 and values.index(flag)+1<len(values) for flag in flags),
            'Incomplete/duplicate maintained resource invocation')
    slot,root,pin=(values[values.index(flag)+1] for flag in flags)
    root=plain(root)
    require(root.resolve()==Path(command[4]).resolve().parents[3],
            'Resource maintenance root is not the executing original builder project')
    current=plain(root/'metadata/profiles/shared/legacy121/resources/current.json')
    require(digest(current)==pin and slot in ('full','sr','music'),
            'Resource invocation locator changed')
    data=record(current)['profiles'][slot]
    selected=[data['pureModule'],data['parserModule']]
    selected.extend(item for name,item in data.get('overlayTools',{}).items() if name.endswith('.py'))
    paths={str(plain(root/'scripts/resource_inputs_legacy121.py'))}
    for item in selected:
        require(item['path'].startswith('metadata/profiles/shared/legacy121/resources/tools/')
                and '..' not in Path(item['path']).parts and digest(root/item['path'])==item['sha256'],
                'Executing resource dependency differs from invocation')
        paths.add(str(plain(root/item['path'])))
    return paths


def finish(args,working,succeeded):
    """Called from original build finally; writes a proposal receipt even after a real failure."""
    if not args.producer_receipt:return
    work,sign=plain(args.work_dir),plain(args.sign_work_dir)
    working=plain(working)
    require(working.parent==work and working.name.startswith('aep-build-'),'Wrong producer working child')
    # Original OS byte lock is still held here. Parent hashes the released lock during handoff.
    value={'schemaVersion':1,'kind':'original-build-producer-receipt','decision':'proposal-only','reviewed':False,
           'contractSha256':args.producer_contract_sha256,'buildId':args.build_id,'buildSucceeded':bool(succeeded),
           'workRoot':str(work),'workingRoot':str(working),'signRoot':str(sign),
           'tools':{**{str(p):digest(p) for p in (Path(__file__),Path(__file__).with_name('build_aep.py'),
                                             Path(__file__).with_name('sign_apk.py'))},
                    **getattr(args,'_legacy121_resource_tools',{})},
           'work':snapshot(work,('aep-build.lock',)),
           'sign':snapshot(sign) if sign.exists() else {'files':{},'directories':[]},
           'releasedLockToVerify':str(work/'aep-build.lock'),'runtimeVerified':False}
    with plain(args.producer_receipt).open('xb') as stream:stream.write(encoded(value))

def verify_receipt(root,audit,invocation,approved,facts):
    binding=invocation.get('producerOutputContract')
    require(isinstance(binding,dict) and set(binding)=={'path','sha256'},'Missing caller-pinned producer contract')
    contract=load_contract(root,binding['path'],binding['sha256'],approved,facts)
    require(contract['audit']==str(audit) and contract['buildId']==invocation['buildId'],'Producer invocation scope differs')
    environment=invocation.get('environment',{})
    require(all(environment.get(k)==str(audit/'temp') for k in ('TMP','TEMP','TMPDIR')),
            'Producer temp environment escaped reviewed audit')
    require('-Djava.io.tmpdir='+str(audit/'temp') in environment.get('JAVA_TOOL_OPTIONS',''),
            'Producer Java temp environment escaped reviewed audit')
    command=invocation['command'];options={}
    for flag in ('--work-dir','--sign-work-dir','--producer-receipt','--producer-contract-sha256','--existing-keystore','--output-dir',
                 '--framework-source','--framework-sha256'):
        require(command.count(flag)==1 and command.index(flag)+1<len(command),'Producer invocation flag absent/duplicate: '+flag)
        options[flag]=command[command.index(flag)+1]
    work,sign=plain(audit/'build-work'),plain(audit/'sign-work')
    require(options['--work-dir']==str(work) and options['--sign-work-dir']==str(sign)
            and options['--producer-receipt']==str(audit/'producer-output.json')
            and options['--producer-contract-sha256']==binding['sha256']
            and options['--output-dir']==str(root/'out'),'Producer command escaped reviewed output roots')
    reference=plain(approved['referenceRoot'])
    require(options['--existing-keystore']==str(reference/'.local/app-enhance-signing.keystore'),
            'Producer signer must use exact approved reference keystore')
    require(options['--framework-source']==contract['framework']['path']
            and options['--framework-sha256']==contract['framework']['sha256']
            and digest(work/'framework/1.apk')==contract['framework']['sha256'],'Producer framework binding differs')
    p=plain(audit/'producer-output.json');value=record(p)
    require(set(value)=={'schemaVersion','kind','decision','reviewed','contractSha256','buildId','buildSucceeded',
                         'workRoot','workingRoot','signRoot','tools','work','sign','releasedLockToVerify','runtimeVerified'},
            'Producer receipt schema differs')
    require(value['schemaVersion']==1 and value['kind']=='original-build-producer-receipt'
            and value['decision']=='proposal-only' and value['reviewed'] is False
            and value['contractSha256']==binding['sha256'] and value['buildId']==contract['buildId']
            and value['buildSucceeded'] is True,'Producer receipt does not attest original success')
    require(value['workRoot']==str(work) and value['signRoot']==str(sign),'Producer receipt root differs')
    actual_work=plain(value['workingRoot'])
    require(actual_work.parent==work and actual_work.name.startswith('aep-build-'),'Producer random root escaped')
    require(value['work']==snapshot(work,('aep-build.lock',))
            and value['sign']==snapshot(sign),'Producer output whole set drifted')
    require(value['releasedLockToVerify']==str(work/'aep-build.lock') and (work/'aep-build.lock').is_file(),
            'Producer lock output missing')
    required={str(Path(__file__)),str(Path(command[4])),str(Path(command[4]).with_name('sign_apk.py'))}
    required.update(_legacy121_tool_paths(command))
    require(set(value['tools'])==required,'Producer receipt tool set differs')
    for name,h in value['tools'].items():
        require(approved['toolBindings'].get(name)==h and digest(plain(name))==h,'Producer receipt tool digest differs')
    cleanup=record(actual_work/'cleanup-retained.json')
    require(cleanup['buildSucceeded'] is True and cleanup['cleanup']=='retained','Original cleanup receipt lacks success')
    return {'contract':binding,'receipt':{'path':str(p),'sha256':digest(p)},
            'workingRoot':str(actual_work),'releaseApproved':False}
