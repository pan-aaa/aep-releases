from pathlib import Path
import argparse,difflib,hashlib,json,re,shutil
OUT=Path(__file__).resolve().parent
PROJECT=OUT/'candidate/project'
BEFORE=OUT/'baseline/target/java'
AFTER=PROJECT/'target/java'
NAMES={'FollowDiagnostics.java','OemMetadataSnapshot.java','PlaybackSourceFollower.java','SourceRuntime.java'}
def sha(path):
    d=hashlib.sha256()
    with path.open('rb') as stream:
        for block in iter(lambda:stream.read(1048576),b''):d.update(block)
    return d.hexdigest()
def write(name,data):
    path=OUT/name;path.parent.mkdir(parents=True,exist_ok=True)
    path.write_text(json.dumps(data,ensure_ascii=False,indent=2)+'\n','utf-8')
def units(text):
    # Inventory of outer class members, including a nested class as one member.
    # This aids review; the full unified patch is the authoritative source diff.
    lines=text.splitlines(keepends=True);depth=0;start=None;opened=False;block=False;out=[]
    for i,line in enumerate(lines):
        cleaned=re.sub(r'"(?:\\.|[^"\\])*"','""',line)
        cleaned=re.sub(r'//.*','',cleaned)
        if block:
            end=cleaned.find('*/')
            if end<0:continue
            cleaned=cleaned[end+2:];block=False
        while '/*' in cleaned:
            begin=cleaned.index('/*');end=cleaned.find('*/',begin+2)
            if end<0:cleaned=cleaned[:begin];block=True;break
            cleaned=cleaned[:begin]+cleaned[end+2:]
        prior=depth
        if prior==1 and start is None and cleaned.strip() and cleaned.strip()!='}':start=i
        depth+=cleaned.count('{')-cleaned.count('}')
        if prior==1 and '{' in cleaned:opened=True
        if start is not None and opened and depth==1:
            body=''.join(lines[start:i+1]);head=body.split('{',1)[0].strip()
            out.append((head,body,start+1));start=None;opened=False
        elif prior==1 and depth==1 and ';' in cleaned and not opened:start=None
    return out
def strict(text):return re.findall(r'StrictAppSelectionOwner\.[A-Za-z]+\([^;]*;',text)
def declaration(head):return re.sub(r'@[A-Za-z0-9_.]+(?:\([^)]*\))?\s*','',head).strip()
def patch_tree(before,after,label):
    changes=[];patch=[];members=[];preserved=[]
    paths={p.relative_to(before) for p in before.rglob('*.java')}
    assert paths=={p.relative_to(after) for p in after.rglob('*.java')}
    for rel in sorted(paths):
        b,a=before/rel,after/rel;bt,at=b.read_text('utf-8'),a.read_text('utf-8')
        if bt==at:continue
        path='target/java/'+rel.as_posix()
        changes.append({'path':path,'beforeSha256':sha(b),'afterSha256':sha(a)})
        patch.extend(difflib.unified_diff(bt.splitlines(True),at.splitlines(True),fromfile='a/'+path,tofile='b/'+path))
        if label=='DEPENDENCY-TO-DIAGNOSTICS':
            assert strict(bt)==strict(at),'Strict calls differ: '+path
            preserved.append({'path':path,'exactOrderedStrictCallsPreserved':True,'calls':strict(at)})
            bu={head:(body,line) for head,body,line in units(bt)}
            for head,body,line in units(at):
                matched=bu.get(head)
                if matched and matched[0]==body:continue
                members.append({'path':path,'declaration':head,'candidateLine':line,
                    'beforeBodySha256':hashlib.sha256(matched[0].encode()).hexdigest() if matched else None,
                    'afterBodySha256':hashlib.sha256(body.encode()).hexdigest()})
    (OUT/(label+'.patch')).write_text(''.join(patch),'utf-8')
    return changes,members,preserved
