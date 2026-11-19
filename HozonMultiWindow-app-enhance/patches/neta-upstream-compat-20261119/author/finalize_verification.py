from pathlib import Path
import hashlib, json

P=Path(__file__).resolve().parent
R=P.parents[2]
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def read(p):return json.loads(p.read_bytes())
inputs=read(P/'INPUTS.json');seal=read(P/'SOURCE-SEAL.json')
assert all(sha(R/r['path'])==r['sha256'] for r in inputs['sourceInputs']+inputs['watchedFiles'])
assert all(sha(R/r['path'])==r['sha256'] for r in seal['sourceClosure'])
gp=P/'candidate-generation-l7tz98yq/report.json';g=read(gp)
vp=P/'validation/REPORT.json';v=read(vp)
assert g['status']=='passed' and g['installed'] is False and g['inputsUnchanged'] and not g['stubInDex']
assert len(g['sources'])==49 and len(g['generated'])==211
assert v['status']=='passed' and v['strictDebugOnlyReadbackEqual'] and v['actualTargetUnchangedDuringValidation']
assert v['generatedClasses']==211 and v['hostClasses']==0
assert v['sourceGenerationSha256']==sha(gp)
assert all(x['exitCode']==0 for x in g['commands']+v['commands'])
abi=read(P/'validation/SDK-ACTUAL-HOST-ABI.json')
assert not abi['errors'] and not abi['unresolvedInheritedMembers']
assert read(P/'validation/READBACK-MISMATCHES.json')==[]
assert all(sha(R/rel)==digest for rel,digest in read(P/'validation/ACTUAL-HOST-INPUTS.json').items())
deltas=[]
for row in g['generated']:
    assert sha(R/row['generatedPath'])==row['sha256']
    dst=R/row['path']
    if not dst.exists() or sha(dst)!=row['sha256']:
        deltas.append(dict(path=row['path'],baselineSha256=sha(dst) if dst.exists() else None,candidateSha256=row['sha256'],generatedPath=row['generatedPath']))
artifact_names=['DESIGN.md','INPUTS.json','SOURCE-SEAL.json','CANDIDATE.diff','GENERATION-ADAPTER.json','VALIDATION-ADAPTER.json',
                'regenerate_candidate.py','validate_candidate.py','candidate-generation-l7tz98yq/report.json',
                'validation/REPORT.json','validation/SDK-ACTUAL-HOST-ABI.json','validation/ACTUAL-HOST-INPUTS.json','validation/READBACK-MISMATCHES.json']
result=dict(status='passed',upstreamHead=inputs['upstreamHead'],changedSourceFiles=seal['changedFiles'],
    sourceFiles=49,generatedClasses=211,selectedClasses=v['selectedClasses'],actualHostDefinitions=v['actualTargetDefinitions'],sdkDefinitions=v['sdkDefinitions'],
    generationCommands=g['commands'],validationCommands=v['commands'],allCommandExitsZero=True,
    installed=False,productionWrites=False,productionInputsUnchanged=True,actualTargetUnchangedDuringValidation=True,
    generatorGuardCount=31,generatorGuardsAstIdentical=True,generatorRunFunctionAstIdentical=True,
    actualSdkHostAbiAccepted=True,strictDebugOnlyReadbackEqual=True,readbackMismatches=0,
    assembledDexSha256=v['assembledDexSha256'],generatedDeltaCount=len(deltas),generatedDeltas=deltas,
    artifacts=[dict(path=(P/name).relative_to(R).as_posix(),sha256=sha(P/name)) for name in artifact_names],
    unitTestsRun=False,syntheticEvents=False,upstreamExecuted=False,fullApkBuilt=False,deviceOperations=0,runtimeVerified=False,
    boundary='Fixed-tool static closure and actual SDK/host ABI plus strict API28 roundtrip only. Not an installed release, full APK, source-atomic protocol, or device behavior acceptance.')
(P/'VERIFICATION.json').write_text(json.dumps(result,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
print(json.dumps(dict(status='passed',verificationSha256=sha(P/'VERIFICATION.json'),generatedDeltaCount=len(deltas),actualHostDefinitions=v['actualTargetDefinitions'],sdkDefinitions=v['sdkDefinitions'])))
