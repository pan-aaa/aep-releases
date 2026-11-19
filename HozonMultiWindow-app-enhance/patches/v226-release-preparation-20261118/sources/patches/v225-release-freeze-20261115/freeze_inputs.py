"""Approve, freeze, or check the independently reviewed V225 inputs; no build entry."""
from pathlib import Path
from concurrent.futures import ThreadPoolExecutor
import argparse
import hashlib
import json
import re
import subprocess
import sys
from _v225_inputs import add_arguments, load

P = Path(__file__).absolute().parent
R = P.parents[1]
PY = Path('E:/WorkBuddy/resources/vendor/python/python.exe')
REVISION = 'V2.0.25'
ROOT_THREAD = '01a1de30-b0e5-7c60-a4f1-314b6aa48cb0'
BUILD_OWNER = '01a1b52c-b023-7ea1-a393-445e36c96569'
PREVIOUS = dict(path='out/multiwindow-05.33.33-20261106-185723972.json',
                sha256='edadec5523b5713ceb852b4bbc212d661ae00ad60600dab8bdbb76868a35e39f',
                buildId='multiwindow-05.33.33-20261106-185723972')
METADATA = {'metadata/release-plan.json', 'metadata/aep.json'}
RUNTIME_OUTPUTS = {'REVIEW-RECEIPT.json', 'FREEZE.json'}
CANDIDATE_EXCLUDED = RUNTIME_OUTPUTS | {'MANIFEST.json', 'SEAL.json'}
REVIEW_EXCLUDED = {'MANIFEST.json', 'SEAL.json', 'POST-SEAL.json'}
MAX_READERS = 8


def require(ok, message):
    if not ok:
        raise ValueError(message)


def sha(path):
    h = hashlib.sha256()
    with path.open('rb') as stream:
        for block in iter(lambda: stream.read(1048576), b''):
            h.update(block)
    return h.hexdigest()


def read(path):
    return json.loads(path.read_bytes())


def encode(value):
    return (json.dumps(value, ensure_ascii=False, indent=2) + '\n').encode('utf-8')


def relative(path):
    return path.relative_to(R).as_posix()


def located(value, root=R):
    valid_key(value)
    path = root / value
    require(path.resolve().is_relative_to(root.resolve()), 'Path escapes root: ' + value)
    for part in (path, *path.parents):
        require(not part.is_symlink() and not getattr(part, 'is_junction', lambda: False)(),
                'Linked path refused: ' + str(part))
        if part == root:
            break
    return path


def valid_key(value):
    require(isinstance(value, str) and value and ':' not in value and '\\' not in value,
            'Expected a project-relative POSIX path: ' + str(value))
    require(all(part not in ('', '.', '..') for part in value.split('/')), 'Unsafe path: ' + value)


def valid_sha(value):
    require(isinstance(value, str) and re.fullmatch('[0-9a-f]{64}', value), 'Invalid SHA256')
    return value


def save(name, value):
    require(name in RUNTIME_OUTPUTS, 'Unexpected output name')
    with located(name, P).open('xb') as stream:
        stream.write(encode(value))


def add_evidence(evidence, path, expected=None, size=None):
    path = located(relative(path))
    require(path.is_file(), 'Missing evidence: ' + relative(path))
    actual = sha(path)
    if expected is not None:
        require(actual == valid_sha(expected), 'Evidence changed: ' + relative(path))
    if size is not None:
        require(type(size) is int and path.stat().st_size == size, 'Evidence size differs: ' + relative(path))
    key = relative(path)
    require(key not in evidence or evidence[key] == actual, 'Conflicting evidence: ' + key)
    evidence[key] = actual
    return actual


def verify_map(values):
    require(isinstance(values, dict) and values, 'Empty inventory')
    for name, digest in values.items():
        valid_key(name)
        valid_sha(digest)


def inventory_paths():
    # Same path predicate as release_contract.current_inputs / reverify_release.inventory.
    decoded = R / 'target/decoded'
    paths = [path for path in sorted(decoded.rglob('*')) if path.is_file()
             and not any(part in {'build', 'dist', '__pycache__'} for part in path.relative_to(decoded).parts)]
    for folder, pattern in [('target/java', '*.java'), ('scripts', '*.py'), ('metadata', '*.json')]:
        paths.extend(sorted((R / folder).rglob(pattern)))
    keys = [relative(path) for path in paths]
    require(len(keys) == len(set(keys)), 'Duplicate inventory key')
    return paths


