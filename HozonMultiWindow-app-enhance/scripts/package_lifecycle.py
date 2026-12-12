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
    parent=absolute(c['stagingRoot']);layout=c.get('stagingLayout','legacy')
    require(layout in ('legacy','package-batch-v1'),'Unknown staging layout')
    if layout=='package-batch-v1':
        package_key=c['stagingPackages'][key]
        require(isinstance(package_key,str) and re.fullmatch('[a-z][a-z0-9-]{1,31}',package_key),'Invalid staging package key')
        date_key,time_key=build_id.rsplit('-',2)[-2:]
        stage=plain(parent/package_key/(date_key[2:]+'-'+time_key))
    else:
        stage=plain(parent/(key+'-'+build_id))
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
        budget=int(c.get('minimumFreeBytes',0));existing_parent=stage.parent
        while not existing_parent.exists():existing_parent=existing_parent.parent
        require(shutil.disk_usage(existing_parent).free>=budget,'Staging free-space budget not met')
        stage.parent.mkdir(parents=True,exist_ok=True);stage.mkdir();(stage/'evidence').mkdir();(stage/'output').mkdir()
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

# One independently verified manual revision. No managed STATE/ACTIVE is invented.
_MR = Path('E:/muwindown/.work/music-revision')
_MR_ID = 'multiwindow-music-revision-1.2.1-20261129-050000'
_MR_WORKSPACE = _MR/'package-output/music-enhancement-workspace'
_MR_RECEPTION = {'path': str(_MR/'control/MAINLINE-FINAL-RECEPTION.json'), 'sha256': 'da9d2b8b6bc3a76c9bddf6e399984fa638b22526997375c1ea284cc8f67d9664'}
_MR_REVIEW = {'path': 'E:/muwindown/.work/music-generation-independent-20261129/VERIFICATION-ONLY-050000-FINAL-RESULT-INDEPENDENT-REVIEW.json', 'sha256': 'f9798380cb240606fcebbd2dd21405adecdac4303d8663d95e8f845e1da9ef16'}
_MR_INDEX = {'path': str(_MR/'control/technical-inputs/INDEX.consumers-accepted.json'), 'sha256': '5b229ab80cefd0af5bd0e850521a19bc502eac528bec3852d186ca8f6e7506e9'}
_MR_PLAN = {'path': str(_MR/'control/technical-inputs/plan.consumers-accepted.json'), 'sha256': 'f26389a3c3c5c6027108e9d25affa9e9d7cb4d1cb8d28adc54226a6a6d0de5fc'}
_MR_TARGET = {'target': 'stock-30814', 'stockApkSha256': '2bed85df75eb28ba3c5402871ae4badcf01a953550bc73218f5e047a52414c6e'}
_MR_LEDGER = Path('E:/muwindown/.work/package-operations-workbook-20261125/music-revision-collection-footer-ready')
_MR_LEDGER_TOOLS = {
    'register-profile-validation.height-ready.mjs': 'ec445e2111c1b28aa707364a5e020a4a10327b0d83bf3bc2fe850f0068ba4b13',
    'profile-collection-ledger.height-ready.mjs': '1374810cd31d81862a9ead6e7a8b858b1f3adab1eaee8a652a91464944e38a02',
    'profile_collection_links.structure-ready.py': '9703193ad42ffde17509a76f60c661174fa79c96909a50dd191d4c1ee19aa1ee',
}

def _same_pair(left,right):
    return (isinstance(left,dict) and isinstance(right,dict)
            and absolute(left['path'])==absolute(right['path']) and left['sha256']==right['sha256'])

def _mr_plan(handoff):
    release=pinned(handoff['releaseReview'])
    require(_same_pair(release['technicalInputs'],_MR_INDEX),'Actual imported technical subject differs')
    index=pinned(_MR_INDEX);plan=pinned(_MR_PLAN)
    plans=[row['after'] for row in index['files'] if Path(row['before']['path']).name=='release-plan.json']
    require(len(plans)==1 and _same_pair(plans[0],_MR_PLAN),'Actual technical INDEX plan role differs')
    require(plan['featureProfile']=='music-enhancement' and plan['enhancementId']==PROFILES['music'][1]
            and plan['targetBase']=='stock-30814-2bed85df' and plan['target']==_MR_TARGET['target']
            and plan['stockApkSha256']==_MR_TARGET['stockApkSha256']
            and plan['reviewed'] is False and plan['releaseReady'] is False and plan['runtimeVerified'] is False,
            'Actual technical-only revision plan changed')
    return plan

def _approved_music_revision(root,c,a):
    require(absolute(root)==Path('E:/muwindown/HozonMultiWindow-app-enhance')
            and a['profile']=='music-enhancement' and a['buildId']==_MR_ID
            and absolute(a['workspace'])==_MR_WORKSPACE
            and a['enhancementId']==PROFILES['music'][1] and a['baseTarget']==_MR_TARGET,
            'Only the exact independently verified stock Music revision may use manual collection')
    require(_same_pair(a['reception'],_MR_RECEPTION),'Fixed actual mainline reception required')
    accepted=pinned(_MR_RECEPTION);review=pinned(_MR_REVIEW)
    require(accepted['status']=='accepted-music-profile-local-end-to-end-validation' and accepted['buildId']==_MR_ID
            and absolute(accepted['workspaceRoot'])==_MR_WORKSPACE and accepted['builtAgain'] is False
            and accepted['runtimeVerified'] is False and accepted['temporaryConsumersNotYetReleased'] is False
            and _same_pair(accepted['independentReview'],_MR_REVIEW)
            and _same_pair(accepted['resumeReceipt'],a['resume'])
            and _same_pair(accepted['retainedFinalVerification'],a['finalVerification'])
            and _same_pair(accepted['finalVerification'],a['finalVerification'])
            and a['indexBeforeSha256']=='8b6f8bef6ea94f5056ca81406d495da0aed5f088aa7e54dfca6c1e9249e08de0',
            'Actual mainline receipt/final/resume/original three-entry CURRENT differs')
    require(review['schemaVersion']==1 and review['kind']=='independent-actual-music-same-artifact-offline-verification-reception'
            and review['decision']=='accepted-offline-verification-result-only' and review['issues']==[]
            and review['buildId']==_MR_ID and review['reviewerId']==a['reviewerId']
            and review['builderId']==a['builderId'] and review['reviewerId']!=review['builderId']
            and review['actualWrapperExitCode']==review['actualResumeExitCode']==review['actualFinalVerifierExitCode']==0
            and review['lockReleased'] is True and review['childTreeExitedBeforeLockRelease'] is True
            and review['original86GraphUnchanged'] is True and review['allFourCurrentArtifactsIndependentlyRehashed'] is True,
            'Actual successful independent same-artifact result differs')
    facts={item['role']:item for item in review['pins']}
    require(_same_pair(a['finalVerification'],facts['actual-final-report'])
            and _same_pair(a['resume'],facts['actual-resume']),'Actual final/resume subjects differ')
    final=pinned(a['finalVerification']);resume=pinned(a['resume']);handoff=pinned(resume['request'])
    require(_same_pair(resume['request'],review['request']) and _same_pair(resume['request'],accepted['originalRequest']) and resume['status']=='verified'
            and resume['exitCode']==final['exitCode']==0 and resume['buildId']==_MR_ID
            and resume['builtAgain'] is False and resume['runtimeVerified'] is False
            and absolute(resume['outputAudit'])==_MR/'verification-only-050000'
            and absolute(a['finalVerification']['path']).parent==absolute(resume['outputAudit']),
            'Actual corrected resume/request/output binding differs')
    require(handoff['buildId']==_MR_ID and handoff['builderId']==a['builderId']
            and handoff['scopeId']=='music-enhancement' and absolute(handoff['workspaceRoot'])==_MR_WORKSPACE
            and len(handoff['tools'])==86 and a['reviewerId'] in handoff['allowedReviewers'],
            'Actual manual handoff root/identity/independence differs')
    files=a['artifacts']
    def identity(rows):
        return sorted((str(absolute(x['path'])),x['size'],x['sha256']) for x in rows)
    require(len(files)==4 and len({Path(x['path']).name.casefold() for x in files})==4
            and identity(files)==identity(handoff['artifacts'])==identity(review['artifacts'])==identity(final['artifacts'])==identity(accepted['artifacts']),
            'Exact current four-artifact sets differ')
    kinds={}
    for item in files:
        path=absolute(item['path']);filename=name(path.name)
        kind='aep.json' if filename.endswith('.aep.json') else path.suffix[1:]
        require(path.parent==_MR_WORKSPACE/'out' and kind in ('apk','aep','json','aep.json') and kind not in kinds,
                'Actual four artifact names/root/kinds differ')
        require(kind=='aep' or filename==_MR_ID+'.'+kind,'Actual revision artifact ID differs')
        require(type(item['size']) is int and path.is_file() and path.stat().st_size==item['size']
                and sha(path)==item['sha256'],'Current actual source artifact bytes differ')
        kinds[kind]=item
    apk=kinds['apk'];record=read(kinds['json']['path']);aep=read(kinds['aep.json']['path'])
    require(absolute(final['finalApk'])==absolute(apk['path']) and final['sha256']==apk['sha256'] and final['size']==apk['size']
            and final['runtimeVerified'] is False and final['profileIdentity']['originalAuthorSignerAndCompatibilityRetained'] is True
            and final['profileIdentity']['vinModeRetained'] is True,'Actual final APK identity differs')
    require(record['id']==aep['releaseId']==_MR_ID and record['sha256']==aep['apkSha256']==apk['sha256']
            and record['target']==_MR_TARGET['target'] and record['originalApkSha256']==_MR_TARGET['stockApkSha256']
            and aep['enhancementId']==a['enhancementId'] and aep['sha256']==kinds['aep']['sha256']
            and aep['file']==Path(kinds['aep']['path']).name,'Actual original four records/stock identity differ')
    plan=_mr_plan(handoff)
    require(a['enhancementRevision']==plan['enhancementRevision']
            and a['successfulAt']==final['at'] and datetime.fromisoformat(a['successfulAt']).tzinfo is not None,'Actual revision/time differs')
    c=dict(c,registerScript=str(_MR_LEDGER/'register-profile-validation.height-ready.mjs'),
           registerScriptSha256=_MR_LEDGER_TOOLS['register-profile-validation.height-ready.mjs'],
           ledgerTools=[{'path':str(_MR_LEDGER/name),'sha256':digest} for name,digest in _MR_LEDGER_TOOLS.items()])
    for item in c['ledgerTools']:require(sha(item['path'])==item['sha256'],'Exact original ledger successor/carry differs')
    s={'profile':'music-enhancement','slot':'music','enhancementId':a['enhancementId'],'buildId':_MR_ID,
       'workspace':str(_MR_WORKSPACE),'control':str(_MR/'control'),'evidence':str(_MR/'evidence'),
       'outputParent':str(_MR/'package-output'),'manualRevision':True}
    return c,s,a

