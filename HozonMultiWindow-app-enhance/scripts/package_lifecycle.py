"""Post-acceptance collection and bounded staging; never builds, verifies or deletes."""
from pathlib import Path
from datetime import datetime
import ast,atexit,contextlib,ctypes,hashlib,json,os,re,shutil,subprocess,sys
from input_scope import plain,require,checked

PROFILES={'full':('full','com.hozonauto.multiwindow'),
          'sr':('sr-sample','com.hozonauto.multiwindow.sr-sample'),
          'music':('music-enhancement','com.hozonauto.multiwindow.music-enhancement')}
STATUSES={'full':'accepted-full-profile-local-end-to-end-validation',
          'sr-sample':'accepted-sr-profile-local-end-to-end-validation',
          'music-enhancement':'accepted-music-profile-local-end-to-end-validation'}
_MANAGED_LOCKS=set()
def encoded(value):return (json.dumps(value,ensure_ascii=False,indent=2)+'\n').encode('utf-8')
def sha(path):
    with plain(Path(path)).open('rb') as f:return hashlib.file_digest(f,'sha256').hexdigest()
def read(path):return json.loads(plain(Path(path)).read_bytes())
def save(path,value):
    path=plain(Path(path));temp=plain(path.with_name(path.name+'.writing'))
    with temp.open('wb') as f:f.write(encoded(value));f.flush();os.fsync(f.fileno())
    os.replace(temp,path)
def profile(value):
    for slot,(key,identity) in PROFILES.items():
        if value in (slot,key):return key,slot,identity
    raise ValueError('Unknown or empty profile')
def token(build_id,key):
    require(isinstance(build_id,str) and re.fullmatch(r'multiwindow-'+re.escape(key)+r'-\d{2}\.\d{2}\.\d{2}-\d{8}-\d{9}',build_id),
            'Build ID differs from finite profile or timestamp format')
    return build_id
def absolute(value):
    p=plain(Path(value));require(p.is_absolute(),'Absolute path required');return p
def disjoint(a,b):return not(a.resolve().is_relative_to(b.resolve()) or b.resolve().is_relative_to(a.resolve()))
def settings(root):
    root=absolute(root);c=read(root/'metadata/package-lifecycle.json')
    require(c['schemaVersion']==1 and absolute(c['maintenanceRoot'])==root,'Lifecycle maintenance binding differs')
    location=absolute(os.environ.get('PROFILE_LEDGER_LOCATION',c['ledgerLocationFile']));pointer=read(location)
    require(pointer['schemaVersion']==1,'Ledger location schema differs')
    c['ledger']=str(absolute(location.parent/pointer['ledger']))
    for k in ('stagingRoot','ledger','ledgerWorkRoot','registerScript','node','python'):
        absolute(c[k])
    require(disjoint(root,Path(c['stagingRoot'])) and disjoint(Path(c['ledger']),Path(c['stagingRoot']))
            and disjoint(Path(c['ledgerWorkRoot']),Path(c['stagingRoot'])),'Staging overlaps maintained/private input')
    return c
@contextlib.contextmanager
def shared_lock(root):
    root=absolute(root);p=root/'.tools/app-enhance/scripts/build_aep.py'
    node=next(n for n in ast.parse(p.read_text(encoding='utf-8')).body if isinstance(n,ast.FunctionDef) and n.name=='build_lock')
    ns={'contextlib':contextlib,'Path':Path,'os':os}
    exec(compile(ast.fix_missing_locations(ast.Module(body=[node],type_ignores=[])),str(p),'exec'),ns)
    with ns['build_lock'](root/'.work'):yield
