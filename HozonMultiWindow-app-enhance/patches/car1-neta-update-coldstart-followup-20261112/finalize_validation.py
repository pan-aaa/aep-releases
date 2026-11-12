from pathlib import Path
import ast, hashlib, importlib.util, json, subprocess, sys

OUT=Path(__file__).resolve().parent
PROJECT=OUT/'candidate/project'
def sha(p): return hashlib.sha256(p.read_bytes()).hexdigest()
def write(name,data):
    p=OUT/name; p.parent.mkdir(parents=True,exist_ok=True)
    p.write_text(json.dumps(data,ensure_ascii=False,indent=2)+'\n','utf-8')
def main():
    baseline=json.loads((OUT/'baseline/feature-generation-report.json').read_text('utf-8'))
    reports=sorted((PROJECT/'.work').glob('feature-generation-*/report.json'),key=lambda p:p.stat().st_mtime)
    p=reports[-1]; candidate=json.loads(p.read_text('utf-8'))
    assert candidate['status']=='passed' and candidate['inputsUnchanged'] and candidate['stubInDex'] is False
    assert len(candidate['sources'])==44 and len(candidate['generated'])==194
    assert candidate['installed'] is True
    assert baseline['configuration']['sha256']==candidate['configuration']['sha256']
    assert baseline['tools']==candidate['tools']
    assert baseline['generatorScripts']==candidate['generatorScripts']
    frozen={r['path']:r for r in json.loads((OUT/'baseline/INPUTS.json').read_text('utf-8'))}
    old={r['path']:r for r in baseline['generated']}
    new={r['path']:r for r in candidate['generated']}
    assert set(old)==set(new)
    base_diff=[]; changes=[]
    for path,record in old.items():
        if frozen[path]['sha256']!=record['sha256']: base_diff.append(path)
        if new[path]['sha256']!=record['sha256']: changes.append(path)
    assert not base_diff, 'Frozen generated input differs from Java baseline: '+str(base_diff)
    for record in candidate['generated']:
        assert sha(PROJECT/record['path'])==record['sha256']
    (OUT/'validation/feature-generation-report.json').write_bytes(p.read_bytes())
    # Compile Python syntax without writing bytecode. Exercise strict exporter against existing
    # actual F10 data only; this run has no music_identity v1 rows because V221 lacks this tag.
    ast.parse((OUT/'export_music_identity.py').read_text('utf-8'))
    spec=importlib.util.spec_from_file_location('identity_export',OUT/'export_music_identity.py')
    module=importlib.util.module_from_spec(spec); spec.loader.exec_module(module)
    result=module.export([OUT/'inputs/car1/f10-music-follow.txt'])
    assert result['rows']==[] and result['rejected']==[]
    write('validation/existing-f10-identity-export.json',result)
    commands=[{'report':str(r.relative_to(OUT)).replace('\\','/'),
               'status':json.loads(r.read_text('utf-8')).get('status'),
               'error':json.loads(r.read_text('utf-8')).get('error'),
               'sha256':sha(r)} for r in reports]
    write('validation/generation-attempts.json',commands)
    write('validation/RESULT.json',{
        'status':'static-candidate-passed-runtime-unverified','baselineSources':44,'baselineClasses':194,
        'candidateSources':44,'candidateClasses':194,'generatedClassInventoryUnchanged':True,
        'baselineMatchesFrozenGenerated194':True,'changedGeneratedClasses':changes,
        'changedGeneratedClassCount':len(changes),'configurationAndToolsUnchanged':True,
        'inputsUnchangedDuringFinalGeneration':True,'stubsExcludedFromDex':True,
        'installedIntoIsolatedProjectOnly':True,'schemaExporterSyntaxValid':True,
        'existingF10ExporterRows':0,'existingF10ExporterRejected':0,
        'positiveMusicIdentityRuntimeRowsAvailable':False,
        'noUnitTestsPerAuthorization':True,'noFullApkBuild':True,'noDeviceCommands':True,
        'limitations':['No runtime or in-car acceptance','Missed package broadcasts not covered',
                       'Cross-app/OEM source following not fixed','Root must merge with Car2 and regenerate 45/197'],
        'baselineReportSha256':sha(OUT/'baseline/feature-generation-report.json'),
        'candidateReportSha256':sha(p)})
    print(json.dumps({'sources':44,'classes':194,'changedClasses':len(changes),'status':'static passed / runtime unverified'}))
if __name__=='__main__': main()
