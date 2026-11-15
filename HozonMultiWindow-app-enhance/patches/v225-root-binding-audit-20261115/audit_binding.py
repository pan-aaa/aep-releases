"""Read actual fixed inputs; never import or execute the reviewed root scripts."""
from pathlib import Path
import ast
import hashlib
import json

P = Path(__file__).resolve().parent
R = P.parents[1]
I = R / 'patches/v225-mainline-integration-20261115'
BOUND = {}

def digest(data):
    return hashlib.sha256(data).hexdigest()

def read(path):
    data = path.read_bytes()
    rel = path.relative_to(R).as_posix()
    row = dict(bytes=len(data), sha256=digest(data))
    if rel in BOUND:
        assert BOUND[rel] == row, 'Drift during audit: ' + rel
    BOUND[rel] = row
    return data

def info(path):
    read(path)
    return BOUND[path.relative_to(R).as_posix()]

def load(path):
    return json.loads(read(path))

def save(name, value):
    with (P / name).open('x', encoding='utf-8', newline='\n') as stream:
        json.dump(value, stream, ensure_ascii=False, indent=2)
        stream.write('\n')

reviewed = {}
for name in ('finalize_business.py', 'apply_metadata.py', 'prepare_final_review.py'):
    data = read(I / name)
    ast.parse(data, filename=name)
    reviewed[name] = info(I / name)
comparison = info(R / 'docs/media-v225-v224-comparison.md')
for name in ('V225-METADATA-BINDING.json', 'ROOT-PARAMETERS.json', 'METADATA-APPLICATION.json',
             'metadata-before', 'PRODUCTION-SNAPSHOT.json', 'FINAL-REVIEW-PINS.json'):
    assert not (I / name).exists(), 'Reviewed operation already started: ' + name

generation_path = R / '.work/feature-generation-ka_x46ao/report.json'
generation_sha = '974eae827d59f789f7bcf9c391d9b2444b3df4573aa54fbace7c23518c3f843f'
g = load(generation_path)
assert info(generation_path)['sha256'] == generation_sha
assert g['status'] == 'passed' and g['installed'] is True and g['inputsUnchanged'] is True and g['stubInDex'] is False
assert len(g['sources']) == 47 and len(g['generated']) == 207
assert all(row['exitCode'] == 0 for row in g['commands'])
assert not g['closure']['unresolvedClasses'] and not g['staticChecks']['errors']
for row in g['sources'] + g['generated'] + g['hostContracts'] + g['compileOnlyStubs']:
    assert info(R / row['path'])['sha256'] == row['sha256'], row['path']
for row in g['generated']:
    assert info(R / row['generatedPath'])['sha256'] == row['sha256']
for rel, expected in g['generatorScripts'].items():
    assert info(R / rel)['sha256'] == expected
assert info(R / g['configuration']['path'])['sha256'] == g['configuration']['sha256']
for row in g['classInputs']:
    assert info(generation_path.parent / row['path'])['sha256'] == row['sha256']
for row in g['dex']:
    assert info(R / row['path'])['sha256'] == row['sha256']

candidate_g = load(R / 'patches/v225-album-tie-resolution-20261115/candidate/project/.work/feature-generation-mztb34hh/report.json')
assert {row['path']: row['sha256'] for row in g['sources']} == {row['path']: row['sha256'] for row in candidate_g['sources']}
assert {row['class']: row['sha256'] for row in g['generated']} == {row['class']: row['sha256'] for row in candidate_g['generated']}
validation_path = I / 'validation-candidate/REPORT.json'
v = load(validation_path)
assert v['status'] == 'passed' and v['sourceGenerationSha256'] == generation_sha
assert v['selectedClasses'] == v['generatedClasses'] == 207
assert v['actualTargetDefinitions'] == 11312 and v['sdkDefinitions'] == 6270
assert v['strictDebugOnlyReadbackEqual'] is True and v['actualTargetUnchangedDuringValidation'] is True
assert len(v['commands']) == 5 and all(row['exitCode'] == 0 for row in v['commands'])
assert {row['label'] for row in v['commands']} == {'compile-drivers', 'assemble-selected-union-api28',
    'readback-selected-union', 'compile-locals-reader', 'readback-host-locals'}