def process_token(pid):
    if os.name=='nt':
        from ctypes import wintypes as w
        k=ctypes.WinDLL('kernel32',use_last_error=True)
        k.OpenProcess.argtypes=[w.DWORD,w.BOOL,w.DWORD];k.OpenProcess.restype=w.HANDLE
        k.GetProcessTimes.argtypes=[w.HANDLE,ctypes.POINTER(w.FILETIME),ctypes.POINTER(w.FILETIME),ctypes.POINTER(w.FILETIME),ctypes.POINTER(w.FILETIME)]
        k.CloseHandle.argtypes=[w.HANDLE]
        h=k.OpenProcess(0x1000,False,pid)
        if not h:
            require(ctypes.get_last_error() in (87,),'Writer process status inaccessible; no takeover')
            return None
        try:
            creation,exit,kernel,user=(w.FILETIME() for _ in range(4))
            require(k.GetProcessTimes(h,ctypes.byref(creation),ctypes.byref(exit),ctypes.byref(kernel),ctypes.byref(user)),'Cannot inspect actual writer')
            if exit.dwHighDateTime or exit.dwLowDateTime:return None
            return str((creation.dwHighDateTime<<32)|creation.dwLowDateTime)
        finally:k.CloseHandle(h)
    try:os.kill(pid,0);return str(pid)
    except ProcessLookupError:return None
def slot_paths(root,value,build_id):
    c=settings(root);key,slot,identity=profile(value);token(build_id,key)
    parent=absolute(c['stagingRoot']);stage=plain(parent/(key+'-'+build_id))
    return c,{'profile':key,'slot':slot,'enhancementId':identity,'buildId':build_id,
             'stage':str(stage),'control':str(stage/'control'),'evidence':str(stage/'evidence'),
             'outputParent':str(stage/'output'),'workspace':str(stage/'output'/(key+'-workspace')),'active':str(parent/'ACTIVE.json')}
def claim_slot(root,value,build_id,reference_root,recover=False):
    c,s=slot_paths(root,value,build_id);stage=Path(s['stage']);active=Path(s['active']);reference=absolute(reference_root)
    require(reference.is_dir(),'Reference root unavailable')
    for source in (absolute(root),reference,Path(c['ledgerWorkRoot'])):
        require(disjoint(stage,source),'Staging overlaps actual source/reference/private root')
    if active.exists():
        old=read(active);require(old['stage']==str(stage) and old['buildId']==build_id,'Another staging slot remains active')
        require(recover,'Existing slot requires explicit recover-staging; no second prepare')
        alive=process_token(old['pid'])
        require(alive is None or alive!=old['processToken'],'Actual writer still active; takeover refused')
        require(read(stage/'STATE.json')['buildId']==build_id,'Checkpoint differs')
    else:
        require(not recover and not stage.exists(),'Slot must be new; inspect orphan checkpoint explicitly')
        stage.parent.mkdir(exist_ok=True);stage.mkdir();(stage/'evidence').mkdir();(stage/'output').mkdir()
        save(stage/'STATE.json',{**s,'phase':'preparing','referenceRoot':str(reference),'cleanupApproved':False})
    save(active,{**s,'pid':os.getpid(),'processToken':process_token(os.getpid())})
    return s
def prepare_staging(root,value,build_id,reference_root,prepare):
    with shared_lock(root):
        c=settings(root);key,slot,_=profile(value)
        descriptor=read(checked(Path(root),'metadata/profiles/'+slot+'/profile.json'))
        plan=read(checked(Path(root),descriptor['plan']));meta=read(checked(Path(root),descriptor['aep']))
        target={'target':plan['target'],'stockApkSha256':meta['compatibility']['stockApkSha256']}
        require(target in c['supportedTargets'],'Unsupported base target; add explicit version adaptation before staging')
        s=claim_slot(root,value,build_id,reference_root)
        try:
            prepared=prepare(root,value,Path(s['control']),Path(s['workspace']),Path(reference_root))
            state=read(Path(s['stage'])/'STATE.json');state.update(phase='prepared-draft',preparation=prepared)
            save(Path(s['stage'])/'STATE.json',state)
        except BaseException as e:
            state=read(Path(s['stage'])/'STATE.json');state.update(phase='prepare-failed-preserved',error=repr(e));save(Path(s['stage'])/'STATE.json',state);raise
        return {**s,'status':'prepared-draft-not-approved','next':'Original review/materialize/generation/build/resume only; no authority created'}
