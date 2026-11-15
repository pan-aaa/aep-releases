"""Independent V225 Spec audit; reads fixed production, writes only this review directory."""
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path
import argparse
import ast
import hashlib
import json
import re
import struct
import sys

P = Path(__file__).resolve().parent
R = P.parents[1]
I = R / 'patches/v225-mainline-integration-20261115'
C = R / 'patches/v225-release-preparation-20261115/materialized'
F = R / 'patches/v225-release-freeze-20261115'
ALBUM = R / 'patches/v225-album-tie-resolution-20261115-r2'
ROOT_ID = '01a1de30-b0e5-7c60-a4f1-314b6aa48cb0'
GEN_SHA = '974eae827d59f789f7bcf9c391d9b2444b3df4573aa54fbace7c23518c3f843f'
FROZEN_SHA = '9bfb792f48858e56a2e04524f50625b503f89a4d15384ee15acbbd4f6ab363a5'
BOUND = {}


def need(ok, message):
    if not ok:
        raise ValueError(message)


def relative(path):
    return path.relative_to(R).as_posix()


def safe(name, root=R):
    need(isinstance(name, str) and name and ':' not in name and '\\' not in name,
         'Expected relative POSIX path')
    need(all(v not in ('', '.', '..') for v in name.split('/')), 'Unsafe path')
    path = root / name
    need(path.resolve().is_relative_to(root.resolve()), 'Outside allowed root')
    for part in (path, *path.parents):
        need(not part.is_symlink() and not part.is_junction(), 'Linked path: ' + str(part))
        if part == root:
            break
    return path


def sha(path):
    value = hashlib.sha256()
    with path.open('rb') as stream:
        for block in iter(lambda: stream.read(1048576), b''):
            value.update(block)
    return value.hexdigest()


def read(path):
    return json.loads(path.read_bytes())


def bind(path, expected=None, size=None):
    path = safe(relative(path))
    digest = sha(path)
    need(expected is None or digest == expected, 'Hash differs: ' + relative(path))
    need(size is None or path.stat().st_size == size, 'Size differs: ' + relative(path))
    previous = BOUND.setdefault(relative(path), digest)
    need(previous == digest, 'Input moved: ' + relative(path))
    return digest


def save(name, value):
    with (P / name).open('x', encoding='utf-8', newline='\n') as stream:
        json.dump(value, stream, ensure_ascii=False, indent=2)
        stream.write('\n')


def inventory():
    decoded = R / 'target/decoded'
    paths = [p for p in decoded.rglob('*') if p.is_file()
             and not any(v in {'build', 'dist', '__pycache__'} for v in p.relative_to(decoded).parts)]
    for folder, pattern in [('target/java', '*.java'), ('scripts', '*.py'), ('metadata', '*.json')]:
        paths.extend((R / folder).rglob(pattern))
    names = [relative(p) for p in paths]
    need(len(names) == len(set(names)), 'Duplicate inventory names')
    with ThreadPoolExecutor(max_workers=8) as pool:
        result = dict(zip(names, pool.map(lambda p: sha(safe(relative(p))), paths)))
    return dict(sorted(result.items()))


def pure(path, function_names, namespace, assignments=()):
    tree = ast.parse(path.read_bytes(), filename=str(path))
    nodes = [n for n in tree.body if isinstance(n, ast.FunctionDef) and n.name in function_names
             or isinstance(n, ast.Assign) and any(isinstance(t, ast.Name) and t.id in assignments for t in n.targets)]
    need(len(nodes) == len(function_names) + len(assignments), 'Unexpected pure-function set')
    exec(compile(ast.Module(body=nodes, type_ignores=[]), str(path), 'exec'), namespace)