def verify_seal(directory,digest):
    assert sha(directory/'SEAL.json')==digest
    records=json.loads((directory/'SEAL.json').read_text('utf-8'))
    for row in records:
        path=directory/row['path'];assert path.is_file() and sha(path)==row['sha256'],str(path)
    return {'path':str(directory/'SEAL.json'),'sha256':digest,'filesVerified':len(records),'failures':0}
def main():
    parser=argparse.ArgumentParser();parser.add_argument('--report',required=True);args=parser.parse_args()
    generation=PROJECT/args.report
    report=json.loads(generation.read_text('utf-8'))
    baseline=json.loads((OUT/'baseline/feature-generation-report.json').read_text('utf-8'))
    assert report['status']==baseline['status']=='passed'
    assert len(report['sources'])==len(baseline['sources'])==45
    assert len(report['generated'])==len(baseline['generated'])==197
    assert report['inputsUnchanged'] and report['stubInDex'] is False and report['installed']
    assert len(report['compileOnlyStubs'])==len(report['hostContracts'])==8
    assert len(report['preservedHostClasses'])==81 and not report['staticChecks']['errors']
    assert not report['closure']['unresolvedClasses']
    assert all(command['exitCode']==0 for command in report['commands'])
    for row in report['sources']:assert sha(PROJECT/row['path'])==row['sha256']
    for row in report['generated']:
        assert sha(PROJECT/row['path'])==sha(PROJECT/row['generatedPath'])==row['sha256']
    for row in report['hostContracts']+report['preservedHostClasses']:
        assert sha(PROJECT/row['path'])==row['sha256']
    changes,members,preserved=patch_tree(BEFORE,AFTER,'DEPENDENCY-TO-DIAGNOSTICS')
    assert {Path(row['path']).name for row in changes}==NAMES and len(changes)==4
    write('CHANGES.json',changes);write('validation/outer-member-inventory.json',members)
    write('validation/strict-call-preservation.json',preserved)
    dependencies,_,_=patch_tree(OUT/'frozen-production/target/java',BEFORE,'FROZEN-TO-DEPENDENCY')
    expected=json.loads((OUT/'DEPENDENCIES.json').read_text('utf-8'))
    assert len(dependencies)==5
    assert {(r['path'],r['afterSha256']) for r in dependencies}=={(r['path'],r['afterSha256']) for r in expected['overlay']}
    write('validation/dependency-overlay.json',dependencies)
    # Explicit whole-method invariants from the actual frozen dependency, not production rereads.
    src='com/hozonauto/netahome/dockcard/media/sources/'
    unchanged={
      'SourceRuntime.java':['static boolean cardLeaseCurrent','public static boolean holderLeaseCurrent',
          'static boolean followerActive','static boolean followJoined','static boolean latestOem',
          'static boolean snapshotCurrent','static boolean followOem','private static void followSelection',
          'public static boolean allowOemMetadata','private static void grantExplicitRecovery'],
      'PlaybackSourceFollower.java':['private boolean active','boolean permits','private void recoverSelected'],
      'OemMetadataSnapshot.java':['private static boolean invokeCallback']}
    invariants=[]
    for name,prefixes in unchanged.items():
        bu=units((BEFORE/src/name).read_text('utf-8'));au=units((AFTER/src/name).read_text('utf-8'))
        for prefix in prefixes:
            b=[(h,t) for h,t,l in bu if declaration(h).startswith(prefix+'(')]
            a=[(h,t) for h,t,l in au if declaration(h).startswith(prefix+'(')]
            assert len(b)==len(a)==1,(name,prefix,len(b),len(a))
            assert b==a,(name,prefix)
            invariants.append({'file':name,'methodPrefix':prefix,'exactBodyUnchanged':True})
    write('validation/whole-method-invariants.json',invariants)
    for name in ('SelectionGuard.java','StrictAppSelectionOwner.java','SelectedObservationOwner.java',
                 'BrowserSession.java','SourceAvailability.java','SourceCatalog.java'):
        assert sha(BEFORE/src/name)==sha(AFTER/src/name),name
    offline='com/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics.java'
    assert sha(BEFORE/offline)==sha(AFTER/offline)
    frozen=json.loads((OUT/'frozen-production/INPUTS.json').read_text('utf-8'))
    generated={r['path'] for r in report['generated']}
    overlay={r['path']:r['afterSha256'] for r in expected['overlay']}
    diagnostic_paths={r['path'] for r in changes}
    allowed=generated|diagnostic_paths|{'scripts/regenerate_features.py'}
    fixed=[]
    for row in frozen:
        path=PROJECT/row['path']
        if row['path'] in allowed:continue
        if row['path'] in overlay:
            assert sha(path)==overlay[row['path']],row['path']
            continue
        assert sha(path)==row['sha256'],row['path']
        fixed.append(row['path'])
    old_by={r['class']:r for r in baseline['generated']}
    assert set(old_by)=={r['class'] for r in report['generated']}
    generated_changes=[{'class':r['class'],'path':r['path'],'beforeSha256':old_by[r['class']]['sha256'],
                       'afterSha256':r['sha256']} for r in report['generated'] if r['sha256']!=old_by[r['class']]['sha256']]
    families=('Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics',
              'Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime',
              'Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower',
              'Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot')
    assert all(any(r['class']==f+';' or r['class'].startswith(f+'$') for f in families) for r in generated_changes)
    write('validation/generated-changes.json',generated_changes)
    root=OUT.parent.parent
    seals=[verify_seal(root/'patches/car1-neta-update-coldstart-followup-20261112',
           '0d99259cdb5b5b5e0e1ed7ab44959474d7c774dc3bc9a2c831759a1bf5d0583a'),
           verify_seal(root/'patches/car1-package-update-exporter-r2-20261113',
           '56f777b03398ce16b6afd53b1d2230b9fd4b2357c6b5a5720b3c0f4b14deed79')]
    write('validation/dependency-seal-checks.json',seals)
    shutil.copyfile(generation,OUT/'validation/feature-generation-report.json')
    summary={'status':'isolated-generation-and-static-invariants-passed','generationReport':str(generation),
      'generationReportSha256':sha(generation),'baselineReportSha256':sha(OUT/'baseline/feature-generation-report.json'),
      'featureSources':45,'generatedClasses':197,'changedJava':4,'changedGeneratedClasses':len(generated_changes),
      'compileOnlyContracts':8,'preservedHostFiles':81,'wholeMethodBodiesUnchanged':len(invariants),
      'otherFrozenFilesUnchanged':len(fixed),'frozenFiles':len(frozen),'orderedStrictCallsPreserved':True,
      'hostSmaliModified':False,'offlineDiagnosticsModified':False,'generationInputsUnchanged':True,
      'installedGeneratedHashesMatch':True,'compileOnlyStubsInDex':False,'dependencySeals':seals,
      'independentSdkMemberInheritanceValidationExecuted':False,'fullActualHostReflectionAbiValidationExecuted':False,
      'independentApi28StrictRoundtripExecuted':False,'fullApkBuilt':False,'deviceOrAppExecuted':False,
      'runtimeBehaviorVerified':False,'syntheticRowsOrUnitTestsUsed':False,'formalIndependentReviewRequired':True}
    write('validation/RESULT.json',summary)
    write('INTEGRATION.json',{'schema':'route-diagnostics-integration-v1','dependencyFile':'DEPENDENCIES.json',
      'dependencyOverlayPatch':'FROZEN-TO-DEPENDENCY.patch','diagnosticPatch':'DEPENDENCY-TO-DIAGNOSTICS.patch',
      'changes':changes,'generatedReport':'validation/feature-generation-report.json',
      'generatedChanges':'validation/generated-changes.json','hostChanges':[],
      'rule':'Check all dependency postimages, apply only four reviewed source changes, regenerate all current sources; never overlay this project tree.',
      'oldRecoveryAndExporterApprovalNotClaimed':True,'productionUpdated':False})
    print(json.dumps({k:summary[k] for k in ('status','featureSources','generatedClasses','changedJava',
          'changedGeneratedClasses','wholeMethodBodiesUnchanged','generationReportSha256')}))
if __name__=='__main__':main()