def inventory():
    paths = inventory_paths()
    # No prior digest is reused, including between the before/after calls.
    def read_one(path):
        name = relative(path)
        # Keep per-file path safety, but run its filesystem I/O in the same bounded pool.
        return name, sha(located(name))
    with ThreadPoolExecutor(max_workers=MAX_READERS) as pool:
        values = dict(pool.map(read_one, paths))
    require(set(values) == {relative(path) for path in inventory_paths()}, 'Inventory set moved while reading')
    return dict(sorted(values.items()))


def verify_evidence_current(evidence):
    def check(item):
        name, expected = item
        require(sha(located(name)) == expected, 'Evidence moved: ' + name)
    with ThreadPoolExecutor(max_workers=MAX_READERS) as pool:
        list(pool.map(check, evidence.items()))


def candidate_payloads():
    values = {}
    for path in sorted(P.rglob('*')):
        key = path.relative_to(P).as_posix()
        located(key, P)
        if path.is_file() and key not in CANDIDATE_EXCLUDED:
            values[key] = dict(bytes=path.stat().st_size, sha256=sha(path))
    return values


def verify_candidate(evidence):
    seal = read(P / 'SEAL.json')
    require(seal['status'] == 'sealed-freeze-driver-candidate-only', 'Not a sealed candidate')
    add_evidence(evidence, P / 'MANIFEST.json', seal['manifestSha256'])
    add_evidence(evidence, P / 'RESULT.json', seal['resultSha256'])
    rows = read(P / 'MANIFEST.json')['files']
    require(candidate_payloads() == rows and len(rows) == seal['files'], 'Candidate payload drift')
    require(sum(row['bytes'] for row in rows.values()) == seal['bytes'], 'Candidate size differs')
    for name, row in rows.items():
        add_evidence(evidence, located(name, P), row['sha256'], row['bytes'])
    add_evidence(evidence, P / 'SEAL.json')
    result = read(P / 'RESULT.json')
    require(result['productionWritten'] is False and result['approvalExecuted'] is False
            and result['freezeExecuted'] is False and result['fullBuildStarted'] is False,
            'Candidate preparation claimed release execution')
    origins = read(P / 'ORIGINS.json')
    for name, row in origins['files'].items():
        add_evidence(evidence, located(name), row['sha256'], row['bytes'])
        require(sha(located('sources/' + name, P)) == row['sha256'], 'Origin snapshot differs')


def final_pin_paths():
    return {'metadataApplication': I / 'METADATA-APPLICATION.json',
            'finalReleaseInputs': I / 'FINAL-RELEASE-INPUTS.json',
            'finalProductionSnapshot': I / 'FINAL-PRODUCTION-SNAPSHOT.json',
            'reviewResult': V / 'RESULT.json', 'reviewSeal': V / 'SEAL.json'}


