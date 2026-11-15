"""Independent actual-file static audit; no build, device, replay, approval or production write."""
from pathlib import Path
import argparse
import ast
import hashlib
import json
import re
import sys
import traceback

P = Path(__file__).resolve().parent
R = P.parents[1]
I = R / 'patches/v225-mainline-integration-20261115'
C = R / 'patches/v225-release-preparation-20261115/materialized'
F = R / 'patches/v225-release-freeze-20261115'
BOUND = {}

def digest(data):
    return hashlib.sha256(data).hexdigest()

def read(path):
    data = path.read_bytes()
    name = path.relative_to(R).as_posix()
    actual = dict(bytes=len(data), sha256=digest(data))
    if name in BOUND:
        assert BOUND[name] == actual, 'Evidence drift: ' + name
    BOUND[name] = actual
    return data

def info(path):
    read(path)
    return BOUND[path.relative_to(R).as_posix()]

def load(path):
    return json.loads(read(path))

def save(folder, name, value):
    with (folder / name).open('x', encoding='utf-8', newline='\n') as stream:
        json.dump(value, stream, ensure_ascii=False, indent=2)
        stream.write('\n')

def bound(row):
    assert set(row) == {'path', 'sha256'}
    path = R / row['path']
    assert path.resolve().is_relative_to(R.resolve())
    assert info(path)['sha256'] == row['sha256'], row['path']
    return path

def manifest(folder):
    seal = load(folder / 'SEAL.json')
    assert info(folder / 'MANIFEST.json')['sha256'] == seal['manifestSha256']
    assert info(folder / 'RESULT.json')['sha256'] == seal['resultSha256']
    values = load(folder / 'MANIFEST.json')['files']
    assert len(values) == seal['files']
    count_bytes = 0
    for name, row in values.items():
        path = folder / name
        assert path.resolve().is_relative_to(folder.resolve())
        assert info(path) == row, str(path)
        count_bytes += row['bytes']
    assert count_bytes == seal['bytes']
    return dict(path=folder.relative_to(R).as_posix(), files=len(values), bytes=count_bytes,
        sealSha256=info(folder / 'SEAL.json')['sha256'])