assert load(I / 'validation-candidate/READBACK-MISMATCHES.json') == []
abi = load(I / 'validation-candidate/SDK-ACTUAL-HOST-ABI.json')
assert abi['errors'] == abi['unresolvedInheritedMembers'] == []
assert info(I / 'validation-candidate/candidate-host.dex')['sha256'] == v['assembledDexSha256']
hosts = load(I / 'validation-candidate/ACTUAL-HOST-INPUTS.json')
assert len(hosts) == 11312

# Reproduce the documented release inventory scope independently, without imports.
actual = {}
decoded = R / 'target/decoded'
for path in sorted(decoded.rglob('*')):
    rel_parts = path.relative_to(decoded).parts
    if path.is_file() and not any(x in {'build', 'dist', '__pycache__'} for x in rel_parts):
        actual[path.relative_to(R).as_posix()] = info(path)['sha256']
for root, pattern in (('target/java', '*.java'), ('scripts', '*.py'), ('metadata', '*.json')):
    for path in sorted((R / root).rglob(pattern)):
        actual[path.relative_to(R).as_posix()] = info(path)['sha256']
actual = dict(sorted(actual.items()))
actual_hosts = {rel: value for rel, value in actual.items() if rel.startswith('target/decoded/smali') and rel.endswith('.smali')}
assert actual_hosts == hosts
for rel, expected in hosts.items():
    assert actual[rel] == expected

application = load(I / 'APPLICATION.json')
contract = load(I / 'APPLICATION-CONTRACT.json')
assert application['productionApplied'] is True and application['reviewed'] is False
assert application['contractSha256'] == info(I / 'APPLICATION-CONTRACT.json')['sha256']
for row in contract['files']:
    assert info(R / row['path']) == row['after']
    assert info(R / row['source']) == row['after']
freeze = load(R / 'patches/v224-release-freeze-20261113/FREEZE.json')
assert info(R / 'patches/v224-release-freeze-20261113/FREEZE.json')['sha256'] == '9bfb792f48858e56a2e04524f50625b503f89a4d15384ee15acbbd4f6ab363a5'
frozen = freeze['inputs']
permitted = {row['path'] for row in contract['files']}
permitted.update(row['path'] for row in g['generated'])
permitted.add('metadata/release-plan.json')
changed = {rel for rel, expected in frozen.items() if actual.get(rel) != expected}
assert changed <= permitted
assert not frozen.keys() - actual.keys()
new = actual.keys() - frozen.keys()
assert new <= permitted
unchanged = set(frozen) - permitted
for rel in unchanged:
    assert actual[rel] == frozen[rel]
assert info(R / 'metadata/release-plan.json')['sha256'] == contract['unreviewedPlanSha256']
plan = load(R / 'metadata/release-plan.json')
aep = load(R / 'metadata/aep.json')
assert plan['reviewed'] is False and plan['enhancementRevision'] == 'V2.0.24'
assert len(plan['allowedChanges']) == 246
assert aep['description'].splitlines()[:2] == ['V1.3.1', '【增强修订】V2.0.24（OEM包关联诊断与发行资源环境）']

snapshot_paths = {row['path'] for row in g['sources'] + g['generated']}
snapshot_paths.add(g['configuration']['path'])
snapshot_paths.update(g['generatorScripts'])
snapshot_paths.update(row['path'] for row in g['hostContracts'])
snapshot_paths.update(row['path'] for row in contract['files'] if not row['path'].startswith('docs/'))
snapshot_paths.update(['metadata/release-plan.json', 'metadata/aep.json', 'metadata/local-tools.json',
    'scripts/build_release.py', 'scripts/export_oem_package.py', 'scripts/verify_release.py', 'scripts/reverify_release.py'])