def verify_business(evidence, final_inputs):
    add_evidence(evidence, I / 'V225-METADATA-BINDING.json', BUSINESS_BINDING_SHA)
    binding = read(I / 'V225-METADATA-BINDING.json')
    require(binding['scope'] == 'v225-metadata-candidate-inputs'
            and binding['sourceThreadId'] == ROOT_THREAD and binding['revision'] == REVISION
            and binding['businessInputsFinalized'] is True and binding['productionReviewed'] is False,
            'Wrong final business binding')
    require(binding['generation'] == dict(path=GENERATION, sha256=GENERATION_SHA), 'Wrong final generation')
    require(binding['validation'] == dict(path=relative(I / 'validation-candidate/REPORT.json'),
                                        sha256=VALIDATION_SHA), 'Wrong final validation')
    for row in [*(binding[key] for key in ('generation', 'validation', 'sourceSnapshot',
                                         'actualHostInputs', 'abi', 'readbackMismatches')),
                *binding['evidence'], *binding.get('trustedPreimages', {}).values()]:
        add_evidence(evidence, located(row['path']), row['sha256'])
    require(binding['evidence'], 'Missing business evidence')
    validation = read(I / 'validation-candidate/REPORT.json')
    require(validation['status'] == 'passed' and validation['sourceGenerationSha256'] == GENERATION_SHA
            and validation['generatedClasses'] == validation['selectedClasses'] == CLASS_COUNT
            and validation['strictDebugOnlyReadbackEqual'] is True
            and validation['actualTargetUnchangedDuringValidation'] is True, 'Validation incomplete')
    commands = validation['commands']
    require(len(commands) == 5 and all(row['exitCode'] == 0 for row in commands)
            and {row['label'] for row in commands} == {'compile-drivers', 'assemble-selected-union-api28',
                 'readback-selected-union', 'compile-locals-reader', 'readback-host-locals'},
            'Validation commands incomplete')
    abi = read(located(binding['abi']['path']))
    require(abi['errors'] == abi['unresolvedInheritedMembers'] == [], 'ABI/static checks failed')
    require(read(located(binding['readbackMismatches']['path'])) == [], 'Strict readback differs')
    host_inputs = read(located(binding['actualHostInputs']['path']))
    verify_map(host_inputs)
    for name, digest in host_inputs.items():
        require(final_inputs.get(name) == digest, 'Actual validation host differs: ' + name)
    dex = I / 'validation-candidate/candidate-host.dex'
    add_evidence(evidence, dex, validation['assembledDexSha256'])
    manifest = read(C / 'MANIFEST.json')
    for name, digest in manifest['files'].items():
        add_evidence(evidence, located(name, C), digest)
    add_evidence(evidence, C / 'MANIFEST.json')
    require((C / 'ROOT-BINDING.json').read_bytes() == (I / 'V225-METADATA-BINDING.json').read_bytes(),
            'Materialized binding differs')
    materialized = read(C / 'RESULT.json')
    require(materialized['rootParameters'] == CONFIGURATION['parameterBinding'],
            'Materialized root parameter binding differs')
    require(materialized['revision'] == REVISION and materialized['reviewed'] is False
            and materialized['productionWritten'] is False and materialized['fullBuildStarted'] is False
            and materialized['sources'] == SOURCE_COUNT and materialized['generatedClasses'] == CLASS_COUNT,
            'Wrong materialized candidate')
    require(materialized['previousRecord'] == PREVIOUS, 'Cumulative baseline changed')
    adjacent = materialized['comparisonBaseline']
    require(adjacent['revision'] == 'V2.0.24'
            and adjacent['buildId'] == 'multiwindow-05.33.33-20261114-190655486', 'Adjacent baseline changed')
    add_evidence(evidence, located(adjacent['record']), adjacent['recordSha256'])
    add_evidence(evidence, located(adjacent['receipt']), adjacent['receiptSha256'])
    return binding, materialized


