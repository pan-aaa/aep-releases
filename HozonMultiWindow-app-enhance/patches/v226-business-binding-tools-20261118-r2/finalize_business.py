"""REVIEW DRAFT: bind real finalized C01+C02 inputs; never apply metadata or build.

Future root execution only, after both tool reviews. No subprocess/Git/device/network.
Outputs are exclusive new evidence files in the fixed integration directory.
"""
from pathlib import Path
import argparse
import hashlib
import json
import re
import sys

P = Path(__file__).resolve().parent
R = P.parents[1]
I = R / 'patches/coldstart-intent-mainline-20261118'
PREPARATION = R / 'patches/v226-release-preparation-20261118'
ROOT_THREAD = '01a1de30-b0e5-7c60-a4f1-314b6aa48cb0'
C02_SEAL_SHA = 'd5a6348b81a64d69662dc9039a903eb27a44ada1e206e56ce3faf71d47dcf676'
PREVIOUS = dict(path='out/multiwindow-05.33.33-20261106-185723972.json',
    sha256='edadec5523b5713ceb852b4bbc212d661ae00ad60600dab8bdbb76868a35e39f',
    buildId='multiwindow-05.33.33-20261106-185723972')
ROLE_PATHS = {
    'application': 'APPLICATION.json', 'generationExecution': 'PRODUCTION-GENERATION-EXECUTION.json',
    'generatedDeltas': 'GENERATED-DELTAS.json', 'validation': 'validation-candidate/REPORT.json',
    'actualHostInputs': 'validation-candidate/ACTUAL-HOST-INPUTS.json',
    'abi': 'validation-candidate/SDK-ACTUAL-HOST-ABI.json',
    'readbackMismatches': 'validation-candidate/READBACK-MISMATCHES.json',
    'integration': 'INTEGRATION.json', 'productionInputs': 'PRODUCTION-INPUTS-FINAL.json',
    'generatedReception': 'GENERATED-REVIEW-RECEPTION.json'}
for _axis in ('standards', 'spec'):
    for _role, _file in [('source', 'RESULT.json'), ('tools', 'TOOLS-REVIEW.json'),
                         ('generated', 'GENERATED-RECEPTION.json')]:
        ROLE_PATHS[_role + _axis.title()] = '../coldstart-intent-review-20261118/' + _axis + '/' + _file
OUTPUTS = ('PRODUCTION-SNAPSHOT.json', 'V226-METADATA-BINDING.json', 'ROOT-PARAMETERS.json',
           'BUSINESS-BINDING-RECEIPT.json')


def require(ok, message):
    if not ok:
        raise ValueError(message)


def sha(path):
    h = hashlib.sha256()
    with path.open('rb') as stream:
        for block in iter(lambda: stream.read(1048576), b''):
            h.update(block)
    return h.hexdigest()


def encode(value):
    return (json.dumps(value, ensure_ascii=False, indent=2) + '\n').encode('utf-8')


def read(path):
    def unique(pairs):
        value = {}
        for key, item in pairs:
            require(key not in value, 'Duplicate JSON key: ' + key)
            value[key] = item
        return value
    return json.loads(path.read_bytes(), object_pairs_hook=unique)


def located(name):
    require(isinstance(name, str) and name and ':' not in name and '\\' not in name
            and all(part not in ('', '.', '..') for part in name.split('/')), 'Unsafe project path')
    path = R / name
    require(path.resolve().is_relative_to(R.resolve()), 'Path escapes project')
    for item in (path, *path.parents):
        require(not item.is_symlink() and not getattr(item, 'is_junction', lambda: False)(), 'Linked path refused')
        if item == R:
            break
    return path


def relative(path):
    return path.relative_to(R).as_posix()


def valid_sha(value):
    require(isinstance(value, str) and re.fullmatch('[0-9a-f]{64}', value), 'Invalid SHA256')
    return value


def bound(row, evidence):
    require(isinstance(row, dict) and {'path', 'sha256'} <= row.keys(), 'Missing path/SHA binding')
    path = located(row['path'])
    expected = valid_sha(row['sha256'])
    require(path.is_file() and sha(path) == expected, 'Missing/changed input: ' + row['path'])
    require('bytes' not in row or type(row['bytes']) is int and path.stat().st_size == row['bytes'],
            'Input size differs: ' + row['path'])
    require(row['path'] not in evidence or evidence[row['path']] == expected, 'Conflicting evidence')
    evidence[row['path']] = expected
    return path


