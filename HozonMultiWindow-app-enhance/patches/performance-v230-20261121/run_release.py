"""Freeze, invoke the existing sole builder once, and receive its actual artifacts."""
from pathlib import Path
from datetime import datetime
from concurrent.futures import ThreadPoolExecutor
import ctypes,hashlib,json,subprocess,sys,zipfile
P=Path(__file__).resolve().parent; R=P.parent.parent
sys.path.insert(0,str(R/'scripts'))
from release_contract import load_plan,check_changes,check_feature_generation,check_historical_hosts,verify_versions
assert Path.cwd()==R and sys.dont_write_bytecode and not sys.flags.optimize
assert Path(sys.executable).resolve()==Path('E:/WorkBuddy/resources/vendor/python/python.exe').resolve()
def sha(p):
    h=hashlib.sha256()
    with p.open('rb') as f:
        for block in iter(lambda:f.read(1048576),b''): h.update(block)
    return h.hexdigest()
read=lambda p:json.loads(p.read_text(encoding='utf-8'))
def save(name,d):
    with (P/name).open('x',encoding='utf-8',newline='\n') as f: json.dump(d,f,ensure_ascii=False,indent=2); f.write('\n')
def pin(p): return {'path':p.relative_to(R).as_posix(),'sha256':sha(p),'size':p.stat().st_size}
def inventory():
    paths=[p for p in (R/'target/decoded').rglob('*') if p.is_file()
           and not any(x in {'build','dist','__pycache__'} for x in p.relative_to(R/'target/decoded').parts)]
    for folder,pattern in [('target/java','*.java'),('scripts','*.py'),('metadata','*.json')]: paths.extend((R/folder).rglob(pattern))
    def one(p):
        assert p.resolve().is_relative_to(R) and not p.is_symlink()
        assert not any(a.is_junction() for a in (p,*p.parents) if a.is_relative_to(R))
        return p.relative_to(R).as_posix(),sha(p)
    with ThreadPoolExecutor(max_workers=8) as pool: rows=dict(pool.map(one,paths))
    assert len(rows)==len(paths)
    return dict(sorted(rows.items()))
def run(label,args):
    print(label,flush=True)
    with (P/(label+'.log')).open('xb') as f:
        result=subprocess.run(list(map(str,args)),cwd=R,stdout=f,stderr=subprocess.STDOUT,creationflags=subprocess.CREATE_NO_WINDOW)
    save(label+'.json',{'command':list(map(str,args)),'exitCode':result.returncode,'at':datetime.now().astimezone().isoformat()})
    return result.returncode