def verify_metadata(evidence, final_inputs, materialized):
    application = read(I / 'METADATA-APPLICATION.json')
    require(application['status'] == 'metadata-applied-release-contract-passed-awaiting-independent-review'
            and application['reviewed'] is False and application['releaseApproved'] is False
            and application['fullBuildStarted'] is False and application['runtimeVerified'] is False
            and application['crossAppBugFixed'] is False
            and application['sources'] == SOURCE_COUNT and application['generatedClasses'] == CLASS_COUNT,
            'Metadata application incomplete')
    require(application['inputsAfterSha256'] == sha(I / 'FINAL-RELEASE-INPUTS.json')
            and application['productionSnapshotSha256'] == sha(I / 'FINAL-PRODUCTION-SNAPSHOT.json')
            and application['candidateManifestSha256'] == sha(C / 'MANIFEST.json')
            and application['candidateResultSha256'] == sha(C / 'RESULT.json')
            and application['inputsBeforeSha256'] == sha(C / 'PRODUCTION-INPUTS-BEFORE.json'),
            'Metadata application bindings differ')
    changes = read(C / 'METADATA-CHANGES.json')['files']
    require(application['files'] == changes and len(changes) == 2
            and {row['path'] for row in changes} == METADATA, 'Unexpected metadata application')
    before = read(C / 'PRODUCTION-INPUTS-BEFORE.json')
    verify_map(before)
    require(before.keys() == final_inputs.keys(), 'Metadata changed the inventory set')
    require({name for name in before if before[name] != final_inputs[name]} == METADATA,
            'Metadata application changed unrelated production')
    for row in changes:
        name = row['path']
        require(before[name] == row['beforeSha256'] and final_inputs[name] == row['afterSha256']
                and sha(C / name) == row['afterSha256'], 'Metadata before/after differs: ' + name)
        add_evidence(evidence, located('metadata-before/' + name, I), row['beforeSha256'])
    prior = read(I / 'PRODUCTION-SNAPSHOT.json')
    snapshot = read(I / 'FINAL-PRODUCTION-SNAPSHOT.json')
    require(snapshot.keys() == prior.keys(), 'Production snapshot set changed')
    for name, row in snapshot.items():
        require(final_inputs.get(name) == row['sha256'], 'Snapshot absent/differs in full inputs: ' + name)
        if name not in METADATA:
            require(row == prior[name], 'Unrelated production snapshot change: ' + name)
        else:
            change = next(item for item in changes if item['path'] == name)
            require(prior[name]['sha256'] == change['beforeSha256'], 'Snapshot preimage differs')
        path = C / name if name in METADATA else located(name)
        require(path.stat().st_size == row['bytes'], 'Snapshot size differs: ' + name)
    # This is the unchanged business snapshot key set, not the full release inventory.
    # aep.json is bound above by full inputs + application rows + immutable candidate bytes.
    plan = read(C / 'metadata/release-plan.json')
    require(application['previousRecord'] == plan['previousRecord'] == PREVIOUS, '1857 baseline changed')
    require(application['cumulativeWhitelist'] == materialized['cumulativeWhitelist'] == len(plan['allowedChanges']),
            'Actual cumulative whitelist differs')
    return plan


def verify_review(evidence, final_inputs, unapproved):
    seal = read(V / 'SEAL.json')
    require(seal['scope'] == CONFIGURATION['parameters']['reviewScope'],
            'Wrong independent review scope')
    for name, key in [('MANIFEST.json', 'manifestSha256'), ('RESULT.json', 'resultSha256'),
                      ('REVIEW.md', 'reviewSha256'), ('PRODUCTION-SNAPSHOT.json', 'productionSnapshotSha256'),
                      ('ROOT-PINS.json', 'rootPinsSha256')]:
        add_evidence(evidence, V / name, seal[key])
    for key in ('productionWritten', 'metadataWritten', 'runtimeVerified', 'fullReflectionAbiVerified',
                'crossAppOemFixed', 'newApkBuiltByReviewer'):
        require(seal[key] is False, 'Unsupported independent review claim: ' + key)
    rows = read(V / 'MANIFEST.json')
    require(isinstance(rows, list) and rows, 'Expected the real list manifest')
    names = [row['path'] for row in rows]
    require(len(set(names)) == len(names) == seal['files'], 'Duplicate/incomplete review manifest')
    actual_names = {path.relative_to(V).as_posix() for path in V.rglob('*')
                    if path.is_file() and path.name not in REVIEW_EXCLUDED}
    require(set(names) == actual_names and sum(row['bytes'] for row in rows) == seal['bytes'],
            'Independent review payload set differs')
    for row in rows:
        add_evidence(evidence, located(row['path'], V), row['sha256'], row['bytes'])
    result = read(V / 'RESULT.json')
    require(result['standards']['openFindings'] == result['spec']['openFindings'] == 0
            and result['independentAuditExitCode'] == 0 and result['manualReviewComplete'] is True,
            'Independent review did not pass')
    require(result['freezeDriverReviewed'] is True, 'Freeze driver was not independently reviewed')
    for key in ('runtimeVerified', 'crossAppOemFixed', 'fullReflectionAbiVerified',
                'newApkBuiltByReviewer', 'releaseApprovedByReviewer'):
        require(result[key] is False, 'Unsupported review result claim: ' + key)
    require(read(V / 'PRODUCTION-SNAPSHOT.json')['inputs'] == final_inputs,
            'Independent review omitted/mismatched full production inputs')
    pins = read(V / 'ROOT-PINS.json')
    require(pins['fixedProductionReady'] is True and pins['generationSha256'] == GENERATION_SHA,
            'Final review pins incomplete')
    files = pins['files']
    verify_map(files)
    required = [P / name for name in ('freeze_inputs.py', 'MANIFEST.json', 'SEAL.json')]
    required += [I / name for name in ('METADATA-APPLICATION.json', 'FINAL-RELEASE-INPUTS.json',
                                     'FINAL-PRODUCTION-SNAPSHOT.json')]
    for path in required:
        require(files.get(relative(path)) == sha(path), 'Final review did not bind: ' + relative(path))
    for name, digest in files.items():
        if name == 'metadata/release-plan.json':
            # Its reviewed=false bytes remain in the immutable candidate/snapshot.
            # The live file is allowed only the exact reviewed=true transition below.
            require(final_inputs[name] == digest, 'Unapproved review plan binding differs')
        else:
            add_evidence(evidence, located(name), digest)
    audit = read(V / 'AUDIT.json')
    require(audit['status'] == 'passed' and audit['productionUnchangedDuringAudit'] is True
            and audit['productionInputs'] == len(final_inputs)
            and audit['standardsOpenFindings'] == audit['specOpenFindings'] == audit['unexpectedProductionDeltas'] == 0
            and audit['javaSources'] == SOURCE_COUNT and audit['generatedClasses'] == CLASS_COUNT,
            'Independent audit incomplete')
    metadata = read(V / 'METADATA-STATE.json')
    require(metadata['status'] == 'passed-independent-static-cumulative-contract'
            and metadata['reviewedFlagAtAudit'] is False
            and metadata['releasePlanSha256'] == final_inputs['metadata/release-plan.json']
            and metadata['cumulativeBaseline'] == PREVIOUS
            and metadata['cumulativeWhitelist'] == len(unapproved['allowedChanges']),
            'Independent metadata contract incomplete')