def pin(path, evidence):
    require(path.is_file(), 'Missing real file: ' + relative(path))
    row = dict(path=relative(path), sha256=sha(path))
    bound(row, evidence)
    return row


def check_map(values):
    require(isinstance(values, dict) and values, 'Empty inventory')
    for name, digest in values.items():
        located(name)
        valid_sha(digest)


def no_findings(value):
    require(value['findings'] == [] and all(type(value[key]) is int and value[key] == 0
            for key in ('P1', 'P2', 'P3')), 'Review has open findings')


def covered(review, required, evidence):
    # Historical live preimages may legitimately have moved after application/finalization.
    # Rehash required immutable reviewed payloads only; current production is checked independently.
    rows = review['inputPins']
    require(isinstance(rows, list) and rows, 'Review input pins missing')
    normalized = {}
    for row in rows:
        path = Path(row['path'])
        path = path if path.is_absolute() else R / path
        key = path.resolve()
        require(key not in normalized, 'Duplicate review input pin')
        normalized[key] = row
    for path in required:
        require(path.resolve() in normalized, 'Review omits required payload: ' + relative(path))
        row = normalized[path.resolve()]
        bound(dict(path=relative(path), sha256=row['sha256'],
                   **({'bytes': row['bytes']} if 'bytes' in row else {})), evidence)


def frozen_preparation(evidence):
    manifest = read(P / 'PROTECTED-PREPARATION.json')
    actual = {relative(path) for path in PREPARATION.rglob('*') if path.is_file()}
    require(actual == set(manifest['files']), 'Received preparation tree set changed')
    for name, row in manifest['files'].items():
        bound(dict(path=name, **row), evidence)