def recover_staging(root,value,build_id,reference_root):
    with shared_lock(root):return {**claim_slot(root,value,build_id,reference_root,True),'status':'same-slot-checkpoint-reclaimed-no-execution'}
def bind_build(root,build_id):
    root=absolute(root)
    # Legacy/manual exact roots are unaffected. Managed slots must match their prepared build.
    state=root.parent.parent/'STATE.json'
    if not state.exists():return
    s=read(state);require(Path(s['workspace'])==root and s['buildId']==build_id,'Build differs from prepared staging slot')
    maintenance=absolute(read(root/'metadata/package-lifecycle.json')['maintenanceRoot'])
    with (contextlib.nullcontext() if str(maintenance) in _MANAGED_LOCKS else shared_lock(maintenance)):
        active=read(s['active']);require(active['stage']==s['stage'],'Active slot changed')
        old=process_token(active['pid'])
        require(old is None or active['pid']==os.getpid() or old!=active['processToken'],'Another actual staging writer active')
        active.update(pid=os.getpid(),processToken=process_token(os.getpid()));save(s['active'],active)

def guard_managed_writer(workspace):
    """The managed original build/resume owns the maintenance lock for its lifetime."""
    workspace=absolute(workspace);state=workspace.parent.parent/'STATE.json'
    if not state.exists():return None
    s=read(state);require(Path(s['workspace'])==workspace,'Managed workspace differs')
    maintenance=absolute(read(workspace/'metadata/package-lifecycle.json')['maintenanceRoot'])
    guard=shared_lock(maintenance);guard.__enter__()
    try:
        active=read(s['active']);require(active['stage']==s['stage'],'Active slot differs')
        live=process_token(active['pid'])
        require(live is None or live!=active['processToken'] or active['pid']==os.getpid(),'Actual staging writer active')
        active.update(pid=os.getpid(),processToken=process_token(os.getpid()));save(s['active'],active)
    except BaseException:
        guard.__exit__(*sys.exc_info());raise
    _MANAGED_LOCKS.add(str(maintenance))
    atexit.register(guard.__exit__,None,None,None)
    return guard

def pinned(binding):
    p=absolute(binding['path']);require(sha(p)==binding['sha256'],'Pinned evidence drift: '+p.name);return read(p)
def name(value):
    require(isinstance(value,str) and value and Path(value).name==value and not re.search(r'[<>:"/\\|?*\x00]',value)
            and value.rstrip(' .')==value and not re.match(r'(?i)^(con|prn|aux|nul|com[1-9]|lpt[1-9])(?:\.|$)',value),'Unsafe exact filename')
    return value