def validate(final_pins, approved):
    evidence = {}
    add_evidence(evidence, located(CONFIGURATION['parameterBinding']['path']), CONFIGURATION['parameterBinding']['sha256'])
    add_evidence(evidence, P / '_v225_inputs.py')
    verify_candidate(evidence)
    require(set(final_pins) == set(final_pin_paths()), 'Missing final root pins')
    for key, path in final_pin_paths().items():
        require(final_pins[key]['path'] == relative(path), 'Unexpected final pin path')
        add_evidence(evidence, path, final_pins[key]['sha256'])
    final_inputs = read(I / 'FINAL-RELEASE-INPUTS.json')
    verify_map(final_inputs)
    binding, materialized = verify_business(evidence, final_inputs)
    unapproved = verify_metadata(evidence, final_inputs, materialized)
    verify_review(evidence, final_inputs, unapproved)
    expected_plan = dict(unapproved, reviewed=approved)
    require((R / 'metadata/release-plan.json').read_bytes() == encode(expected_plan),
            'Only the exact reviewed flag transition is allowed')
    require((R / 'metadata/aep.json').read_bytes() == (C / 'metadata/aep.json').read_bytes(), 'AEP metadata drift')
    # Imported production gates must still be the exact candidate origin snapshots.
    sys.path.insert(0, str(R / 'scripts'))
    from release_contract import (load_plan, check_changes, check_feature_generation,
                                  check_historical_hosts, verify_versions)
    _, plan, history = load_plan(ready=False)
    require(plan == expected_plan and plan['enhancementRevision'] == REVISION
            and plan['previousRecord'] == PREVIOUS, 'Release plan/baseline differs')
    expected_inputs = dict(final_inputs, **{'metadata/release-plan.json': sha(R / 'metadata/release-plan.json')})
    before = inventory()
    require(before == expected_inputs, 'Complete production inventory differs before contracts')
    decoded = {name[len('target/decoded/'):]: digest for name, digest in before.items()
               if name.startswith('target/decoded/')}
    check_changes(plan, history, current=decoded)  # Exact methods and outsideMethods* hashes remain checked.
    generation = check_feature_generation(plan)
    protected, _ = check_historical_hosts(plan)
    verify_versions(plan, read(R / 'metadata/aep.json'))
    require(plan['featureGeneration'] == dict(report=GENERATION, sha256=GENERATION_SHA)
            and generation['installed'] is True and len(generation['sources']) == SOURCE_COUNT
            and len(generation['generated']) == CLASS_COUNT, 'Final generation set differs')
    add_evidence(evidence, located(PREVIOUS['path']), PREVIOUS['sha256'])
    for item in plan['allowedChanges']:
        if item.get('beforeFile') is not None:
            add_evidence(evidence, located(item['beforeFile']), item['beforeSha256'])
    for name, digest in protected.items():
        add_evidence(evidence, Path(name), digest)
    # Bind all project-local generation inputs/outputs, not merely the report reference.
    for item in [generation['configuration'], generation['driver'], *generation['sources'],
                 *generation['compileOnlyStubs'], *generation['hostContracts']]:
        add_evidence(evidence, located(item['path']), item['sha256'])
    for item in generation['generated']:
        add_evidence(evidence, located(item['generatedPath']), item['sha256'])
    for name, digest in generation['generatorScripts'].items():
        add_evidence(evidence, located(name), digest)
    actual = inventory()
    require(actual == before == expected_inputs, 'Complete production inventory moved during contracts')
    verify_evidence_current(evidence)
    return actual, evidence


