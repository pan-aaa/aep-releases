from pathlib import Path
import ast,difflib,hashlib,importlib.util,json,shutil,subprocess,sys
OUT=Path(__file__).resolve().parent
ROOT=OUT.parent.parent
OLD=ROOT/'patches/cross-app-oem-follow-diagnostics-20261113'
FINDING=ROOT/'patches/cross-app-oem-follow-diagnostics-independent-review-20261113/FINDINGS.md'
SEAL='1ba7e1b7c0faddd61dbe2881ad5bcee8dba94c677767f5966f58de92337b75af'
JAVA='target/java/com/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower.java'
EDITS=[(JAVA,'candidate/project/'+JAVA,'candidate/'+JAVA,
        'SourceRuntime.routeOemDecision(trace,id,0,0,0,externalSelected)',
        'SourceRuntime.routeOemDecision(trace,id,0,-1,-1,externalSelected)'),
       ('export_music_route.py','export_music_route.py','export_music_route.py',
        "row['follower']==0 and row['sessions']==row['playing']==0,'inactive_facts'",
        "row['follower']==0 and row['sessions']==row['playing']==-1,'inactive_facts'"),
       ('MUSIC-ROUTE-SCHEMA.md','MUSIC-ROUTE-SCHEMA.md','MUSIC-ROUTE-SCHEMA.md',
        '| 4 arbitration | 1 | 0 follower不活跃；',
        '| 4 arbitration | 1 | 0 follower不活跃，尚未执行权限/会话扫描，sessions=-1、playing=-1；')]
def sha(path):
    d=hashlib.sha256()
    with path.open('rb') as stream:
        for block in iter(lambda:stream.read(1048576),b''):d.update(block)
    return d.hexdigest()
def write(name,value):
    path=OUT/name;path.parent.mkdir(parents=True,exist_ok=True)
    path.write_text(json.dumps(value,ensure_ascii=False,indent=2)+'\n','utf-8')
def copy(source,dest):
    dest.parent.mkdir(parents=True,exist_ok=True);shutil.copyfile(source,dest)
def verify_old():
    assert sha(OLD/'SEAL.json')==SEAL
    records=json.loads((OLD/'SEAL.json').read_text('utf-8'))
    assert len(records)==1925
    bad=[r['path'] for r in records if not (OLD/r['path']).is_file() or sha(OLD/r['path'])!=r['sha256']]
    assert not bad,bad
    return records
