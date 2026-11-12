"""Final production audit after the root supplies fixed receipts. Pure static reads only."""
from concurrent.futures import ThreadPoolExecutor
from datetime import datetime,timezone,timedelta
from pathlib import Path
import argparse,ast,difflib,hashlib,importlib.util,json,re,sys,zipfile

OUT=Path(__file__).resolve().parent
ROOT=OUT.parent.parent
INTEGRATION=ROOT/'patches/music-route-mainline-root-20261113'
CORE_ROOT=ROOT/'patches/car1-package-update-mainline-root-20261113'
CAR2_REVIEW=ROOT/'patches/car2-gap-production-independent-review-20261113'
CORE_REVIEW=ROOT/'patches/car1-package-update-independent-review-20261113'
ROUTE_REVIEW=ROOT/'patches/cross-app-oem-follow-diagnostics-independent-review-20261113'
SOURCE='target/java/com/hozonauto/netahome/dockcard/media/sources/'

def sha(path):
    h=hashlib.sha256()
    with Path(path).open('rb') as stream:
        for block in iter(lambda:stream.read(1048576),b''):h.update(block)
    return h.hexdigest()
def load(path):return json.loads(Path(path).read_text(encoding='utf-8-sig'))
def text(path):return Path(path).read_text(encoding='utf-8-sig')
def save(name,data):(OUT/name).write_text(json.dumps(data,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
def check(path,row):
    assert sha(path)==row['sha256'],str(path)
    if 'bytes' in row:assert Path(path).stat().st_size==row['bytes'],str(path)
def inventory():
    decoded=ROOT/'target/decoded'
    paths=[p for p in decoded.rglob('*') if p.is_file() and not any(part in {'build','dist','__pycache__'} for part in p.relative_to(decoded).parts)]
    for folder,pattern in [('target/java','*.java'),('scripts','*.py'),('metadata','*.json')]:paths.extend((ROOT/folder).rglob(pattern))
    with ThreadPoolExecutor(max_workers=8) as pool:
        return dict(sorted(pool.map(lambda p:(p.relative_to(ROOT).as_posix(),sha(p)),paths)))
def verify_review(path,pin,count):
    assert sha(path/'SEAL.json')==pin
    rows=load(path/'MANIFEST.json')
    if isinstance(rows,dict):rows=[dict(path=k,**v) for k,v in rows['files'].items()]
    assert isinstance(rows,list) and len(rows)==count
    for row in rows:check(path/row['path'],row)
    seal=load(path/'SEAL.json');result=load(path/'RESULT.json')
    assert sha(path/'MANIFEST.json')==seal['manifestSha256']
    assert sha(path/'RESULT.json')==seal['resultSha256'] and sha(path/'REVIEW.md')==seal['reviewSha256']
    assert result['standards']['openFindings']==result['spec']['openFindings']==0
    return {'directory':path.relative_to(ROOT).as_posix(),'sealSha256':pin,'payloads':count,'allPayloadsVerified':True}

def verify_metadata(pins,current,baseline,generation,gp):
    """Recompute the cumulative 1857 contract from real bytes, without running a build."""
    builder=ROOT/'patches/v223-release-preparation-builder-20261113'
    prepared=load(builder/'INPUTS.json')
    for rel,row in prepared['inputs'].items():
        check(builder/'before'/rel,row)
        if rel not in ('metadata/release-plan.json','metadata/aep.json'):check(ROOT/rel,row)
    for rel in ('metadata/release-plan.json','metadata/aep.json'):
        assert sha(builder/'before'/rel)==baseline[rel]
    materialized=builder/'materialized'
    manifest=load(materialized/'MANIFEST.json')
    for rel,fixed in manifest['files'].items():assert sha(materialized/rel)==fixed,rel
    changes=load(materialized/'METADATA-CHANGES.json')
    assert changes['productionWritten'] is False and changes['reviewed'] is False
    assert {r['path'] for r in changes['files']}=={'metadata/release-plan.json','metadata/aep.json'}
    assert set(pins['reviewedMetadataChanges'])=={r['path'] for r in changes['files']}
    for row in changes['files']:
        rel=row['path']
        assert row['beforeSha256']==baseline[rel] and row['afterSha256']==current[rel]
        assert pins['reviewedMetadataChanges'][rel]=={'beforeSha256':baseline[rel],'afterSha256':current[rel]}
        assert (ROOT/rel).read_bytes()==(builder/row['candidate']).read_bytes()
        patch=''.join(difflib.unified_diff((builder/'before'/rel).read_bytes().decode().splitlines(True),
            (ROOT/rel).read_bytes().decode().splitlines(True),fromfile='production/'+rel,tofile='candidate/'+rel))
        assert (materialized/'diffs'/(Path(rel).name+'.diff')).read_bytes()==patch.encode()
    result=load(materialized/'RESULT.json')
    assert result['revision']=='V2.0.23' and result['reviewed'] is False
    assert result['productionWritten'] is False and result['fullBuildStarted'] is False
    materialization_before=load(materialized/'PRODUCTION-INPUTS-BEFORE.json')
    assert materialization_before.keys()==current.keys()
    for rel,fixed in materialization_before.items():
        expected=pins['reviewedMetadataChanges'][rel]['beforeSha256'] if rel in pins['reviewedMetadataChanges'] else current[rel]
        assert fixed==expected,rel
    application=load(INTEGRATION/'METADATA-APPLICATION.json')
    assert application['status']=='metadata-applied-release-contract-passed-awaiting-independent-review'
    assert application['reviewed'] is False and application['releaseApproved'] is False
    assert application['runtimeVerified'] is False and application['crossAppBugFixed'] is False
    assert application['files']==changes['files']
    assert application['inputsBeforeSha256']==sha(materialized/'PRODUCTION-INPUTS-BEFORE.json')
    assert application['inputsAfterSha256']==sha(INTEGRATION/'FINAL-RELEASE-INPUTS.json')
    assert application['productionSnapshotSha256']==sha(INTEGRATION/'FINAL-PRODUCTION-SNAPSHOT.json')
    assert application['candidateManifestSha256']==sha(materialized/'MANIFEST.json')
    assert application['candidateResultSha256']==sha(materialized/'RESULT.json')
    assert load(INTEGRATION/'FINAL-RELEASE-INPUTS.json')==current
    final_snapshot=load(INTEGRATION/'FINAL-PRODUCTION-SNAPSHOT.json')
    original_snapshot=load(INTEGRATION/'PRODUCTION-SNAPSHOT.json')
    assert final_snapshot.keys()==original_snapshot.keys()
    for rel,row in final_snapshot.items():
        assert current[rel]==row['sha256'] and (ROOT/rel).stat().st_size==row['bytes'],rel
        if rel not in pins['reviewedMetadataChanges']:assert row==original_snapshot[rel],rel
    old_plan=load(builder/'before/metadata/release-plan.json')
    plan=load(ROOT/'metadata/release-plan.json')
    assert plan['reviewed'] is False and plan['enhancementRevision']=='V2.0.23'
    assert old_plan['enhancementRevision']=='V2.0.22' and old_plan['reviewed'] is False
    assert set(plan)==set(old_plan)
    top_changes={k for k in plan if plan[k]!=old_plan[k]}
    assert top_changes=={'enhancementRevision','allowedChanges','featureGeneration'}
    assert plan['featureGeneration']=={'report':gp.relative_to(ROOT).as_posix(),'sha256':sha(gp)}
    assert plan['previousRecord']==old_plan['previousRecord']==prepared['previousRecord']
    assert plan['previousRecord']['buildId']=='multiwindow-05.33.33-20261106-185723972'
    assert plan['previousRecord']['sha256']=='edadec5523b5713ceb852b4bbc212d661ae00ad60600dab8bdbb76868a35e39f'
    assert sha(ROOT/plan['previousRecord']['path'])==plan['previousRecord']['sha256']
    previous=load(ROOT/plan['previousRecord']['path'])
    assert previous['id']==plan['previousRecord']['buildId']
    original={k.replace('\\','/'):v for k,v in previous['inputFilesSha256'].items()}
    assert len(original)==len(previous['inputFilesSha256'])
    actual={k.removeprefix('target/decoded/'):v for k,v in current.items() if k.startswith('target/decoded/')}
    assert not original.keys()-actual.keys()
    delta={p for p in original.keys()|actual.keys() if original.get(p)!=actual.get(p)}
    allowed={r['path']:r for r in plan['allowedChanges']}
    prior_allowed={r['path']:r for r in old_plan['allowedChanges']}
    assert len(allowed)==len(plan['allowedChanges']) and delta==allowed.keys()
    assert prior_allowed.keys()<=allowed.keys()
    from release_contract import method_delta,outside_methods
    per_method=0;existing_smali=0;new_classes=0;non_smali=[]
    for rel,row in allowed.items():
        assert row['beforeSha256']==original.get(rel) and row['afterSha256']==actual[rel],rel
        if not rel.endswith('.smali'):
            assert row==prior_allowed[rel],rel
            non_smali.append(rel)
        elif row['beforeSha256'] is None:
            assert set(row)=={'path','beforeSha256','afterSha256'},rel
            new_classes+=1
        else:
            before=ROOT/row['beforeFile'];after=ROOT/'target/decoded'/rel
            assert before.resolve().is_relative_to(ROOT.resolve()) and sha(before)==original[rel],rel
            assert method_delta(before.read_bytes(),after.read_bytes())==row['methods'],rel
            assert hashlib.sha256(outside_methods(before.read_bytes()).encode()).hexdigest()==row['outsideMethodsBeforeSha256']
            assert hashlib.sha256(outside_methods(after.read_bytes()).encode()).hexdigest()==row['outsideMethodsAfterSha256']
            if rel in prior_allowed:assert row['beforeFile']==prior_allowed[rel]['beforeFile']
            existing_smali+=1;per_method+=len(row['methods'])
    assert len(non_smali)==2
    old_meta=load(builder/'before/metadata/aep.json');meta=load(ROOT/'metadata/aep.json')
    assert set(meta)==set(old_meta) and {k for k in meta if meta[k]!=old_meta[k]}=={'description'}
    assert sha(builder/'AEP-PREFIX.txt')=='c6124417883c197260f84abe05690a5c87760863d39e40dc889b832410ef5314'
    tail=old_meta['description'].split('\n',2)[2]
    assert hashlib.sha256(tail.encode()).hexdigest()==prepared['legacyDescriptionTailSha256']
    assert meta['description']==text(builder/'AEP-PREFIX.txt')+tail
    assert meta==load(builder/'preview/metadata/aep.json')
    assert meta['offlineAepLabel']['productVersion']==plan['productVersion']=='V1.3.1'
    assert result['cumulativeWhitelist']==len(allowed)
    assert application['cumulativeWhitelist']==len(allowed)==238
    assert application['sources']==45 and application['generatedClasses']==197
    assert application['previousRecord']==plan['previousRecord']
    assert set(result['newWhitelistPaths'])==allowed.keys()-prior_allowed.keys()
    assert set(result['changedExistingWhitelistRows'])=={p for p in allowed.keys()&prior_allowed.keys() if allowed[p]!=prior_allowed[p]}
    assert result['sources']==45 and result['generatedClasses']==197
    assert result['featureGeneration']==plan['featureGeneration']
    binding=load(materialized/'ROOT-BINDING.json')
    assert binding['scope']=='v223-metadata-candidate-inputs' and binding['businessInputsFinalized'] is True
    assert binding['productionReviewed'] is False and binding['revision']=='V2.0.23'
    for key in ('generation','validation','sourceSnapshot','actualHostInputs','abi','readbackMismatches'):
        row=binding[key];assert sha(ROOT/row['path'])==row['sha256']
    for row in binding['evidence']:assert sha(ROOT/row['path'])==row['sha256']
    assert binding['generation']=={'path':gp.relative_to(ROOT).as_posix(),'sha256':sha(gp)}
    assert binding['sourceThreadId']=='01a1b16b-8c6a-7ee3-92f2-d395f939e163'
    assert sha(ROOT/result['binding']['path'])==result['binding']['sha256']
    assert (ROOT/result['binding']['path']).read_bytes()==(materialized/'ROOT-BINDING.json').read_bytes()
    save('METADATA-STATE.json',{'status':'passed-independent-static-cumulative-contract',
        'releasePlanSha256':current['metadata/release-plan.json'],'reviewedFlagAtAudit':False,
        'rootMetadataEvidence':pins['metadataEvidence'],'changes':pins['reviewedMetadataChanges'],
        'topLevelPlanChanges':sorted(top_changes),'aepOnlyDescriptionChanged':True,'legacyV222TailPreserved':True,
        'cumulativeBaseline':plan['previousRecord'],'adjacentComparisonBaseline':prepared['comparisonBaseline'],
        'cumulativeWhitelist':len(allowed),'existingSmaliOverlays':existing_smali,'newSmaliClasses':new_classes,
        'methodOverlayRowsIndependentlyRecomputed':per_method,'nonSmaliChanges':non_smali,
        'archiveAllowlistUnchanged':True,'metadataWrittenByReviewer':False,'finalArtifactComparisonComplete':False})

def main():
    parser=argparse.ArgumentParser();parser.add_argument('--pins',required=True);args=parser.parse_args()
    pins=load(Path(args.pins))
    assert pins['fixedProductionReady'] is True
    for rel,fixed in pins['files'].items():assert sha(ROOT/rel)==fixed,rel
    freeze_review=load(OUT/'FREEZE-DRIVER-REVIEW.json')
    freeze_dir='patches/v223-release-freeze-20261113/'
    for name,key in [('freeze_inputs.py','candidateDriverSha256'),('MANIFEST.json','candidateManifestSha256'),('SEAL.json','candidateSealSha256')]:
        assert pins['files'][freeze_dir+name]==freeze_review[key]
    receipt=load(INTEGRATION/'INTEGRATION-VERIFICATION.json')
    for rel,fixed in receipt['files'].items():assert sha(INTEGRATION/rel)==fixed,rel
    review_rows=[verify_review(CAR2_REVIEW,'00672acb800052d967c19faaca29117a4f2d8a8d8556c9e0545bd4b95e4504e7',16),
                 verify_review(CORE_REVIEW,'9d8606b0bb75b0b582e1f262299a76f395802bfc7d351a81171a5af3ff4d31b3',14),
                 verify_review(ROUTE_REVIEW,'bf73b86079f4bc5cdc3fd9f2ee3458fa5563ef927c0a323d0b8a058aff8eb517',19)]
    # Only independent static parsing helpers are loaded; none of the candidate tools run.
    helper_path=CORE_REVIEW/'audit.py'
    assert sha(helper_path)==next(r['sha256'] for r in load(CORE_REVIEW/'MANIFEST.json') if r['path']=='audit.py')
    spec=importlib.util.spec_from_file_location('final_review_helpers',helper_path)
    helper=importlib.util.module_from_spec(spec);spec.loader.exec_module(helper)
    current=inventory()
    save('PRODUCTION-SNAPSHOT.json',{'capturedAt':datetime.now(timezone(timedelta(hours=8))).isoformat(),'inputs':current})
    baseline=load(CAR2_REVIEW/'PRODUCTION-SNAPSHOT.json')['inputs']
    root_snapshot=load(INTEGRATION/'PRODUCTION-SNAPSHOT.json')
    assert len(root_snapshot)==receipt['productionSnapshotFiles']
    for rel,row in root_snapshot.items():
        if rel in pins['reviewedMetadataChanges']:
            assert row['sha256']==pins['reviewedMetadataChanges'][rel]['beforeSha256'],rel
        else:assert current[rel]==row['sha256'] and (ROOT/rel).stat().st_size==row['bytes'],rel
    # Expected final source afterimages are a serial composition, never a whole-tree overlay.
    core=ROOT/'patches/car1-neta-update-coldstart-followup-20261112'
    route=ROOT/'patches/cross-app-oem-follow-diagnostics-20261113'
    route_r2=ROOT/'patches/cross-app-oem-follow-diagnostics-r2-20261113'
    export_r2=ROOT/'patches/car1-package-update-exporter-r2-20261113'
    final_sources={r['path']:core/'candidate/project'/r['path'] for r in load(core/'CHANGES.json')}
    final_sources.update({r['path']:Path(r['source']) for r in load(ROUTE_REVIEW/'R2-EVIDENCE.json')['combinedJavaChanges']})
    assert len(final_sources)==6
    final_sources.update({'scripts/export_music_identity.py':export_r2/'export_music_identity.py',
                          'scripts/f10_contract.py':export_r2/'f10_contract.py',
                          'scripts/export_music_route.py':route_r2/'export_music_route.py'})
    assert len(final_sources)==9
    author_seals={core:'0d99259cdb5b5b5e0e1ed7ab44959474d7c774dc3bc9a2c831759a1bf5d0583a',
        route:'1ba7e1b7c0faddd61dbe2881ad5bcee8dba94c677767f5966f58de92337b75af',
        route_r2:'c08aa2454d68cb79e80b6c27a019a4a0762c85e14483b71f463d949d3519c354',
        export_r2:'56f777b03398ce16b6afd53b1d2230b9fd4b2357c6b5a5720b3c0f4b14deed79'}
    sealed_payloads={}
    for author,pin in author_seals.items():
        assert sha(author/'SEAL.json')==pin
        sealed_payloads[author]={r['path']:r for r in load(author/'SEAL.json')}
    for rel,source in final_sources.items():
        author=next(a for a in author_seals if source.is_relative_to(a))
        check(source,sealed_payloads[author][source.relative_to(author).as_posix()])
        assert current[rel]==sha(source),rel
    assert sha(INTEGRATION/'MUSIC-ROUTE-SCHEMA.md')=='203564271e4277e3a737522fe5c80ec85fe98bb85356cae97620bd21238c843d'
    # All serial application receipts must keep exact sources and preimages.
    applications=[]
    serial_after=dict(baseline)
    for folder,expected in [(CORE_ROOT,7),(INTEGRATION,5)]:
        applied=load(folder/'APPLICATION.json');prepared=load(folder/'PREPARATION.json')
        assert applied['productionWritten'] and len(applied['files'])==expected
        assert applied['files']==prepared['files']
        assert sha(folder/'PREPARATION.json')==applied['preparationSha256']
        for r in applied['files']:
            assert sha(ROOT/r['source'])==r['afterSha256']
            assert serial_after.get(r['path'])==r['beforeSha256'],r['path']
            before=folder/'before'/r['path']
            if r['beforeSha256'] is not None:
                assert sha(before)==r['beforeSha256'],str(before)
                delta=''.join(difflib.unified_diff(text(before).splitlines(keepends=True),
                    text(ROOT/r['source']).splitlines(keepends=True),fromfile='a/'+r['path'],tofile='b/'+r['path']))
                assert sha(folder/r['rootDiff'])==r['rootDiffSha256']
                assert (folder/r['rootDiff']).read_bytes()==delta.encode('utf-8'),r['path']
            serial_after[r['path']]=r['afterSha256']
        applications.append({'directory':folder.relative_to(ROOT).as_posix(),'applicationSha256':sha(folder/'APPLICATION.json'),
                             'files':applied['files']})
    generation_binding=load(INTEGRATION/'GENERATION.json')
    assert generation_binding['status']=='passed' and generation_binding['exitCode']==0
    gp=ROOT/generation_binding['report']
    assert sha(gp)==generation_binding['sha256']==pins['generationSha256']
    generation=load(gp)
    generated={r['path']:r for r in generation['generated']}
    metadata_allowed=set(pins.get('reviewedMetadataChanges',{}))
    changed={p:{'beforeSha256':baseline[p],'afterSha256':current[p]} for p in baseline.keys()&current.keys() if baseline[p]!=current[p]}
    added={p:current[p] for p in current.keys()-baseline.keys()}
    removed={p:baseline[p] for p in baseline.keys()-current.keys()}
    allowed=set(final_sources)|set(generated)|metadata_allowed
    assert not removed and not (set(changed)|set(added))-allowed
    for rel,row in pins.get('reviewedMetadataChanges',{}).items():
        assert rel.startswith('metadata/')
        assert current[rel]==row['afterSha256'] and baseline[rel]==row['beforeSha256']
    save('SERIAL-PAYLOADS.json',{'reviewSeals':review_rows,'applications':applications,
         'finalSources':[{ 'path':p,'source':str(s),'sha256':sha(s)} for p,s in sorted(final_sources.items())]})
    save('CAR2-BASE-DELTA.json',{'baselineInputs':len(baseline),'currentInputs':len(current),'changed':changed,'added':added,
         'removed':removed,'unexpected':[],'metadataChanges':pins.get('reviewedMetadataChanges',{}),
         'resourcesLibrariesManifestAndUnlistedScriptsUnchanged':True})
    print(json.dumps({'stage':'production-inputs','inputs':len(current),'changed':len(changed),'added':len(added),'unexpected':0}),flush=True)
    assert generation['status']=='passed' and generation['installed'] and generation['inputsUnchanged'] and not generation['stubInDex']
    assert len(generation['sources'])==45 and len(generation['generated'])==len(generation['classInputs'])==197
    assert len(generation['compileOnlyStubs'])==len(generation['hostContracts'])==8 and len(generation['preservedHostClasses'])==81
    assert len(generation['commands'])==9 and all(r['exitCode']==0 for r in generation['commands'])
    for r in [generation['configuration'],generation['driver'],*generation['sources'],*generation['compileOnlyStubs'],
              *generation['hostContracts'],*generation['preservedHostClasses']]:check(ROOT/r['path'],r)
    for name,fixed in generation['generatorScripts'].items():assert sha(ROOT/name)==fixed
    for r in generation['tools'].values():check(Path(r['path']),r)
    work=gp.parent
    for r in generation['sources']:check(work/'src'/r['path'].removeprefix('target/java/'),r)
    for r in generation['compileOnlyStubs']:check(work/'stub-src'/Path(r['path']).name,r)
    for r in generation['classInputs']:
        check(work/r['path'],r)
        assert (work/r['path']).read_bytes()[:8]==b'\xca\xfe\xba\xbe\x00\x00\x00\x34'
    assert {p.relative_to(work).as_posix() for p in (work/'classes').rglob('*.class')}=={r['path'] for r in generation['classInputs']}
    command_map={r['label']:r for r in generation['commands']}
    assert {Path(a).relative_to(work/'src').as_posix() for a in command_map['compile-features']['argv'] if a.endswith('.java')}=={r['path'].removeprefix('target/java/') for r in generation['sources']}
    assert {Path(a).relative_to(work).as_posix() for a in command_map['d8']['argv'] if a.endswith('.class')}=={r['path'] for r in generation['classInputs']}
    owners={r['class'] for r in generation['generated']}
    assert len(owners)==197 and owners=={r['class'] for r in load(ROOT/'.work/feature-generation-jp96nx70/report.json')['generated']}
    for r in generation['generated']:check(ROOT/r['path'],r);check(ROOT/r['generatedPath'],r)
    for r in generation['dex']:
        check(ROOT/r['path'],r)
        assert set(helper.dex_classes(ROOT/r['path']))==set(r['classes'])==owners
    save('GENERATION-EQUALITY.json',{'sources':45,'classes':197,'actualCompiledCopiesVerified':True,
         'actualCommandInputSetsVerified':True,'generatedAndInstalledAfterimagesVerified':True,'noStubInDex':True,
         'tools':generation['tools'],'commands':generation['commands'],'preservedHosts':81,
         'generationReport':gp.relative_to(ROOT).as_posix(),'generationSha256':sha(gp),'compilerReexecuted':False})
    V=INTEGRATION/'validation-candidate'
    report=load(V/'REPORT.json');abi=load(V/'SDK-ACTUAL-HOST-ABI.json')
    assert report['status']=='passed' and report['sourceGenerationSha256']==sha(gp)
    assert report['selectedClasses']==report['generatedClasses']==197 and report['hostClasses']==0
    assert report['strictDebugOnlyReadbackEqual'] and report['actualTargetUnchangedDuringValidation']
    assert len(report['commands'])==5 and all(c['exitCode']==0 for c in report['commands'])
    assert {c['label'] for c in report['commands']}=={'compile-drivers','assemble-selected-union-api28',
        'readback-selected-union','compile-locals-reader','readback-host-locals'}
    validation_logs=[]
    for command in report['commands']:
        for channel in ('stdout','stderr'):
            p=V/'logs'/(command['label']+'.'+channel+'.txt')
            assert p.is_file()
            validation_logs.append({'path':p.relative_to(ROOT).as_posix(),'bytes':p.stat().st_size,'sha256':sha(p)})
    assert abi['errors']==abi['unresolvedInheritedMembers']==[] and load(V/'READBACK-MISMATCHES.json')==[]
    actual_host={p:h for p,h in current.items() if p.startswith('target/decoded/smali') and p.endswith('.smali')}
    assert actual_host==load(V/'ACTUAL-HOST-INPUTS.json') and len(actual_host)==report['actualTargetDefinitions']==11302
    with zipfile.ZipFile(generation['tools']['android']['path']) as archive:
        assert sum(name.endswith('.class') for name in archive.namelist())==report['sdkDefinitions']==6270
    assert sha(V/'candidate-host.dex')==report['assembledDexSha256']==pins['assembledDexSha256']
    assert set(helper.dex_classes(V/'candidate-host.dex'))==owners
    for r in generation['generated']:check(V/'smali'/(r['class'][1:-1]+'.smali'),r)
    driver=load(INTEGRATION/'VALIDATION-DRIVER.json');template=ROOT/driver['template']
    assert sha(template)==driver['templateSha256']
    assert sha(template)=='b122ca2c551d30a6da35022bed962beff722b4d1c1fe938b5d9288ba35257c60'
    before="    gp=R/'.work/feature-generation-7ou7p3ud/report.json'\n    assert sha(gp)=='5a2e080fb0981c21d522a8dd4616cb8f6dff9ce8270d4d265416274b6afe39fd'"
    after="    root_generation=json.loads((P/'GENERATION.json').read_bytes())\n    assert root_generation['status']=='passed' and root_generation['exitCode']==0\n    gp=R/root_generation['report']\n    assert sha(gp)==root_generation['sha256']"
    assert text(template).count(before)==1
    assert hashlib.sha256(text(template).replace(before,after).encode()).hexdigest()==driver['adaptedSha256']
    # Reuse only pinned parser/normalizer functions to independently compare real existing readbacks.
    assert current['scripts/verify_release.py']==report['canonicalSourceSha256']==baseline['scripts/verify_release.py']
    sys.path[:0]=[str(ROOT/'scripts'),str(ROOT/'.tools/app-enhance/scripts')]
    from snapshot_log_methods import parse_methods
    from release_contract import outside_methods
    from aep_runtime import canonical_smali
    nodes=[n for n in ast.parse((ROOT/'scripts/verify_release.py').read_bytes()).body
           if isinstance(n,ast.FunctionDef) and n.name in ('canonical_class','normalized')
           or isinstance(n,ast.Assign) and any(isinstance(t,ast.Name) and t.id in ('_const4_literal','_const16_literal') for t in n.targets)]
    assert len(nodes)==4
    namespace={'re':re,'parse_methods':parse_methods,'outside_methods':outside_methods,
               '_historical_normalized':lambda txt,sig:(canonical_smali(txt),None)}
    exec(compile(ast.Module(body=nodes,type_ignores=[]),'pinned-static-canonical','exec'),namespace)
    canonical=lambda raw:namespace['canonical_class'](raw,namespace['normalized'],canonical_smali)
    readbacks={re.search(rb'(?m)^\.class[^\r\n]* (L[^\r\n]+;)\s*$',p.read_bytes()).group(1).decode():p for p in (V/'readback').rglob('*.smali')}
    assert set(readbacks)==owners
    for r in generation['generated']:assert canonical((ROOT/r['path']).read_bytes())==canonical(readbacks[r['class']].read_bytes()),r['class']
    reflection=load(OUT/'REFLECTION-STATIC.json')
    for r in reflection['actualHostContracts']:assert current[r['path']]==r['sha256']
    for r in reflection['sixJavaReflectionLinesUnchanged']:assert current[r['path']]==r['finalSha256']
    save('VALIDATOR-AND-READBACK.json',{'status':'passed','actualHostDefinitions':11302,'sdkDefinitions':6270,
         'actualHostExactSetAndHashesEqual':True,'sdkAbiErrors':[],'sdkUnresolvedInheritedMembers':[],
         'abiBoundary':abi['boundary'],'commands':report['commands'],'logs':validation_logs,'canonicalClassesIndependentlyCompared':197,
         'dexSha256':sha(V/'candidate-host.dex'),'dexHeaderChecksumsAndClassSetValid':True,
         'specificReflectionStaticClasses':11,'specificReflectionStaticMembers':23,'completeRuntimeReflectionAbiProved':False,
         'compilerOrAssemblerReexecuted':False,'runtimeVerified':False})
    print('Final SDK/actual-host/197 strict readbacks verified',flush=True)
    offline=load(INTEGRATION/'OFFLINE-REPORT.json')
    assert offline['status']=='passed' and len(offline['commands'])==4 and all(c['exitCode']==0 for c in offline['commands'])
    author=ROOT/'patches/car2-lyric-gap-implementation-20261112-r2'
    logs=load(author/'evidence-final/REAL-LOG-INPUTS.json')
    assert offline['realInputs']==logs and len(logs)==8
    for r in logs:check(Path(r['path']),r)
    outputs={}
    for r in offline['comparisons']:
        folder=r['dataset']+'-'+r['kind'];old=author/'evidence-final'/folder;actual=INTEGRATION/'offline-production'/folder
        names={p.name for p in old.iterdir() if p.is_file()}
        assert names=={p.name for p in actual.iterdir() if p.is_file()}==set(r['byteIdenticalOutputs'])
        for name,fixed in r['byteIdenticalOutputs'].items():assert sha(old/name)==sha(actual/name)==fixed
        outputs[folder]=r['byteIdenticalOutputs']
    assert sum(map(len,outputs.values()))==40
    diagnostics=load(INTEGRATION/'DIAGNOSTIC-EXPORTS.json')
    assert diagnostics['status']=='passed' and len(diagnostics['exports'])==2
    assert {r['tag'] for r in diagnostics['exports']}=={'identity','route'}
    for r in diagnostics['exports']:
        author_folder=export_r2 if r['tag']=='identity' else route_r2
        author_result=load(author_folder/'validation/RESULT.json')
        assert r['exitCode']==0 and r['reviewedOutputByteEqual'] and r['positiveRows']==0
        assert r['inputReferences']==author_result['inputReferences']
        for row in r['inputReferences']:check(Path(row['path']),row)
        assert Path(r['argv'][0]).resolve()==Path('E:/WorkBuddy/resources/vendor/python/python.exe').resolve()
        assert r['argv'][1:4]==['-X','utf8','-B']
        assert Path(r['argv'][4]).resolve()==(ROOT/('scripts/export_music_'+r['tag']+'.py')).resolve()
        assert r['argv'][5:]==[row['path'] for row in r['inputReferences']]
        stdout=INTEGRATION/(r['tag']+'-offline.stdout.json')
        reference=author_folder/'validation/real-export.stdout.json'
        assert stdout.read_bytes()==reference.read_bytes()
        assert sha(stdout)==r['outputSha256'] and stdout.stat().st_size==r['outputBytes']
        assert (INTEGRATION/(r['tag']+'-offline.stderr.txt')).stat().st_size==0
        exported=load(stdout)
        assert exported['rows']==exported['rejected']==[] and not exported['input_partial']
    assert diagnostics['syntheticRows']==0 and diagnostics['runtimeVerified'] is False
    save('OFFLINE-COMPATIBILITY.json',{'realInputs':logs,'realInputBytes':sum(r['bytes'] for r in logs),
         'commands':offline['commands'],'byteIdenticalOutputs':outputs,'diagnosticReceipt':diagnostics,
         'positiveNewTagRuntimeEvidence':False,'exportersReexecuted':False})
    # Metadata/release evidence is separately supplied with final pins, not inferred from generation.
    verify_metadata(pins,current,baseline,generation,gp)
    assert inventory()==current,'Production moved during final independent audit'
    for rel,fixed in pins['files'].items():assert sha(ROOT/rel)==fixed,rel
    for rel,fixed in receipt['files'].items():assert sha(INTEGRATION/rel)==fixed,rel
    save('AUDIT.json',{'status':'passed','productionInputs':len(current),'rootSnapshotFiles':len(root_snapshot),
         'sourcePayloads':9,'javaSources':45,'generatedClasses':197,'actualHostDefinitions':11302,'sdkDefinitions':6270,
         'standardsOpenFindings':0,'specOpenFindings':0,'unexpectedProductionDeltas':0,'productionUnchangedDuringAudit':True,
         'metadataWritten':False,'productionWritten':False,'gitUsed':False,'deviceUsed':False,'networkUsed':False,
         'compilerOrAssemblerRun':False,'unitTestsRun':False,'applicationExecuted':False,'fullApkBuiltByReviewer':False,
         'runtimeVerified':False,'crossAppOemFixed':False,'completeRuntimeReflectionAbiProved':False})
    print(json.dumps(load(OUT/'AUDIT.json'),ensure_ascii=False),flush=True)

if __name__=='__main__':
    try:main()
    except BaseException as error:
        history=load(OUT/'AUDIT-FAILURES.json') if (OUT/'AUDIT-FAILURES.json').exists() else []
        history.append({'type':type(error).__name__,'message':str(error)})
        save('AUDIT-FAILURES.json',history)
        raise