def approved(root,approval_path,approval_sha):
    c=settings(root);approval_path=absolute(approval_path)
    require(sha(approval_path)==approval_sha,'External acceptance SHA mismatch')
    a=read(approval_path);require(a['kind']=='independent-accepted-package-collection' and a['accepted'] is True,'Explicit independent collection acceptance required')
    require(absolute(a['ledgerPath'])==Path(c['ledger']),'Accepted canonical ledger path differs from current location config')
    require(a['reviewerId'] and a['builderId'] and a['reviewerId']!=a['builderId'],'Independent reviewer required')
    _,s=slot_paths(root,a['profile'],a['buildId']);workspace=Path(s['workspace'])
    require(absolute(a['workspace'])==workspace and a['enhancementId']==s['enhancementId'],'Workspace/profile/ID differs')
    require(disjoint(workspace,approval_path),'Approval must be outside inspected workspace')
    state=read(Path(s['stage'])/'STATE.json');active=read(s['active'])
    require(state['buildId']==active['buildId']==a['buildId'] and active['stage']==s['stage'],'Staging identity differs')
    accepted=pinned(a['reception']);final=pinned(a['finalVerification']);resume=pinned(a['resume'])
    handoff=pinned(resume['handoff'])
    require(handoff['builderId']==a['builderId'] and handoff['buildId']==a['buildId']
            and absolute(handoff['workspaceRoot'])==workspace and handoff['scopeId']==s['profile'],'Original handoff producer/profile/root differs')
    require(accepted['status']==STATUSES[s['profile']] and accepted['buildId']==resume['buildId']==a['buildId'],'Accepted receipt build/profile differs')
    require(accepted['builtAgain'] is False and resume['builtAgain'] is False and resume['status']=='verified'
            and resume['exitCode']==final['exitCode']==0,'Actual successful final + same-artifact resume required')
    require(accepted['temporaryConsumersNotYetReleased'] is False,'Other temporary consumers still active')
    require(accepted.get('retainedFinalVerification',accepted['finalVerification'])==a['finalVerification']
            and accepted['resumeReceipt']==a['resume'],'Reception does not bind actual final/resume')
    files=a['artifacts'];require(len(files)==4 and len({Path(x['path']).name.casefold() for x in files})==4,'Exactly four unique artifacts required')
    require(sorted((str(absolute(x['path'])),x['size'],x['sha256']) for x in files)==sorted((str(absolute(x['path'])),x['size'],x['sha256']) for x in accepted['artifacts']),'Reception four-file set differs')
    require(sorted((str(absolute(x['path'])),x['size'],x['sha256']) for x in files)==sorted((str(absolute(x['path'])),x['size'],x['sha256']) for x in handoff['artifacts']),'Original verifier handoff four-file set differs')
    kinds={}
    for f in files:
        p=absolute(f['path']);n=name(p.name);require(p.parent==workspace/'out','Artifact escapes exact workspace/out')
        kind='aep.json' if n.endswith('.aep.json') else p.suffix[1:]
        require(kind in ('apk','aep','json','aep.json') and kind not in kinds,'Four artifact kinds differ')
        if kind!='aep':require(n==a['buildId']+'.'+kind,'Record/APK build ID differs')
        require(p.is_file() and p.stat().st_size==f['size'] and sha(p)==f['sha256'],'Accepted artifact content drift')
        kinds[kind]=f
    apk=kinds['apk'];require(absolute(final['finalApk'])==absolute(apk['path']) and final['sha256']==apk['sha256'] and final['size']==apk['size'],'Final verification does not bind accepted APK')
    record=read(kinds['json']['path']);aep=read(kinds['aep.json']['path'])
    require(record['id']==aep['releaseId']==a['buildId'] and record['sha256']==aep['apkSha256']==apk['sha256']
            and aep['enhancementId']==s['enhancementId'] and aep['sha256']==kinds['aep']['sha256']
            and aep['file']==Path(kinds['aep']['path']).name,'Four records do not bind package identity')
    actual_target={'target':record['target'],'stockApkSha256':record['originalApkSha256']}
    require(actual_target in c['supportedTargets'] and a['baseTarget']==actual_target,'Unsupported or mismatched base APK target')
    meta=read(workspace/'metadata/aep.json')
    require(meta['compatibility']['stockApkSha256']==actual_target['stockApkSha256'],'Base APK differs from actual profile compatibility')
    plan_path=workspace/'metadata/release-plan.json';plan=read(plan_path)
    expected_plan=[h for p,h in handoff['originalProtectedHashes'].items() if absolute(p)==plan_path]
    require(expected_plan==[sha(plan_path)] and plan['reviewed'] is True and plan['featureProfile']==s['profile']
            and plan['target']==actual_target['target'],'Actual release plan differs from original verifier handoff')
    require(a['enhancementRevision']==plan['enhancementRevision'] and datetime.fromisoformat(a['successfulAt']).tzinfo is not None,'Actual revision/timestamp binding differs')
    return c,s,a
