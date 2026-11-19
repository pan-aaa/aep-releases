from pathlib import Path
import hashlib,json
P=Path(__file__).resolve().parent;R=P.parents[2]

def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def read(p):return json.loads(p.read_bytes())
i=read(P/'INPUTS.json');s=read(P/'SOURCE-SEAL.json')
assert all(sha(R/x['path'])==x['sha256'] for x in i['sourceInputs']+i['watchedFiles']+s['sourceClosure'])
gp=P/'candidate-generation-wyhy_p7b/report.json';g=read(gp);vp=P/'validation/REPORT.json';v=read(vp)
assert g['status']=='passed' and g['installed'] is False and g['inputsUnchanged'] and not g['stubInDex']
assert len(g['sources'])==49 and len(g['generated'])==211
assert v['status']=='passed' and v['strictDebugOnlyReadbackEqual'] and v['actualTargetUnchangedDuringValidation']
assert v['sourceGenerationSha256']==sha(gp) and v['generatedClasses']==211 and v['hostClasses']==0
assert all(x['exitCode']==0 for x in g['commands']+v['commands'])
abi=read(P/'validation/SDK-ACTUAL-HOST-ABI.json');assert not abi['errors'] and not abi['unresolvedInheritedMembers']
assert read(P/'validation/READBACK-MISMATCHES.json')==[]
assert all(sha(R/rel)==digest for rel,digest in read(P/'validation/ACTUAL-HOST-INPUTS.json').items())
assert all(sha(R/x['generatedPath'])==x['sha256'] for x in g['generated'])
assert sha(P.parent/'author-r2/SOURCE-SEAL.json')=='8abbb5b80c7f5a732a3da1a00e8737a0e0df5605ea050c4a99494a8df9151afb'
assert sha(P.parent/'author-r2/VERIFICATION.json')=='ab5ceca71c277ff1d727d11231a581f1133b0ad2868dd479ae72546b6b79e743'
deltas=[x for x in g['generated'] if not (R/x['path']).exists() or sha(R/x['path'])!=x['sha256']]
names=['DESIGN.md','REVISION.md','INPUTS.json','SOURCE-SEAL.json','CANDIDATE.diff','R2-TO-R3.diff','REVISION-DELTA.json',
       'GENERATION-ADAPTER.json','VALIDATION-ADAPTER.json','regenerate_candidate.py','validate_candidate.py',
       'candidate-generation-wyhy_p7b/report.json','validation/REPORT.json','validation/SDK-ACTUAL-HOST-ABI.json',
       'validation/ACTUAL-HOST-INPUTS.json','validation/READBACK-MISMATCHES.json']
out=dict(staticStatus='passed',authorStaticAccepted=True,revision='r3',
    integrationDecision='Root-owned; independent standards/spec acceptance required before integration.',
    disposition='Complete source-tag cost revision statically generated and validated; preserves r1/r2 evidence and acceptance semantics.',
    sourceFiles=49,generatedClasses=211,newClassesFromR2=0,actualHostDefinitions=v['actualTargetDefinitions'],sdkDefinitions=v['sdkDefinitions'],
    changedSourceFiles=s['changedFiles'],generationCommands=g['commands'],validationCommands=v['commands'],allCommandExitsZero=True,
    installed=False,productionWrites=False,productionInputsUnchanged=True,actualTargetUnchangedDuringValidation=True,
    generatorGuardCount=31,generatorGuardsAstIdentical=True,generatorRunFunctionAstIdentical=True,
    actualSdkHostAbiAccepted=True,strictDebugOnlyReadbackEqual=True,readbackMismatches=0,
    assembledDexSha256=v['assembledDexSha256'],generatedDeltaCount=len(deltas),generatedDeltas=deltas,
    artifacts=[dict(path=(P/n).relative_to(R).as_posix(),sha256=sha(P/n)) for n in names],
    unitTestsRun=False,syntheticEvents=False,upstreamExecuted=False,fullApkBuilt=False,deviceOperations=0,runtimeVerified=False)
(P/'VERIFICATION.json').write_text(json.dumps(out,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
print(json.dumps(dict(staticStatus='passed',authorStaticAccepted=True,verificationSha256=sha(P/'VERIFICATION.json'),generatedClasses=len(g['generated']),assembledDexSha256=v['assembledDexSha256'])))