def historical_evidence(evidence):
    catalog = read(P / 'HISTORICAL-EVIDENCE.json')
    for group in catalog['groups']:
        for row in group['files']:
            path = bound(row, evidence)
            if row.get('expectedFields'):
                value = read(path)
                for key, expected in row['expectedFields'].items():
                    require(key in value and type(value[key]) is type(expected) and value[key] == expected,
                            'Historical receipt predicate differs: ' + row['path'] + ':' + key)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--request', required=True, help='Root fixed project-relative request JSON')
    parser.add_argument('--expected-request-sha256', required=True)
    args = parser.parse_args()
    require(Path.cwd().resolve() == R and Path(sys.executable).resolve()
            == Path('E:/WorkBuddy/resources/vendor/python/python.exe').resolve()
            and not sys.flags.optimize and sys.dont_write_bytecode, 'Use fixed Python -X utf8 -B from project root')
    evidence = {}
    request_path = bound(dict(path=args.request, sha256=args.expected_request_sha256), evidence)
    request = read(request_path)
    require(set(request) == {'scope', 'sourceThreadId', 'revision', 'contract', 'descriptionPrefix',
        'reviewDirectory', 'finalInputs', 'toolReviews', 'additionalEvidence'}, 'Unexpected request fields')
    require(request['scope'] == 'v226-final-business-binding-request' and request['sourceThreadId'] == ROOT_THREAD
            and request['revision'] == 'V2.0.26', 'Wrong root/revision/scope')
    require(all(not (I / name).exists() for name in OUTPUTS), 'Do not replace business outputs')
    require(not any((PREPARATION / name).exists() for name in ('materialized', 'FINAL-PREIMAGES.json',
            'SEAL.json', 'REVIEW-RECEIPT.json', 'FREEZE.json')), 'Release preparation already advanced')
    review_directory = located(request['reviewDirectory'])
    require(request['reviewDirectory'].startswith('patches/') and 'v226' in review_directory.name
            and review_directory not in (I, PREPARATION, P), 'Invalid final independent review directory')
    own_required = {P / name for name in ('finalize_business.py', 'HISTORICAL-EVIDENCE.json',
                                        'PROTECTED-PREPARATION.json', 'REQUEST.schema.json')}
    require(set(request['toolReviews']) == {'standards', 'spec'}, 'Both actual aggregation tool reviews required')
    for axis in ('standards', 'spec'):
        path = bound(request['toolReviews'][axis], evidence)
        value = read(path)
        require(value['acceptedForBusinessBindingTools'] is True and value['axis'] == axis,
                'Business binding tool review not accepted')
        no_findings(value)
        covered(value, own_required, evidence)
    frozen_preparation(evidence)
    historical_evidence(evidence)
    require(request['contract']['path'] == relative(I / 'CONTRACT.json'), 'Only fixed combination CONTRACT accepted')
    contract_path = bound(request['contract'], evidence)
    contract = read(contract_path)
    require(contract['schema'] == 'coldstart-intent-integration-v1' and contract['frozen'] is True
            and contract['pendingDecisions'] == [] and contract['c02SealSha256'] == C02_SEAL_SHA
            and contract['candidateDirectory'] == 'patches/coldstart-selection-intent-20261118-r2',
            'Final r2 contract not fixed')
    counts = contract['counts']
    require(all(type(number) is int and number > 0 for number in counts.values()), 'Invalid fixed contract counts')
    c02 = located(contract['candidateDirectory'])
    seal_path = bound(dict(path=relative(c02 / 'SEAL.json'), sha256=C02_SEAL_SHA), evidence)
    seal = read(seal_path)
    sealed = set()
    for row in seal['files']:
        path = Path(row['path'])
        path = path if path.is_absolute() else R / path
        require(path.resolve().is_relative_to(c02.resolve()), 'C02 sealed path escapes candidate')
        require(path.resolve() not in sealed, 'Duplicate C02 seal path')
        sealed.add(path.resolve())
        bound(dict(path=relative(path), sha256=row['sha256'], bytes=row['bytes']), evidence)
    require(sealed == {path.resolve() for path in c02.rglob('*') if path.is_file() and path != seal_path},
            'C02 sealed payload set changed')
    for role in ('c02Scope', 'r1HistoryAudit', 'baselineInventory'):
        bound(contract[role], evidence)
    require(set(request['finalInputs']) == set(ROLE_PATHS), 'All exact final input roles required')
    files, values = {}, {}
    for role, suffix in ROLE_PATHS.items():
        expected = (I / suffix).resolve()
        row = request['finalInputs'][role]
        require(row['path'] == relative(expected), 'Unexpected final input path for ' + role)
        files[role] = bound(row, evidence)
        values[role] = read(files[role])
    app, execution, delta = (values[key] for key in ('application', 'generationExecution', 'generatedDeltas'))
    require(app['status'] == 'reviewed_c02_sources_applied_over_c01' and app['reviewed'] is False
            and app['contractSha256'] == sha(contract_path) and app['sources'] == contract['candidateFiles'],
            'Final application/contract differs')
    for name, digest in app['sources'].items():
        bound(dict(path=name, sha256=digest), evidence)
        bound(dict(path=relative(c02 / 'candidate' / name), sha256=digest), evidence)
    c01 = read(bound(catalog_role('c01Application'), evidence))
    require(app['beforeGeneration'] == c01['beforeGeneration'], 'Combined C01/C02 generation preimage differs')
    require(execution['exitCode'] == 0 and execution['productionGeneratorExecutions'] == 1,
            'Actual once-only production generation incomplete')
    generation_row = dict(path=execution['report'], sha256=execution['sha256'])
    generation_path = bound(generation_row, evidence)
    require(generation_row != app['beforeGeneration'], 'Old generation is not a final combined generation')
    generation = read(generation_path)
    require(generation['status'] == 'passed' and generation['installed'] is True
            and generation['inputsUnchanged'] is True and generation['stubInDex'] is False
            and len(generation['sources']) == counts['sources']
            and len(generation['generated']) == counts['generatedClasses'], 'Final generation/counts differ')
    require(delta['status'] == 'exact_c01_c02_generated_contract_verified'
            and delta['generationSha256'] == generation_row['sha256']
            and delta['contractSha256'] == sha(contract_path)
            and delta['classSetsEqual'] is True and delta['addedClasses'] == delta['removedClasses'] == []
            and delta['executableChangedClasses'] == len(contract['classContracts']), 'Generated contract incomplete')
    for axis in ('Standards', 'Spec'):
        source, tools = values['source' + axis], values['tools' + axis]
        require(source['acceptedForStaticIntegration'] is True and source['candidateFiles'] == contract['candidateFiles']
                and tools['accepted'] is True, 'Combined source/tool review incomplete')
        no_findings(source)
        no_findings(tools)
        covered(source, {c02 / 'candidate' / name for name in contract['candidateFiles']}, evidence)
        covered(tools, {contract_path, I / 'C01-RECEIPT-PINS.json',
            *(I / name for name in ('common.py', 'apply_candidate.py', 'generate.py', 'inspect_generated.py',
                                    'validate_production.py', 'finalize_production.py'))}, evidence)
        received = values['generated' + axis]
        require(received['accepted'] is True and received['generationSha256'] == generation_row['sha256'],
                'Both actual combined generated receptions required')
        covered(received, {generation_path, files['generatedDeltas'], files['validation'], files['abi'],
                           files['actualHostInputs'], files['readbackMismatches']}, evidence)
    summary = values['generatedReception']
    expected_summary = dict(status='both_generated_reviews_received', generationSha256=execution['sha256'],
        contractSha256=sha(contract_path), reviews=[
            dict(path=relative(files['generated' + axis]), sha256=sha(files['generated' + axis]),
                 bytes=files['generated' + axis].stat().st_size) for axis in ('Standards', 'Spec')])
    require(summary == expected_summary, 'Root generated reception differs from the exact current summary')
    integration, validation = values['integration'], values['validation']
    require(integration['status'] == 'coldstart_intent_static_integration_verified'
            and integration['generation'] == generation_row and integration['reviewed'] is False
            and integration['releaseApproved'] is False and integration['runtimeVerified'] is False
            and integration['incidentRootCauseConfirmed'] is False and integration['fullApkBuilt'] is False,
            'Final integration incomplete/unsupported business claim')
    for key, count_key in [('sourceFiles', 'sources'), ('generatedClasses', 'generatedClasses'),
                           ('productionInputs', 'finalInventory'), ('cumulativeAllowedChanges', 'cumulativeAllowedChanges'),
                           ('protectedHistoricalInputs', 'historicalProtected'), ('actualHostDefinitions', 'actualHostDefinitions'),
                           ('sdkDefinitions', 'sdkDefinitions')]:
        require(integration[key] == counts[count_key], 'Integration/contract count differs: ' + key)
    require(integration['generatedReviewReception'] == expected_summary,
            'Integration did not bind the exact current generated review summary')
    require(validation['status'] == 'passed' and validation['sourceGenerationSha256'] == generation_row['sha256']
            and validation['selectedClasses'] == validation['generatedClasses'] == counts['generatedClasses']
            and validation['actualTargetDefinitions'] == counts['actualHostDefinitions']
            and validation['sdkDefinitions'] == counts['sdkDefinitions'] == 6270
            and validation['strictDebugOnlyReadbackEqual'] is True
            and validation['actualTargetUnchangedDuringValidation'] is True, 'Final actual validation incomplete')
    commands = validation['commands']
    require(len(commands) == 5 and all(row['exitCode'] == 0 for row in commands)
            and {row['label'] for row in commands} == {'compile-drivers', 'assemble-selected-union-api28',
                'readback-selected-union', 'compile-locals-reader', 'readback-host-locals'}, 'Original five validation gates differ')
    require(values['abi']['errors'] == values['abi']['unresolvedInheritedMembers'] == []
            and values['readbackMismatches'] == [], 'Final ABI/readback failed')
    pin_dex = dict(path=relative(I / 'validation-candidate/candidate-host.dex'), sha256=validation['assembledDexSha256'])
    bound(pin_dex, evidence)
    prefix_path = bound(request['descriptionPrefix'], evidence)
    prefix = prefix_path.read_bytes().decode('utf-8')
    require(prefix.startswith('V1.3.1\n【增强修订】V2.0.26') and prefix.endswith('\n') and '\r' not in prefix
            and not prefix_path.is_relative_to(PREPARATION), 'Use external finalized root UTF-8/LF prefix')
    require(isinstance(request['additionalEvidence'], list) and request['additionalEvidence'], 'Explicit final schema/notes pins required')
    for row in request['additionalEvidence']:
        require(row['path'] not in ('metadata/release-plan.json', 'metadata/aep.json'),
                'Mutable release metadata belongs in the snapshot/preimage binding, not immutable evidence')
        bound(row, evidence)
    # Reuse only the pinned original read-only release gates. No generation or build entry.
    sys.path.insert(0, str(R / 'scripts'))
    from release_contract import load_plan, check_changes, check_feature_generation, check_historical_hosts, verify_versions
    from reverify_release import inventory
    final_inputs = values['productionInputs']
    check_map(final_inputs)
    before = inventory()
    require(before == final_inputs and len(before) == counts['finalInventory'], 'Actual final full inventory differs')
    baseline = read(located(contract['baselineInventory']['path']))
    check_map(baseline)
    require(len(baseline) == counts['oldInventory'], 'Baseline inventory/contract count differs')
    require(sorted(before.keys() - baseline.keys()) == contract['newProductionPaths']
            and sorted(baseline.keys() - before.keys()) == contract['removedProductionPaths'], 'Production path set drift')
    actual_delta = {name for name in before.keys() | baseline.keys() if before.get(name) != baseline.get(name)}
    require(actual_delta == {'metadata/release-plan.json'} | set(app['sources'])
            | {row['path'] for row in delta['classes']}, 'Unexpected combined production delta')
    preserved = read(bound(catalog_role('preservation'), evidence))
    require(len(preserved['unrelatedFiles']) == counts['unrelatedDirty'], 'Unrelated preservation count differs')
    for name, row in preserved['unrelatedFiles'].items():
        bound(dict(path=name, **row), evidence)
    _, plan, previous = load_plan(ready=False)
    require(plan['reviewed'] is False and plan['enhancementRevision'] == 'V2.0.25'
            and plan['productVersion'] == 'V1.3.1' and plan['activationMode'] == 'vin'
            and plan['previousRecord'] == PREVIOUS
            and plan['featureGeneration'] == dict(report=generation_row['path'], sha256=generation_row['sha256']),
            'Unapproved cumulative plan identity/generation differs')
    current = {name.removeprefix('target/decoded/'): digest for name, digest in before.items() if name.startswith('target/decoded/')}
    cumulative = check_changes(plan, previous, current)
    require(len(cumulative) == len(plan['allowedChanges']) == counts['cumulativeAllowedChanges'], 'Exact cumulative count differs')
    require(check_feature_generation(plan) == generation, 'Original generation contract differs')
    protected, _ = check_historical_hosts(plan)
    require(len(protected) == counts['historicalProtected'], 'Historical protection count differs')
    verify_versions(plan, read(R / 'metadata/aep.json'))
    host_inputs = values['actualHostInputs']
    check_map(host_inputs)
    require(host_inputs == {name: digest for name, digest in before.items()
            if name.startswith('target/decoded/smali') and name.endswith('.smali')}, 'Actual validated host set differs')
    for name, digest in protected.items():
        bound(dict(path=relative(Path(name)), sha256=digest), evidence)
    bound(PREVIOUS, evidence)
    for row in [generation['configuration'], generation['driver'], *generation['sources'],
                *generation['compileOnlyStubs'], *generation['hostContracts']]:
        bound(row, evidence)
    for row in generation['generated']:
        bound(dict(path=row['path'], sha256=row['sha256']), evidence)
        bound(dict(path=row['generatedPath'], sha256=row['sha256']), evidence)
    for name, digest in generation['generatorScripts'].items():
        bound(dict(path=name, sha256=digest), evidence)
    for row in generation['classInputs']:
        bound(dict(path=relative(generation_path.parent / row['path']), sha256=row['sha256']), evidence)
    for row in generation['dex']:
        bound(row, evidence)
    delegate = pin(R / 'scripts/export_delegate.py', evidence)
    # All shipping Python scripts and metadata are a small production subset; docs stay in evidence.
    names = {name for name in before if name.startswith(('scripts/', 'metadata/'))}
    names.update(row['path'] for row in generation['sources'] + generation['generated'] + generation['hostContracts']
                 if row['path'] in before)
    names.add(generation['configuration']['path'])
    require(names <= before.keys() and delegate['path'] in names, 'Production snapshot path absent from full inventory')
    snapshot = {name: dict(bytes=located(name).stat().st_size, sha256=before[name]) for name in sorted(names)}
    snapshot_bytes = encode(snapshot)
    snapshot_row = dict(path=relative(I / 'PRODUCTION-SNAPSHOT.json'), sha256=hashlib.sha256(snapshot_bytes).hexdigest())
    binding = dict(scope='v226-metadata-candidate-inputs', sourceThreadId=ROOT_THREAD, revision='V2.0.26',
        businessInputsFinalized=True, productionReviewed=False, generation=generation_row,
        validation=request['finalInputs']['validation'], sourceSnapshot=snapshot_row,
        actualHostInputs=request['finalInputs']['actualHostInputs'], abi=request['finalInputs']['abi'],
        readbackMismatches=request['finalInputs']['readbackMismatches'],
        evidence=[dict(path=name, sha256=digest) for name, digest in sorted(evidence.items())], trustedPreimages={},
        runtimeVerified=False, businessRootCauseConfirmed=False, incidentRootCauseConfirmed=False,
        crossAppOemFixed=False, releaseApproved=False, fullBuildStarted=False)
    require(not {'metadata/release-plan.json', 'metadata/aep.json'} & evidence.keys(),
            'Immutable evidence cannot pin metadata that the reviewed release transition will change')
    # Loader requires exact two-key role bindings even when the request also supplied bytes.
    for role in ('validation', 'actualHostInputs', 'abi', 'readbackMismatches'):
        binding[role] = {key: binding[role][key] for key in ('path', 'sha256')}
    binding_bytes = encode(binding)
    parameters = dict(scope='v226-release-preparation-parameters', sourceThreadId=ROOT_THREAD, revision='V2.0.26',
        businessBinding=dict(path=relative(I / 'V226-METADATA-BINDING.json'), sha256=hashlib.sha256(binding_bytes).hexdigest()),
        metadataPreimages={name: before[name] for name in ('metadata/release-plan.json', 'metadata/aep.json')},
        integrationDirectory=relative(I), reviewDirectory=request['reviewDirectory'],
        materializedDirectory=relative(PREPARATION / 'materialized'),
        reviewScope='v226-unified-production-and-metadata-independent-review',
        descriptionPrefix={key: request['descriptionPrefix'][key] for key in ('path', 'sha256')},
        requiredEvidence=binding['evidence'], delegateInputs=dict(musicDelegateSchema=delegate, musicDelegateExporter=delegate),
        expectedCumulativeWhitelist=len(cumulative))
    payloads = dict(zip(OUTPUTS[:3], (snapshot_bytes, binding_bytes, encode(parameters))))
    # Re-read every pin and complete production inventory before exclusive writes.
    for name, digest in evidence.items():
        require(sha(located(name)) == digest, 'Evidence moved during binding: ' + name)
    require(inventory() == before, 'Production moved during business binding')
    require(all(not (I / name).exists() for name in OUTPUTS), 'Concurrent business output appeared')
    payloads[OUTPUTS[3]] = encode(dict(status='final-business-inputs-bound-unapproved', request=pin(request_path, evidence),
        outputs={name: dict(path=relative(I / name), sha256=hashlib.sha256(raw).hexdigest()) for name, raw in payloads.items()},
        productionInputs=len(before), snapshotInputs=len(snapshot), sources=len(generation['sources']),
        generatedClasses=len(generation['generated']), cumulativeWhitelist=len(cumulative),
        productionWritten=False, metadataWritten=False, gitUsed=False, sourceCommitAssigned=False,
        releaseApproved=False, freezeExecuted=False, fullBuildStarted=False, runtimeVerified=False,
        businessRootCauseConfirmed=False, crossAppOemFixed=False))
    for name, raw in payloads.items():
        with (I / name).open('xb') as stream:
            stream.write(raw)
        require((I / name).read_bytes() == raw, 'Business output readback differs: ' + name)
    print(json.dumps(dict(status='final-business-inputs-bound-unapproved', productionWritten=False,
        metadataWritten=False, releaseApproved=False, sourceCommitAssigned=False, fullBuildStarted=False)))


def catalog_role(role):
    return next(row for group in read(P / 'HISTORICAL-EVIDENCE.json')['groups']
                for row in group['files'] if row.get('role') == role)


if __name__ == '__main__':
    main()
