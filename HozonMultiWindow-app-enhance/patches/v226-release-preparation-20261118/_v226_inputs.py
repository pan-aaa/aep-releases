"""Read explicit root-pinned V226 parameters; never capture, approve, freeze or build."""
from pathlib import Path
import hashlib
import json
import re
import sys

R = Path(__file__).resolve().parents[2]
ROOT_THREAD = '01a1de30-b0e5-7c60-a4f1-314b6aa48cb0'
BUILD_OWNER = '01a1b52c-b023-7ea1-a393-445e36c96569'
PREVIOUS = dict(path='out/multiwindow-05.33.33-20261106-185723972.json',
    sha256='edadec5523b5713ceb852b4bbc212d661ae00ad60600dab8bdbb76868a35e39f',
    buildId='multiwindow-05.33.33-20261106-185723972')
BUILD_ENTRY_SHA = '915a9dc1d2d0b19601e3cb4b3d6bc7a924259a27018e2ffe5a3e4b3265284f49'
ADJACENT_RECEIPT = 'patches/v225-final-reception-root-20261115/FINAL-RECEPTION.json'
ADJACENT_RECEIPT_SHA = 'b83cc12d0d998ea45988f8172eeab452ba81532afb436be15efe72828e57d179'
MATERIALIZED = 'patches/v226-release-preparation-20261118/materialized'


def require(ok, message):
    if not ok:
        raise ValueError(message)


def sha(path):
    value = hashlib.sha256()
    with path.open('rb') as stream:
        for block in iter(lambda: stream.read(1048576), b''):
            value.update(block)
    return value.hexdigest()


def safe(relative):
    require(isinstance(relative, str) and relative and ':' not in relative and '\\' not in relative,
            'Expected project-relative POSIX path')
    require(all(part not in ('', '.', '..') for part in relative.split('/')), 'Unsafe path')
    path = R / relative
    require(path.resolve().is_relative_to(R), 'Path escapes project')
    for item in (path, *path.parents):
        require(not item.is_symlink() and not item.is_junction(), 'Linked path refused: ' + str(item))
        if item == R:
            break
    return path


def bound(row):
    require(isinstance(row, dict) and set(row) == {'path', 'sha256'}, 'Expected path/sha256 binding')
    require(isinstance(row['sha256'], str) and re.fullmatch('[0-9a-f]{64}', row['sha256']), 'Invalid SHA256')
    path = safe(row['path'])
    require(path.is_file() and sha(path) == row['sha256'], 'Bound file differs: ' + row['path'])
    return path


def read(path):
    def unique(pairs):
        result = {}
        for key, value in pairs:
            require(key not in result, 'Duplicate JSON key: ' + key)
            result[key] = value
        return result
    return json.loads(path.read_bytes(), object_pairs_hook=unique)


def add_arguments(parser):
    parser.add_argument('--root-parameters', required=True, help='Root finalized V226 parameter JSON; project-relative POSIX')
    parser.add_argument('--expected-root-parameters-sha256', required=True, help='Actual SHA256 of root parameter JSON')


