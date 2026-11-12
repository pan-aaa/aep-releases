"""Authenticate the fixed minimal route repair without candidate execution or compilation."""
from pathlib import Path
import argparse
import ast
import difflib
import hashlib
import json

OUT=Path(__file__).resolve().parent
ROOT=OUT.parent.parent
ORIGINAL=ROOT/'patches/cross-app-oem-follow-diagnostics-20261113'
R2=ROOT/'patches/cross-app-oem-follow-diagnostics-r2-20261113'
SOURCE='target/java/com/hozonauto/netahome/dockcard/media/sources/'
def sha(path):return hashlib.sha256(path.read_bytes()).hexdigest()
def read(path):return path.read_text(encoding='utf-8-sig')
def load(path):return json.loads(read(path))
def write(name,data):(OUT/name).write_text(json.dumps(data,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
def main():
    parser=argparse.ArgumentParser();parser.add_argument('--seal',required=True);args=parser.parse_args()
    assert sha(R2/'SEAL.json')==args.seal
    manifest=load(R2/'SEAL.json')
    assert isinstance(manifest,list)
    for r in manifest:
        path=R2/r['path'];assert path.stat().st_size==r['bytes'] and sha(path)==r['sha256']
    assert {p.relative_to(R2).as_posix() for p in R2.rglob('*') if p.is_file()}=={r['path'] for r in manifest}|{'SEAL.json','SEAL-VERIFY.json'}
    assert sha(ORIGINAL/'SEAL.json')=='1ba7e1b7c0faddd61dbe2881ad5bcee8dba94c677767f5966f58de92337b75af'
    # Original complete audit already rehashed all 1925 payloads; bind its receipt here.
    original_audit=load(OUT/'ORIGINAL-AUDIT.json')
    assert original_audit['status']=='static-byte-and-receipt-audit-passed-with-two-open-findings'
    dependency=load(R2/'DEPENDENCY.json')
    assert dependency['originalRouteSealSha256']==sha(ORIGINAL/'SEAL.json')
    assert dependency['changedFiles']==4 and dependency['changedJavaFiles']==2
    assert dependency['combinedPatch']=='R1-R2.patch'
    assert 'R1-R2.patch' in dependency['applyRule'] and 'four-file' in dependency['applyRule'] and 'three-file' not in dependency['applyRule']
    assert sha(Path(dependency['untouchedRuntimePath']))==dependency['untouchedRuntimeSha256']=='eaef44299e25ecef92750d74b6b8b15dc16386e408f5c189347bc3cfd5fcfeac'
    assert sha(R2/dependency['findingR1R2Snapshot'])==dependency['findingR1R2Sha256']==sha(OUT/'FINDINGS.md')
    assert sha(R2/'f10_contract.py')==sha(ORIGINAL/'f10_contract.py')==dependency['helperSha256']=='dcc642bc2f4d40a4ba76040fa13573b6cd7da3bbb377f2a3bc286e0c93c0745b'
    changes=load(R2/'CHANGES.json')
    assert len(changes)==4
    paths={r['path'] for r in changes}
    assert paths=={SOURCE+'PlaybackSourceFollower.java',SOURCE+'OemMetadataSnapshot.java','export_music_route.py','MUSIC-ROUTE-SCHEMA.md'}
    old_by={};new_by={}
    for r in changes:
        old=ORIGINAL/r['originalCandidatePath'];new=R2/r['postimagePath']
        assert sha(old)==r['beforeSha256'] and sha(new)==r['afterSha256']
        assert sha(R2/'before'/r['path'])==sha(old)
        old_by[r['path']]=read(old);new_by[r['path']]=read(new)
    replacements={
        SOURCE+'PlaybackSourceFollower.java':[
            ('routeOemDecision(trace,id,0,0,0,externalSelected)','routeOemDecision(trace,id,0,-1,-1,externalSelected)')],
        SOURCE+'OemMetadataSnapshot.java':[
            ('event,reason,source<0?(context?replaySource:0):source,','event,reason,event==FollowDiagnostics.ROUTE_HOLDER_GATE?(context?replaySource:0):source,')],
        'export_music_route.py':[("row['sessions']==row['playing']==0,'inactive_facts'","row['sessions']==row['playing']==-1,'inactive_facts'")],
        'MUSIC-ROUTE-SCHEMA.md':[
            ('| source / selected | 本事件实际 source ID / 记录时当前选择 ID |',
             '| source / selected | 本事件实际 source ID / 记录时当前选择 ID；INFO_GATE已读取的source原值保留，含负int32；仅明确未捕获source的HOLDER_GATE可继承同步replay source，否则0未知 |'),
            ('0 follower不活跃；32+r 冲突拒绝','0 follower不活跃，尚未执行权限/会话扫描，sessions=-1、playing=-1；32+r 冲突拒绝')]}
    for path,pairs in replacements.items():
        expected=old_by[path]
        for before,after in pairs:
            assert expected.count(before)==1,(path,before)
            expected=expected.replace(before,after)
        assert expected==new_by[path],path
        reversed_text=new_by[path]
        for before,after in reversed(pairs):
            assert reversed_text.count(after)==1
            reversed_text=reversed_text.replace(after,before)
        assert reversed_text==old_by[path]
    actual_patch=''.join(''.join(difflib.unified_diff(old_by[path].splitlines(True),new_by[path].splitlines(True),
                  fromfile='a/'+path,tofile='b/'+path)) for path in sorted(paths))
    assert actual_patch==read(R2/'R1-R2.patch')
    ast.parse(new_by['export_music_route.py']);ast.parse(read(R2/'f10_contract.py'))
    follower=new_by[SOURCE+'PlaybackSourceFollower.java']
    early=follower.index('routeOemDecision(trace,id,0,-1,-1,externalSelected)')
    assert early<follower.index('int reason = FollowDiagnostics.OK, playing = 0, count = 0;',early)
    runtime=read(Path(dependency['untouchedRuntimePath']))
    gate=runtime[runtime.index('public static boolean allowOemInfo('):runtime.index('private static Object manager()')]
    assert gate.count('"getSourceType"')==1 and gate.count('allowOemMetadata(id)')==1
    assert gate.index('"getSourceType"')<gate.index('allowOemMetadata(id)')<gate.index('allowed?0:3,id,-1')
    assert 'reason==0?0:1' in runtime and 'external?1:0' in runtime
    result=load(R2/'validation/RESULT.json')
    assert result['realExportExitCode']==0 and result['realRouteRows']==result['realRejectedRows']==0
    assert result['existingF10EnvelopeAccepted']==483 and result['existingF10EnvelopeRejected']==result['existingRecoveryRows']==0
    assert result['newJavaGenerationExecuted'] is False and result['positiveInactiveRuntimeVerified'] is False and result['positiveNegativeSourceRuntimeVerified'] is False
    output=load(R2/'validation/real-export.stdout.json')
    assert result['outputBytes']==(R2/'validation/real-export.stdout.json').stat().st_size==1333
    assert (R2/'validation/real-export.stdout.json').read_bytes()==(ORIGINAL/'validation/real-export.stdout.json').read_bytes()
    assert not (R2/'validation/real-export.stderr.txt').read_bytes()
    assert output['rows']==output['rejected']==output['input_issues']==[] and not output['input_partial']
    for r,actual in zip(result['inputReferences'],output['inputs']):
        path=Path(r['path'])
        assert path.stat().st_size==r['bytes']==actual['bytes_read'] and sha(path)==r['sha256']==actual['sha256_of_read_bytes'] and actual['read_complete']
    assert result['realExportCommand'][4]==str(R2/'export_music_route.py')
    assert result['realExportCommand'][5:]==[r['path'] for r in result['inputReferences']]
    combined=[]
    original_changes=load(ORIGINAL/'CHANGES.json')
    r2_by={r['path']:r for r in changes}
    for r in original_changes:
        path=(R2/r2_by[r['path']]['postimagePath']) if r['path'] in r2_by else ORIGINAL/'candidate/project'/r['path']
        combined.append({'path':r['path'],'beforeSha256':r['beforeSha256'],'afterSha256':sha(path),'source':str(path)})
    write('R2-INTEGRITY.json',{'status':'passed','sealSha256':args.seal,'files':len(manifest),'bytes':sum(r['bytes'] for r in manifest),
                             'everyPayloadAndExactSetVerified':True,'dependency':dependency,
                             'applyRuleExplicitlyNamesCombinedFourFileTwoJavaIncrement':True})
    write('R2-EVIDENCE.json',{'changes':changes,'combinedJavaChanges':combined,
         'exactForwardAndReverseReplacementsVerified':True,'patchTextExactAfterNewlineNormalization':True,
         'R1':'closed-inactive-follower0-sessionsAndPlayingUnknownMinus1-actualExternalInput',
         'R2':'closed-infoSourceDirectFullInt32OnlyHolderContextInheritance',
         'sourceRuntimeWholeFileUnchanged':True,'f10HelperByteIdentical':True,
         'authorRealLogReceipt':result,'realOutputByteEqualToOriginal':True,
         'noJavaGenerationOrPositiveRuntimeClaim':True,'rootUnifiedRegenerationRequired':True})
    write('AUDIT.json',{'status':'passed-original-plus-fixed-r2','originalSealSha256':sha(ORIGINAL/'SEAL.json'),
         'r2SealSha256':args.seal,'originalFiles':1925,'r2Files':len(manifest),'r2Bytes':sum(r['bytes'] for r in manifest),
         'standardsOpenFindings':0,'specOpenFindings':0,'R1':'closed','R2':'closed',
         'mainMayIntegrate':True,'releaseApproved':False,'runtimeValidated':False,'crossAppFixed':False,
         'rootMustRegenerateAll45Sources197ClassesAndFullSdkHostStrict':True})
    print(json.dumps(load(OUT/'AUDIT.json'),ensure_ascii=False))

if __name__=='__main__':
    try:main()
    except Exception as error:
        history=load(OUT/'R2-AUDIT-FAILURES.json') if (OUT/'R2-AUDIT-FAILURES.json').exists() else []
        history.append({'type':type(error).__name__,'message':str(error)})
        write('R2-AUDIT-FAILURES.json',history)
        raise