def _mr_evidence_bindings(s,a):
    resume=pinned(a['resume']);handoff=pinned(resume['request']);plan=_mr_plan(handoff)
    audit=absolute(handoff['audit'])
    require(audit==_MR_WORKSPACE/'.work/release-20261129-050000','Exact original producer audit required')
    reports={
      'logging-report':{'path':'E:/muwindown/.work/旧版公共/output/music-enhancement-common-workspace/.work/logging-generation-y7vdm_ga/report.json','sha256':'906b251ccb0d70c28d137505fdd7c69793c7a89a43f1a47bd0da3281624326b1'},
      'feature-report':{'path':'E:/muwindown/.work/music-revision/output/music-enhancement-workspace/.work/feature-generation-i94pmdl9/report.json','sha256':'a7d4df64a81ace6d4fef328f93082c64e33e19a8af50562747d8355e93a26741'},
    }
    require(absolute(plan['loggingGeneration']['directory'])/'report.json'==absolute(reports['logging-report']['path'])
            and plan['loggingGeneration']['reportSha256']==reports['logging-report']['sha256']
            and absolute(plan['featureGeneration']['report'])==absolute(reports['feature-report']['path'])
            and plan['featureGeneration']['reportSha256']==reports['feature-report']['sha256'],
            'Exact external producer reports differ from accepted technical plan')
    out=[('reception',a['reception']),('final-verification',a['finalVerification']),('resume',a['resume']),
         ('handoff',resume['request']),('producer-output',handoff['producer']['receipt']),('release-plan',_MR_PLAN),
         ('technical-index',_MR_INDEX),('independent-final-review',_MR_REVIEW),*reports.items()]
    for label in ('build-result','invocation','tool-versions','integration-result','static-checks'):
        path=plain(audit/(label+'.json'));relative=path.relative_to(_MR_WORKSPACE).as_posix()
        require(relative in handoff['phaseOutputs'],'Original request lacks exact small producer evidence')
        out.append((label,{'path':str(path),'sha256':handoff['phaseOutputs'][relative]}))
    for _,item in out:
        path=absolute(item['path'])
        require(path.is_file() and path.stat().st_size<=16*1024*1024 and sha(path)==item['sha256'],
                'Actual retained evidence missing or changed')
    return out

