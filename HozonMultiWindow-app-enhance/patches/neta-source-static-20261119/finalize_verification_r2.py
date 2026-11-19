from pathlib import Path
import hashlib, json

P = Path(__file__).resolve().parent
R = P.parents[1]
G = R / '.work/neta-source-static-20261119/candidate-generation-r2-2e3yexgs'
V = R / '.work/neta-source-static-20261119/validation-r2'
def sha(p): return hashlib.sha256(p.read_bytes()).hexdigest()
def pin(p): return dict(path=p.relative_to(R).as_posix(), bytes=p.stat().st_size, sha256=sha(p))
def load(p): return json.loads(p.read_bytes())
generation = load(G / 'report.json')
validation = load(V / 'REPORT.json')
closure = load(P / 'CLASS-CLOSURE-r2.json')
seal = load(P / 'revisions/r2/SOURCE-SEAL.json')
candidate = load(P / 'CANDIDATE.json')
adapter = load(P / 'GENERATION-ADAPTER-r2.json')
assert generation['status'] == validation['status'] == 'passed'
assert generation['installed'] is False and generation['stubInDex'] is False and generation['inputsUnchanged']
assert validation['candidateNotInstalled'] and validation['strictDebugOnlyReadbackEqual'] and validation['parameterWordChecks']
assert validation['actualTargetUnchangedDuringValidation'] and validation['productionWrites'] is False
assert not validation['unitTestsRun'] and not validation['applicationSimulated'] and not validation['fullApkBuilt']
assert not validation['runtimeVerified'] and validation['deviceOperations'] == 0
assert all(row['exitCode'] == 0 for row in generation['commands'] + validation['commands'])
assert load(V / 'READBACK-MISMATCHES.json') == []
abi = load(V / 'SDK-ACTUAL-HOST-ABI.json')
assert not abi['errors'] and not abi['unresolvedInheritedMembers']
assert sha(P / 'CANDIDATE.json') == sha(P / 'revisions/r2/CANDIDATE.json')
assert all(sha(P / 'revisions/r2' / row['path']) == row['sha256'] for row in seal['files'])
assert all(sha(R / row['candidate']['path']) == row['candidate']['sha256'] for row in candidate['candidateFiles'])
assert all(sha(R / row['path']) == row['sha256'] for row in adapter['productionSourceInputs'])
assert all(sha(R / row['path']) == row['sha256'] for row in generation['sources'])
assert all(sha(R / row['generatedPath']) == row['sha256'] for row in generation['generated'])
assert not (R / 'target/java/com/hozonauto/netahome/dockcard/media/NetaSessionLyrics.java').exists()
assert sha(R / 'scripts/regenerate_features.py') == '0e342581d339d355054b6d896626c75c0d16b9f590218dd24303fdfd603ae260'
assert sha(R / 'patches/strict-app-owner-mainline-20261112/validate_production.py') == 'b122ca2c551d30a6da35022bed962beff722b4d1c1fe938b5d9288ba35257c60'
assert len(generation['sources']) == 49 and len(adapter['productionSourceInputs']) == 48
assert closure['classes'] == validation['selectedClasses'] == len(generation['generated']) == 211
assert closure['changedClasses'] == 14 and closure['newClasses'] == 2 and closure['unchangedClasses'] == 197
paths = [P / name for name in (
    'CANDIDATE.json','CANDIDATE.diff','BASELINE.json','CANDIDATE-DESIGN.md','API-FACTS.md','EXTRACTION.json',
    'IMPLEMENTATION-r2.md','CLASS-CLOSURE-r2.json','GENERATION-ADAPTER-r1.json','GENERATION-ADAPTER-r2.json',
    'VALIDATION-ADAPTER-r2.json','prepare_candidate.py','capture_fourth.py','pin_candidate.py',
    'archive_r1.py','archive_r2.py','prepare_generation.py','regenerate_candidate_r1.py',
    'prepare_generation_r2.py','regenerate_candidate_r2.py','prepare_validation_r2.py','validate_candidate_r2.py',
    'summarize_closure_r2.py','finalize_verification_r2.py','read_smali.py','revisions/r1/SOURCE-SEAL.json','revisions/r2/SOURCE-SEAL.json')]
paths += [G / 'report.json', V / 'REPORT.json', V / 'SDK-ACTUAL-HOST-ABI.json', V / 'ACTUAL-HOST-INPUTS.json',
          V / 'READBACK-MISMATCHES.json', V / 'candidate-host.dex',
          R / '.work/neta-source-static-20261119/candidate-generation-r1-m55ahi90/report.json']
paths += sorted((G / 'logs').glob('*')) + sorted((V / 'logs').glob('*'))
paths += [R / item['path'] for item in generation['dex']]
out = P / 'VERIFICATION-r2.json'
assert not out.exists()
report = dict(schema='neta-session-lyrics-isolated-verification-v1', revision='r2', status='passed',
              sourceSeal=pin(P / 'revisions/r2/SOURCE-SEAL.json'), candidate=pin(P / 'CANDIDATE.json'),
              generation=pin(G / 'report.json'), validation=pin(V / 'REPORT.json'), classClosure=pin(P / 'CLASS-CLOSURE-r2.json'),
              counts=dict(productionSources=48,candidateSources=49,generatedClasses=211,changedRawSmali=14,newClasses=2,unchangedRawSmali=197,
                          actualHostDefinitions=validation['actualTargetDefinitions'],sdkDefinitions=validation['sdkDefinitions'],
                          generationCommands=len(generation['commands']),validationCommands=len(validation['commands']),
                          abiErrors=len(abi['errors']),unresolvedInheritedMembers=len(abi['unresolvedInheritedMembers']),readbackMismatches=0),
              commands=[dict(label=row['label'],exitCode=row['exitCode']) for row in generation['commands'] + validation['commands']],
              changedClasses=[dict(owner=row['owner'],sha256=row['sha256'],productionSha256=row['productionSha256'],new=row['new'])
                              for row in closure['classesByOwner'] if row['changed']],
              sourceAndProductionRechecks=dict(r2ArchiveMatches=True,liveCandidateMatches=True,all48ProductionJavaUnchanged=True,
                  all49CandidateSourceHashesMatch=True,allGeneratedHashesMatch=True,newProductionHelperAbsent=True,
                  actualProductionHostUnchangedDuringValidation=True,originalGeneratorAndProductionValidatorUntouched=True),
              installed=False,productionWrites=False,gitOperations=False,networkOperations=0,deviceOperations=0,
              unitTestsRun=False,applicationSimulated=False,fullApkBuilt=False,runtimeVerified=False,
              familyAllowlisting=False,parameterWordChecks=True,actualSdkAndHostMemberResolution=True,strictDebugOnlyReadbackEqual=True,
              artifacts=[pin(p) for p in paths],
              boundary='Isolated candidate static compilation, complete class closure, actual SDK/host ABI and strict API28 union roundtrip only. Not a full APK build, production installation or device/runtime acceptance. No upstream revision/atomicity/ABA proof; no historical 0.0.10 comparison or old failure root-cause claim.')
out.write_text(json.dumps(report,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
print(json.dumps(dict(verification=pin(out),counts=report['counts'],generation=report['generation'],validation=report['validation'])))