def parser_for_cli():
    parser = argparse.ArgumentParser(description=__doc__)
    add_arguments(parser)
    mode = parser.add_mutually_exclusive_group(required=True)
    for name in ('approve', 'freeze', 'check'):
        mode.add_argument('--' + name, action='store_true')
    for name in ('metadata-application-sha', 'final-release-inputs-sha', 'final-production-snapshot-sha',
                 'review-result-sha', 'review-seal-sha'):
        parser.add_argument('--' + name, help='Root-supplied real SHA256; required only for --approve')
    return parser


def main():
    parser = parser_for_cli()
    args = parser.parse_args()
    global CONFIGURATION, I, V, C, GENERATION, GENERATION_SHA, VALIDATION_SHA, BUSINESS_BINDING_SHA, SOURCE_COUNT, CLASS_COUNT
    CONFIGURATION = load(args)
    parameters = CONFIGURATION['parameters']
    I, V, C = (located(parameters[key]) for key in ('integrationDirectory', 'reviewDirectory', 'materializedDirectory'))
    GENERATION = CONFIGURATION['binding']['generation']['path']
    GENERATION_SHA = CONFIGURATION['binding']['generation']['sha256']
    VALIDATION_SHA = CONFIGURATION['binding']['validation']['sha256']
    BUSINESS_BINDING_SHA = parameters['businessBinding']['sha256']
    SOURCE_COUNT, CLASS_COUNT = CONFIGURATION['sources'], CONFIGURATION['classes']
    require(Path.cwd().resolve() == R.resolve() and Path(sys.executable).resolve() == PY.resolve()
            and not sys.flags.optimize and sys.dont_write_bytecode, 'Wrong cwd/Python/flags; use -X utf8 -B')
    located(relative(P / 'freeze_inputs.py'))
    supplied = [args.metadata_application_sha, args.final_release_inputs_sha, args.final_production_snapshot_sha,
                args.review_result_sha, args.review_seal_sha]
    if args.approve:
        require(all(supplied), 'Root must supply all five final SHA256 pins')
        require(not (P / 'REVIEW-RECEIPT.json').exists() and not (P / 'FREEZE.json').exists(), 'Already approved/frozen')
        final_pins = {key: dict(path=relative(path), sha256=valid_sha(digest))
                      for (key, path), digest in zip(final_pin_paths().items(), supplied)}
        before, evidence = validate(final_pins, approved=False)
        path = R / 'metadata/release-plan.json'
        raw = path.read_bytes()
        require(hashlib.sha256(raw).hexdigest() == before['metadata/release-plan.json']
                and raw == (C / 'metadata/release-plan.json').read_bytes(), 'Plan moved before approval')
        plan = json.loads(raw)
        plan['reviewed'] = True
        # This is the only production write, reached solely by the explicitly authorized root --approve.
        path.write_bytes(encode(plan))
        after = inventory()
        require({name for name in before.keys() | after.keys() if before.get(name) != after.get(name)}
                == {'metadata/release-plan.json'}, 'Approval changed unrelated inputs')
        require(after['metadata/release-plan.json'] == hashlib.sha256(encode(plan)).hexdigest(),
                'Approved plan bytes differ')
        verify_evidence_current(evidence)
        receipt = dict(status='approved', revision=REVISION, inputs=after, finalPins=final_pins,
                       sourceRootThread=ROOT_THREAD,
                       rootParameters=CONFIGURATION['parameterBinding'],
                       evidence=evidence, beforeInputSetSha256=input_digest(before),
                       inputSetSha256=input_digest(after), reviewedFlagOnly=True,
                       planBeforeSha256=before['metadata/release-plan.json'],
                       planAfterSha256=after['metadata/release-plan.json'],
                       buildOwnerThread=BUILD_OWNER, rootOnlyWriter=True,
                       fullBuildStarted=False, runtimeVerified=False, deviceDeploymentApproved=False)
        save('REVIEW-RECEIPT.json', receipt)
        print(json.dumps(dict(status='approved', inputs=len(after), receiptSha256=sha(P / 'REVIEW-RECEIPT.json'))))
        return
    require(not any(supplied), 'Final pin arguments are only allowed with --approve')
    approval = read(P / 'REVIEW-RECEIPT.json')
    check_owner_flags(approval)
    require(approval['status'] == 'approved' and approval['reviewedFlagOnly'] is True, 'Invalid approval')
    values, evidence = validate(approval['finalPins'], approved=True)
    require(values == approval['inputs'] and evidence == approval['evidence']
            and approval['inputSetSha256'] == input_digest(values), 'Approved inputs/evidence drift')
    require(approval['planBeforeSha256'] == read(I / 'FINAL-RELEASE-INPUTS.json')['metadata/release-plan.json']
            and approval['planAfterSha256'] == values['metadata/release-plan.json'], 'Approval plan binding differs')
    require(approval['beforeInputSetSha256'] == input_digest(read(I / 'FINAL-RELEASE-INPUTS.json')),
            'Approval preimage inventory binding differs')
    add_evidence(evidence, P / 'REVIEW-RECEIPT.json')
    if args.freeze:
        require(not (P / 'FREEZE.json').exists(), 'Do not replace a freeze')
        commit = subprocess.check_output(['git', 'rev-parse', 'HEAD'], cwd=R, text=True).strip()
        require(re.fullmatch('[0-9a-f]{40}', commit), 'Invalid source commit')
        frozen = dict(frozen=True, revision=REVISION, inputs=values,
                      sourceRootThread=ROOT_THREAD,
                      rootParameters=CONFIGURATION['parameterBinding'],
                      inputSetSha256=input_digest(values), sourceCommit=commit,
                      finalPins=approval['finalPins'], evidence=evidence, buildOwnerThread=BUILD_OWNER,
                      rootOnlyWriter=True, runtimeVerified=False, fullBuildStarted=False,
                      deviceDeploymentApproved=False)
        save('FREEZE.json', frozen)
    else:
        frozen = read(P / 'FREEZE.json')
        check_owner_flags(frozen)
        require(frozen['frozen'] is True and frozen['inputs'] == values
                and frozen['inputSetSha256'] == input_digest(values)
                and frozen['evidence'] == evidence and frozen['finalPins'] == approval['finalPins']
                and re.fullmatch('[0-9a-f]{40}', frozen['sourceCommit']), 'Frozen binding differs')
    print(json.dumps(dict(status='frozen' if args.freeze else 'passed', inputs=len(values),
                         freezeSha256=sha(P / 'FREEZE.json'), inputSetSha256=input_digest(values))))


def input_digest(values):
    return hashlib.sha256(json.dumps(values, sort_keys=True, separators=(',', ':')).encode()).hexdigest()


def check_owner_flags(value):
    require(value['sourceRootThread'] == ROOT_THREAD
            and value['rootParameters'] == CONFIGURATION['parameterBinding']
            and value['revision'] == REVISION and value['buildOwnerThread'] == BUILD_OWNER
            and value['rootOnlyWriter'] is True and value['runtimeVerified'] is False
            and value['fullBuildStarted'] is False and value['deviceDeploymentApproved'] is False,
            'Revision/builder/authorization boundary changed')


if __name__ == '__main__':
    main()
