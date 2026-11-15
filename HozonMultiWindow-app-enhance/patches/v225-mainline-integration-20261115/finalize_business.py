"""Bind actual production generation and static verification; never approve or build."""
from pathlib import Path
import hashlib
import json
import sys

P = Path(__file__).resolve().parent
R = P.parents[1]
GENERATION = '.work/feature-generation-ka_x46ao/report.json'
GENERATION_SHA = '974eae827d59f789f7bcf9c391d9b2444b3df4573aa54fbace7c23518c3f843f'


def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def read(path):
    return json.loads(path.read_bytes())


def save(name, value):
    with (P / name).open('x', encoding='utf-8', newline='\n') as stream:
        json.dump(value, stream, ensure_ascii=False, indent=2)
        stream.write('\n')


def pin(path):
    return dict(path=path.relative_to(R).as_posix(), sha256=sha(path))


assert Path.cwd().resolve() == R
assert Path(sys.executable).resolve() == Path('E:/WorkBuddy/resources/vendor/python/python.exe').resolve()
assert not sys.flags.optimize and sys.dont_write_bytecode
assert not (P / 'V225-METADATA-BINDING.json').exists()
gp = R / GENERATION
assert sha(gp) == GENERATION_SHA
generation = read(gp)
assert generation['status'] == 'passed' and generation['installed'] is True
assert generation['inputsUnchanged'] is True and generation['stubInDex'] is False
validation_path = P / 'validation-candidate/REPORT.json'
validation = read(validation_path)
assert validation['status'] == 'passed' and validation['sourceGenerationSha256'] == GENERATION_SHA
assert validation['generatedClasses'] == validation['selectedClasses'] == len(generation['generated'])
assert validation['strictDebugOnlyReadbackEqual'] is True
assert validation['actualTargetUnchangedDuringValidation'] is True
assert validation['sdkDefinitions'] == 6270
assert len(validation['commands']) == 5 and all(row['exitCode'] == 0 for row in validation['commands'])
assert {row['label'] for row in validation['commands']} == {
    'compile-drivers', 'assemble-selected-union-api28', 'readback-selected-union',
    'compile-locals-reader', 'readback-host-locals'}
assert read(P / 'validation-candidate/READBACK-MISMATCHES.json') == []
abi = read(P / 'validation-candidate/SDK-ACTUAL-HOST-ABI.json')
assert abi['errors'] == abi['unresolvedInheritedMembers'] == []
assert sha(P / 'validation-candidate/candidate-host.dex') == validation['assembledDexSha256']
hosts = read(P / 'validation-candidate/ACTUAL-HOST-INPUTS.json')
assert hosts and len(hosts) == validation['actualTargetDefinitions']
for relative, digest in hosts.items():
    assert sha(R / relative) == digest, relative

application = read(P / 'APPLICATION.json')
contract = read(P / 'APPLICATION-CONTRACT.json')
assert application['productionApplied'] and not application['reviewed']
assert application['contractSha256'] == sha(P / 'APPLICATION-CONTRACT.json')
for row in contract['files']:
    path = R / row['path']
    assert path.stat().st_size == row['after']['bytes'] and sha(path) == row['after']['sha256']
    assert sha(R / row['source']) == row['after']['sha256']
for row in generation['sources'] + generation['generated']:
    assert sha(R / row['path']) == row['sha256'], row['path']
frozen = read(R / 'patches/v224-release-freeze-20261113/FREEZE.json')['inputs']
permitted = {row['path'] for row in contract['files']}
permitted.update(row['path'] for row in generation['generated'])
permitted.add('metadata/release-plan.json')
for relative, digest in frozen.items():
    if relative not in permitted:
        assert sha(R / relative) == digest, relative
assert sha(R / 'metadata/release-plan.json') == contract['unreviewedPlanSha256']
assert read(R / 'metadata/release-plan.json')['reviewed'] is False

sys.path.insert(0, str(R / 'scripts'))
from reverify_release import inventory
actual_inputs = inventory()
new_inputs = set(actual_inputs) - frozen.keys()
assert new_inputs <= permitted, sorted(new_inputs - permitted)
assert not frozen.keys() - actual_inputs.keys()
paths = {row['path'] for row in generation['sources'] + generation['generated']}
paths.add(generation['configuration']['path'])
paths.update(generation['generatorScripts'])
paths.update(row['path'] for row in generation['hostContracts'])
paths.update(row['path'] for row in contract['files'] if not row['path'].startswith('docs/'))
paths.update(['metadata/release-plan.json', 'metadata/aep.json', 'metadata/local-tools.json',
              'scripts/build_release.py', 'scripts/export_oem_package.py',
              'scripts/verify_release.py', 'scripts/reverify_release.py'])
assert paths <= actual_inputs.keys()
snapshot = {relative: dict(bytes=(R / relative).stat().st_size, sha256=sha(R / relative))
            for relative in sorted(paths)}
save('PRODUCTION-SNAPSHOT.json', snapshot)
save('GENERATION.json', dict(report=GENERATION, sha256=GENERATION_SHA,
    status='passed', installed=True, sources=len(generation['sources']),
    generatedClasses=len(generation['generated']), productionGeneratorExecutions=1,
    generatorScriptSha256=sha(R / 'scripts/regenerate_features.py'),
    fullApkBuilt=False, runtimeVerified=False))