# Only these three existing successful stock30814 artifacts; no generic manual root admission.
_HISTORICAL_121 = json.loads(r'''{"multiwindow-full-stock30814-20261128-071501":{"slot":"full","control":"E:/muwindown/.work/oldfullpkg2/control","workspace":"E:/muwindown/.work/oldfullpkg2/output/full-collection-workspace","result":{"path":"E:/muwindown/.work/oldfullpkg2/control/verification-request-reader-registry-once-result.json","sha256":"1c7db07589081c9ee9eb337e320023986563909f45e234cdb8a84a0353254a5f","bytes":7347},"final":{"path":"E:/muwindown/.work/oldfullpkg2/verification-request-reader-registry-071501/final-verification.json","sha256":"8672c50b9412d64ce8c3ff393940d7de1dd9500d17ee7e12e6f6e75b8f6248cb","bytes":376247},"artifacts":[{"path":"E:\\muwindown\\.work\\oldfullpkg2\\output\\full-collection-workspace\\out\\multiwindow-full-stock30814-20261128-071501.apk","size":188810518,"sha256":"51bebad49ca7dd47fbbba6990ccb54742c7938b6d9cd1fb4b94a6e3558be6a92"},{"path":"E:\\muwindown\\.work\\oldfullpkg2\\output\\full-collection-workspace\\out\\多窗口桌面-哪吒 L（EP32）-V1.2.1 完整增强技术候选-3.08.14.1910.9231940.P-2026-1128-1434.aep","size":188814919,"sha256":"c3936bf1e09a27bca13b6bcecec0c9fae76441ba9ce13cfbaa8c9b83ff78013a"},{"path":"E:\\muwindown\\.work\\oldfullpkg2\\output\\full-collection-workspace\\out\\multiwindow-full-stock30814-20261128-071501.json","size":2373979,"sha256":"134467358164641c24765b1d7d2f55d80d3f063826ca1bfc863414bd2aeff904"},{"path":"E:\\muwindown\\.work\\oldfullpkg2\\output\\full-collection-workspace\\out\\multiwindow-full-stock30814-20261128-071501.aep.json","size":1280,"sha256":"d7304ccade2a7045be09323e68a3d2ea1e2743326293211b7a13d622449257dc"}],"index":{"path":"E:/muwindown/.work/version-portability/metadata/old-full-technical-root2/INDEX.json","sha256":"a8a8d84016958ac4ce539d115f1f575f6049f588baa560896f2a1f44830b2bbc","bytes":15226},"plan":{"path":"E:/muwindown/.work/version-portability/metadata/old-full-technical-root2/plan.json","sha256":"5d75205a7ae9c77c60239abdf60f8e88c92d9375d4bddbe32f83ba51e6523cc6","bytes":2057},"revision":"old-stock30814-full-technical1","featureReport":{"path":"E:/muwindown/.work/oldfull/output/full-collection-workspace/.work/feature-generation-bzs7uz25/report.json","sha256":"ed28eecb4875029158cd5a99303d34d9fef3710c0318d47492976c7a8904edc2"},"review":{"path":"E:/muwindown/.work/music-generation-independent-20261129/multiwindow-full-stock30814-20261128-071501.EXISTING-RESULT-INDEPENDENT-REVIEW.json","sha256":"2660c187adbd441566c68fc434797f97c97ea2f46ba031b05ec50df2a7603315","bytes":6634},"reception":{"path":"E:/muwindown/.work/music-generation-independent-20261129/multiwindow-full-stock30814-20261128-071501.EXISTING-RESULT-INDEPENDENT-REVIEW.json","sha256":"2660c187adbd441566c68fc434797f97c97ea2f46ba031b05ec50df2a7603315","bytes":6634},"resume":{"path":"E:/muwindown/.work/oldfullpkg2/verification-request-reader-registry-071501/verification-resume.json","sha256":"b36ce107e00e7e0e76ee2aad46771d5df5cfb66ab523fe7e39d9eaf496378327","bytes":1258},"request":{"path":"E:\\muwindown\\.work\\oldfullpkg2\\handoffs\\multiwindow-full-stock30814-20261128-071501.verification-request.json","sha256":"df8502a295cf61f3445321cf388c34224ace9b97489300e268195626d36e9aa0"},"authority":{"path":"E:\\muwindown\\.work\\oldfullpkg2\\control\\verification.resource-root2-resource-binding-ready.authority.json","sha256":"1d7a547ae4aae5f008e842808632b8d8723807b4252e255f73ad77f30ae15a6a"},"builder":"release_writer-01a20d26-4d11-7953-a88d-51ea07d858d4"},"multiwindow-sr-stock30814-20261128-071500":{"slot":"sr","control":"E:/muwindown/.work/oldsrpkg2/control","workspace":"E:/muwindown/.work/oldsrpkg2/output/sr-sample-workspace","result":{"path":"E:/muwindown/.work/oldsrpkg2/control/verification-request-reader-registry-once-result.json","sha256":"4b5b2535e4663c93770840d1ab93cd3495796960424614ea0161437758122226","bytes":7423},"final":{"path":"E:/muwindown/.work/oldsrpkg2/verification-request-reader-071500/final-verification.json","sha256":"204a36afea1557c14c70cd10c98051b219bcaf780f1a7e87605a6aee4c0288ab","bytes":190288},"artifacts":[{"path":"E:\\muwindown\\.work\\oldsrpkg2\\output\\sr-sample-workspace\\out\\multiwindow-sr-stock30814-20261128-071500.apk","size":188368150,"sha256":"589f3740ea0b989ff9a0e22907f6bda76b8ca46a7ff078de78adc29b59e19a1f"},{"path":"E:\\muwindown\\.work\\oldsrpkg2\\output\\sr-sample-workspace\\out\\多窗口桌面-哪吒 L（EP32）-V1.2.1 SR增强技术候选-3.08.14.1910.9231940.P-2026-1128-1301.aep","size":188372533,"sha256":"42d5f58e6614fc7774ca0808c72469c24c6751b520e44341d8c27dfa52b5b8c9"},{"path":"E:\\muwindown\\.work\\oldsrpkg2\\output\\sr-sample-workspace\\out\\multiwindow-sr-stock30814-20261128-071500.json","size":2333048,"sha256":"5f40048aba6e6c131677d2792a3287e476f6b725cc314b7176a113726b0f5476"},{"path":"E:\\muwindown\\.work\\oldsrpkg2\\output\\sr-sample-workspace\\out\\multiwindow-sr-stock30814-20261128-071500.aep.json","size":1284,"sha256":"861d546e4c4f4cc4c307571508d5350638f514f7ab126765ce99f18e99072f72"}],"index":{"path":"E:/muwindown/.work/version-portability/metadata/old-sr-technical-root2/INDEX.json","sha256":"7db3659d53c477a041eb6fce5549b3185fd3ebed1df2945cda85931a3dd32911","bytes":13968},"plan":{"path":"E:/muwindown/.work/version-portability/metadata/old-sr-technical-root2/plan.json","sha256":"b715cc325909a6c853850368f3c341206e3fb085fee1cc5819a8b9051f20a685","bytes":2052},"revision":"old-stock30814-sr-technical1","featureReport":{"path":"E:/muwindown/.work/oldsr/output/sr-sample-workspace/.work/feature-generation-ixjmwxkw/report.json","sha256":"c17e93c5c1976bc3f2f1d6c90bef978b91255eae2f1b8d2ffa8a95c8830cf464"},"review":{"path":"E:/muwindown/.work/music-generation-independent-20261129/multiwindow-sr-stock30814-20261128-071500.EXISTING-RESULT-INDEPENDENT-REVIEW.json","sha256":"e265f52e19321f71e90657f23fc6a025d73209bb9b98d37f02d74fc49e628dfc","bytes":6849},"reception":{"path":"E:/muwindown/.work/music-generation-independent-20261129/multiwindow-sr-stock30814-20261128-071500.EXISTING-RESULT-INDEPENDENT-REVIEW.json","sha256":"e265f52e19321f71e90657f23fc6a025d73209bb9b98d37f02d74fc49e628dfc","bytes":6849},"resume":{"path":"E:/muwindown/.work/oldsrpkg2/verification-request-reader-071500/verification-resume.json","sha256":"8b52ace3152562f153e6810234247bdb5712d3ba5c8244000de5d759917090a2","bytes":1231},"request":{"path":"E:\\muwindown\\.work\\oldsrpkg2\\handoffs\\multiwindow-sr-stock30814-20261128-071500.verification-request.json","sha256":"c52c9a2d606365629e03d94b0f92723e8b0b40b725395f4e7446deba1db5691d"},"authority":{"path":"E:\\muwindown\\.work\\oldsrpkg2\\control\\verification.resource-root2-receipt-ready.authority.json","sha256":"00342b8b73d8719ae7f152f8c7a71b125f354a3dec243bb6b0d4283d8cc22bd1"},"builder":"release_writer-01a20d26-4d11-7953-a88d-51ea07d858d4"},"multiwindow-music-stock30814-20261128-052605":{"slot":"music","control":"E:/muwindown/.work/oldpkg/control","workspace":"E:/muwindown/.work/oldpkg/output/music-enhancement-workspace","result":{"path":"E:/muwindown/.work/oldpkg/control/verification-retained-zip-metadata-once-result.json","sha256":"09643e05478b69297a94c0fa2a6e37f9835051b56f5a23a6f386e53b25d11dbb"},"final":{"path":"E:/muwindown/.work/oldpkg/output/music-enhancement-workspace/.work/release-20261128-052605/final-verification.json","sha256":"f1d7aa8baa034123103ef5ad109490b1493387515a645e525aa11b0e8827afe9"},"artifacts":[{"path":"E:\\muwindown\\.work\\oldpkg\\output\\music-enhancement-workspace\\out\\multiwindow-music-stock30814-20261128-052605.apk","size":188738264,"sha256":"03606feb2e2c1ee050c7b099e2893d05d6e3154456681a1e2ebf455668af4108"},{"path":"E:\\muwindown\\.work\\oldpkg\\output\\music-enhancement-workspace\\out\\多窗口桌面-哪吒 L（EP32）-V1.2.1音乐增强技术候选-3.08.14.1910.9231940.P-2026-1128-0754.aep","size":188742663,"sha256":"59ab98784601b768a981bdce3e855cbb3872f2d186be9040a2cae876eda86b8c"},{"path":"E:\\muwindown\\.work\\oldpkg\\output\\music-enhancement-workspace\\out\\multiwindow-music-stock30814-20261128-052605.json","size":2368605,"sha256":"05f72754f8e0929c59658b5051c4df8dfd340a6923a2fd43b1a1cdca6a78b44b"},{"path":"E:\\muwindown\\.work\\oldpkg\\output\\music-enhancement-workspace\\out\\multiwindow-music-stock30814-20261128-052605.aep.json","size":1298,"sha256":"bc01972b2b9bf977b8703bbb2f678f830ec3b81bf7a336a79f8b8348f55824e3"}],"index":{"path":"E:/muwindown/.work/version-portability/metadata/old-music-technical/INDEX-ep32.json","sha256":"8f2c8129faaf2e5f49df47c361dbf30c247f845a95e69cc725bc62924a3ac33a","bytes":5229},"plan":{"path":"E:/muwindown/.work/version-portability/metadata/old-music-technical/plan-ep32.json","sha256":"029debaebd2e4334b116557f1911048b77380efe577a416b85f1fdd0833468c7","bytes":2165},"revision":"old-stock30814-technical1","featureReport":{"path":"E:/muwindown/.work/oldmusic/output/music-enhancement-workspace/.work/feature-generation-9v5zrqy9/report.json","sha256":"c2ff4852812317d3fb2c3b643efceef5615ece815adc4da8caf77498b1aefefd"},"review":{"path":"E:/muwindown/.work/oldpkg/control/VERIFICATION-RETAINED-ZIP-METADATA-RESULT-INDEPENDENT-REVIEW.json","sha256":"f35fa64cbca9cc7a758df5e9a25147bbb5f7cfb8f84e6ca8ac8b66ec7ce4d3e2","bytes":12935},"reception":{"path":"E:/muwindown/.work/oldpkg/control/VERIFICATION-RETAINED-ZIP-METADATA-FINAL-MAINLINE-RECEPTION.json","sha256":"16066cdf9bc451247aafe6feea9110da4cc65bec40bc5f9cedb18f792ab89b8f","bytes":2220},"resume":{"path":"E:/muwindown/.work/oldpkg/handoffs/multiwindow-music-stock30814-20261128-052605.verification-resume.json","sha256":"25d397d7fc026707ce3852ed6643d2a54e3fc9ef142c743083f5d453c141f696"},"request":{"path":"E:/muwindown/.work/oldpkg/handoffs/multiwindow-music-stock30814-20261128-052605.verification-request.json","sha256":"b9b01e6a68f7a4f1e3fbc22d7a4dd06195cfce71c4aaccbcc34bb69a4d7ae2a9"},"authority":{"path":"E:/muwindown/.work/oldpkg/control/verification.retained-zip-metadata.authority.json","sha256":"4b9cc39b81fcf5edc236e93c556fe9fc9ee4dc55f0abf1c595b70a4910a4ccdb","bytes":13149129},"builder":"release_writer-01a20d26-4d11-7953-a88d-51ea07d858d4"}}''')
_HISTORICAL_LEDGER_TOOLS = json.loads(r'''{"register-profile-validation.historical-identity-ready.mjs":"b4c33bb50961336d71625ac3e877cd6bffed8516a8757e74a52ff8047e8f0f3d","profile-collection-ledger.historical-identity-ready.mjs":"4ee144c98bdc23fc6a45ca03187e4ee1a51fc86c4d2aed37c779f208cfe860f6","profile_collection_links.historical-identity-ready.py":"af64070e620b88a6b689fbf0edd27159ff0e205a28df851ba04ac02148168429"}''')

def _historical_identity(rows):
    return sorted((str(absolute(x['path'])),x['size'],x['sha256']) for x in rows)

def _historical_plan(spec,handoff):
    release=pinned(handoff['releaseReview'])
    require(_same_pair(release['technicalInputs'],spec['index']),'Historical imported technical INDEX differs')
    index=pinned(spec['index']);plan=pinned(spec['plan'])
    require(len(index['files'])==3 and sum(_same_pair(row['after'],spec['plan']) for row in index['files'])==1,
            'Historical exact three-file technical plan role differs')
    key,slot,identity=profile(spec['slot'])
    require(plan['featureProfile']==key and plan['enhancementId']==identity and plan['enhancementRevision']==spec['revision']
            and plan['targetBase']=='stock-30814-2bed85df' and plan['target']==_MR_TARGET['target']
            and plan['stockApkSha256']==_MR_TARGET['stockApkSha256'] and plan['activationMode']=='vin'
            and plan['reviewed'] is False and plan['releaseReady'] is False and plan['runtimeVerified'] is False,
            'Historical assembly-only technical identity/false boundaries differ')
    return plan

