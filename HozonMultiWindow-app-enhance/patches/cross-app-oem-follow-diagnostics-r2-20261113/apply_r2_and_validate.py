from pathlib import Path
import ast,difflib,hashlib,importlib.util,json,shutil,subprocess,sys
import build_increment as base
OUT=Path(__file__).resolve().parent
OLD=base.OLD
JAVA='target/java/com/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot.java'
BEFORE='event,reason,source<0?(context?replaySource:0):source,'
AFTER='event,reason,event==FollowDiagnostics.ROUTE_HOLDER_GATE?(context?replaySource:0):source,'
SCHEMA_BEFORE='| source / selected | 本事件实际 source ID / 记录时当前选择 ID |'
SCHEMA_AFTER='| source / selected | 本事件实际 source ID / 记录时当前选择 ID；INFO_GATE已读取的source原值保留，含负int32；仅明确未捕获source的HOLDER_GATE可继承同步replay source，否则0未知 |'
def main():
    assert not (OUT/'SEAL.json').exists(),'Do not mutate a sealed increment'
    assert not (OUT/'candidate'/JAVA).exists(),'R2 already applied'
    original=base.verify_old();original_by={r['path']:r for r in original}
    base.copy(OUT/'validation/RESULT.json',OUT/'validation/R1-RESULT.json')
    base.copy(OUT/'DEPENDENCY.json',OUT/'validation/R1-DEPENDENCY.json')
    base.copy(base.FINDING,OUT/'inputs/FINDINGS-R1-R2.md')
    source=OLD/'candidate/project'/JAVA
    assert base.sha(source)==original_by['candidate/project/'+JAVA]['sha256']
    base.copy(source,OUT/'before'/JAVA)
    before_text=source.read_text('utf-8');assert before_text.count(BEFORE)==1
    after_text=before_text.replace(BEFORE,AFTER)
    dest=OUT/'candidate'/JAVA;dest.parent.mkdir(parents=True,exist_ok=True);dest.write_text(after_text,'utf-8')
    assert after_text.replace(AFTER,BEFORE)==before_text
    schema=OUT/'MUSIC-ROUTE-SCHEMA.md';text=schema.read_text('utf-8')
    assert text.count(SCHEMA_BEFORE)==1
    schema.write_text(text.replace(SCHEMA_BEFORE,SCHEMA_AFTER),'utf-8')
    changes=json.loads((OUT/'CHANGES.json').read_text('utf-8'))
    for row in changes:
        row['afterSha256']=base.sha(OUT/row['postimagePath'])
    changes.append({'path':JAVA,'originalCandidatePath':'candidate/project/'+JAVA,
        'postimagePath':'candidate/'+JAVA,'beforeSha256':base.sha(source),'afterSha256':base.sha(dest),
        'exactSingleReplacement':True})
    for row in changes:
        original_text=(OLD/row['originalCandidatePath']).read_text('utf-8')
        candidate_text=(OUT/row['postimagePath']).read_text('utf-8')
        if row['path']==JAVA:restored=candidate_text.replace(AFTER,BEFORE)
        else:
            edit=next(e for e in base.EDITS if e[0]==row['path'])
            if row['path']=='MUSIC-ROUTE-SCHEMA.md':candidate_text=candidate_text.replace(SCHEMA_AFTER,SCHEMA_BEFORE)
            restored=candidate_text.replace(edit[4],edit[3])
        assert restored==original_text,row['path']
    runtime=(OLD/'candidate/project/target/java/com/hozonauto/netahome/dockcard/media/sources/SourceRuntime.java').read_text('utf-8')
    info_start=runtime.index('public static boolean allowOemInfo(Object info)')
    info_end=runtime.index('private static Object manager()',info_start)
    info=runtime[info_start:info_end]
    assert info.count('SourceDirectory.invoke(info, "getSourceType", new Class<?>[0])')==1
    assert info.count('allowOemMetadata(id)')==1
    assert info.index('SourceDirectory.invoke(info, "getSourceType"')<info.index('allowOemMetadata(id)')<info.index('ROUTE_INFO_GATE,allowed?0:3,id,-1')
    assert info.count('ROUTE_INFO_GATE')==4
    assert 'source<0?' not in after_text
    assert after_text.count(AFTER)==1
    assert base.sha(OUT/'f10_contract.py')==original_by['f10_contract.py']['sha256']
    for name in ('export_music_route.py','f10_contract.py'):ast.parse((OUT/name).read_text('utf-8'))
    patch=[]
    for row in sorted(changes,key=lambda r:r['path']):
        b=(OLD/row['originalCandidatePath']).read_text('utf-8')
        a=(OUT/row['postimagePath']).read_text('utf-8')
        patch.extend(difflib.unified_diff(b.splitlines(True),a.splitlines(True),
                    fromfile='a/'+row['path'],tofile='b/'+row['path']))
    (OUT/'R1-R2.patch').write_text(''.join(patch),'utf-8')
    base.write('CHANGES.json',changes)
    inputs=[base.ROOT/'.work/car1-coldstart-2203-20261112/f10-music-follow.txt',
            base.ROOT/'.work/car1-coldstart-2203-20261112/same-window/events.log']
    command=[sys.executable,'-X','utf8','-B',str(OUT/'export_music_route.py'),*[str(p) for p in inputs]]
    process=subprocess.run(command,capture_output=True,cwd=OUT)
    (OUT/'validation/real-export.stdout.json').write_bytes(process.stdout)
    (OUT/'validation/real-export.stderr.txt').write_bytes(process.stderr)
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
    dependency=json.loads((OUT/'DEPENDENCY.json').read_text('utf-8'))
    dependency.update({'findingR1R2Snapshot':'inputs/FINDINGS-R1-R2.md','findingR1R2Sha256':base.sha(base.FINDING),
        'changedFiles':4,'changedJavaFiles':2,'combinedPatch':'R1-R2.patch','original1925SealUnchanged':True,
        'applyRule':'Apply final R1-R2.patch as the four-file, two-Java-source increment after original route integration/review; no tree overlay.',
        'pendingFormalReviewClosure':True})
    base.write('DEPENDENCY.json',dependency)
    base.write('validation/RESULT.json',{'status':'R1-R2-minimal-source-and-real-log-compatibility-checks-passed',
        'changedFiles':4,'changedJavaFiles':2,'combinedPatch':'R1-R2.patch','allReverseReplacementsEqualOriginal':True,
        'R1':{'inactiveSessions':-1,'inactivePlaying':-1,'falseReturnOrderPreserved':True,
              'followerZeroAndActualExternalArgumentPreserved':True},
        'R2':{'sourceInheritanceOnlyForHolderEvent':True,'infoSourceUnchangedForEntireInt32DomainByDirectPassThrough':True,
              'nullAndUnreadSourceZeroPreserved':True,'allowOemInfoSourceReadCalls':1,'allowOemMetadataCalls':1,
              'sourceRuntimeFileUnchanged':True,'noBusinessPredicatesChanged':True},
        'originalSealFilesVerified':len(original),'originalSealSha256':base.SEAL,'helperByteIdentical':True,
        'realExportCommand':command,'realExportExitCode':process.returncode,'realRouteRows':len(data['rows']),
        'realRejectedRows':data['stats']['rejected_rows'],'outputBytes':len(process.stdout),
        'existingF10EnvelopeAccepted':accepted,'existingF10EnvelopeRejected':rejected,'existingRecoveryRows':recovered,
        'inputReferences':[{'path':str(p),'bytes':p.stat().st_size,'sha256':base.sha(p)} for p in inputs],
        'pythonAstParsePassed':True,'newJavaGenerationExecuted':False,'positiveInactiveRuntimeVerified':False,
        'positiveNegativeSourceRuntimeVerified':False,'syntheticRowsOrUnitTestsUsed':False,
        'deviceOrApplicationExecuted':False,'formalIncrementReviewRequired':True,'sealed':False})
    print(json.dumps({'status':'passed-unsealed','changedFiles':4,'changedJavaFiles':2,
        'originalSealFilesVerified':len(original),'realExportExitCode':process.returncode,'existingF10EnvelopeAccepted':accepted}))
if __name__=='__main__':main()