assert snapshot_paths <= actual.keys()
assert 'scripts/export_delegate.py' in snapshot_paths
assert 'docs/music-delegate-schema.md' not in snapshot_paths
# The delegate schema is explicitly pinned as evidence and delegateInputs by the root script.
for name in ('scripts/build_release.py', 'scripts/export_oem_package.py', 'scripts/release_contract.py',
             'scripts/reverify_release.py', 'scripts/verify_release.py'):
    assert actual[name] == frozen[name]
assert actual['scripts/build_release.py'] == '915a9dc1d2d0b19601e3cb4b3d6bc7a924259a27018e2ffe5a3e4b3265284f49'
assert actual['scripts/export_oem_package.py'] == 'e17263b32a2b4ede5547c6ea6e300a245c418134946a8f1aed3c9eba28e6e605'

for name in ('APPLICATION-AUDIT-RECEPTION.json', 'FORMAL-REVIEW-RECEPTION.json', 'BUILDER-CODE-RECEPTION.json',
             'PRODUCTION-VALIDATION-DRIVER.json', 'ACCEPTANCE-STATUS.md', 'AEP-DESCRIPTION-PREFIX.txt'):
    read(I / name)
for rel in ('patches/v225-mainline-application-audit-20261115/RESULT.json',
            'patches/v225-existing-behavior-evidence-20261115/RESULT.json',
            'patches/v225-existing-behavior-evidence-20261115/ACCEPTANCE.md',
            'patches/v225-album-implementation-standards-20261115-r2/RESULT.json',
            'patches/v225-album-implementation-spec-20261115-r2/RESULT.json',
            'patches/v224-final-reception-root-20261114/FINAL-RECEPTION.json',
            'patches/v225-release-preparation-20261115/prepare_metadata_candidate.py',
            'patches/v225-release-preparation-20261115/_v225_inputs.py'):
    read(R / rel)
final_v224 = load(R / 'patches/v224-final-reception-root-20261114/FINAL-RECEPTION.json')
assert info(R / 'patches/v224-final-reception-root-20261114/FINAL-RECEPTION.json')['sha256'] == '4c3dddcf6f3ac04c9f9af7077f88523b795535892a5ef254245faf0a796e0ae3'

for rel, expected in BOUND.items():
    path = R / rel
    assert path.stat().st_size == expected['bytes'] and digest(path.read_bytes()) == expected['sha256'], 'Final input drift: ' + rel
save('BOUND-INPUTS.json', BOUND)
save('STATIC-VERIFICATION.json', dict(
    status='actual-current-inputs-matched-root-scripts-not-executed', reviewedScripts=reviewed,
    comparison=comparison, generationSha256=generation_sha, generationSources=47, generatedClasses=207,
    sourcesAndGeneratedEqualReviewedCandidate=True, actualHostDefinitions=11312, sdkDefinitions=6270,
    completeActualHostInventoryMatched=True, fiveRecordedCommandExitsZero=True,
    strictReadbackMismatches=[], abiErrors=[], unresolvedInheritedMembers=[],
    actualReleaseInventoryFiles=len(actual), frozenBaselineFiles=len(frozen),
    unchangedFrozenFilesMatched=len(unchanged), permittedExistingChanges=sorted(changed),
    newProductionInputs=sorted(new), unauthorizedChanges=[], deletions=[],
    prospectiveBusinessSnapshotFiles=len(snapshot_paths),
    metadataPreimages={rel:actual[rel] for rel in ('metadata/release-plan.json', 'metadata/aep.json')},
    originalReleaseToolsUnchanged=True, oldPlanRevision='V2.0.24', oldPlanReviewed=False,
    materializedMetadataNotYetPresent=not (R / 'patches/v225-release-preparation-20261115/materialized').exists(),
    boundInputs=len(BOUND), allBoundInputsRehashedAtFinish=True,
    reviewedScriptsExecuted=False, unitTestsRun=False, simulatedRows=False, productionWrites=False,
    deviceOperations=0, gitWrites=False, runtimeVerified=False, wholeReleaseApproved=False))
print(json.dumps(dict(status='matched', reviewedScripts=reviewed, inventoryFiles=len(actual),
    changedFrozenFiles=len(changed), newInputs=len(new), boundInputs=len(BOUND))))