def _approved_historical_121(root,c,a):
    spec=_HISTORICAL_121[a['buildId']];workspace=absolute(spec['workspace'])
    key,slot,identity=profile(spec['slot'])
    require(absolute(root)==Path('E:/muwindown/HozonMultiWindow-app-enhance')
            and a['profile']==key and absolute(a['workspace'])==workspace and a['enhancementId']==identity
            and a['baseTarget']==_MR_TARGET and _same_pair(a['reception'],spec['reception'])
            and _same_pair(a['finalVerification'],spec['final']) and _same_pair(a['resume'],spec['resume'])
            and a['builderId']==spec['builder'],'Exact accepted historical manual collection identity differs')
    accepted=pinned(spec['reception']);review=pinned(spec['review']);result=pinned(spec['result'])
    final=pinned(spec['final']);resume=pinned(spec['resume'])
    require(type(result['entryExitCode']) is int and result['entryExitCode']==0 and result['lockReleased'] is True
            and result['protectedUnchanged'] and all(value is True for value in result['protectedUnchanged'].values()),
            'Original successful wrapper/protection/lock evidence differs')
    if slot=='music':
        require(accepted['schemaVersion']==1 and accepted['kind']=='mainline-same-artifact-final-verification-reception'
                and accepted['decision']=='accepted-offline-verification-only' and accepted['acceptedBy']=='root'
                and accepted['buildId']==a['buildId'] and accepted['runtimeVerified'] is False
                and _same_pair(accepted['bindings']['independentReview'],spec['review'])
                and _same_pair(accepted['bindings']['result'],spec['result'])
                and _same_pair(accepted['bindings']['finalReport'],spec['final']),
                'Actual historical Music mainline acceptance differs')
        require(review['kind']=='independent-same-artifact-verification-result-review'
                and review['decision']=='accepted-same-artifact-verification-result-only'
                and review['reviewerId']!=review['authorId']==a['builderId']
                and review['actualExit']['entry']==review['actualExit']['finalVerifier']==review['actualExit']['resume']==0
                and review['actualExit']['lockReleased'] is True
                and _same_pair(review['subject']['once'],spec['result'])
                and _same_pair(review['subject']['final'],spec['final'])
                and _same_pair(review['subject']['resume'],spec['resume'])
                and _same_pair(review['subject']['request'],spec['request']),
                'Actual historical Music independent final reception differs')
    else:
        require(type(review['schemaVersion']) is int and review['schemaVersion']==1
                and review['kind']=='independent-existing-same-artifact-verification-result-review'
                and review['decision']=='accepted-existing-offline-verification-result-for-collection'
                and review['reviewerId']!=review['builderId']==a['builderId'] and review['issues']==[]
                and review['buildId']==a['buildId'] and review['profile']==key
                and absolute(review['workspaceRoot'])==workspace and review['runtimeVerified'] is False
                and review['actualWrapperExitCode']==review['actualResumeExitCode']==review['actualFinalVerifierExitCode']==0
                and review['lockReleased'] is True and review['actualExecutionEvidence']['allOriginalProtectedResultsTrue'] is True,
                'Today independent existing-result acceptance differs')
        for field,target in [('result','result'),('resume','resume'),('finalReport','final'),('request','request'),('verificationAuthority','authority')]:
            require(_same_pair(review['bindings'][field],spec[target]),'Existing-result independent subject differs')
        require(_same_pair(result['final-verification.json'],spec['final']) and _same_pair(result['verification-resume.json'],spec['resume']),
                'Original wrapper final/resume references differ')
        require(_same_pair(resume['finalReport'],spec['final'])
                and absolute(resume['outputAudit'])==absolute(spec['final']['path']).parent,
                'Historical original external final output binding differs')
    require(resume['status']=='verified' and type(resume['exitCode']) is int and type(final['exitCode']) is int
            and resume['exitCode']==final['exitCode']==0 and resume['buildId']==a['buildId']
            and resume['builtAgain'] is False and resume['runtimeVerified'] is False and final['runtimeVerified'] is False
            and _same_pair(resume['handoff'],spec['request']) and _same_pair(resume['verificationAuthority'],spec['authority']),
            'Actual historical verified same-artifact resume differs')
    handoff=pinned(spec['request'])
    require(handoff['buildId']==a['buildId'] and handoff['builderId']==a['builderId']
            and handoff['scopeId']==key and absolute(handoff['workspaceRoot'])==workspace,
            'Historical original handoff identity differs')
    if slot=='sr':
        require(final['identityAndCompatibilityUnchanged'] is False
                and final['sampleIdentity']['enhancementId']==identity
                and final['sampleIdentity']['originalAuthorSignerAndCompatibilityRetained'] is True
                and final['sampleIdentity']['vinModeRetained'] is True,'Original dedicated SR identity boundary differs')
    elif slot=='music':
        require(final['identityAndCompatibilityUnchanged'] is False
                and final['profileIdentity']['enhancementId']==identity
                and final['profileIdentity']['previousEnhancementId'] is None
                and final['profileIdentity']['originalAuthorSignerAndCompatibilityRetained'] is True
                and final['profileIdentity']['vinModeRetained'] is True,'Original dedicated Music identity boundary differs')
    else:require(final['identityAndCompatibilityUnchanged'] is True,'Original identity/compatibility retention differs')
    files=a['artifacts']
    require(len(files)==4 and len({Path(x['path']).name.casefold() for x in files})==4
            and _historical_identity(files)==_historical_identity(spec['artifacts'])
                ==_historical_identity(handoff['artifacts'])==_historical_identity(review['artifacts'])
                ==_historical_identity(final['artifacts'])==_historical_identity(accepted['artifacts']),
            'Historical exact accepted four-artifact set differs')
    kinds={}
    for item in files:
        path=absolute(item['path']);filename=name(path.name)
        kind='aep.json' if filename.endswith('.aep.json') else path.suffix[1:]
        require(path.parent==workspace/'out' and kind in ('apk','aep','json','aep.json') and kind not in kinds,
                'Historical four artifact names/root/kinds differ')
        require(kind=='aep' or filename==a['buildId']+'.'+kind,'Historical artifact build ID differs')
        require(type(item['size']) is int and path.is_file() and path.stat().st_size==item['size']
                and sha(path)==item['sha256'],'Historical current complete source bytes differ')
        kinds[kind]=item
    apk=kinds['apk'];record=read(kinds['json']['path']);aep=read(kinds['aep.json']['path'])
    require(absolute(final['finalApk'])==absolute(apk['path']) and final['sha256']==apk['sha256'] and final['size']==apk['size']
            and record['id']==aep['releaseId']==a['buildId'] and record['sha256']==aep['apkSha256']==apk['sha256']
            and record['target']==_MR_TARGET['target'] and record['originalApkSha256']==_MR_TARGET['stockApkSha256']
            and aep['enhancementId']==identity and aep['sha256']==kinds['aep']['sha256']
            and aep['file']==Path(kinds['aep']['path']).name,'Historical final APK/record/AEP/stock identity differs')
    meta=read(workspace/'metadata/aep.json')
    require(meta['compatibility']['stockApkSha256']==_MR_TARGET['stockApkSha256'],'Historical actual assembly compatibility differs')
    plan=_historical_plan(spec,handoff)
    require(a['enhancementRevision']==plan['enhancementRevision'] and a['successfulAt']==final['at']
            and datetime.fromisoformat(a['successfulAt']).tzinfo is not None,'Historical actual successful time/revision differs')
    c=dict(c,registerScript=str(_MR_LEDGER/'register-profile-validation.historical-identity-ready.mjs'),
           registerScriptSha256=_HISTORICAL_LEDGER_TOOLS['register-profile-validation.historical-identity-ready.mjs'],
           ledgerTools=[{'path':str(_MR_LEDGER/name),'sha256':digest} for name,digest in _HISTORICAL_LEDGER_TOOLS.items()])
    for item in c['ledgerTools']:require(sha(item['path'])==item['sha256'],'Exact historical native ledger source differs')
    s={'profile':key,'slot':slot,'enhancementId':identity,'buildId':a['buildId'],'workspace':str(workspace),
       'control':spec['control'],'evidence':str(Path(spec['control']).parent/'evidence'),
       'outputParent':str(workspace.parent),'manualRevision':True,'historical121':True}
    return c,s,a

def _historical_evidence_bindings(s,a):
    spec=_HISTORICAL_121[a['buildId']];workspace=Path(s['workspace']);handoff=pinned(spec['request'])
    plan=_historical_plan(spec,handoff);audit=absolute(handoff['audit'])
    require(audit==workspace/('.work/release-'+a['buildId'].split('-')[-2]+'-'+a['buildId'].split('-')[-1]),
            'Historical exact original producer audit differs')
    feature=spec['featureReport']
    require(absolute(plan['featureGeneration']['report'])==absolute(feature['path'])
            and plan['featureGeneration']['reportSha256']==feature['sha256'],'Historical external feature report differs')
    logging={'path':'E:/muwindown/.work/旧版公共/output/music-enhancement-common-workspace/.work/logging-generation-y7vdm_ga/report.json',
             'sha256':'906b251ccb0d70c28d137505fdd7c69793c7a89a43f1a47bd0da3281624326b1'}
    # Root2 Full/SR technical plans deliberately have no loggingGeneration field.
    # Preserve the fixed already verified external common producer report, not a fabricated local report.
    if s['slot']=='music':
        require(absolute(plan['loggingGeneration']['directory'])/'report.json'==absolute(logging['path'])
                and plan['loggingGeneration']['reportSha256']==logging['sha256'],'Historical external Music logging report differs')
    out=[('reception',spec['reception']),('final-verification',spec['final']),('resume',spec['resume']),
         ('original-verification-result',spec['result']),  # The fully SHA-checked original request remains at its retained source; no duplicate 17MB copy.
         ('producer-output',handoff['producer']['receipt']),('release-plan',spec['plan']),('technical-index',spec['index']),
         ('independent-final-review',spec['review']),('feature-report',feature),('logging-report',logging)]
    for label in ('build-result','invocation','tool-versions','integration-result','static-checks'):
        path=plain(audit/(label+'.json'));relative=path.relative_to(workspace).as_posix()
        require(relative in handoff['phaseOutputs'],'Original historical request lacks exact small producer evidence')
        out.append((label,{'path':str(path),'sha256':handoff['phaseOutputs'][relative]}))
    for _,item in out:
        path=absolute(item['path'])
        require(path.is_file() and path.stat().st_size<=16*1024*1024 and sha(path)==item['sha256'],
                'Actual historical retained bounded evidence differs')
    return out