def load(args):
    require(Path.cwd().resolve() == R
            and Path(sys.executable).resolve() == Path('E:/WorkBuddy/resources/vendor/python/python.exe').resolve()
            and not sys.flags.optimize and sys.dont_write_bytecode, 'Use fixed Python -X utf8 -B from project root, without -O')
    parameter_row = dict(path=args.root_parameters, sha256=args.expected_root_parameters_sha256)
    parameter_path = bound(parameter_row)
    values = read(parameter_path)
    require(type(values.get('expectedCumulativeWhitelist')) is int
            and values['expectedCumulativeWhitelist'] > 0, 'Explicit final cumulative whitelist count required')
    require(set(values) == {'scope', 'sourceThreadId', 'revision', 'businessBinding', 'metadataPreimages',
            'integrationDirectory', 'reviewDirectory', 'materializedDirectory', 'reviewScope',
            'descriptionPrefix', 'requiredEvidence', 'delegateInputs', 'expectedCumulativeWhitelist'}, 'Unexpected root parameter fields')
    require(values['scope'] == 'v226-release-preparation-parameters' and values['sourceThreadId'] == ROOT_THREAD
            and values['revision'] == 'V2.0.26', 'Wrong V226 root parameter scope')
    for key in ('integrationDirectory', 'reviewDirectory', 'materializedDirectory'):
        require(values[key].startswith('patches/'), 'Release directories must be project patches paths')
        safe(values[key])
    require(values['materializedDirectory'] == MATERIALIZED, 'Wrong materialized output directory')
    require(len({values[key] for key in ('integrationDirectory', 'reviewDirectory', 'materializedDirectory')}) == 3,
            'Release directories must be distinct')
    require(isinstance(values['reviewScope'], str) and 'v226' in values['reviewScope']
            and values['reviewScope'].endswith('independent-review'), 'Explicit V226 review scope required')
    require(isinstance(values['metadataPreimages'], dict)
            and set(values['metadataPreimages']) == {'metadata/release-plan.json', 'metadata/aep.json'},
            'Both exact metadata preimage digests required')
    for digest in values['metadataPreimages'].values():
        require(isinstance(digest, str) and re.fullmatch('[0-9a-f]{64}', digest), 'Invalid metadata preimage SHA')
    prefix_path = bound(values['descriptionPrefix'])
    prefix = prefix_path.read_bytes().decode('utf-8')
    require(prefix.startswith('V1.3.1\n【增强修订】V2.0.26') and prefix.endswith('\n') and '\r' not in prefix,
            'Wrong actual V226 UTF-8/LF description prefix')
    require(values['descriptionPrefix']['path'] != 'patches/v226-release-preparation-20261118/AEP-PREFIX.txt',
            'Root prefix must be an external immutable input')
    binding_path = bound(values['businessBinding'])
    require(binding_path == safe(values['integrationDirectory']) / 'V226-METADATA-BINDING.json',
            'Business binding must be root integration V226-METADATA-BINDING.json')
    binding = read(binding_path)
    require(binding['scope'] == 'v226-metadata-candidate-inputs' and binding['sourceThreadId'] == ROOT_THREAD
            and binding['revision'] == 'V2.0.26' and binding['businessInputsFinalized'] is True
            and binding['productionReviewed'] is False, 'Not a finalized unapproved V226 business binding')
    names = ('generation', 'validation', 'sourceSnapshot', 'actualHostInputs', 'abi', 'readbackMismatches')
    files = {name: bound(binding[name]) for name in names}
    require(files['validation'] == safe(values['integrationDirectory']) / 'validation-candidate/REPORT.json',
            'Validation must be the root actual production audit')
    require(len({files[name].parent for name in ('validation', 'actualHostInputs', 'abi', 'readbackMismatches')}) == 1,
            'Validation outputs must share one actual audit')
    require(isinstance(binding['evidence'], list) and binding['evidence'], 'Business evidence required')
    evidence = {row['path']: row['sha256'] for row in binding['evidence']}
    require(len(evidence) == len(binding['evidence']), 'Duplicate business evidence path')
    for row in binding['evidence']:
        bound(row)
    require(isinstance(values['requiredEvidence'], list) and values['requiredEvidence'], 'Explicit required evidence pins required')
    required_paths = set()
    for row in values['requiredEvidence']:
        bound(row)
        require(row['path'] not in required_paths, 'Duplicate required evidence path')
        required_paths.add(row['path'])
        require(evidence.get(row['path']) == row['sha256'], 'Business binding omits required evidence')
    require(set(values['delegateInputs']) == {'musicDelegateSchema', 'musicDelegateExporter'},
            'Explicit final delegate schema and exporter pins required')
    for row in values['delegateInputs'].values():
        bound(row)
    generation, validation = read(files['generation']), read(files['validation'])
    source_count, class_count = len(generation['sources']), len(generation['generated'])
    require(source_count > 0 and class_count > 0 and generation['status'] == 'passed'
            and generation['installed'] is True and generation['inputsUnchanged'] is True
            and generation['stubInDex'] is False, 'Final installed generation incomplete')
    require(validation['status'] == 'passed' and validation['sourceGenerationSha256'] == binding['generation']['sha256']
            and validation['generatedClasses'] == validation['selectedClasses'] == class_count
            and validation['strictDebugOnlyReadbackEqual'] is True
            and validation['actualTargetUnchangedDuringValidation'] is True
            and len(validation['commands']) == 5 and all(row['exitCode'] == 0 for row in validation['commands']),
            'Actual final production validation incomplete')
    require({row['label'] for row in validation['commands']} == {'compile-drivers', 'assemble-selected-union-api28',
            'readback-selected-union', 'compile-locals-reader', 'readback-host-locals'},
            'Actual validation command labels differ from the original gate')
    require(validation['sdkDefinitions'] == 6270, 'Original SDK definition gate changed')
    abi = read(files['abi'])
    require(abi['errors'] == abi['unresolvedInheritedMembers'] == [] and read(files['readbackMismatches']) == [],
            'ABI or strict readback errors present')
    host_inputs = read(files['actualHostInputs'])
    require(len(host_inputs) == validation['actualTargetDefinitions'] and host_inputs, 'Actual host inventory count differs')
    snapshot = read(files['sourceSnapshot'])
    expected_snapshot = {row['path'] for row in generation['sources'] + generation['generated']}
    expected_snapshot.update([generation['configuration']['path'], 'scripts/build_release.py', 'scripts/export_oem_package.py'])
    expected_snapshot.update(row['path'] for row in values['delegateInputs'].values())
    require(expected_snapshot <= snapshot.keys(), 'Root snapshot omits sources/generated/config/builder/exporter/delegate inputs')
    for row in values['delegateInputs'].values():
        value = snapshot[row['path']]
        require((value if isinstance(value, str) else value['sha256']) == row['sha256'], 'Delegate snapshot binding differs')
    require(sha(safe('scripts/build_release.py')) == BUILD_ENTRY_SHA, 'Reviewed unique build entry differs')
    return dict(parameters=values, parameterBinding=parameter_row, binding=binding, files=files,
                sources=source_count, classes=class_count, validation=validation)