def evidence_bindings(s,a):
    """Exact small original evidence, not a recursive audit/working-tree copy."""
    workspace=Path(s['workspace']);resume=pinned(a['resume']);handoff=pinned(resume['handoff'])
    plan=read(workspace/'metadata/release-plan.json');audit=absolute(handoff['audit'])
    require(audit.parent==workspace/'.work' and audit.name.startswith('release-'),'Audit outside exact workspace stage')
    out=[('reception',a['reception']),('final-verification',a['finalVerification']),('resume',a['resume']),
         ('handoff',resume['handoff']),('producer-output',handoff['producer']['receipt']),
         ('release-plan',{'path':str(workspace/'metadata/release-plan.json'),'sha256':sha(workspace/'metadata/release-plan.json')}),
         ('logging-report',{'path':str(checked(workspace,plan['loggingGeneration']['directory'])/'report.json'),'sha256':plan['loggingGeneration']['reportSha256']}),
         ('feature-report',{'path':str(checked(workspace,plan['featureGeneration']['report'])),'sha256':plan['featureGeneration']['sha256']})]
    for label in ('build-result','invocation','tool-versions','integration-result','static-checks'):
        path=plain(audit/(label+'.json'));relative=path.relative_to(workspace).as_posix()
        require(relative in handoff['phaseOutputs'],'Original handoff does not bind required small audit evidence')
        out.append((label,{'path':str(path),'sha256':handoff['phaseOutputs'][relative]}))
    for _,item in out:
        path=absolute(item['path']);require(path.is_file() and path.stat().st_size<=16*1024*1024 and sha(path)==item['sha256'],'Required retained original evidence missing or drifted')
    return out
def copy_verified(source,target,expected,resume=False):
    source,target=plain(Path(source)),plain(Path(target))
    require(sha(source)==expected,'Copy source drift')
    if target.exists():require(target.is_file() and sha(target)==expected,'Destination conflict');return 'already-identical'
    temp=plain(target.with_name(target.name+'.collecting'))
    require(not temp.exists() or resume,'Unowned partial copy; inspect checkpoint')
    with source.open('rb') as src,temp.open('wb' if resume else 'xb') as out:
        shutil.copyfileobj(src,out,4*1024*1024);out.flush();os.fsync(out.fileno())
    require(sha(temp)==expected,'Copy readback mismatch');os.rename(temp,target)
    require(sha(target)==expected,'Committed target mismatch');return 'copied-and-readback-verified'
@contextlib.contextmanager
def exclusive(path,create=False):
    path=plain(Path(path))
    if os.name=='nt':
        from ctypes import wintypes as w
        import msvcrt
        k=ctypes.WinDLL('kernel32',use_last_error=True)
        k.CreateFileW.argtypes=[w.LPCWSTR,w.DWORD,w.DWORD,w.LPVOID,w.DWORD,w.DWORD,w.HANDLE];k.CreateFileW.restype=w.HANDLE
        h=k.CreateFileW(str(path),0xC0000000,0,None,1 if create else 3,0x80,None)
        require(h!=ctypes.c_void_p(-1).value,'Canonical/index occupied or creation conflict')
        fd=msvcrt.open_osfhandle(h,os.O_RDWR|os.O_BINARY)
        with os.fdopen(fd,'r+b',buffering=0) as f:yield f
    else:
        import fcntl
        with path.open('x+b' if create else 'r+b') as f:
            fcntl.flock(f,fcntl.LOCK_EX|fcntl.LOCK_NB)
            try:yield f
            finally:fcntl.flock(f,fcntl.LOCK_UN)
def write_stream(stream,raw):
    stream.seek(0);stream.write(raw);stream.truncate();stream.flush();os.fsync(stream.fileno())
def commit_pair(ledger,index,before_ledger,after_ledger,before_index,after_index):
    """Recoverable pair, never claims filesystem multi-file atomicity."""
    with exclusive(ledger) as first,exclusive(index,not Path(index).exists()) as second:
        old1,old2=first.read(),second.read()
        require(old1 in (before_ledger,after_ledger) and old2 in (before_index,after_index),'Concurrent ledger/index change; no overwrite')
        try:write_stream(first,after_ledger);write_stream(second,after_index)
        except BaseException:
            write_stream(first,old1);write_stream(second,old2);raise
        first.seek(0);second.seek(0);require(first.read()==after_ledger and second.read()==after_index,'Committed pair readback differs')