def approved(root,approval_path,approval_sha):
    c=settings(root);approval_path=absolute(approval_path)
    require(sha(approval_path)==approval_sha,'External acceptance SHA mismatch')
    a=read(approval_path);require(a['kind']=='independent-accepted-package-collection' and a['accepted'] is True,'Explicit independent collection acceptance required')
    require(absolute(a['ledgerPath'])==Path(c['ledger']),'Accepted canonical ledger path differs from current location config')
    require(a['reviewerId'] and a['builderId'] and a['reviewerId']!=a['builderId'],'Independent reviewer required')
    if a['buildId']=='multiwindow-full-05.33.33-20261130-204000000':return _approved_f131(root,c,a)
    if a['buildId'] in _R121_EXACT:return _approved_r121(root,c,a)
    if a['buildId'] in _HISTORICAL_121:
        _collection_role(root,a,'verified-success')
        return _approved_historical_121(root,c,a)
    if a['buildId']==_MR_ID:
        _collection_role(root,a,'verified-success')
        return _approved_music_revision(root,c,a)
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
    if s.get('formal131') is True:return _f131_evidence_bindings(s,a)
    if s.get('formal121') is True:return _r121_evidence_bindings(s,a)
    """Exact small original evidence, not a recursive audit/working-tree copy."""
    if s.get('historical121') is True:return _historical_evidence_bindings(s,a)
    if s.get('manualRevision') is True:return _mr_evidence_bindings(s,a)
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
def central_output(root,base_target,slot):
    """Version directories require an exact reviewed target and original APK identity."""
    versions={('stock-30814','2bed85df75eb28ba3c5402871ae4badcf01a953550bc73218f5e047a52414c6e'):'1.2.1',
              ('ep32-2.0.0','28f517575a421f21753a8f26acd103cbffd86be9dc2fa1b2b9d038aa8e3e3811'):'1.3.1'}
    require(isinstance(base_target,dict) and set(base_target)=={'target','stockApkSha256'},'Exact base target fields required')
    identity=(base_target['target'],base_target['stockApkSha256'])
    require(identity in versions and slot in PROFILES,'Unknown version/profile output identity')
    return plain(Path(root)/'out'/versions[identity]/slot)


# Only the three newly built and independently received current stock releases.
_R121_EXACT = {'multiwindow-full-stock30814-20261130-153600': ('full', 'full', 'com.hozonauto.multiwindow', 'full-workspace'), 'multiwindow-sr-stock30814-20261130-153601': ('sr-sample', 'sr', 'com.hozonauto.multiwindow.sr-sample', 'sr-sample-workspace'), 'multiwindow-music-stock30814-20261130-153602': ('music-enhancement', 'music', 'com.hozonauto.multiwindow.music-enhancement', 'music-enhancement-workspace')}
_R121_TOOLS = {'register-profile-validation.r121-ready.mjs': '0393f4b7d4703b52cb90399660dab683c1b19ea04b97fe70c4c78fd52ad45cc2', 'profile-collection-ledger.r121-ready.mjs': '5886984861f8ad09a15cc1d2873b9836aa558f37d2e0987307eb7ab944b0af1d', 'profile_collection_links.r121-ready.py': '52559ebdd6050a2d5e5608b9dae8933cccd7703eafb05476d5c4cadc1741e6c6'}

def _approved_r121(root,c,a):
    expected=_R121_EXACT[a['buildId']]
    key,slot,identity,leaf=expected
    workspace=Path('E:/muwindown/.work/r121')/leaf
    require(absolute(root)==Path('E:/muwindown/HozonMultiWindow-app-enhance')
            and (a['profile'],a['enhancementId'],absolute(a['workspace']))==(key,identity,workspace)
            and a['baseTarget']==_MR_TARGET,'Exact current release identity/stock differs')
    current=Path('E:\\muwindown\\.work\\sr-first-button-source-r2-20261128\\connection-fix\\available')
    acceptance=pinned(a['reception']);final=pinned(a['finalVerification']);built=pinned(a['resume'])
    require(absolute(a['reception']['path'])==current/('R121-'+slot.upper()+'-FORMAL-ROOT-RECEPTION.json')
            and absolute(a['finalVerification']['path'])==current/('r121-'+slot+'-final-comparison.json')
            and absolute(a['resume']['path'])==current/('r121-sr-build-closeout-recovery.json' if slot=='sr' else 'r121-'+slot+'-build-result.json'), 'Exact current release evidence paths differ')
    require(acceptance['kind']=='current-r121-formal-offline-reception'
            and acceptance['decision']=='accepted' and acceptance['issues']==[]
            and acceptance['buildId']==a['buildId'] and acceptance['builderId']==a['builderId']
            and acceptance['reviewerId']==a['reviewerId'] and a['reviewerId']!=a['builderId']
            and acceptance['finalVerification']==a['finalVerification'] and acceptance['buildResult']==a['resume'],
            'Actual independent formal offline reception differs')
    require(final['buildId']==built['buildId']==a['buildId']
            and final['status']=='same-artifact-offline-comparison-passed' and final['exitCode']==0
            and final['originalProducerSucceeded'] is True and final['protectedUnchanged'] is True
            and final['lockReleased'] is True and final['runtimeVerified'] is False
            and built['lockReleased'] is True
            and built['protectedUnchanged']=={'assemblyCopySet':True,'boundControls':True},
            'Original lower or same-artifact final acceptance failed')
    if slot=='sr':
        require(built['kind']=='current-r121-sr-build-closeout-recovery'
                and built['status']=='completed-original-producer-closeout-recovered' and built['exitCode']==0
                and built['originalProducerSucceeded'] is True and built['monitorAborted'] is True
                and built['originalWrapperExitCode']==1 and built['originalEntryExitCode'] is None
                and built['originalChildTreeExitAttested'] is False
                and _same_pair(built['buildInputs'],acceptance['buildInputs'])
                and built['buildInputs']['size']==absolute(built['buildInputs']['path']).stat().st_size, 'SR monitor recovery facts differ')
        stopped=pinned(built['monitorStop'])
        require(stopped['monitorAborted'] is True and stopped['ownedWrapperExited'] is True
                and stopped['pid']==17672 and stopped['creationFileTime']==134405053199028923
                and stopped['unknownProcessesTerminated'] is False, 'Exact owned SR monitor stop differs')
    else:
        require(built['entryExitCode']==0 and built['childTreeExitedBeforeLockRelease'] is True
                and built['originalTreeRemaining']==[], 'Original full-lifetime build success differs')
    def tuples(items):return sorted((str(absolute(x['path'])),x.get('size',x.get('bytes')),x['sha256']) for x in items)
    require(tuples(a['artifacts'])==tuples(final['artifacts'])==tuples(acceptance['artifacts'])
            and len(a['artifacts'])==4,'Exact accepted current four-file set differs')
    kinds={}
    for f in a['artifacts']:
        p=absolute(f['path']);kind='aep.json' if p.name.endswith('.aep.json') else p.suffix[1:]
        require(p.parent==workspace/'out' and kind in ('apk','json','aep','aep.json') and kind not in kinds
                and p.is_file() and p.stat().st_size==f['size'] and sha(p)==f['sha256'], 'Current artifact bytes/root/kind differs')
        require(kind=='aep' or p.name==a['buildId']+'.'+kind,'Current artifact basename differs')
        kinds[kind]=f
    record=read(kinds['json']['path']);envelope=read(kinds['aep.json']['path'])
    require(record['id']==envelope['releaseId']==a['buildId']
            and record['sha256']==envelope['apkSha256']==kinds['apk']['sha256']
            and record['target']==_MR_TARGET['target'] and record['originalApkSha256']==_MR_TARGET['stockApkSha256']
            and envelope['enhancementId']==identity and envelope['activationMode']=='vin'
            and envelope['sha256']==kinds['aep']['sha256'] and envelope['file']==Path(kinds['aep']['path']).name,
            'Current release/stock/stable identity differs')
    inp=pinned(acceptance['buildInputs']);contract=pinned(inp['producerOutputContract'])
    require(inp['buildId']==a['buildId'] and absolute(inp['workspaceRoot'])==workspace
            and absolute(inp['producerOutputContract']['path'])==current/('r121-'+slot+'-producer.contract.json'), 'Current producer contract binding differs')
    import importlib.util
    source=absolute(inp['command'][4]).with_name('producer_outputs.py')
    approved=pinned(contract['releaseAuthority']);fact=pinned(approved['reviewEvidence'])
    source_bytes=source.read_bytes()
    require(hashlib.sha256(source_bytes).hexdigest()==approved['toolBindings'].get(str(source)), 'Current producer source not reviewed before execution')
    spec=importlib.util.spec_from_file_location('_r121_collection_producer',source)
    module=importlib.util.module_from_spec(spec)
    exec(compile(source_bytes,str(source),'exec'),module.__dict__)
    module.verify_receipt(workspace,absolute(inp['audit']),inp,approved,[fact])
    meta=read(inp['command'][inp['command'].index('--metadata')+1]);plan=read(workspace/'metadata/release-plan.json')
    require(meta['purpose']=='reviewed-release-input' and meta['releaseReady'] is True
            and meta['vehicleSystemContract']['firmware']==['05.30.53','05.30.47']
            and meta['vehicleSystemContract']['approved'] is False
            and meta['enhancementId']==identity and meta['compatibility']['stockApkSha256']==_MR_TARGET['stockApkSha256']
            and a['enhancementRevision']==plan['enhancementRevision']
            and a['successfulAt']==final['finishedAt'] and datetime.fromisoformat(a['successfulAt']).tzinfo is not None,
            'Current reviewed release input/revision/time differs')
    tools=[{'path':str(_MR_LEDGER/n),'sha256':h} for n,h in _R121_TOOLS.items()]
    for item in tools:require(sha(item['path'])==item['sha256'],'Current native ledger successor differs')
    c=dict(c,registerScript=str(_MR_LEDGER/'register-profile-validation.r121-ready.mjs'),
           registerScriptSha256=_R121_TOOLS['register-profile-validation.r121-ready.mjs'],ledgerTools=tools)
    s={'profile':key,'slot':slot,'enhancementId':identity,'buildId':a['buildId'],'workspace':str(workspace),
       'control':str(current/('r121-collection-'+slot)),'evidence':str(current/('r121-collection-'+slot)/'evidence'),
       'outputParent':str(workspace.parent),'manualRevision':True,'formal121':True}
    Path(s['control']).mkdir(exist_ok=True);Path(s['evidence']).mkdir(exist_ok=True)
    return c,s,a

def _r121_evidence_bindings(s,a):
    reception=pinned(a['reception']);inp=pinned(reception['buildInputs']);contract=pinned(inp['producerOutputContract'])
    authority=pinned(contract['releaseAuthority'])
    out=[('reception',a['reception']),('final-verification',a['finalVerification']),('build-result',a['resume']),
         ('build-inputs',reception['buildInputs']),('producer-contract',inp['producerOutputContract']),
         ('producer-review',contract['review']),('producer-parent',authority['reviewEvidence']),('producer-authority',contract['releaseAuthority'])]
    if s['slot']=='sr':out.append(('monitor-stop',pinned(a['resume'])['monitorStop']))
    for label,item in out:
        p=absolute(item['path']);require(p.is_file() and p.stat().st_size<=16*1024*1024 and sha(p)==item['sha256'],'Current retained evidence changed')
    return out

