"""Read-only audit of the immutable original route candidate; never runs candidate code."""
from pathlib import Path
import ast
import collections
import difflib
import hashlib
import importlib.util
import json
import os
import re

OUT=Path(__file__).resolve().parent
ROOT=OUT.parent.parent
ROUTE=ROOT/'patches/cross-app-oem-follow-diagnostics-20261113'
PROJECT=ROUTE/'candidate/project'
BEFORE=ROUTE/'baseline'
FROZEN=ROUTE/'frozen-production'
OLD=ROOT/'patches/car1-neta-update-coldstart-followup-20261112'
SOURCE='target/java/com/hozonauto/netahome/dockcard/media/sources/'
SEAL='1ba7e1b7c0faddd61dbe2881ad5bcee8dba94c677767f5966f58de92337b75af'

# Reuse only the independent reviewer's immutable hash/brace/DEX parsers, not candidate code.
helper_path=ROOT/'patches/car1-package-update-independent-review-20261113/audit.py'
helper_manifest=json.loads((helper_path.parent/'MANIFEST.json').read_text(encoding='utf-8'))
helper_row=next(r for r in helper_manifest if r['path']=='audit.py')
assert hashlib.sha256(helper_path.read_bytes()).hexdigest()==helper_row['sha256']
spec=importlib.util.spec_from_file_location('reviewer_static_helpers',helper_path)
helper=importlib.util.module_from_spec(spec)
spec.loader.exec_module(helper)
sha,read,load,check_file,section,dex_classes=helper.sha,helper.read,helper.load,helper.check_file,helper.section,helper.dex_classes