def collect_accepted(root,approval_path,approval_sha):
    with shared_lock(root):
        c,s,a=approved(root,approval_path,approval_sha)
        retain=evidence_bindings(s,a)  # Refuse before changing central files if recovery evidence is missing.
        control=Path(s['control']);journal=control/'COLLECTION.json';central=plain(Path(root)/'out'/s['slot']);central.mkdir(exist_ok=True)
        current=plain(Path(root)/'out/CURRENT.json');ledger=absolute(c['ledger'])
        resuming=journal.exists()
        if resuming:
            tx=read(journal);require(tx['approvalSha256']==approval_sha,'Checkpoint belongs to another approval')
        else:
            require(sha(ledger)==a['ledgerBeforeSha256'],'Ledger changed since independent acceptance')
            require((sha(current) if current.exists() else None)==a['indexBeforeSha256'],'Current index changed since independent acceptance')
            tx={'schemaVersion':1,'buildId':a['buildId'],'profile':s['profile'],'approvalSha256':approval_sha,'phase':'approved','copied':[]}
            save(journal,tx)
        destinations=[{**f,'source':f['path'],'path':str(central/name(Path(f['path']).name))} for f in a['artifacts']]
        for f in destinations:
            p=plain(Path(f['path']))
            require(not p.exists() or (p.is_file() and p.stat().st_size==f['size'] and sha(p)==f['sha256']),'Destination conflict before transaction')
            require(resuming or not plain(p.with_name(p.name+'.collecting')).exists(),'Preexisting partial target not owned by checkpoint')
        for f in destinations:
            copy_verified(f['source'],f['path'],f['sha256'],journal.exists())
            if f['path'] not in tx['copied']:tx['copied'].append(f['path']);tx['phase']='copying';save(journal,tx)
        private=plain(Path(c['ledgerWorkRoot'])/a['buildId']);private.mkdir(exist_ok=True)
        request=private/'COLLECTION-REQUEST.json';staged=private/'LEDGER-CANDIDATE.json'
        expected_request={'schemaVersion':1,'profile':s['profile'],'slot':s['slot'],'enhancementId':s['enhancementId'],'buildId':a['buildId'],'enhancementRevision':a['enhancementRevision'],
                          'ledger':str(ledger),'beforeSha256':a['ledgerBeforeSha256'],'work':str(private),'artifacts':destinations,
                          'python':c['python'],'nativeHelper':str(Path(c['registerScript']).with_name('profile_collection_links.py'))}
        if not request.exists():
            require(sha(ledger)==a['ledgerBeforeSha256'],'Ledger changed before staging')
            save(request,expected_request)
        else:require(read(request)==expected_request,'Private checkpoint request differs from external acceptance')
        for tool in c['ledgerTools']:require(sha(tool['path'])==tool['sha256'],'Reviewed ledger adapter/tool drift')
        if not staged.exists():
            require(sha(c['registerScript'])==c['registerScriptSha256'],'Registered ledger adapter differs from reviewed tool')
            env=dict(os.environ,PROFILE_LEDGER_MODE='collect-accepted',PROFILE_COLLECTION_REQUEST=str(request))
            run=subprocess.run([c['node'],c['registerScript']],env=env,cwd=c['ledgerWorkRoot'],capture_output=True)
            (control/'ledger-adapter.stdout.log').write_bytes(run.stdout);(control/'ledger-adapter.stderr.log').write_bytes(run.stderr)
            require(run.returncode==0,'Ledger candidate failed; inspect external private adapter checkpoint')
        receipt=read(staged)
        require(receipt['beforeSha256']==a['ledgerBeforeSha256'] and receipt['buildId']==a['buildId'] and receipt['nativePreserved'] is True,'Ledger candidate receipt differs')
        before=plain(private/'ledger.before.xlsx');after=plain(private/'ledger.candidate.xlsx')
        require(sha(before)==a['ledgerBeforeSha256'] and sha(after)==receipt['afterSha256'],'Frozen ledger candidate/preimage drift')
        native_request=read(private/'NATIVE-REQUEST.json')
        require({k:native_request.get(k) for k in expected_request}==expected_request,'Native request differs from externally bound collection')
        proof=subprocess.run([c['python'],'-X','utf8','-B',expected_request['nativeHelper'],str(private/'NATIVE-REQUEST.json'),'verify'],capture_output=True)
        require(proof.returncode==0,'Independent native candidate replay refused; candidate receipt cannot self-authorize ledger drift')
        index_before=control/'current.before.json';index_after=control/'current.candidate.json'
        if index_before.exists():
            raw=plain(index_before).read_bytes()
        else:
            raw=current.read_bytes() if current.exists() else b''
        # A slot-local checkpoint is never its own trust anchor. Recheck the external
        # accepted before digest, and derive the complete after bytes on every resume.
        before_sha=hashlib.sha256(raw).hexdigest() if a['indexBeforeSha256'] is not None else None
        require((raw==b'' if a['indexBeforeSha256'] is None else before_sha==a['indexBeforeSha256']),
                'Index checkpoint before differs from external acceptance')
        index=json.loads(raw) if raw else {'schemaVersion':1,'successfulBuilds':[]}
        require(index['schemaVersion']==1 and isinstance(index['successfulBuilds'],list),'Current index schema differs')
        row={'baseTarget':a['baseTarget'],'profile':s['profile'],'buildId':a['buildId'],'enhancementId':s['enhancementId'],'artifacts':destinations,
             'ledgerSha256AtCommit':receipt['afterSha256'],'accepted':True,'successfulAt':a['successfulAt'],
             'archiveRestoreVerified':a.get('archiveRestoreVerified',False),'baselineAssessed':False,'activeBaseline':False,'activeConsumers':[]}
        duplicate=[x for x in index['successfulBuilds'] if x['buildId']==a['buildId']]
        require(not duplicate or (len(duplicate)==1 and duplicate[0]==row),'Build ID already belongs to another target/profile or artifact set')
        if not duplicate:index['successfulBuilds'].append(row)
        index['currentByTargetProfile']={}
        for item in sorted(index['successfulBuilds'],key=lambda x:datetime.fromisoformat(x['successfulAt'])):
            key=item['baseTarget']['target']+'@'+item['baseTarget']['stockApkSha256']+'|'+item['profile']+'|'+item['enhancementId']
            index['currentByTargetProfile'][key]=item['buildId']
        expected_index_after=encoded(index);after_sha=hashlib.sha256(expected_index_after).hexdigest()
        if index_after.exists():require(plain(index_after).read_bytes()==expected_index_after,'Index checkpoint after differs from acceptance-derived bytes')
        else:
            with plain(index_after).open('xb') as stream:stream.write(expected_index_after)
        if not index_before.exists():
            with plain(index_before).open('xb') as stream:stream.write(raw)
        binding={'acceptanceSha256':approval_sha,'beforeSha256':a['indexBeforeSha256'],'afterSha256':after_sha}
        require('indexBinding' not in tx or tx['indexBinding']==binding,'Journal index binding differs from external acceptance-derived pair')
        require('indexAfterSha256' not in tx or tx['indexAfterSha256']==after_sha,'Journal after digest differs from acceptance-derived index')
        tx.update(phase='committing',ledgerAfterSha256=receipt['afterSha256'],indexAfterSha256=after_sha,indexBinding=binding);save(journal,tx)
        commit_pair(ledger,current,before.read_bytes(),after.read_bytes(),raw,expected_index_after)
        tx.update(phase='committed',canonicalLedgerSha256=sha(ledger),currentIndexSha256=sha(current));save(journal,tx)
        evidence=Path(s['evidence']);retained=[]
        for label,binding in retain:
            p=absolute(binding['path']);require(p.stat().st_size<=16*1024*1024,'Evidence exceeds bounded small-report allowance')
            target=evidence/(label+'.json');copy_verified(p,target,binding['sha256'],True);retained.append(str(target))
        release={'status':'central-and-ledger-committed-consumers-released-for-exact-cleanup-review','buildId':a['buildId'],
                 'recursiveTargets':[s['outputParent']],'keep':[s['control'],s['evidence'],str(central),str(root),c['ledgerWorkRoot'],read(Path(s['stage'])/'STATE.json')['referenceRoot']],
                 'retainedReports':retained,'sourceFourRetained':True,'deletionApproved':False,'responsible':'Original cleanup writer after independent exact-batch approval'}
        save(control/'CONSUMER-RELEASE.json',release)
        state=read(Path(s['stage'])/'STATE.json');state['phase']='accepted-awaiting-exact-cleanup';save(Path(s['stage'])/'STATE.json',state)
        return {'status':'accepted-collected-ledger-and-index-committed','buildId':a['buildId'],'baseTarget':a['baseTarget'],'artifacts':destinations,
                'journal':str(journal),'consumerRelease':str(control/'CONSUMER-RELEASE.json'),'sourceDeletionPerformed':False}