_F131_LEDGER_TOOLS = {'profile_collection_links.f131-ready.py': '611c20dbf5379e8027c902b543bcdee0ad63a8d11e32a214e4ac44fa5f69b5ef', 'profile-collection-ledger.f131-ready.mjs': 'd460424af2a60ed9d9d27ed05b56bcb927a74808cef81999297159dad089cfd5', 'register-profile-validation.f131-ready.mjs': '4337d2c2dacaa750eeaea15150628aa1ae3797480cc3f710fa465198a3a318c9'}

def _approved_f131(root,c,a):
    current=Path('E:/muwindown/.work/sr-first-button-source-r2-20261128/connection-fix/available')
    workspace=Path('E:/muwindown/.work/f131/full-workspace')
    identity='com.hozonauto.multiwindow'
    target={'target':'ep32-2.0.0','stockApkSha256':'28f517575a421f21753a8f26acd103cbffd86be9dc2fa1b2b9d038aa8e3e3811'}
    require(absolute(root)==Path('E:/muwindown/HozonMultiWindow-app-enhance')
            and a['buildId']=='multiwindow-full-05.33.33-20261130-204000000'
            and (a['profile'],a['enhancementId'],absolute(a['workspace']))==('full',identity,workspace)
            and a['baseTarget']==target and target in c['supportedTargets'], 'Exact Full maintenance identity differs')
    require(absolute(a['reception']['path'])==current/'F131-FORMAL-ROOT-RECEPTION.json'
            and absolute(a['finalVerification']['path'])==current/'f131-final-comparison.json'
            and absolute(a['resume']['path'])==current/'f131-build-result.json', 'Exact Full maintenance evidence paths differ')
    acceptance=pinned(a['reception']);final=pinned(a['finalVerification']);built=pinned(a['resume'])
    require(acceptance['kind']=='current-f131-formal-offline-reception'
            and acceptance['decision']=='accepted' and acceptance['issues']==[]
            and acceptance['buildId']==a['buildId'] and acceptance['builderId']==a['builderId']
            and acceptance['reviewerId']==a['reviewerId'] and a['reviewerId']!=a['builderId']
            and acceptance['finalVerification']==a['finalVerification'] and acceptance['buildResult']==a['resume'],
            'Actual Full maintenance formal reception differs')
    require(final['buildId']==built['buildId']==a['buildId']
            and final['status']=='same-artifact-offline-comparison-passed' and final['exitCode']==0
            and final['originalProducerSucceeded'] is True and final['protectedUnchanged']=={'boundControls':True}
            and final['assemblyCopySetRechecked'] is False and final['assemblyCopySetEndRechecked'] is False
            and final['lockReleased'] is True and final['runtimeVerified'] is False
            and built['lockReleased'] is True and built['entryExitCode']==0
            and built['childTreeExitedBeforeLockRelease'] is True and built['originalTreeRemaining']==[]
            and built['protectedUnchanged']=={'boundControls':True} and built['assemblyCopySetRechecked'] is False,
            'Full maintenance original producer or final comparison failed')
    require(built['providerSelection']['generatedSelection']==264
            and built['providerSelection']['preservedHosts']==81 and built['providerSelection']['inventory']==345,
            'Full maintenance provider selection differs')
    def tuples(items):return sorted((str(absolute(x['path'])),x.get('size',x.get('bytes')),x['sha256']) for x in items)
    require(tuples(a['artifacts'])==tuples(final['artifacts'])==tuples(acceptance['artifacts'])
            and len(a['artifacts'])==4,'Exact Full maintenance four-file set differs')
    kinds={}
    for item in a['artifacts']:
        p=absolute(item['path']);kind='aep.json' if p.name.endswith('.aep.json') else p.suffix[1:]
        require(p.parent==workspace/'out' and kind in ('apk','json','aep','aep.json') and kind not in kinds
                and p.is_file() and p.stat().st_size==item['size'] and sha(p)==item['sha256'],
                'Full maintenance artifact content/root/kind differs')
        require(kind=='aep' or p.name==a['buildId']+'.'+kind,'Full maintenance artifact basename differs')
        kinds[kind]=item
    record=read(kinds['json']['path']);envelope=read(kinds['aep.json']['path'])
    require(record['id']==envelope['releaseId']==a['buildId']
            and record['sha256']==envelope['apkSha256']==kinds['apk']['sha256']
            and record['target']==target['target'] and record['originalApkSha256']==target['stockApkSha256']
            and envelope['enhancementId']==identity and envelope['activationMode']=='vin'
            and envelope['sha256']==kinds['aep']['sha256'] and envelope['file']==Path(kinds['aep']['path']).name,
            'Full maintenance original identity/stock/four records differ')
    inp=pinned(acceptance['buildInputs']);contract=pinned(inp['producerOutputContract'])
    require(inp['buildId']==a['buildId'] and absolute(inp['workspaceRoot'])==workspace
            and absolute(inp['producerOutputContract']['path'])==current/'f131-producer.contract.json',
            'Full maintenance producer contract differs')
    import importlib.util
    source=absolute(inp['command'][4]).with_name('producer_outputs.py')
    require(source==current/'f131-lower/producer_outputs.py','Full maintenance producer source differs')
    approved=pinned(contract['releaseAuthority']);fact=pinned(approved['reviewEvidence'])
    source_bytes=source.read_bytes()
    require(hashlib.sha256(source_bytes).hexdigest()==approved['toolBindings'].get(str(source)),
            'Full maintenance producer source not reviewed before execution')
    spec=importlib.util.spec_from_file_location('_f131_collection_producer',source)
    module=importlib.util.module_from_spec(spec)
    exec(compile(source_bytes,str(source),'exec'),module.__dict__)
    module.verify_receipt(workspace,absolute(inp['audit']),inp,approved,[fact])
    metadata=absolute(inp['command'][inp['command'].index('--metadata')+1])
    require(metadata==Path('E:/muwindown/.work/f131-inputs/aep.release.json')
            and sha(metadata)=='e0f29365c7181e4f7002fb0cb79c79a7f0eedac3c922b04015d7328b53a77f7c',
            'Exact Full maintenance release metadata differs')
    meta=read(metadata);plan=read(workspace/'metadata/release-plan.json')
    require(meta['enhancementId']==identity and meta['activationMode']=='vin'
            and meta['offlineAepLabel']['productVersion']=='V1.3.1-一'
            and meta['compatibility']['stockApkSha256']==target['stockApkSha256']
            and meta['compatibility']['allOf']==[{'property':'ro.hozon.car.assembly.version','equals':'05.33.33'},
                                               {'property':'ro.hozon.car.code','equals':'5'}]
            and a['enhancementRevision']==plan['enhancementRevision']=='V2.0.35'
            and a['successfulAt']==final['finishedAt'] and datetime.fromisoformat(a['successfulAt']).tzinfo is not None,
            'Full maintenance metadata/revision/time differs')
    native=Path('E:/muwindown/.work/package-operations-workbook-20261125/music-revision-collection-footer-ready')
    tools=[{'path':str(native/name),'sha256':pin} for name,pin in _F131_LEDGER_TOOLS.items()]
    for item in tools:require(sha(item['path'])==item['sha256'],'Full maintenance native successor differs')
    c=dict(c,registerScript=str(native/'register-profile-validation.f131-ready.mjs'),
           registerScriptSha256=_F131_LEDGER_TOOLS['register-profile-validation.f131-ready.mjs'],ledgerTools=tools)
    s={'profile':'full','slot':'full','enhancementId':identity,'buildId':a['buildId'],'workspace':str(workspace),
       'control':str(current/'f131-collection'),'evidence':str(current/'f131-collection/evidence'),
       'outputParent':str(workspace.parent),'manualRevision':True,'formal131':True}
    Path(s['control']).mkdir(exist_ok=True);Path(s['evidence']).mkdir(exist_ok=True)
    return c,s,a

def _f131_evidence_bindings(s,a):
    reception=pinned(a['reception']);inp=pinned(reception['buildInputs']);contract=pinned(inp['producerOutputContract'])
    authority=pinned(contract['releaseAuthority'])
    out=[('reception',a['reception']),('final-verification',a['finalVerification']),('build-result',a['resume']),
         ('build-inputs',reception['buildInputs']),('producer-contract',inp['producerOutputContract']),
         ('producer-review',contract['review']),('producer-parent',authority['reviewEvidence']),
         ('producer-authority',contract['releaseAuthority'])]
    for label,item in out:
        p=absolute(item['path']);require(p.is_file() and p.stat().st_size<=16*1024*1024
                                      and sha(p)==item['sha256'],'Full maintenance retained evidence changed')
    return out