def write(name,value):
    (OUT/name).write_text(json.dumps(value,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')

def patch_for(before,after,rows):
    return ''.join(''.join(difflib.unified_diff(read(before/r['path']).splitlines(True),read(after/r['path']).splitlines(True),
                    fromfile='a/'+r['path'],tofile='b/'+r['path'])) for r in rows)

def main():
    assert sha(ROUTE/'SEAL.json')==SEAL
    payloads=load(ROUTE/'SEAL.json')
    assert len(payloads)==1925 and sum(r['bytes'] for r in payloads)==51866797
    for row in payloads:check_file(ROUTE/row['path'],row)
    assert {p.relative_to(ROUTE).as_posix() for p in ROUTE.rglob('*') if p.is_file()}=={r['path'] for r in payloads}|{'SEAL.json','SEAL-VERIFY.json'}
    write('ORIGINAL-INTEGRITY.json',{'status':'passed','sealSha256':SEAL,'payloads':1925,'bytes':51866797,
                                     'allPayloadsAndExactFileSetVerified':True})
    dependency=load(ROUTE/'DEPENDENCIES.json')
    overlay=dependency['overlay']
    assert len(overlay)==5
    old_changes=load(OLD/'CHANGES.json')
    assert [{k:r[k] for k in ('path','beforeSha256','afterSha256')} for r in overlay]==old_changes
    assert sha(OLD/'SEAL.json')==dependency['oldRecoverySealSha256']=='0d99259cdb5b5b5e0e1ed7ab44959474d7c774dc3bc9a2c831759a1bf5d0583a'
    accepted_review=ROOT/'patches/car1-package-update-independent-review-20261113'
    assert sha(accepted_review/'SEAL.json')=='9d8606b0bb75b0b582e1f262299a76f395802bfc7d351a81171a5af3ff4d31b3'
    for r in overlay:
        assert sha(FROZEN/r['path'])==r['beforeSha256']==r['frozenProductionSha256']
        assert sha(BEFORE/r['path'])==r['afterSha256']==sha(Path(r['dependencySource']))
    assert patch_for(FROZEN,BEFORE,overlay)==read(ROUTE/'FROZEN-TO-DEPENDENCY.patch')
    changes=load(ROUTE/'CHANGES.json')
    assert len(changes)==4 and changes==load(ROUTE/'INTEGRATION.json')['changes']
    assert {Path(r['path']).name for r in changes}=={'FollowDiagnostics.java','PlaybackSourceFollower.java','SourceRuntime.java','OemMetadataSnapshot.java'}
    for r in changes:
        assert sha(BEFORE/r['path'])==r['beforeSha256']
        assert sha(PROJECT/r['path'])==r['afterSha256']
    before_java={p.relative_to(BEFORE).as_posix():sha(p) for p in (BEFORE/'target/java').rglob('*.java')}
    after_java={p.relative_to(PROJECT).as_posix():sha(p) for p in (PROJECT/'target/java').rglob('*.java')}
    assert len(before_java)==47 and before_java.keys()==after_java.keys()
    assert {p for p in before_java if before_java[p]!=after_java[p]}=={r['path'] for r in changes}
    assert patch_for(BEFORE,PROJECT,changes)==read(ROUTE/'DEPENDENCY-TO-DIAGNOSTICS.patch')
    car2=ROOT/'patches/car2-gap-production-independent-review-20261113/PRODUCTION-SNAPSHOT.json'
    assert sha(car2)=='ca44e05db60fa3688401242343520a9a5a6bffd126fff30a18673255f1cbbc42'
    car2_inputs=load(car2)['inputs']
    core_frozen={r['path']:r for r in load(OLD/'baseline/INPUTS.json')}
    frozen=load(FROZEN/'INPUTS.json')
    assert len(frozen)==367
    current_sources={r['path'] for r in changes}
    overlay_by={r['path']:r for r in overlay}
    report=load(ROUTE/'validation/feature-generation-report.json')
    baseline=load(BEFORE/'feature-generation-report.json')
    generated={r['path'] for r in report['generated']}
    generator=read(PROJECT/'scripts/regenerate_features.py')
    adapter='''        executed = [os.path.relpath(arg, work) if os.path.isabs(arg) and Path(arg).is_relative_to(ROOT)
                    else arg for arg in command]
        result = subprocess.run(executed, cwd=work, env=env, capture_output=True)'''
    assert generator.count(adapter)==1
    original=generator.replace(adapter,'        result = subprocess.run(command, cwd=work, env=env, capture_output=True)').replace(
        '"argv": command, "executedArgv": executed, "exitCode": result.returncode','"argv": command, "exitCode": result.returncode')
    frozen_audit=[]
    for r in frozen:
        name=r['path']
        if name in car2_inputs:assert r['sha256']==car2_inputs[name]
        else:assert name in core_frozen and r==core_frozen[name]
        if name.startswith('target/java/'):
            check_file(FROZEN/name,r);mapping='frozen-java'
        elif name=='scripts/regenerate_features.py':
            assert any(hashlib.sha256(d).hexdigest()==r['sha256'] and len(d)==r['bytes'] for d in
                       (original.encode(),original.replace('\n','\r\n').encode()))
            mapping='exact-adapter-reversal'
        elif name in generated:
            mapping='prior-car2-formal-snapshot'
        else:
            check_file(PROJECT/name,r);mapping='isolated-copy'
        if name not in generated|current_sources|{'scripts/regenerate_features.py'}:
            assert sha(PROJECT/name)==(overlay_by[name]['afterSha256'] if name in overlay_by else r['sha256'])
        frozen_audit.append({**r,'mapping':mapping,'verified':True})
    assert sha(ROUTE/'validation/feature-generation-report.json')=='486fddcf7772ea893b8ea0bb7faa3fcaf1bc69f91c16abad1df5213d908f920d'
    assert sha(BEFORE/'feature-generation-report.json')=='f260e54900f514060de059df79e6b8dd98f57e8071b232bd3647ed46f1fe0df4'
    generations=[]
    for title,r in [('dependency',baseline),('diagnostic',report)]:
        work=PROJECT/r['work']
        assert r['status']=='passed' and r['inputsUnchanged'] and r['installed'] and r['stubInDex'] is False
        assert len(r['sources'])==45 and len(r['generated'])==len(r['classInputs'])==197
        assert len(r['compileOnlyStubs'])==len(r['hostContracts'])==8 and len(r['preservedHostClasses'])==81
        assert len(r['commands'])==9 and all(c['exitCode']==0 for c in r['commands'])
        for x in r['tools'].values():check_file(Path(x['path']),x)
        for name,fixed in r['generatorScripts'].items():assert sha(PROJECT/name)==fixed
        check_file(PROJECT/r['configuration']['path'],r['configuration'])
        check_file(PROJECT/r['driver']['path'],r['driver'])
        for x in r['sources']:
            check_file((BEFORE if title=='dependency' else PROJECT)/x['path'],x)
            check_file(work/'src'/x['path'].removeprefix('target/java/'),x)
        for x in r['compileOnlyStubs']:
            check_file(PROJECT/x['path'],x);check_file(work/'stub-src'/Path(x['path']).name,x)
        for x in r['hostContracts']+r['preservedHostClasses']:check_file(PROJECT/x['path'],x)
        for x in r['classInputs']:
            check_file(work/x['path'],x)
            assert (work/x['path']).read_bytes()[:8]==b'\xca\xfe\xba\xbe\x00\x00\x00\x34'
        assert {p.relative_to(work).as_posix() for p in (work/'classes').rglob('*.class')}=={x['path'] for x in r['classInputs']}
        for x in r['generated']:
            check_file(PROJECT/x['generatedPath'],x)
            if title=='diagnostic':check_file(PROJECT/x['path'],x)
        cm={c['label']:c for c in r['commands']}
        for c in r['commands']:
            expected=[os.path.relpath(a,work) if os.path.isabs(a) and Path(a).is_relative_to(PROJECT) else a for a in c['argv']]
            assert expected==c['executedArgv']
        assert {Path(a).relative_to(work/'src').as_posix() for a in cm['compile-features']['argv'] if a.endswith('.java')}=={x['path'].removeprefix('target/java/') for x in r['sources']}
        assert {Path(a).name for a in cm['compile-stubs']['argv'] if a.endswith('.java')}=={Path(x['path']).name for x in r['compileOnlyStubs']}
        assert {Path(a).relative_to(work).as_posix() for a in cm['d8']['argv'] if a.endswith('.class')}=={x['path'] for x in r['classInputs']}
        dex_set=set()
        for x in r['dex']:
            check_file(PROJECT/x['path'],x);classes=set(dex_classes(PROJECT/x['path']))
            assert classes==set(x['classes']);dex_set.update(classes)
        assert dex_set=={x['class'] for x in r['generated']}
        assert not dex_set.intersection(x['class'] for x in r['hostContracts'])
        assert not r['staticChecks']['errors'] and not r['closure']['unresolvedClasses']
        generations.append({'kind':title,'sources':45,'classes':197,'actualInputCopiesAndSetsVerified':True,
            'toolsAndCommandArgvVerified':True,'commands':[{'label':c['label'],'exitCode':c['exitCode']} for c in r['commands']],
            'dexHeaderAndChecksumAndClassSetVerified':True,'hostContracts':8,'preservedHosts':81,
            'unresolvedInheritedMembers':len(r['staticChecks']['unresolvedInheritedMembers']),
            'fullSdkHostAbiStrictNotPerformedByAuthor':True})
    old_gen={r['class']:r for r in baseline['generated']}
    assert old_gen.keys()=={r['class'] for r in report['generated']}
    gen_changes=[{'class':r['class'],'path':r['path'],'beforeSha256':old_gen[r['class']]['sha256'],'afterSha256':r['sha256']}
                 for r in report['generated'] if r['sha256']!=old_gen[r['class']]['sha256']]
    assert len(gen_changes)==23 and gen_changes==load(ROUTE/'validation/generated-changes.json')
    families=[SOURCE.removeprefix('target/java/')+Path(r['path']).stem for r in changes]
    assert all(any(r['class']=='L'+f+';' or r['class'].startswith('L'+f+'$') for f in families) for r in gen_changes)
    invariants=[]
    for r in load(ROUTE/'validation/whole-method-invariants.json'):
        path=SOURCE+r['file'];signature=r['methodPrefix']+'('
        a,b=section(read(BEFORE/path),signature),section(read(PROJECT/path),signature)
        assert a==b
        invariants.append({**r,'sha256OfNormalizedSection':hashlib.sha256(b.encode()).hexdigest()})
    assert len(invariants)==14
    strict=[]
    for r in changes:
        a=re.findall(r'StrictAppSelectionOwner\.\w+\([^;]*;',read(BEFORE/r['path']))
        b=re.findall(r'StrictAppSelectionOwner\.\w+\([^;]*;',read(PROJECT/r['path']))
        assert a==b;strict.append({'path':r['path'],'calls':b,'equal':True})
    helper_copy=ROOT/'patches/car1-package-update-exporter-r2-20261113/f10_contract.py'
    assert sha(ROUTE/'f10_contract.py')==sha(helper_copy)=='dcc642bc2f4d40a4ba76040fa13573b6cd7da3bbb377f2a3bc286e0c93c0745b'
    exporter=read(ROUTE/'export_music_route.py');tree=ast.parse(exporter)
    constants={n.targets[0].id:ast.literal_eval(n.value) for n in tree.body
               if isinstance(n,ast.Assign) and isinstance(n.targets[0],ast.Name) and n.targets[0].id in ('GROUP_LIMIT','STAGE_LIMIT')}
    assert constants=={'GROUP_LIMIT':32,'STAGE_LIMIT':16}
    fields=re.search(r"FIELDS=\(([\s\S]*?)\)\.split\(\)",exporter).group(1)
    fields=''.join(ast.literal_eval(x) for x in re.findall(r"'[^']*'",fields)).split()
    assert len(fields)==len(set(fields))==33
    diag=read(PROJECT/(SOURCE+'FollowDiagnostics.java'))
    route_method=section(diag,'static synchronized void route(')
    emitted=[field for literal in re.findall(r'"((?:\\.|[^"\\])*)"',route_method)
             for field in re.findall(r'\b([a-z_]+)=',literal)]
    assert emitted==fields
    assert 'new long[14*128]' in diag and 'new ArrayBlockingQueue<Runnable>(16)' in diag
    for text in ['now-ROUTE_LAST[key]<5000L','routeWindowRows>=24','now-routeWindow>=10000L',
                 'row.length()>1024','n==Long.MAX_VALUE?n:n+1','routeSuppressed<Long.MAX_VALUE']:
        assert text in route_method
    assert section(diag,'private static void append(')==section(read(BEFORE/(SOURCE+'FollowDiagnostics.java')),'private static void append(')
    assert 'routeSequence<Long.MAX_VALUE' in section(diag,'static synchronized long nextRouteSequence(')
    assert not re.search(r'new\s+(?:HashMap|ArrayList|HashSet)',route_method)
    assert '(row[\'input\'],row[\'pid\'],row[\'flow\'],row[\'seq\'])' in exporter
    assert "if row['seq']==0" in exporter and "if row['correlation_saturated']" in exporter
    assert "len(groups)>=GROUP_LIMIT" in exporter and "len(group['stages'])<STAGE_LIMIT" in exporter
    real=load(ROUTE/'validation/real-log-validation.json');output=load(ROUTE/'validation/real-export.stdout.json')
    assert real['exitCode']==0 and real['outputBytes']==(ROUTE/'validation/real-export.stdout.json').stat().st_size==1333
    assert real['musicRouteRows']==real['rejectedRows']==real['availableRecoveryRows']==0
    assert not output['input_partial'] and output['rows']==output['rejected']==output['input_issues']==[]
    assert not (ROUTE/'validation/real-export.stderr.txt').read_bytes()
    for r,observed in zip(real['inputs'],output['inputs']):
        check_file(Path(r['path']),r)
        assert r['bytes']==observed['bytes_read'] and r['sha256']==observed['sha256_of_read_bytes'] and observed['read_complete']
    assert real['command'][4]==str(ROUTE/'export_music_route.py') and real['command'][5:]==[r['path'] for r in real['inputs']]
    confirming=load(ROUTE/'validation/confirming-real-log.json');check_file(Path(confirming['source']),confirming)
    lines=Path(confirming['source']).read_text(encoding='utf-8').splitlines()
    window=[];confirmed=[]
    for number,line in enumerate(lines,1):
        stamp=re.search(r'\d{4}-\d\d-\d\d \d\d:\d\d:\d\d\.\d{3}',line).group()
        if stamp<confirming['windowStart']:continue
        values={k:int(v) for k,v in re.findall(r'\b([a-z_]+)=(-?[0-9]+)',line)}
        item={'line':number,'timestamp':stamp,**{k:values[k] for k in ('pid','mono_ms','reason','source','selection','connection','count')}}
        window.append(item)
        if item['reason']==11:confirmed.append(item)
    assert len(lines)==483 and len(window)==confirming['windowRows']==378 and confirmed==confirming['confirmingRows'] and len(confirmed)==17
    assert {str(k):v for k,v in sorted(collections.Counter(r['reason'] for r in window).items())}==confirming['windowReasonCounts']
    assert sum(r['reason'] in (12,13) for r in window)==0
    follower=read(PROJECT/(SOURCE+'PlaybackSourceFollower.java'))
    assert 'routeOemDecision(trace,id,0,0,0,externalSelected)' in follower
    snapshot=read(PROJECT/(SOURCE+'OemMetadataSnapshot.java'))
    assert 'source<0?(context?replaySource:0):source' in snapshot
    write('ORIGINAL-DEPENDENCY.json',{'frozenInputs':frozen_audit,'coreAcceptedReviewSealSha256':sha(accepted_review/'SEAL.json'),
         'overlay':overlay,'routeChanges':changes,'javaFiles':47,'featureSources':45,'patchesTextExactAfterNewlineNormalization':True,
         'originalCar2SnapshotMappedWithoutReadingMutableProduction':True,'isolatedGeneratorExactAdapterOnly':True})
    write('ORIGINAL-GENERATION.json',{'reports':generations,'changedClasses':gen_changes,'classSetUnchanged':True,
                                     'noCompilationReexecuted':True})
    write('ORIGINAL-SEMANTICS.json',{'wholeMethodInvariants':invariants,'orderedStrictCalls':strict,
           'fields':fields,'fixedRouteCounters':1792,'sharedQueue':16,'perEventReasonMillis':5000,
           'globalRowsPerTenSeconds':24,'payloadChars':1024,'sequenceAndCountersSaturated':True,
           'boundedGroups':32,'boundedStagePairsPerGroup':16,'helperByteIdentical':True,
           'realLogReceipt':real,'realOutputSha256':sha(ROUTE/'validation/real-export.stdout.json'),
           'confirmingRealNumbersIndependentlyRecomputed':True,'positiveRouteOrRecoveryRowsAvailable':False})
    write('ORIGINAL-AUDIT.json',{'status':'static-byte-and-receipt-audit-passed-with-two-open-findings',
         'sealSha256':SEAL,'payloads':1925,'bytes':51866797,'frozenInputs':367,'changedJava':4,
         'featureSources':45,'classes':197,'changedClasses':23,'wholeMethodsUnchanged':14,
         'R1':'open-inactive-unperformed-scan-must-be-unknown','R2':'open-negative-source-overwritten',
         'mainMayIntegrate':False,'runtimeValidated':False,'releaseApproved':False,'crossAppFixed':False})
    print(json.dumps(load(OUT/'ORIGINAL-AUDIT.json'),ensure_ascii=False))

if __name__=='__main__':
    try:main()
    except Exception as error:
        failures=load(OUT/'AUDIT-FAILURES.json') if (OUT/'AUDIT-FAILURES.json').exists() else []
        failures.append({'type':type(error).__name__,'message':str(error)})
        write('AUDIT-FAILURES.json',failures)
        raise