def release_staging(root,value,build_id,receipt_path,receipt_sha):
    with shared_lock(root):
        _,s=slot_paths(root,value,build_id);require(sha(receipt_path)==receipt_sha,'External cleanup receipt differs')
        r=read(receipt_path);require(r.get('status')=='approved-exact-staging-cleanup-complete' and r.get('buildId')==build_id
              and r.get('recursiveTargets')==[s['outputParent']],'Explicit same-slot cleanup receipt required')
        require(not plain(Path(s['outputParent'])).exists(),'Actual staging output or partial materialization still present')
        state=read(Path(s['stage'])/'STATE.json')
        failed=r.get('disposition')=='failed' and state['phase']!='released-small-evidence-only'
        require(state['phase']=='accepted-awaiting-exact-cleanup' or failed,'Staging consumers not released')
        if failed:
            require(r.get('retainedFailureEvidence'),'Failed slot requires independently bound retained diagnostics')
            for item in r['retainedFailureEvidence']:
                p=absolute(item['path']);require(p.is_relative_to(Path(s['evidence'])) and sha(p)==item['sha256'],'Failure evidence missing/outside retained evidence')
        active=read(s['active']);require(active['stage']==s['stage'],'Cannot release another active slot')
        live=process_token(active['pid']);require(live is None or live!=active['processToken'],'Actual staging writer still active')
        state.update(phase='released-small-evidence-only',cleanupReceipt={'path':str(receipt_path),'sha256':receipt_sha});save(Path(s['stage'])/'STATE.json',state)
        Path(s['active']).unlink()  # Only our exact small coordination pointer, never payload deletion.
        return {'status':'released-small-evidence-only','stage':s['stage'],'payloadDeletionPerformed':False}