def collect_accepted(root,approval_path,approval_sha):
    with shared_lock(root):
        c,s,a=approved(root,approval_path,approval_sha)
        retain=evidence_bindings(s,a)  # Refuse before changing central files if recovery evidence is missing.
        control=Path(s['control']);journal=control/'COLLECTION.json';central=central_output(root,a['baseTarget'],s['slot']);central.mkdir(parents=True,exist_ok=True)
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
        footer_recovery=a['buildId']==_MR_ID
        if footer_recovery:
            require(resuming and tx['phase'] in ('copying','committing','committed') and set(tx['copied'])=={f['path'] for f in destinations},'Exact copied-four failed transaction required')
            require(not (private/'LEDGER-CANDIDATE.json').exists(),'Original transaction already has a native acceptance')
            failed_pins={
                'ledger.before.xlsx':'246aa6aaf199638f87064c259606af375f733e8f6fe0c9b6fa16c5be3eb296e9',
                'ledger.artifact-export.xlsx':'7da4c38cca9ada033aaf76b55ce1a1276fbc7679d382ff1bb28e356f0343cbc1',
                'ledger.candidate.xlsx':'b97a951370960febd8208e8eb8fa98d1b5393aad8ad2824f8269d43d8c9c90a0',
                'NATIVE-REQUEST.json':'da72ddd706170e5bd110f40a020a672b41558f8c59a84ec9475283355e2f0998',
                'COLLECTION-REQUEST.json':'c90aab00be7d5a85b138a81517689012976dd83ca6386057083d60b152efbf44',
            }
            for old_name,digest in failed_pins.items():require(sha(private/old_name)==digest,'Retained failed transaction drift')
        suffix='.footer-height-ready' if footer_recovery or s.get('historical121') is True or s.get('formal121') is True or s.get('formal131') is True else ''
        request=private/('COLLECTION-REQUEST'+suffix+'.json');staged=private/('LEDGER-CANDIDATE'+suffix+'.json')
        expected_request={'schemaVersion':1,'profile':s['profile'],'slot':s['slot'],'enhancementId':s['enhancementId'],'buildId':a['buildId'],'enhancementRevision':a['enhancementRevision'],
                          'ledger':str(ledger),'beforeSha256':a['ledgerBeforeSha256'],'work':str(private),'artifacts':destinations,
                          'python':c['python'],'nativeHelper':str(Path(c['registerScript']).with_name('profile_collection_links.f131-ready.py' if s.get('formal131') is True else 'profile_collection_links.r121-ready.py' if s.get('formal121') is True else 'profile_collection_links.historical-identity-ready.py' if s.get('historical121') is True else ('profile_collection_links.structure-ready.py' if footer_recovery else 'profile_collection_links.py')))}
        if not request.exists():
            require(sha(ledger)==a['ledgerBeforeSha256'],'Ledger changed before staging')
            save(request,expected_request)
        else:require(read(request)==expected_request,'Private checkpoint request differs from external acceptance')
        for tool in c['ledgerTools']:require(sha(tool['path'])==tool['sha256'],'Reviewed ledger adapter/tool drift')
        if not staged.exists():
            require(sha(c['registerScript'])==c['registerScriptSha256'],'Registered ledger adapter differs from reviewed tool')
            env=dict(os.environ,PROFILE_LEDGER_MODE='collect-accepted',PROFILE_COLLECTION_REQUEST=str(request))
            run=subprocess.run([c['node'],c['registerScript']],env=env,cwd=c['ledgerWorkRoot'],capture_output=True)
            (control/('ledger-adapter'+suffix+'.stdout.log')).write_bytes(run.stdout);(control/('ledger-adapter'+suffix+'.stderr.log')).write_bytes(run.stderr)
            require(run.returncode==0,'Ledger candidate failed; inspect external private adapter checkpoint')
        receipt=read(staged)
        require(receipt['beforeSha256']==a['ledgerBeforeSha256'] and receipt['buildId']==a['buildId'] and receipt['nativePreserved'] is True,'Ledger candidate receipt differs')
        before=plain(private/'ledger.before.xlsx');after=plain(private/('ledger.candidate'+suffix+'.xlsx'))
        require(sha(before)==a['ledgerBeforeSha256'] and sha(after)==receipt['afterSha256'],'Frozen ledger candidate/preimage drift')
        native_request=read(private/('NATIVE-REQUEST'+suffix+'.json'))
        require({k:native_request.get(k) for k in expected_request}==expected_request,'Native request differs from externally bound collection')
        proof=subprocess.run([c['python'],'-X','utf8','-B',expected_request['nativeHelper'],str(private/('NATIVE-REQUEST'+suffix+'.json')),'verify'],capture_output=True)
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
        if s.get('manualRevision') is True:
            release={'status':'central-and-ledger-committed-manual-sources-retained','buildId':a['buildId'],
                     'recursiveTargets':[],'keep':[s['control'],s['evidence'],s['workspace'],str(central),str(root),c['ledgerWorkRoot']],
                     'retainedReports':retained,'sourceFourRetained':True,'deletionApproved':False}
            save(control/'CONSUMER-RELEASE.json',release)
            return {'status':'accepted-collected-ledger-and-index-committed','buildId':a['buildId'],'baseTarget':a['baseTarget'],
                    'artifacts':destinations,'journal':str(journal),'consumerRelease':str(control/'CONSUMER-RELEASE.json'),
                    'sourceDeletionPerformed':False,'managedStateWritten':False}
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
    index=read(absolute(root)/'out/CURRENT.json');groups={};rows=[]
    require(index['schemaVersion']==1,'Current index schema differs')
    explicit_current=set(index.get('currentByTargetProfile',{}).values())
    for row in index['successfulBuilds']:
        if row.get('accepted') is False and row.get('testOnly') is True:
            rows.append({'baseTarget':row['baseTarget'],'profile':row['profile'],'enhancementId':row['enhancementId'],'buildId':row['buildId'],
                         'decision':'hold-test-only','files':[artifact['path'] for artifact in row['artifacts']],'deleteApproved':False})
            continue
        require(row.get('accepted') is True and row.get('testOnly') is not True,'Index contains unknown or conflicting acceptance state')
        key=(row['baseTarget']['target'],row['baseTarget']['stockApkSha256'],row['profile'],row['enhancementId'])
        groups.setdefault(key,[]).append(row)
    for key,items in groups.items():
        for n,row in enumerate(sorted(items,key=lambda r:datetime.fromisoformat(r['successfulAt']),reverse=True)):
            baseline=row.get('activeBaseline') or row.get('activeConsumers')
            decision='keep-explicit-current' if row['buildId'] in explicit_current else ('keep-latest-two' if n<2 else ('keep-baseline-or-active-consumer' if baseline else ('hold-baseline-assessment-pending' if not row.get('baselineAssessed') else ('eligible-for-cleanup-review' if row.get('archiveRestoreVerified') else 'hold-missing-archive-restore'))))
            rows.append({'baseTarget':row['baseTarget'],'profile':row['profile'],'enhancementId':row['enhancementId'],'buildId':row['buildId'],'decision':decision,
                         'files':[x['path'] for x in row['artifacts']],'deleteApproved':False})
    return {'status':'dry-run-no-deletion','successWindow':2,'groups':len(groups),'builds':rows,'boundary':'Remote restore and actual consumers must be independently reconfirmed by original cleanup writer. Unknown baselines remain held.'}

# One user-confirmed vehicle-use classification; deliberately outside verified CURRENT/ledger.
_SR_PHYSICAL = json.loads(r'''{"buildId":"multiwindow-sr-stock30814-20261129-060000","workspace":"E:/muwindown/.work/sr-diagnostic/package-output/sr-sample-workspace","control":"E:/muwindown/.work/sr-diagnostic/control","producerResult":{"path":"E:/muwindown/.work/sr-diagnostic/control/build-e-only-once-result.json","sha256":"16cd0658115d8185d5c8b96a449b3638d27594520933357b182a5487679940d8","bytes":4857},"buildResult":{"path":"E:\\muwindown\\.work\\sr-diagnostic\\package-output\\sr-sample-workspace\\.work\\release-20261129-060000\\build-result.json","sha256":"271d207dd434c71e3b20605f12ccf54df41eaa9068cab6d5663987ece14a78bf","bytes":1432},"artifacts":[{"path":"E:\\muwindown\\.work\\sr-diagnostic\\package-output\\sr-sample-workspace\\out\\multiwindow-sr-stock30814-20261129-060000.aep.json","sha256":"d5b68e8b3b415ea1393243d54152957ee8074af9f4a8b1dbc812c18e3b30f41b","size":1258},{"path":"E:\\muwindown\\.work\\sr-diagnostic\\package-output\\sr-sample-workspace\\out\\multiwindow-sr-stock30814-20261129-060000.apk","sha256":"6533d39058474e3ae3e475481c3dfde5ee19249c3a69479ece03f623b15a940f","size":188368150},{"path":"E:\\muwindown\\.work\\sr-diagnostic\\package-output\\sr-sample-workspace\\out\\multiwindow-sr-stock30814-20261129-060000.json","sha256":"d70bc3002b48b049e83cb357204719b0017aae4a59f2f84c8ee6b51e59b12096","size":2333261},{"path":"E:\\muwindown\\.work\\sr-diagnostic\\package-output\\sr-sample-workspace\\out\\多窗口桌面-哪吒 L（EP32）-V1.2.1 SR首按钮诊断-2026-1129-0600.aep","sha256":"177de12957ae9859e47e954d843e981d2b0ee7b8c729247a43044def4c262f4d","size":188372524}]}''')