def main():
    assert not (OUT/'DEPENDENCY.json').exists(),'Never rebuild an existing increment'
    original=verify_old();original_by={r['path']:r for r in original}
    copy(FINDING,OUT/'inputs/FINDINGS.md')
    changed=[];patch=[]
    for logical,old_rel,new_rel,before,after in EDITS:
        source=OLD/old_rel;assert sha(source)==original_by[old_rel]['sha256']
        copy(source,OUT/'before'/logical)
        before_text=source.read_text('utf-8')
        assert before_text.count(before)==1,(logical,'expected preimage count')
        after_text=before_text.replace(before,after)
        assert after_text.count(after)==1 and after_text.replace(after,before)==before_text
        dest=OUT/new_rel;dest.parent.mkdir(parents=True,exist_ok=True);dest.write_text(after_text,'utf-8')
        patch.extend(difflib.unified_diff(before_text.splitlines(True),after_text.splitlines(True),
                     fromfile='a/'+logical,tofile='b/'+logical))
        changed.append({'path':logical,'originalCandidatePath':old_rel,'postimagePath':new_rel,
                        'beforeSha256':sha(source),'afterSha256':sha(dest),'exactSingleReplacement':True})
    (OUT/'R1.patch').write_text(''.join(patch),'utf-8')
    copy(OLD/'f10_contract.py',OUT/'f10_contract.py')
    assert sha(OUT/'f10_contract.py')==original_by['f10_contract.py']['sha256']
    ast.parse((OUT/'export_music_route.py').read_text('utf-8'))
    ast.parse((OUT/'f10_contract.py').read_text('utf-8'))
    java=(OUT/'candidate'/JAVA).read_text('utf-8')
    active='SelectionGuard.main(); if (!active()) { SourceRuntime.routeOemDecision(trace,id,0,-1,-1,externalSelected); return false; }'
    assert java.count(active)==1
    start=java.index('boolean acceptsOem(int id, boolean externalSelected,SourceRuntime.OemNotice trace)')
    assert start<java.index(active)<java.index('int reason = FollowDiagnostics.OK',start)
    assert java.index(active)<java.index('context.checkSelfPermission(',start)
    runtime_path='candidate/project/target/java/com/hozonauto/netahome/dockcard/media/sources/SourceRuntime.java'
    runtime=(OLD/runtime_path).read_text('utf-8')
    assert 'sessions,playing,-1,reason==0?0:1,-1,-1,external?1:0' in runtime
    inputs=[ROOT/'.work/car1-coldstart-2203-20261112/f10-music-follow.txt',
            ROOT/'.work/car1-coldstart-2203-20261112/same-window/events.log']
    command=[sys.executable,'-X','utf8','-B',str(OUT/'export_music_route.py'),*[str(p) for p in inputs]]
    process=subprocess.run(command,capture_output=True,cwd=OUT)
    v=OUT/'validation';v.mkdir(exist_ok=True)
    (v/'real-export.stdout.json').write_bytes(process.stdout);(v/'real-export.stderr.txt').write_bytes(process.stderr)
    data=json.loads(process.stdout)
    assert process.returncode==0 and not data['rows'] and not data['rejected'] and not data['input_partial']
    spec=importlib.util.spec_from_file_location('f10_contract',OUT/'f10_contract.py')
    helper=importlib.util.module_from_spec(spec);spec.loader.exec_module(helper)
    accepted=recovered=rejected=0
    with inputs[0].open('rb') as stream:
        for raw in stream:
            assert len(raw)<=helper.LIMITS['line_bytes'] and raw.endswith(b'\n')
            try:parsed=helper.envelope(raw.decode('utf-8'),'music_follow')
            except ValueError:rejected+=1;continue
            if parsed is not None:accepted+=1;recovered+=parsed[2] is not None
    assert accepted==483 and rejected==0 and len(process.stdout)<=helper.LIMITS['output_bytes']
    assert sha(OLD/'SEAL.json')==SEAL
    assert all(sha(OLD/r['path'])==r['sha256'] for r in original if r['path'] in {e[1] for e in EDITS}|{'f10_contract.py',runtime_path})
    write('CHANGES.json',changed)
    write('DEPENDENCY.json',{'schema':'route-r2-r1-dependency-v1','originalRouteSealSha256':SEAL,
        'originalRouteSealFiles':len(original),'originalFilesVerified':len(original),'failures':0,
        'findingPath':str(FINDING),'findingSha256':sha(FINDING),'helperSha256':sha(OUT/'f10_contract.py'),
        'untouchedRuntimePath':str(OLD/runtime_path),'untouchedRuntimeSha256':sha(OLD/runtime_path),
        'productionReadOrWritten':False,'rootCurrentSevenSourceIntegrationReverted':False,
        'routeOverallApproved':False,'applyRule':'Apply exact three-file R1 patch only after original route integration/review; no tree overlay.'})
    write('validation/RESULT.json',{'status':'R1-minimal-source-and-real-log-compatibility-checks-passed',
        'changedFiles':3,'changedJavaFiles':1,'singleReplacementAndReverseIdentityVerified':True,
        'inactiveBranchBeforePermissionAndScan':True,'inactiveSessions':-1,'inactivePlaying':-1,
        'followerZeroAndActualExternalArgumentPreserved':True,'originalFalseReturnOrderPreserved':True,
        'pythonAstParsePassed':True,'helperByteIdentical':True,'originalSealFilesVerified':len(original),
        'realExportCommand':command,'realExportExitCode':process.returncode,'realRouteRows':len(data['rows']),
        'realRejectedRows':data['stats']['rejected_rows'],'outputBytes':len(process.stdout),
        'existingF10EnvelopeAccepted':accepted,'existingF10EnvelopeRejected':rejected,'existingRecoveryRows':recovered,
        'inputReferences':[{'path':str(p),'bytes':p.stat().st_size,'sha256':sha(p)} for p in inputs],
        'newJavaGenerationExecuted':False,'positiveInactiveRuntimeVerified':False,
        'syntheticRowsOrUnitTestsUsed':False,'deviceOrApplicationExecuted':False,'formalIncrementReviewRequired':True})
    print(json.dumps({'status':'passed','changedFiles':3,'oldSealFilesVerified':len(original),
        'realExportExitCode':process.returncode,'realRouteRows':len(data['rows']),'existingF10EnvelopeAccepted':accepted}))
if __name__=='__main__':main()