def retention_dry_run(root):
    """Two successful builds per actual target/profile/ID; never delete or retire baselines."""
    index=read(absolute(root)/'out/CURRENT.json');groups={}
    require(index['schemaVersion']==1,'Current index schema differs')
    for row in index['successfulBuilds']:
        require(row['accepted'] is True,'Index contains unaccepted build')
        key=(row['baseTarget']['target'],row['baseTarget']['stockApkSha256'],row['profile'],row['enhancementId'])
        groups.setdefault(key,[]).append(row)
    rows=[]
    for key,items in groups.items():
        for n,row in enumerate(sorted(items,key=lambda r:datetime.fromisoformat(r['successfulAt']),reverse=True)):
            baseline=row.get('activeBaseline') or row.get('activeConsumers')
            decision='keep-latest-two' if n<2 else ('keep-baseline-or-active-consumer' if baseline else ('hold-baseline-assessment-pending' if not row.get('baselineAssessed') else ('eligible-for-cleanup-review' if row.get('archiveRestoreVerified') else 'hold-missing-archive-restore')))
            rows.append({'baseTarget':row['baseTarget'],'profile':row['profile'],'enhancementId':row['enhancementId'],'buildId':row['buildId'],'decision':decision,
                         'files':[x['path'] for x in row['artifacts']],'deleteApproved':False})
    return {'status':'dry-run-no-deletion','successWindow':2,'groups':len(groups),'builds':rows,'boundary':'Remote restore and actual consumers must be independently reconfirmed by original cleanup writer. Unknown baselines remain held.'}