def _physical_sr060000_inputs(root,approval_path,approval_sha):
    require(absolute(root)==Path('E:/muwindown/HozonMultiWindow-app-enhance'),'Exact maintenance root required')
    approval_path=absolute(approval_path)
    require(sha(approval_path)==approval_sha,'External physical-classification input SHA differs')
    a=read(approval_path);spec=_SR_PHYSICAL;workspace=absolute(spec['workspace'])
    require(set(a)=={'schemaVersion','kind','decision','acceptedBy','profile','workspace','buildId','baseTarget',
                     'enhancementId','artifacts','userAcceptance','producerResult','buildResult','physicalIndexBeforeSha256'},
            'Exact one-build physical classification fields required')
    require(type(a['schemaVersion']) is int and a['schemaVersion']==1
            and a['kind']=='finite-user-confirmed-vehicle-use-physical-classification'
            and a['decision']=='accepted-user-confirmed-use-for-physical-classification-only'
            and a['acceptedBy']=='root' and a['profile']=='sr-sample' and a['buildId']==spec['buildId']
            and absolute(a['workspace'])==workspace and a['enhancementId']==PROFILES['sr'][1]
            and a['baseTarget']==_MR_TARGET and disjoint(workspace,approval_path),
            'Only fixed SR060000 user-use scope may be physically classified')
    _collection_role(root,a,'user-confirmed-physical-only')
    user=a['userAcceptance']
    require(user=={'statement':'我已上车安装可用','confirmationDate':'2026-11-29',
                  'scope':'user-confirmed-use-on-own-vehicle-only','vehicleUseUserConfirmed':True,
                  'allFunctionsVehicleVerified':False,'offlineFullVerificationComplete':False,
                  'firstButtonSystemUiFixed':False,'offlineVerificationAttemptsFailed':2,'finalVerification':None},
            'Original user-use/incomplete-offline/first-button-unfixed boundaries differ')
    require(_same_pair(a['producerResult'],spec['producerResult']) and _same_pair(a['buildResult'],spec['buildResult']),
            'Exact original producer facts required')
    wrapper=pinned(spec['producerResult']);lower=pinned(spec['buildResult'])
    require(wrapper['status']=='original-SR-build-exit75-awaiting-independent-same-artifact-verification'
            and type(wrapper['entryExitCode']) is int and wrapper['entryExitCode']==75
            and wrapper['lockReleased'] is True and wrapper['childTreeExitedBeforeLockRelease'] is True
            and wrapper['originalTreeRemaining']==[] and wrapper['boundInputsAndToolsUnchanged'] is True
            and wrapper['runtimeVerified'] is False and wrapper['builtAgain'] is False
            and wrapper['deviceOperation'] is False and wrapper['licenseIssued'] is False
            and _same_pair(wrapper['build-result.json'],spec['buildResult']),
            'Original build75 and released-tree facts differ; no final verification implied')
    require(lower['buildId']==spec['buildId'] and type(lower['exitCode']) is int and lower['exitCode']==0
            and lower['runtimeVerified'] is False and lower['historicalOutUnchanged'] is True
            and lower['protectedHostsUnchanged'] is True,'Original lower0 identity/protection differs')
    files=a['artifacts']
    require(len(files)==4 and _historical_identity(files)==_historical_identity(spec['artifacts'])
                ==_historical_identity(wrapper['artifacts'])==_historical_identity(lower['artifacts']),
            'Exact original four physical artifact facts differ')
    kinds={}
    for item in files:
        path=absolute(item['path']);filename=name(path.name)
        kind='aep.json' if filename.endswith('.aep.json') else path.suffix[1:]
        require(path.parent==workspace/'out' and kind in ('apk','aep','json','aep.json') and kind not in kinds,
                'Physical artifact root/name/kind differs')
        require(kind=='aep' or filename==spec['buildId']+'.'+kind,'Physical artifact build ID differs')
        require(type(item['size']) is int and path.is_file() and path.stat().st_size==item['size'],
                'Physical source size/plain file differs')
        kinds[kind]=item
    apk=kinds['apk'];record=read(kinds['json']['path']);aep=read(kinds['aep.json']['path'])
    require(record['id']==aep['releaseId']==spec['buildId'] and record['sha256']==aep['apkSha256']==apk['sha256']
            and record['target']==_MR_TARGET['target'] and record['originalApkSha256']==_MR_TARGET['stockApkSha256']
            and aep['enhancementId']==PROFILES['sr'][1] and aep['sha256']==kinds['aep']['sha256']
            and aep['file']==Path(kinds['aep']['path']).name,'Physical four record/stock/dedicated identity differs')
    # copy_verified performs complete source SHA plus copied-byte readback for every one of the four.
    return a

def collect_physical_sr060000(root,approval_path,approval_sha):
    """Fixed physical copy/status only: no verified CURRENT, workbook, STATE, activation or final claim."""
    with shared_lock(root):
        a=_physical_sr060000_inputs(root,approval_path,approval_sha);c=settings(root)
        root=absolute(root);control=absolute(_SR_PHYSICAL['control']);central=central_output(root,a['baseTarget'],'sr')
        current=plain(root/'out/CURRENT.json');ledger=absolute(c['ledger'])
        current_pin=sha(current);ledger_pin=sha(ledger)
        journal=plain(control/'PHYSICAL-COLLECTION.json');index=plain(central/'PHYSICAL-CLASSIFICATIONS.json')
        resuming=journal.exists()
        central.mkdir(parents=True,exist_ok=True)
        destinations=[{**f,'source':f['path'],'path':str(central/name(Path(f['path']).name))} for f in a['artifacts']]
        for item in destinations:
            path=plain(Path(item['path']))
            require(not path.exists() or (path.is_file() and path.stat().st_size==item['size'] and sha(path)==item['sha256']),
                    'Physical destination conflict before copy')
            require(resuming or not plain(path.with_name(path.name+'.collecting')).exists(),
                    'Unowned preexisting physical partial copy; inspect checkpoint')
        if resuming:
            tx=read(journal)
            require(tx['schemaVersion']==1 and tx['buildId']==a['buildId'] and tx['approvalSha256']==approval_sha,
                    'Physical checkpoint belongs to another input')
        else:
            require((sha(index) if index.exists() else None)==a['physicalIndexBeforeSha256'],
                    'Physical classification index changed since input acceptance')
            tx={'schemaVersion':1,'buildId':a['buildId'],'approvalSha256':approval_sha,'phase':'approved','copied':[]}
            save(journal,tx)
        for item in destinations:
            copy_verified(item['source'],item['path'],item['sha256'],resuming)
            if item['path'] not in tx['copied']:
                tx['copied'].append(item['path']);tx['phase']='copying';save(journal,tx)
        before=plain(control/'physical-classification.before.json');after=plain(control/'physical-classification.candidate.json')
        raw=before.read_bytes() if before.exists() else (index.read_bytes() if index.exists() else b'')
        require((raw==b'' if a['physicalIndexBeforeSha256'] is None else hashlib.sha256(raw).hexdigest()==a['physicalIndexBeforeSha256']),
                'Physical index before checkpoint differs from external accepted input')
        value=json.loads(raw) if raw else {'schemaVersion':1,'physicalClassifications':[]}
        require(set(value)=={'schemaVersion','physicalClassifications'} and type(value['schemaVersion']) is int
                and value['schemaVersion']==1 and isinstance(value['physicalClassifications'],list),
                'Physical-only index shape differs')
        row={'buildId':a['buildId'],'profile':'sr-sample','enhancementId':a['enhancementId'],'baseTarget':a['baseTarget'],
             'status':'user-confirmed-vehicle-use;offline-full-verification-incomplete;first-button-SystemUI-unfixed',
             'artifacts':destinations,'userAcceptance':a['userAcceptance'],
             'originalBuildEntryExitCode':75,'originalLowerExitCode':0,'finalVerification':None,
             'localOfflineVerified':False,'runtimeVerified':False,'allFunctionsVehicleVerified':False,
             'producerResult':a['producerResult'],'buildResult':a['buildResult']}
        require(value['physicalClassifications'] in ([],[row]),'Unexpected or conflicting physical classification')
        value['physicalClassifications']=[row];expected=encoded(value)
        if after.exists():require(after.read_bytes()==expected,'Physical index candidate differs')
        else:
            with after.open('xb') as stream:stream.write(expected)
        if not before.exists():
            with before.open('xb') as stream:stream.write(raw)
        require(sha(current)==current_pin and sha(ledger)==ledger_pin,'Verified CURRENT or activation workbook changed during physical copy')
        tx.update(phase='committing',physicalIndexAfterSha256=hashlib.sha256(expected).hexdigest());save(journal,tx)
        with exclusive(index,not index.exists()) as stream:
            old=stream.read();require(old in (raw,expected),'Concurrent physical index change; no overwrite')
            try:write_stream(stream,expected)
            except BaseException:write_stream(stream,old);raise
            stream.seek(0);require(stream.read()==expected,'Physical index commit readback differs')
        require(sha(current)==current_pin and sha(ledger)==ledger_pin,'Physical classification must leave verified CURRENT/workbook unchanged')
        tx.update(phase='committed',physicalIndex=str(index),currentUnchangedSha256=current_pin,ledgerUnchangedSha256=ledger_pin)
        save(journal,tx)
        return {'status':'physically-classified-user-use-only-not-offline-verified','buildId':a['buildId'],
                'artifacts':destinations,'journal':str(journal),'physicalIndex':str(index),
                'successfulBuildsWritten':False,'currentByTargetProfileWritten':False,'activationWorkbookWritten':False,
                'finalVerification':None,'sourceFourRetained':True}

def _collection_role(root,a,role):
    """Collection-only declarations never authorize staging, building or verification."""
    require(absolute(root)==Path('E:/muwindown/HozonMultiWindow-app-enhance')
            and role in ('verified-success','user-confirmed-physical-only'),'Exact collection root/role required')
    expected=[]
    for build_id,spec in _HISTORICAL_121.items():
        key,slot,identity=profile(spec['slot'])
        expected.append({'buildId':build_id,'profile':key,'workspace':Path(spec['workspace']).as_posix(),
                         'enhancementId':identity,'baseTarget':_MR_TARGET,'role':'verified-success'})
    expected.append({'buildId':_MR_ID,'profile':'music-enhancement','workspace':_MR_WORKSPACE.as_posix(),
                     'enhancementId':PROFILES['music'][1],'baseTarget':_MR_TARGET,'role':'verified-success'})
    expected.append({'buildId':_SR_PHYSICAL['buildId'],'profile':'sr-sample',
                     'workspace':Path(_SR_PHYSICAL['workspace']).as_posix(),
                     'enhancementId':PROFILES['sr'][1],'baseTarget':_MR_TARGET,
                     'role':'user-confirmed-physical-only'})
    config=read(absolute(root)/'metadata/package-lifecycle.json')
    require(config.get('collectionOnlyEntries')==expected,'Exact five collection-only declarations required')
    actual={'buildId':a['buildId'],'profile':a['profile'],'workspace':absolute(a['workspace']).as_posix(),
            'enhancementId':a['enhancementId'],'baseTarget':a['baseTarget'],'role':role}
    require(sum(row==actual for row in expected)==1,'Unknown or mismatched collection-only identity/role')
