"""Pin completed production verification and inputs for V224 metadata preparation."""
import hashlib
import json
from pathlib import Path

P = Path(__file__).resolve().parent
R = P.parents[1]
sha = lambda path: hashlib.sha256(path.read_bytes()).hexdigest()
read = lambda path: json.loads(path.read_bytes())
save = lambda path, row: path.write_text(json.dumps(row, ensure_ascii=False, indent=2) + '\n', encoding='utf-8')
assert not (P / 'V224-METADATA-BINDING.json').exists()
applied = read(P / 'APPLICATION.json')
generation_receipt = read(P / 'GENERATION.json')
gp = R / generation_receipt['report']
assert sha(gp) == generation_receipt['sha256']
generation = read(gp)
assert generation['status'] == 'passed' and generation['installed'] and generation['inputsUnchanged']
assert not generation['stubInDex'] and len(generation['sources']) == 46 and len(generation['generated']) == 205
validation = read(P / 'validation-candidate/REPORT.json')
assert validation['status'] == 'passed' and validation['selectedClasses'] == 205
assert validation['sourceGenerationSha256'] == sha(gp)
assert validation['strictDebugOnlyReadbackEqual'] and validation['actualTargetUnchangedDuringValidation']
assert len(validation['commands']) == 5 and all(row['exitCode'] == 0 for row in validation['commands'])
assert validation['assembledDexSha256'] == '287369c32c7abd8399cee0825d6c9e088077b3f0d7837a3ecd6c1f19a04e935f'
assert read(P / 'validation-candidate/READBACK-MISMATCHES.json') == []
abi = read(P / 'validation-candidate/SDK-ACTUAL-HOST-ABI.json')
assert not abi['errors'] and not abi['unresolvedInheritedMembers']
assert (P / 'REAL-OLD-LOG-EXPORT.json').read_bytes() == (R / 'patches/cross-app-oem-package-diagnostics-r3-20261113/REAL-OLD-LOG-EXPORT.json').read_bytes()
paths = set()
changes = {row['path'] for row in applied['files']}
generated = {row['path'] for row in generation['generated']}
for relative, row in read(R / 'patches/music-route-mainline-root-20261113/PRODUCTION-SNAPSHOT.json').items():
    if relative not in changes and relative not in generated and relative != 'metadata/release-plan.json':
        assert sha(R / relative) == row['sha256'], relative
    paths.add(relative)
for row in applied['files']:
    assert sha(R / row['path']) == row['afterSha256'], row['path']
    paths.add(row['path'])
for row in generation['sources'] + generation['generated']:
    assert sha(R / row['path']) == row['sha256'], row['path']
    paths.add(row['path'])
for relative, digest in read(P / 'validation-candidate/ACTUAL-HOST-INPUTS.json').items():
    assert sha(R / relative) == digest, relative
paths.add('scripts/build_release.py')
assert sha(R / 'scripts/build_release.py') == '915a9dc1d2d0b19601e3cb4b3d6bc7a924259a27018e2ffe5a3e4b3265284f49'
assert not read(R / 'metadata/release-plan.json')['reviewed']
snapshot = {relative: dict(sha256=sha(R / relative), bytes=(R / relative).stat().st_size) for relative in sorted(paths)}
save(P / 'PRODUCTION-SNAPSHOT.json', snapshot)
receipt = dict(status='oem-package-diagnostics-production-static-verified-awaiting-release-review',
               generationReport=gp.relative_to(R).as_posix(), generationSha256=sha(gp),
               javaSources=46, generatedClasses=205, productionSnapshotFiles=len(snapshot),
               actualHostDefinitions=validation['actualTargetDefinitions'], sdkDefinitions=validation['sdkDefinitions'],
               assembledDexSha256=validation['assembledDexSha256'],
               files={relative: sha(P / relative) for relative in ['APPLICATION.json', 'GENERATION.json',
                      'PRODUCTION-SNAPSHOT.json', 'REAL-OLD-LOG-EXPORT.json',
                      'validation-candidate/REPORT.json', 'validation-candidate/ACTUAL-HOST-INPUTS.json',
                      'validation-candidate/SDK-ACTUAL-HOST-ABI.json', 'validation-candidate/READBACK-MISMATCHES.json']},
               runtimeVerified=False, positiveDiagnosticRowsVerified=False, businessCrossAppSwitchFixed=False,
               releaseApproved=False, fullBuildStarted=False)
save(P / 'INTEGRATION-VERIFICATION.json', receipt)
pin = lambda path: dict(path=path.relative_to(R).as_posix(), sha256=sha(path))
required = read(R / 'patches/v224-release-preparation-20261113/INPUTS.json')['requiredEvidence']
evidence = [R / relative for relative in required] + [P / 'INTEGRATION-VERIFICATION.json', P / 'REAL-OLD-LOG-EXPORT.json']
binding = dict(scope='v224-metadata-candidate-inputs', sourceThreadId='01a1b16b-8c6a-7ee3-92f2-d395f939e163',
               revision='V2.0.24', businessInputsFinalized=True, productionReviewed=False,
               generation=pin(gp), validation=pin(P / 'validation-candidate/REPORT.json'),
               sourceSnapshot=pin(P / 'PRODUCTION-SNAPSHOT.json'),
               actualHostInputs=pin(P / 'validation-candidate/ACTUAL-HOST-INPUTS.json'),
               abi=pin(P / 'validation-candidate/SDK-ACTUAL-HOST-ABI.json'),
               readbackMismatches=pin(P / 'validation-candidate/READBACK-MISMATCHES.json'),
               evidence=[pin(path) for path in evidence], trustedPreimages={})
destination = P / 'V224-METADATA-BINDING.json'
save(destination, binding)
print(json.dumps(dict(binding=pin(destination), receipt=pin(P / 'INTEGRATION-VERIFICATION.json'), snapshotFiles=len(snapshot))), flush=True)