assert not (P/'BUILDER-DISPATCH.json').exists(), 'One new local build only'
integration=read(P/'INTEGRATION.json'); review=read(P/'REVIEW.json')
assert integration['status']=='integrated-static-verified-not-runtime-verified'
assert review['findings']==[] and review['approvedForLocalBuild'] is True
assert all(sha(R/path)==digest for path,digest in review['reviewedInputs'].items())
plan_path,plan,previous=load_plan(ready=False)
assert plan['reviewed'] is False and plan['enhancementRevision']=='V2.0.30'
verify_versions(plan,read(R/'metadata/aep.json'))
assert sha(R/'scripts/build_release.py')=='915a9dc1d2d0b19601e3cb4b3d6bc7a924259a27018e2ffe5a3e4b3265284f49'
assert check_changes(plan,previous) and check_feature_generation(plan)
protected,overlays=check_historical_hosts(plan)
before=sha(plan_path); plan['reviewed']=True
plan_path.write_text(json.dumps(plan,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
save('APPROVAL.json',{'revision':'V2.0.30','userAuthorization':'按你的建议推进吧','review':pin(P/'REVIEW.json'),
     'beforePlanSha256':before,'approvedPlanSha256':sha(plan_path),'runtimeVerified':False})
print('Capturing build input freeze',flush=True)
frozen=inventory()
evidence={str(p.relative_to(R).as_posix()):sha(p) for p in P.rglob('*') if p.is_file()}
save('FREEZE.json',{'inputs':frozen,'evidence':evidence,'runtimeVerified':False})
assert inventory()==frozen
assert all(sha(R/path)==digest for path,digest in evidence.items())
# Available Windows system commit, rather than free disk or Java heap alone.
class PerformanceInfo(ctypes.Structure):
    _fields_=[('cb',ctypes.c_ulong),('CommitTotal',ctypes.c_size_t),('CommitLimit',ctypes.c_size_t),
      ('CommitPeak',ctypes.c_size_t),('PhysicalTotal',ctypes.c_size_t),('PhysicalAvailable',ctypes.c_size_t),
      ('SystemCache',ctypes.c_size_t),('KernelTotal',ctypes.c_size_t),('KernelPaged',ctypes.c_size_t),
      ('KernelNonpaged',ctypes.c_size_t),('PageSize',ctypes.c_size_t),('HandleCount',ctypes.c_ulong),
      ('ProcessCount',ctypes.c_ulong),('ThreadCount',ctypes.c_ulong)]
info=PerformanceInfo(); info.cb=ctypes.sizeof(info)
assert ctypes.windll.psapi.GetPerformanceInfo(ctypes.byref(info),info.cb)
available=(info.CommitLimit-info.CommitTotal)*info.PageSize
save('MEMORY-PREFLIGHT.json',{'availableCommitBytes':available,'thresholdBytes':1610612736})
assert available>=1610612736,'Insufficient system commit before starting the sole builder'
audits_before=set((R/'.work').glob('release-*'))
command=[sys.executable,'-X','utf8','-B',str(R/'scripts/build_release.py')]
save('BUILDER-DISPATCH.json',{'command':command,'invocations':1,'freeze':pin(P/'FREEZE.json')})
code=run('BUILDER-EXIT',command)
new=set((R/'.work').glob('release-*'))-audits_before; assert len(new)==1
audit=new.pop()
save('AUDIT.json',{'path':audit.relative_to(R).as_posix(),'exitCode':code})
assert code==0,'Builder/final check failed; preserve this audit and use supported same-artifact recovery if applicable'
assert inventory()==frozen and all(sha(R/path)==digest for path,digest in evidence.items())
entry=read(audit/'entry-result.json'); build=read(audit/'build-result.json'); final=read(audit/'final-verification.json')
assert entry['exitCode']==entry['buildExitCode']==entry['finalVerificationExitCode']==build['exitCode']==final['exitCode']==0
assert build['historicalOutUnchanged'] and build['protectedHostsUnchanged']
assert final['independentStructureExitCode']==0 and not final['finalFeatureStaticChecks']['errors']
assert len(final['finalFeatureClasses'])==229 and len(final['fiveLoggerClasses'])==5
record=read(R/'out'/(entry['buildId']+'.json'))
old_path=R/'out/multiwindow-05.33.33-20261121-002804813.json'
old_receipt=read(R/'patches/v229-local-release-20261120/FINAL-RECEPTION.json')
old_binding=[a for a in old_receipt['artifacts'] if (R/a['path']).resolve()==old_path.resolve()]
assert len(old_binding)==1
assert sha(old_path)==old_binding[0]['sha256'] and old_path.stat().st_size==old_binding[0]['size']
old=read(old_path)
apk=R/'out'/record['apk']; previous_apk=R/'out'/old['apk']
assert sha(apk)==record['sha256'] and apk.stat().st_size==record['filesize']
assert sha(previous_apk)==old['sha256']
def zipped(path):
    with zipfile.ZipFile(path) as z:
        assert z.testzip() is None
        names=z.namelist(); assert len(names)==len(set(names))
        return {name:hashlib.sha256(z.read(name)).hexdigest() for name in names}
oldzip,newzip=zipped(previous_apk),zipped(apk)
assert oldzip.keys()==newzip.keys()
zip_delta=sorted(n for n in newzip if oldzip[n]!=newzip[n])
assert set(zip_delta)=={'classes2.dex','classes3.dex','META-INF/APP-ENHA.RSA','META-INF/APP-ENHA.SF','META-INF/MANIFEST.MF'}
oldinputs={p.replace('\\','/'):h for p,h in old['inputFilesSha256'].items()}
newinputs={p.replace('\\','/'):h for p,h in record['inputFilesSha256'].items()}
delta=sorted(p for p in oldinputs.keys()|newinputs.keys() if oldinputs.get(p)!=newinputs.get(p))
assert delta==integration['changedDecodedFromV229']
for k in ('authorKeyFingerprint','enhancementId','activationMode'): assert old['aep'][k]==record['aep'][k]
def received_artifacts(items):
    result={}
    for item in items:
        path=Path(item['path']).resolve()
        assert path.parent==(R/'out').resolve() and not Path(item['path']).is_symlink()
        assert path not in result
        actual=pin(path)
        assert actual['sha256']==item['sha256'] and actual['size']==item['size']
        result[path]=actual
    return result
build_artifacts=received_artifacts(build['artifacts'])
final_artifacts=received_artifacts(final['artifacts'])
assert len(build_artifacts)==4 and build_artifacts==final_artifacts
assert set(build_artifacts)=={apk.resolve(),(R/'out'/record['aep']['file']).resolve(),
                             (R/'out'/(entry['buildId']+'.json')).resolve(),
                             (R/'out'/(entry['buildId']+'.aep.json')).resolve()}
artifacts=list(build_artifacts.values())
save('ADJACENT-COMPARISON.json',{'previous':old['id'],'current':entry['buildId'],'changedEntries':zip_delta,
     'unchangedEntries':len(newzip)-len(zip_delta),'decodedChanges':delta,'manifestResourcesAssetsNativeUnchanged':True})
save('FINAL-RECEPTION.json',{'status':'local-package-verified-runtime-pending','revision':'V2.0.30',
     'buildId':entry['buildId'],'audit':audit.relative_to(R).as_posix(),'artifacts':artifacts,
     'finalVerification':pin(audit/'final-verification.json'),'freeze':pin(P/'FREEZE.json'),
     'adjacentComparison':pin(P/'ADJACENT-COMPARISON.json'),'unitTestsRun':False,'deviceOperations':0,
     'runtimeVerified':False,'published':False})
print(json.dumps({'status':'local-package-verified-runtime-pending','buildId':entry['buildId'],'audit':str(audit),'artifacts':artifacts},ensure_ascii=False),flush=True)