def run(out, expected_pins):
    assert Path.cwd().resolve() == R
    assert not sys.flags.optimize and sys.dont_write_bytecode
    assert Path(sys.executable).resolve() == Path('E:/WorkBuddy/resources/vendor/python/python.exe').resolve()
    pins_bytes = read(I / 'FINAL-REVIEW-PINS.json')
    assert digest(pins_bytes) == expected_pins
    pins = json.loads(pins_bytes)
    assert pins['fixedProductionReady'] is True
    assert pins['reviewScope'] == 'v225-unified-production-and-metadata-independent-review'
    assert pins['sourceThreadId'] == '01a1de30-b0e5-7c60-a4f1-314b6aa48cb0'
    for name, expected in pins['files'].items():
        assert info(R / name)['sha256'] == expected, name
    for key in ('runtimeVerified', 'crossAppOemFixed', 'releaseApproved'):
        assert pins[key] is False

    sys.path[:0] = [str(R / 'scripts'), str(R / '.tools/app-enhance/scripts')]
    from reverify_release import inventory
    from release_contract import (load_plan, verify_versions, check_changes, check_feature_generation,
        check_historical_hosts, file_map, method_delta, outside_methods)
    from snapshot_log_methods import parse_methods
    from aep_runtime import canonical_smali
    before = inventory()
    final_inputs = load(I / 'FINAL-RELEASE-INPUTS.json')
    assert before == final_inputs
    for name, expected in before.items():
        assert info(R / name)['sha256'] == expected

    parameters = load(I / 'ROOT-PARAMETERS.json')
    assert info(I / 'ROOT-PARAMETERS.json')['sha256'] == '5877fc857953b8ba3fdc9af9ceead10b5cf5c1be3f55587c74605255f1dfbed8'
    binding = load(bound(parameters['businessBinding']))
    assert parameters['businessBinding']['sha256'] == 'aadaf9cab55754b58cdd71031c3c8b858ccbfb662c332284afa53af8388db61e'
    assert binding['businessInputsFinalized'] is True and binding['productionReviewed'] is False
    for key in ('generation', 'validation', 'sourceSnapshot', 'actualHostInputs', 'abi', 'readbackMismatches'):
        bound(binding[key])
    for row in binding['evidence'] + parameters['requiredEvidence']:
        bound(row)
    assert parameters['requiredEvidence'] == binding['evidence']
    for row in parameters['delegateInputs'].values():
        bound(row)

    application = load(I / 'APPLICATION.json')
    contract = load(I / 'APPLICATION-CONTRACT.json')
    assert application['productionApplied'] is True and application['reviewed'] is False
    assert application['contractSha256'] == info(I / 'APPLICATION-CONTRACT.json')['sha256']
    for row in contract['files']:
        assert info(R / row['path']) == row['after']
        assert info(R / row['source']) == row['after']
    freeze224 = load(R / 'patches/v224-release-freeze-20261113/FREEZE.json')
    assert info(R / 'patches/v224-release-freeze-20261113/FREEZE.json')['sha256'] == '9bfb792f48858e56a2e04524f50625b503f89a4d15384ee15acbbd4f6ab363a5'
    frozen = freeze224['inputs']

    gpath = bound(binding['generation'])
    g = load(gpath)
    assert binding['generation']['sha256'] == pins['generationSha256'] == '974eae827d59f789f7bcf9c391d9b2444b3df4573aa54fbace7c23518c3f843f'
    assert g['status'] == 'passed' and g['installed'] is True and g['inputsUnchanged'] is True and g['stubInDex'] is False
    assert len(g['sources']) == pins['sources'] == 47 and len(g['generated']) == pins['generatedClasses'] == 207
    assert all(row['exitCode'] == 0 for row in g['commands'])
    for row in g['sources'] + g['generated'] + g['hostContracts'] + g['compileOnlyStubs']:
        assert info(R / row['path'])['sha256'] == row['sha256']
    for row in g['generated']:
        assert info(R / row['generatedPath'])['sha256'] == row['sha256']
    for row in g['classInputs']:
        assert info(gpath.parent / row['path'])['sha256'] == row['sha256']
    for row in g['dex']:
        assert info(R / row['path'])['sha256'] == row['sha256']
    candidate = load(R / 'patches/v225-album-tie-resolution-20261115/candidate/project/.work/feature-generation-mztb34hh/report.json')
    assert {r['path']: r['sha256'] for r in g['sources']} == {r['path']: r['sha256'] for r in candidate['sources']}
    assert {r['class']: r['sha256'] for r in g['generated']} == {r['class']: r['sha256'] for r in candidate['generated']}

    permitted = {row['path'] for row in contract['files']} | {row['path'] for row in g['generated']} | {'metadata/release-plan.json', 'metadata/aep.json'}
    changed = {name for name in frozen if frozen[name] != before.get(name)}
    additions = set(before) - frozen.keys()
    removals = frozen.keys() - before.keys()
    unexpected = (changed | additions | removals) - permitted
    assert not unexpected and not removals
    for name in set(frozen) - permitted:
        assert before[name] == frozen[name]

    meta_app = load(I / 'METADATA-APPLICATION.json')
    before_meta = load(C / 'PRODUCTION-INPUTS-BEFORE.json')
    assert before_meta.keys() == before.keys()
    metadata_names = {'metadata/release-plan.json', 'metadata/aep.json'}
    assert {name for name in before if before[name] != before_meta[name]} == metadata_names
    assert meta_app['inputsAfterSha256'] == info(I / 'FINAL-RELEASE-INPUTS.json')['sha256']
    assert meta_app['inputsBeforeSha256'] == info(C / 'PRODUCTION-INPUTS-BEFORE.json')['sha256']
    assert meta_app['candidateManifestSha256'] == info(C / 'MANIFEST.json')['sha256']
    assert meta_app['candidateResultSha256'] == info(C / 'RESULT.json')['sha256']
    materialized = load(C / 'RESULT.json')
    for name, expected in load(C / 'MANIFEST.json')['files'].items():
        assert info(C / name)['sha256'] == expected
    assert read(C / 'ROOT-BINDING.json') == read(I / 'V225-METADATA-BINDING.json')
    for row in meta_app['files']:
        name = row['path']
        assert info(I / 'metadata-before' / name)['sha256'] == row['beforeSha256'] == parameters['metadataPreimages'][name]
        assert read(R / name) == read(C / name)
        assert before[name] == row['afterSha256']
    for key in ('reviewed', 'releaseApproved', 'fullBuildStarted', 'runtimeVerified', 'crossAppBugFixed'):
        assert meta_app[key] is False
    old_plan = load(I / 'metadata-before/metadata/release-plan.json')
    old_aep = load(I / 'metadata-before/metadata/aep.json')
    _, plan, previous = load_plan(ready=False)
    assert plan['reviewed'] is False and plan['enhancementRevision'] == 'V2.0.25'
    assert set(plan) == set(old_plan)
    assert {name for name in plan if plan[name] != old_plan[name]} <= {'reviewed', 'enhancementRevision', 'allowedChanges', 'featureGeneration'}
    prefix = read(bound(parameters['descriptionPrefix'])).decode('utf-8')
    new_aep = load(R / 'metadata/aep.json')
    assert new_aep == dict(old_aep, description=prefix + old_aep['description'].split('\n', 2)[2])
    assert new_aep['description'].endswith(old_aep['description'].split('\n', 2)[2])
    root_snapshot = load(I / 'FINAL-PRODUCTION-SNAPSHOT.json')
    prior_snapshot = load(I / 'PRODUCTION-SNAPSHOT.json')
    assert root_snapshot.keys() == prior_snapshot.keys()
    for name, row in root_snapshot.items():
        assert info(R / name) == row and before[name] == row['sha256']
        if name not in metadata_names:
            assert row == prior_snapshot[name]
    for row in parameters['delegateInputs'].values():
        assert root_snapshot[row['path']]['sha256'] == row['sha256']

    decoded = {name[len('target/decoded/'):]: value for name, value in before.items() if name.startswith('target/decoded/')}
    verify_versions(plan, new_aep)
    cumulative = check_changes(plan, previous, decoded)
    checked = check_feature_generation(plan)
    assert checked == g
    protected, historical_overlays = check_historical_hosts(plan)
    old = file_map(previous)
    overlay_count = new_classes = resources = method_rows = 0
    for row in plan['allowedChanges']:
        if row['path'].endswith('.smali') and row['beforeSha256'] is not None:
            overlay_count += 1
            original = read(R / row['beforeFile'])
            actual = read(R / 'target/decoded' / row['path'])
            assert digest(original) == old[row['path']] == row['beforeSha256']
            assert method_delta(original, actual) == row['methods']
            assert digest(outside_methods(original).encode()) == row['outsideMethodsBeforeSha256']
            assert digest(outside_methods(actual).encode()) == row['outsideMethodsAfterSha256']
            method_rows += len(row['methods'])
        elif row['path'].endswith('.smali'):
            new_classes += 1
        else:
            resources += 1
    for name, expected in protected.items():
        path = Path(name)
        if path.is_relative_to(R):
            assert info(path)['sha256'] == expected
    for name in ('scripts/build_release.py', 'scripts/export_oem_package.py', 'scripts/release_contract.py',
                 'scripts/reverify_release.py', 'scripts/verify_release.py'):
        assert before[name] == frozen[name]

    v = load(bound(binding['validation']))
    assert v['sourceGenerationSha256'] == binding['generation']['sha256']
    assert v['generatedClasses'] == v['selectedClasses'] == 207
    assert v['status'] == 'passed' and v['strictDebugOnlyReadbackEqual'] is True
    assert v['actualTargetUnchangedDuringValidation'] is True
    assert len(v['commands']) == 5 and all(row['exitCode'] == 0 for row in v['commands'])
    assert {row['label'] for row in v['commands']} == {'compile-drivers', 'assemble-selected-union-api28',
        'readback-selected-union', 'compile-locals-reader', 'readback-host-locals'}
    hosts = load(bound(binding['actualHostInputs']))
    actual_hosts = {name: value for name, value in before.items() if name.startswith('target/decoded/smali') and name.endswith('.smali')}
    assert hosts == actual_hosts and len(hosts) == v['actualTargetDefinitions'] == pins['actualHostDefinitions'] == 11312
    assert v['sdkDefinitions'] == 6270
    abi = load(bound(binding['abi']))
    assert abi['errors'] == abi['unresolvedInheritedMembers'] == []
    assert load(bound(binding['readbackMismatches'])) == []
    assert info(I / 'validation-candidate/candidate-host.dex')['sha256'] == v['assembledDexSha256'] == pins['assembledDexSha256']

    # Read only the four pure normalization definitions used by the actual validation.
    # This evaluates Python comparison functions; no compiler/assembler process is invoked.
    verifier = R / 'scripts/verify_release.py'
    assert info(verifier)['sha256'] == v['canonicalSourceSha256']
    tree = ast.parse(read(verifier))
    nodes = [n for n in tree.body if isinstance(n, ast.FunctionDef) and n.name in {'canonical_class', 'normalized'}
        or isinstance(n, ast.Assign) and any(isinstance(t, ast.Name) and t.id in {'_const4_literal', '_const16_literal'} for t in n.targets)]
    assert len(nodes) == 4
    namespace = dict(re=re, parse_methods=parse_methods, outside_methods=outside_methods,
        _historical_normalized=lambda text, signature: (canonical_smali(text), None))
    exec(compile(ast.Module(body=nodes, type_ignores=[]), str(verifier), 'exec'), namespace)
    canonical = lambda raw: namespace['canonical_class'](raw, namespace['normalized'], canonical_smali)
    strict_rows = []
    readback = I / 'validation-candidate/readback'
    assert len(list(readback.rglob('*.smali'))) == len(g['generated'])
    for row in g['generated']:
        rb = readback / (row['class'][1:-1] + '.smali')
        current = R / row['path']
        assert canonical(read(current)) == canonical(read(rb)), row['class']
        strict_rows.append(dict(owner=row['class'], sourceSha256=info(current)['sha256'], readbackSha256=info(rb)['sha256'], equal=True))

    manifests = [manifest(R / 'patches/v225-release-preparation-20261115'), manifest(F)]
    for name, row in load(F / 'ORIGINS.json')['files'].items():
        assert info(R / name) == row
        assert info(F / 'sources' / name) == row
    assert not (F / 'REVIEW-RECEIPT.json').exists() and not (F / 'FREEZE.json').exists()
    for name in ('freeze_inputs.py', '_v225_inputs.py'):
        ast.parse(read(F / name))
    for name in ('finalize_business.py', 'apply_metadata.py', 'prepare_final_review.py', 'receive_final_review.py'):
        ast.parse(read(I / name))
    root_helper_review = load(R / 'patches/v225-root-binding-audit-20261115/RESULT.json')
    assert root_helper_review['counts'] == dict(P1=0, P2=0)
    for name, row in root_helper_review['reviewedScripts'].items():
        assert info(I / name) == row

    after = inventory()
    assert before == after == final_inputs
    for name, row in BOUND.items():
        path = R / name
        assert path.stat().st_size == row['bytes'] and digest(path.read_bytes()) == row['sha256'], 'Final bound input drift: ' + name
    save(out, 'BOUND-INPUTS.json', BOUND)
    save(out, 'STRICT-READBACK.json', strict_rows)
    save(out, 'PRODUCTION-SNAPSHOT.json', dict(inputs=before, productionUnchangedDuringAudit=True))
    save(out, 'AUDIT-DATA.json', dict(status='passed', expectedRootPinsSha256=expected_pins,
        productionUnchangedDuringAudit=True, productionInputs=len(before), frozenV224Inputs=len(frozen),
        existingChangesFromV224=len(changed), additionsFromV224=len(additions), removalsFromV224=len(removals),
        changedFromV224=sorted(changed), addedFromV224=sorted(additions), unexpectedProductionDeltas=0,
        javaSources=len(g['sources']), generatedClasses=len(g['generated']), actualHostDefinitions=len(hosts),
        sdkDefinitions=v['sdkDefinitions'], assembledDexSha256=v['assembledDexSha256'],
        generationCommandsExitZero=len(g['commands']), validationCommandsExitZero=len(v['commands']),
        strictClassesIndependentlyCompared=len(strict_rows), cumulativeWhitelist=len(cumulative),
        original1857SmaliOverlays=overlay_count, cumulativeNewSmaliClasses=new_classes,
        methodOverlayRowsIndependentlyRecomputed=method_rows, unchangedCumulativeResourceOverlays=resources,
        historicalHostOverlays=historical_overlays, rootProductionSnapshotFiles=len(root_snapshot),
        legacyDescriptionTailPreserved=True, candidateManifests=manifests, boundInputs=len(BOUND),
        productionWritten=False, metadataWritten=False, runtimeVerified=False,
        fullReflectionAbiVerified=False, crossAppOemFixed=False, newApkBuiltByReviewer=False,
        unitTestsRun=False, compilerOrAssemblerProcessRun=False, syntheticInputsUsed=False,
        deviceOperations=0, gitWrites=False))
    save(out, 'METADATA-STATE.json', dict(status='passed-independent-static-cumulative-contract',
        reviewedFlagAtAudit=False, releasePlanSha256=before['metadata/release-plan.json'],
        cumulativeBaseline=plan['previousRecord'], cumulativeWhitelist=len(cumulative),
        descriptionTailPreserved=True, metadataChangesOnly=sorted(metadata_names),
        actualBeforeAfterBackupsMatched=True, originalReleaseGatesPassed=True))
    with (out / 'ROOT-PINS.json').open('xb') as stream:
        stream.write(pins_bytes)
    return dict(status='passed', productionInputs=len(before), sources=len(g['sources']), classes=len(g['generated']),
        strictReadbackClasses=len(strict_rows), changedFromV224=len(changed), addedFromV224=len(additions),
        cumulativeWhitelist=len(cumulative), boundInputs=len(BOUND))

parser = argparse.ArgumentParser()
parser.add_argument('--expected-pins-sha256', required=True)
parser.add_argument('--attempt', required=True)
args = parser.parse_args()
assert re.fullmatch(r'attempt-[0-9]+', args.attempt)
out = P / args.attempt
out.mkdir()
try:
    summary = run(out, args.expected_pins_sha256)
except BaseException as error:
    save(out, 'FAILURE.json', dict(status='failed', error=repr(error), traceback=traceback.format_exc(),
        productionWritten=False, metadataWritten=False, runtimeVerified=False))
    raise
else:
    save(out, 'ATTEMPT.json', summary)
    print(json.dumps(summary), flush=True)