def sealed_map(directory, excluded):
    seal = read(directory / 'SEAL.json')
    bind(directory / 'SEAL.json')
    bind(directory / 'MANIFEST.json', seal['manifestSha256'])
    bind(directory / 'RESULT.json', seal['resultSha256'])
    rows = read(directory / 'MANIFEST.json')['files']
    actual = {p.relative_to(directory).as_posix() for p in directory.rglob('*')
              if p.is_file() and p.relative_to(directory).as_posix() not in excluded}
    need(actual == set(rows) and len(rows) == seal['files'], 'Candidate payload set differs')
    need(sum(row['bytes'] for row in rows.values()) == seal['bytes'], 'Candidate payload bytes differ')
    for name, row in rows.items():
        bind(safe(name, directory), row['sha256'], row['bytes'])
    return seal


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--pins-sha256', required=True)
    args = parser.parse_args()
    need(Path.cwd().resolve() == R and not sys.flags.optimize and sys.dont_write_bytecode, 'Use project root -B without -O')
    need(Path(sys.executable).resolve() == Path('E:/WorkBuddy/resources/vendor/python/python.exe').resolve(), 'Wrong Python')
    pins_path = I / 'FINAL-REVIEW-PINS.json'
    bind(pins_path, args.pins_sha256)
    pins = read(pins_path)
    need(pins['fixedProductionReady'] is True and pins['sourceThreadId'] == ROOT_ID, 'Wrong final pins')
    need(pins['generationSha256'] == GEN_SHA and pins['sources'] == 47 and pins['generatedClasses'] == 207, 'Wrong final generation')
    for name, digest in pins['files'].items():
        bind(safe(name), digest)
    before = inventory()
    need(before == read(I / 'FINAL-RELEASE-INPUTS.json'), 'Final full input inventory differs')
    sys.path.insert(0, str(R / 'scripts'))
    from release_contract import (load_plan, check_changes, check_feature_generation,
                                  check_historical_hosts, verify_versions, parse_methods, outside_methods)
    _, plan, previous = load_plan(ready=False)
    need(plan['reviewed'] is False and plan['enhancementRevision'] == 'V2.0.25', 'Not the unapproved V225 metadata')
    decoded = {k[len('target/decoded/'):]: v for k, v in before.items() if k.startswith('target/decoded/')}
    cumulative = check_changes(plan, previous, current=decoded)
    generation = check_feature_generation(plan)
    protected, overlays = check_historical_hosts(plan)
    verify_versions(plan, read(R / 'metadata/aep.json'))
    for name, digest in protected.items():
        bind(Path(name), digest)
    bind(R / plan['previousRecord']['path'], plan['previousRecord']['sha256'])
    gp = safe(plan['featureGeneration']['report'])
    bind(gp, GEN_SHA)
    need(generation['installed'] is True and generation['inputsUnchanged'] is True and generation['stubInDex'] is False, 'Generation incomplete')
    need(len(generation['sources']) == 47 and len(generation['generated']) == 207, 'Generation count differs')
    need(all(row['exitCode'] == 0 for row in generation['commands']), 'Generation command failed')
    need(not generation['closure']['unresolvedClasses'] and not generation['staticChecks']['errors'], 'Generation closure error')
    for row in [generation['configuration'], generation['driver'], *generation['sources'], *generation['compileOnlyStubs'], *generation['hostContracts']]:
        bind(safe(row['path']), row['sha256'])
    for row in generation['generated']:
        bind(safe(row['path']), row['sha256'])
        bind(safe(row['generatedPath']), row['sha256'])
        bind(ALBUM / 'candidate/project' / row['path'], row['sha256'])
    for row in generation['sources']:
        bind(ALBUM / 'candidate/project' / row['path'], row['sha256'])
    for name, digest in generation['generatorScripts'].items():
        bind(safe(name), digest)
    frozen_path = R / 'patches/v224-release-freeze-20261113/FREEZE.json'
    bind(frozen_path, FROZEN_SHA)
    frozen = read(frozen_path)['inputs']
    contract = read(I / 'APPLICATION-CONTRACT.json')
    need(contract['sourceThreadId'] == ROOT_ID and contract['freeze']['sha256'] == FROZEN_SHA, 'Application baseline differs')
    permitted = {row['path'] for row in contract['files'] if not row['path'].startswith('docs/')}
    permitted.update(row['path'] for row in generation['generated'])
    permitted.update(['metadata/release-plan.json', 'metadata/aep.json'])
    need(len(contract['files']) == 17, 'Shipping application scope differs')
    shipping_counts = dict(java=0, scripts=0, docs=0)
    for row in contract['files']:
        name = row['path']
        bind(safe(name), row['after']['sha256'], row['after']['bytes'])
        bind(safe(row['source']), row['after']['sha256'], row['after']['bytes'])
        if not name.startswith('docs/'):
            need(frozen.get(name) == (None if row['before'] is None else row['before']['sha256']), 'Wrong V224 application preimage')
        shipping_counts['docs' if name.startswith('docs/') else 'scripts' if name.startswith('scripts/') else 'java'] += 1
    need(shipping_counts == dict(java=9, scripts=4, docs=4), 'Unexpected source/script/doc scope')
    deleted = sorted(frozen.keys() - before.keys())
    changed = sorted(name for name in frozen.keys() & before.keys() if frozen[name] != before[name])
    added = sorted(before.keys() - frozen.keys())
    need(not deleted and set(changed + added) <= permitted, 'Unauthorized final production delta')
    delta = [dict(path=name, beforeSha256=frozen.get(name), afterSha256=before[name]) for name in sorted(changed + added)]
    save('V224-DELTA.json', delta)
    # Metadata must preserve every identity field and the entire previous description tail.
    old_plan_path = I / 'V224-PLAN-BEFORE.json'
    bind(old_plan_path, frozen['metadata/release-plan.json'])
    old_plan = read(old_plan_path)
    plan_keys = {k for k in old_plan.keys() | plan.keys() if old_plan.get(k) != plan.get(k)}
    need(plan_keys <= {'reviewed', 'enhancementRevision', 'allowedChanges', 'featureGeneration'}, 'Unexpected release plan field change')
    old_aep_path = R / 'patches/v225-release-preparation-20261115/before/metadata/aep.json'
    bind(old_aep_path, frozen['metadata/aep.json'])
    old_aep, aep = read(old_aep_path), read(R / 'metadata/aep.json')
    prefix = (I / 'AEP-DESCRIPTION-PREFIX.txt').read_text(encoding='utf-8')
    need(aep == dict(old_aep, description=prefix + old_aep['description'].split('\n', 2)[2]), 'AEP fields/tail differ')
    need((R / 'metadata/release-plan.json').read_bytes() == (C / 'metadata/release-plan.json').read_bytes(), 'Plan candidate drift')
    need((R / 'metadata/aep.json').read_bytes() == (C / 'metadata/aep.json').read_bytes(), 'AEP candidate drift')
    changes = read(C / 'METADATA-CHANGES.json')['files']
    need(len(changes) == 2 and {v['path'] for v in changes} == {'metadata/release-plan.json', 'metadata/aep.json'}, 'Metadata scope differs')
    metadata_before = read(C / 'PRODUCTION-INPUTS-BEFORE.json')
    need(metadata_before.keys() == before.keys(), 'Metadata input set changed')
    need({k for k in before if before[k] != metadata_before[k]} == {v['path'] for v in changes}, 'Metadata changed unrelated inputs')
    for row in changes:
        need(metadata_before[row['path']] == row['beforeSha256'] and before[row['path']] == row['afterSha256'], 'Metadata applied hash differs')
        bind(I / 'metadata-before' / row['path'], row['beforeSha256'])
    parameters = read(I / 'ROOT-PARAMETERS.json')
    binding = read(I / 'V225-METADATA-BINDING.json')
    need(parameters['sourceThreadId'] == ROOT_ID and parameters['revision'] == 'V2.0.25', 'Root parameter identity differs')
    need(parameters['reviewScope'] == pins['reviewScope'] and parameters['businessBinding']['sha256'] == sha(I / 'V225-METADATA-BINDING.json'), 'Root binding differs')
    need(binding['productionReviewed'] is False and binding['businessInputsFinalized'] is True, 'Business approval boundary differs')
    for row in [*(binding[k] for k in ['generation', 'validation', 'sourceSnapshot', 'actualHostInputs', 'abi', 'readbackMismatches']), *binding['evidence']]:
        bind(safe(row['path']), row['sha256'])
    need(binding['generation']['sha256'] == GEN_SHA and parameters['delegateInputs']['musicDelegateSchema'] == parameters['delegateInputs']['musicDelegateExporter'], 'Final source/delegate binding differs')
    validation = read(I / 'validation-candidate/REPORT.json')
    need(validation['status'] == 'passed' and validation['sourceGenerationSha256'] == GEN_SHA, 'Actual validation incomplete')
    need(validation['strictDebugOnlyReadbackEqual'] is True and validation['actualTargetUnchangedDuringValidation'] is True, 'Readback/host drift')
    need(validation['actualTargetDefinitions'] == pins['actualHostDefinitions'] == 11312 and validation['sdkDefinitions'] == 6270, 'Host/SDK count differs')
    commands = validation['commands']
    need(len(commands) == 5 and all(v['exitCode'] == 0 for v in commands), 'Validation commands failed')
    need({v['label'] for v in commands} == {'compile-drivers', 'assemble-selected-union-api28', 'readback-selected-union', 'compile-locals-reader', 'readback-host-locals'}, 'Validation command set differs')
    abi = read(I / 'validation-candidate/SDK-ACTUAL-HOST-ABI.json')
    need(abi['errors'] == abi['unresolvedInheritedMembers'] == [] and read(I / 'validation-candidate/READBACK-MISMATCHES.json') == [], 'ABI/readback errors')
    hosts = read(I / 'validation-candidate/ACTUAL-HOST-INPUTS.json')
    actual_hosts = {k: v for k, v in before.items() if k.startswith('target/decoded/smali') and k.endswith('.smali')}
    need(hosts == actual_hosts, 'Complete actual host map differs')
    bind(I / 'validation-candidate/candidate-host.dex', validation['assembledDexSha256'])
    # Extract only original pure canonicalization and DEX enumeration definitions, never entrypoints.
    ns = dict(re=re, struct=struct, require=need, parse_methods=parse_methods, outside_methods=outside_methods)
    pure(R / '.tools/app-enhance/scripts/aep_runtime.py', ['uncomment', 'canonical_smali'], ns)
    canonical_smali = ns['canonical_smali']
    ns['_historical_normalized'] = lambda text, sig: (canonical_smali(text), None)
    pure(R / 'scripts/verify_release.py', ['canonical_class', 'normalized'], ns, ['_const4_literal', '_const16_literal'])
    pure(R / 'scripts/regenerate_logging.py', ['dex_types'], ns)
    owners = {row['class'] for row in generation['generated']}
    need(ns['dex_types'](I / 'validation-candidate/candidate-host.dex')[0] == owners, 'Actual selected DEX closure differs')
    for row in generation['generated']:
        rb = I / 'validation-candidate/readback' / (row['class'][1:-1] + '.smali')
        bind(rb)
        need(ns['canonical_class']((R / row['path']).read_bytes(), ns['normalized'], canonical_smali) == ns['canonical_class'](rb.read_bytes(), ns['normalized'], canonical_smali), 'Independent strict readback differs')
    # Frozen driver source must be exactly the independently reviewed code-only candidate.
    previous_builder = read(R / 'patches/v225-album-implementation-spec-20261115-r2/BUILDER-CODE-REVIEW.json')
    for candidate in previous_builder['candidates']:
        directory = R / candidate['path']
        for row in candidate['scripts']:
            bind(directory / row['candidate'], row['candidateSha256'])
    frozen_candidate = sealed_map(F, {'MANIFEST.json', 'SEAL.json', 'REVIEW-RECEIPT.json', 'FREEZE.json'})
    need(frozen_candidate['status'] == 'sealed-freeze-driver-candidate-only', 'Not sealed driver-only')
    need(not (F / 'REVIEW-RECEIPT.json').exists() and not (F / 'FREEZE.json').exists(), 'Premature approval/freeze')
    for name, row in read(F / 'ORIGINS.json')['files'].items():
        bind(safe(name), row['sha256'], row['bytes'])
        bind(F / 'sources' / name, row['sha256'], row['bytes'])
    after = inventory()
    need(after == before, 'Production changed during independent Spec audit')
    for name, digest in list(BOUND.items()):
        need(sha(safe(name)) == digest, 'Evidence moved during independent audit: ' + name)
    save('PRODUCTION-SNAPSHOT.json', dict(inputs=after))
    save('BOUND-INPUTS.json', BOUND)
    save('METADATA-STATE.json', dict(status='passed-independent-static-cumulative-contract', releasePlanSha256=before['metadata/release-plan.json'], reviewedFlagAtAudit=False, topLevelPlanChanges=sorted(plan_keys), aepOnlyDescriptionChanged=True, legacyV224DescriptionTailPreserved=True, cumulativeBaseline=plan['previousRecord'], cumulativeWhitelist=len(cumulative), metadataChanges=changes, rootParametersSha256=sha(I / 'ROOT-PARAMETERS.json'), metadataWritten=False, productionWritten=False))
    save('AUDIT.json', dict(status='passed', productionInputs=len(after), frozenV224Inputs=len(frozen), changedFrozenInputs=len(changed), newProductionInputs=len(added), removedProductionInputs=len(deleted), unexpectedProductionDeltas=0, shippingCounts=shipping_counts, javaSources=47, generatedClasses=207, actualHostDefinitions=11312, sdkDefinitions=6270, cumulativeWhitelist=len(cumulative), existingSmaliOverlays=sum(v['path'].endswith('.smali') and v['beforeSha256'] is not None for v in plan['allowedChanges']), methodOverlayRows=sum(len(v.get('methods', [])) for v in plan['allowedChanges']), historicalProtectedFiles=len(protected), strictClassReadbacks=207, generationCommands=len(generation['commands']), validationCommands=5, assembledDexSha256=validation['assembledDexSha256'], freezeDriverReviewed=True, freezeCandidatePayloads=frozen_candidate['files'], productionUnchangedDuringAudit=True, originalReleaseGatesExecuted=['load_plan(ready=False)', 'check_changes(current=complete_decoded_map)', 'check_feature_generation', 'check_historical_hosts', 'verify_versions'], reviewerCompilerRuns=0, reviewerLogReplays=0, candidateEntrypointsExecuted=0, productionWritten=False, metadataWritten=False, releaseApproved=False, fullBuildStarted=False, unitTestsRun=False, simulatedRows=False, deviceOperations=0, runtimeVerified=False))
    print(json.dumps(dict(status='passed-independent-spec-audit', productionInputs=len(after), changedFrozenInputs=len(changed), additions=len(added), cumulativeWhitelist=len(cumulative), strictReadbacks=207, boundInputs=len(BOUND)), ensure_ascii=False))


if __name__ == '__main__':
    main()
