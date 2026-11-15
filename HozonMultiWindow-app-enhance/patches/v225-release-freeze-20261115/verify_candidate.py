"""Capture and check only this freeze-driver candidate; never run its release modes."""
from pathlib import Path
import ast
import hashlib
import json
import subprocess
import sys
import argparse
from _v225_inputs import add_arguments, load

P = Path(__file__).resolve().parent
R = P.parents[1]
PY = Path('E:/WorkBuddy/resources/vendor/python/python.exe')
SOURCES = [
    'patches/v224-release-freeze-20261113/freeze_inputs.py',
    'patches/v224-release-freeze-20261113/verify_candidate.py',
    'patches/v224-release-freeze-20261113/seal.py',
    'patches/v224-production-independent-review-20261113/ROOT-PINS.json',
    'patches/v224-production-independent-review-20261113/RESULT.json',
    'patches/v224-production-independent-review-20261113/SEAL.json',
    'scripts/build_release.py', 'scripts/release_contract.py', 'scripts/reverify_release.py',
    'scripts/verify_release.py', 'scripts/snapshot_log_methods.py',
]


def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def read(path):
    return json.loads(path.read_bytes())


def save(name, value):
    with (P / name).open('x', encoding='utf-8', newline='\n') as stream:
        json.dump(value, stream, ensure_ascii=False, indent=2)
        stream.write('\n')


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    add_arguments(parser)
    args = parser.parse_args()
    configuration = load(args)
    assert Path.cwd().resolve() == R and Path(sys.executable).resolve() == PY.resolve()
    assert not sys.flags.optimize and sys.dont_write_bytecode
    assert not any((P / name).exists() for name in ['ORIGINS.json', 'PREPARATION-CHECK.json',
                                                   'REVIEW-RECEIPT.json', 'FREEZE.json', 'SEAL.json'])
    origins = {}
    for name in SOURCES:
        source = R / name
        data = source.read_bytes()
        target = P / 'sources' / name
        target.parent.mkdir(parents=True, exist_ok=True)
        with target.open('xb') as stream:
            stream.write(data)
        origins[name] = dict(bytes=len(data), sha256=hashlib.sha256(data).hexdigest())
        assert sha(target) == sha(source) == origins[name]['sha256']
    assert origins[SOURCES[0]]['sha256'] == 'aae2d21d176c494a6e2165e7e6bfb13cad1da53d3df3e0d8fa0a3e3b9f4caccb'
    assert origins['scripts/build_release.py']['sha256'] == '915a9dc1d2d0b19601e3cb4b3d6bc7a924259a27018e2ffe5a3e4b3265284f49'
    save('ORIGINS.json', dict(scope='v225-freeze-driver-read-only-origins', files=origins,
                             productionWritten=False, gitWritten=False))
    parsed = {}
    for path in sorted(P.glob('*.py')):
        ast.parse(path.read_bytes(), filename=str(path))
        parsed[path.name] = sha(path)
    tree = ast.parse((P / 'freeze_inputs.py').read_bytes())
    functions = {node.name for node in tree.body if isinstance(node, ast.FunctionDef)}
    assert {'main', 'validate', 'verify_review', 'verify_metadata', 'verify_business',
            'inventory', 'inventory_paths', 'verify_evidence_current', 'verify_candidate'} <= functions
    calls = [node for node in ast.walk(tree) if isinstance(node, ast.Call) and isinstance(node.func, ast.Name)]
    assert {'check_changes', 'check_feature_generation', 'check_historical_hosts', 'verify_versions',
            'load_plan', 'ThreadPoolExecutor'} <= {node.func.id for node in calls}
    assert any(node.func.id == 'check_changes' and any(key.arg == 'current' for key in node.keywords) for node in calls)
    constants = {node.targets[0].id: ast.literal_eval(node.value) for node in tree.body
                 if isinstance(node, ast.Assign) and len(node.targets) == 1
                 and isinstance(node.targets[0], ast.Name) and isinstance(node.value, ast.Constant)}
    assert constants['MAX_READERS'] == 8 and constants['REVISION'] == 'V2.0.25'
    assert constants['BUILD_OWNER'] == '01a1b52c-b023-7ea1-a393-445e36c96569'
    reviewed = read(R / SOURCES[3])
    assert reviewed['files'][SOURCES[0]] == origins[SOURCES[0]]['sha256']
    prior_review = read(R / SOURCES[4])
    assert prior_review['freezeDriverReviewed'] is True
    assert prior_review['standards']['openFindings'] == prior_review['spec']['openFindings'] == 0
    adaptation = read(P / 'AST-CHANGES.json')
    original = ast.parse((R / SOURCES[0]).read_bytes())
    original_functions = {node.name: ast.dump(node, include_attributes=False) for node in original.body if isinstance(node, ast.FunctionDef)}
    candidate_functions = {node.name: ast.dump(node, include_attributes=False) for node in tree.body if isinstance(node, ast.FunctionDef)}
    assert original_functions.keys() == candidate_functions.keys()
    actual_unchanged = sorted(name for name in original_functions if original_functions[name] == candidate_functions[name])
    actual_changed = sorted(name for name in original_functions if original_functions[name] != candidate_functions[name])
    assert actual_unchanged == adaptation['unchangedFunctions']
    assert actual_changed == adaptation['changedFunctions']
    assert adaptation['sourceSha256'] == origins[SOURCES[0]]['sha256']
    assert adaptation['candidateSha256'] == sha(P / 'freeze_inputs.py')
    assert sha(P / 'freeze_inputs.py.diff') == adaptation['sourceDiffSha256']
    for name in ('verify_candidate.py', 'seal.py'):
        original_path = R / ('patches/v224-release-freeze-20261113/' + name)
        assert adaptation['preparationHelpers'][name]['sourceSha256'] == sha(original_path)
        assert adaptation['preparationHelpers'][name]['candidateSha256'] == sha(P / name)
        assert adaptation['preparationHelpers'][name]['diffSha256'] == sha(P / (name + '.diff'))
    materialized = R / configuration['parameters']['materializedDirectory']
    manifest = read(materialized / 'MANIFEST.json')
    for name, digest in manifest['files'].items():
        assert sha(materialized / name) == digest, name
    result = read(materialized / 'RESULT.json')
    assert result['productionWritten'] is False and result['reviewed'] is False
    assert result['sources'] == configuration['sources'] and result['generatedClasses'] == configuration['classes']
    plan = read(materialized / 'metadata/release-plan.json')
    assert result['cumulativeWhitelist'] == len(plan['allowedChanges'])
    assert plan['reviewed'] is False and plan['enhancementRevision'] == 'V2.0.25'
    assert result['rootParameters'] == configuration['parameterBinding']
    assert plan['featureGeneration'] == dict(report=configuration['binding']['generation']['path'], sha256=configuration['binding']['generation']['sha256'])
    binding_path = R / configuration['parameters']['businessBinding']['path']
    assert sha(binding_path) == configuration['parameters']['businessBinding']['sha256']
    assert (materialized / 'ROOT-BINDING.json').read_bytes() == binding_path.read_bytes()
    validation = configuration['validation']
    assert len(read(configuration['files']['actualHostInputs'])) == validation['actualTargetDefinitions']
    assert validation['sdkDefinitions'] == 6270
    assert validation['generatedClasses'] == validation['selectedClasses'] == configuration['classes']
    command = [str(PY), '-X', 'utf8', '-B', str(P / 'freeze_inputs.py'), '--help']
    run = subprocess.run(command, cwd=R, capture_output=True, creationflags=subprocess.CREATE_NO_WINDOW)
    with (P / 'driver-help.stdout.txt').open('xb') as stream:
        stream.write(run.stdout)
    with (P / 'driver-help.stderr.txt').open('xb') as stream:
        stream.write(run.stderr)
    assert run.returncode == 0 and run.stderr == b''
    for option in [b'--approve', b'--freeze', b'--check', b'--metadata-application-sha',
                   b'--final-release-inputs-sha', b'--final-production-snapshot-sha',
                   b'--review-result-sha', b'--review-seal-sha', b'--root-parameters', b'--expected-root-parameters-sha256']:
        assert option in run.stdout, option
    checks = dict(status='passed-candidate-preparation-only', syntaxParsedSources=parsed,
                  realHelpCommand=command, realHelpExitCode=run.returncode,
                  helpStdoutSha256=sha(P / 'driver-help.stdout.txt'),
                  helpStderrSha256=sha(P / 'driver-help.stderr.txt'),
                  originFiles=len(origins), materializedManifestSha256=sha(materialized / 'MANIFEST.json'),
                  materializedResultSha256=sha(materialized / 'RESULT.json'),
                  actualMaterializedWhitelist=result['cumulativeWhitelist'], maxReaders=8,
                  astAdaptationSha256=sha(P / 'AST-CHANGES.json'),
                  changedDriverFunctions=adaptation['changedFunctions'], actualHostDefinitions=validation['actualTargetDefinitions'],
                  rootParameters=configuration['parameterBinding'], sources=configuration['sources'], generatedClasses=configuration['classes'],
                  sdkDefinitions=validation['sdkDefinitions'],
                  parallelInventoryExecuted=False, fullInventoryExecuted=False,
                  finalReviewVerified=False, approvalExecuted=False, freezeExecuted=False,
                  checkModeExecuted=False, fullBuildStarted=False, productionWritten=False,
                  unitTestsRun=False, syntheticInputs=0, gitCommands=0, deviceOperations=0,
                  boundary='Real source/candidate rehash, AST and actual --help only. No approve/freeze/check/build, '
                           'no complete production scan while root metadata application is running. '
                           'Parallel path-scope equivalence is documented and still needs final independent review.')
    save('PREPARATION-CHECK.json', checks)
    print(json.dumps({key: checks[key] for key in ['status', 'originFiles', 'actualMaterializedWhitelist',
          'realHelpExitCode', 'maxReaders', 'fullInventoryExecuted', 'approvalExecuted', 'freezeExecuted']}, ensure_ascii=False))


if __name__ == '__main__':
    main()