evidence_paths = [P / name for name in ['APPLICATION.json', 'APPLICATION-CONTRACT.json',
    'GENERATION.json', 'FORMAL-REVIEW-RECEPTION.json', 'APPLICATION-AUDIT-RECEPTION.json',
    'BUILDER-CODE-RECEPTION.json', 'PRODUCTION-VALIDATION-DRIVER.json', 'ACCEPTANCE-STATUS.md']]
evidence_paths += [R / 'patches/v225-mainline-application-audit-20261115/RESULT.json',
    R / 'patches/v225-existing-behavior-evidence-20261115/RESULT.json',
    R / 'patches/v225-existing-behavior-evidence-20261115/ACCEPTANCE.md',
    R / 'patches/coldstart-combined-mainline-prep-20261115/SEAL.json',
    R / 'patches/cross-app-authority-isolation-20261115/SEAL.json',
    R / 'patches/v225-album-tie-resolution-20261115-r2/SEAL.json']
for axis in ('standards', 'spec'):
    evidence_paths += [R / f'patches/v225-independent-{axis}-20261115/CROSS-APP-REVIEW.json',
        R / f'patches/v225-album-implementation-{axis}-20261115-r2/RESULT.json']
evidence_paths += [R / 'patches/v225-album-implementation-standards-20261115/BUILDER-CODE-REVIEW.json',
    R / 'patches/v225-album-implementation-spec-20261115-r2/BUILDER-CODE-REVIEW.json']
evidence_paths += [R / row['path'] for row in contract['files'] if row['path'].startswith('docs/')]
save('INTEGRATION-VERIFICATION.json', dict(
    status='v225-unified-production-static-verified-awaiting-release-review',
    generationReport=GENERATION, generationSha256=GENERATION_SHA,
    javaSources=len(generation['sources']), generatedClasses=len(generation['generated']),
    actualHostDefinitions=len(hosts), sdkDefinitions=validation['sdkDefinitions'],
    assembledDexSha256=validation['assembledDexSha256'],
    productionSnapshotFiles=len(snapshot), frozenBaselineFilesVerified=len(frozen),
    fullProductionInputs=len(actual_inputs), newProductionInputs=sorted(new_inputs),
    reviewedSourcesAndGeneratedByteEqual=True, shippingFilesByteEqual=True,
    legacyExportEvidence='Reviewed r2 real-log proof reused by exact shipping script hashes; no repeat replay.',
    newV9RuntimeSamples=0, runtimeVerified=False, releaseApproved=False,
    fullBuildStarted=False, unitTestsRun=False, simulatedRows=False, deviceOperations=0))
evidence_paths.append(P / 'INTEGRATION-VERIFICATION.json')
assert len(evidence_paths) == len(set(evidence_paths))
evidence = [pin(path) for path in evidence_paths]
binding = dict(scope='v225-metadata-candidate-inputs',
    sourceThreadId='01a1de30-b0e5-7c60-a4f1-314b6aa48cb0', revision='V2.0.25',
    businessInputsFinalized=True, productionReviewed=False,
    generation=pin(gp), validation=pin(validation_path), sourceSnapshot=pin(P / 'PRODUCTION-SNAPSHOT.json'),
    actualHostInputs=pin(P / 'validation-candidate/ACTUAL-HOST-INPUTS.json'),
    abi=pin(P / 'validation-candidate/SDK-ACTUAL-HOST-ABI.json'),
    readbackMismatches=pin(P / 'validation-candidate/READBACK-MISMATCHES.json'),
    evidence=evidence, trustedPreimages={})
save('V225-METADATA-BINDING.json', binding)
parameters = dict(scope='v225-release-preparation-parameters',
    sourceThreadId=binding['sourceThreadId'], revision=binding['revision'],
    businessBinding=pin(P / 'V225-METADATA-BINDING.json'),
    metadataPreimages={name: sha(R / name) for name in ('metadata/release-plan.json', 'metadata/aep.json')},
    integrationDirectory=P.relative_to(R).as_posix(),
    reviewDirectory='patches/v225-production-independent-review-20261115',
    materializedDirectory='patches/v225-release-preparation-20261115/materialized',
    reviewScope='v225-unified-production-and-metadata-independent-review',
    descriptionPrefix=pin(P / 'AEP-DESCRIPTION-PREFIX.txt'), requiredEvidence=evidence,
    # FIELDS, RESULTS and parse_line define the executable numeric schema in this file.
    # The readable docs schema is separately pinned in evidence; docs are outside release inventory.
    delegateInputs=dict(musicDelegateSchema=pin(R / 'scripts/export_delegate.py'),
                        musicDelegateExporter=pin(R / 'scripts/export_delegate.py')))
save('ROOT-PARAMETERS.json', parameters)
assert inventory() == actual_inputs
print(json.dumps(dict(status='pinned-unapproved-business-inputs',
    rootParameters=pin(P / 'ROOT-PARAMETERS.json'), businessBinding=pin(P / 'V225-METADATA-BINDING.json'),
    sources=len(generation['sources']), generatedClasses=len(generation['generated']),
    hostDefinitions=len(hosts), snapshotFiles=len(snapshot), runtimeVerified=False)), flush=True)
