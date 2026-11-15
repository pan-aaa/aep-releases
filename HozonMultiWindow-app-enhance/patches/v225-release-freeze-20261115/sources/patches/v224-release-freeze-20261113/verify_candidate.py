"""Capture and check only this freeze-driver candidate; never run its release modes."""
from pathlib import Path
import ast
import hashlib
import json
import subprocess
import sys

P = Path(__file__).resolve().parent
R = P.parents[1]
PY = Path('E:/WorkBuddy/resources/vendor/python/python.exe')
SOURCES = [
    'patches/v223-release-freeze-20261113/freeze_inputs.py',
    'patches/v223-release-freeze-20261113/verify_candidate.py',
    'patches/v223-release-freeze-20261113/seal.py',
    'patches/final-media-fusion-production-independent-review-20261113/ROOT-PINS.json',
    'patches/final-media-fusion-production-independent-review-20261113/RESULT.json',
    'patches/final-media-fusion-production-independent-review-20261113/SEAL.json',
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
    assert origins[SOURCES[0]]['sha256'] == 'e2127a1b424dad5842650b4c60e2641cf7deb4d93e1587b509fa2d4865f2ed49'
    assert origins['scripts/build_release.py']['sha256'] == '915a9dc1d2d0b19601e3cb4b3d6bc7a924259a27018e2ffe5a3e4b3265284f49'
    save('ORIGINS.json', dict(scope='v224-freeze-driver-read-only-origins', files=origins,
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
    assert constants['MAX_READERS'] == 8 and constants['REVISION'] == 'V2.0.24'
    assert constants['BUILD_OWNER'] == '01a1b52c-b023-7ea1-a393-445e36c96569'
    assert constants['GENERATION_SHA'] == 'c68fa6c80b7d3622080d4a805d9145f2f0c2c8fd341504bec09811b646e4ceb6'
    assert constants['VALIDATION_SHA'] == 'e2adb86874fa116b78f89b5e46afb7ef1e2519d518361fc5d3d5556f60c85a50'
    assert constants['BUSINESS_BINDING_SHA'] == '2671f0d56be1158a7a2ad01f83f2ac9328deb3ecf4ce0b1eb5d98c2bfbe1751e'
    reviewed = read(R / SOURCES[3])
    assert reviewed['files'][SOURCES[0]] == origins[SOURCES[0]]['sha256']
    prior_review = read(R / SOURCES[4])
    assert prior_review['freezeDriverReviewed'] is True
    assert prior_review['standards']['openFindings'] == prior_review['spec']['openFindings'] == 0
    adaptation = read(P / 'AST-ADAPTATION.json')
    original = ast.parse((R / SOURCES[0]).read_bytes())
    actual_deltas = []
    def compare(left, right, location='Module'):
        assert type(left) is type(right), location
        if isinstance(left, ast.AST):
            assert list(left._fields) == list(right._fields), location
            for field in left._fields:
                compare(getattr(left, field), getattr(right, field), location + '.' + field)
        elif isinstance(left, list):
            assert len(left) == len(right), location
            for index, (a, b) in enumerate(zip(left, right)):
                compare(a, b, location + '[' + str(index) + ']')
        elif left != right:
            assert location.endswith('.value'), location
            actual_deltas.append(dict(path=location, before=left, after=right))
    compare(original, tree)
    assert actual_deltas == adaptation['constantChanges']
    assert adaptation['structureUnchangedExceptConstantValues'] is True
    assert adaptation['sourceSha256'] == origins[SOURCES[0]]['sha256']
    assert adaptation['candidateSha256'] == sha(P / 'freeze_inputs.py')
    assert sha(P / 'freeze_inputs.py.diff') == adaptation['sourceDiffSha256']
    for name in ('verify_candidate.py', 'seal.py'):
        original_path = R / ('patches/v223-release-freeze-20261113/' + name)
        assert adaptation['preparationHelpers'][name]['sourceSha256'] == sha(original_path)
        assert adaptation['preparationHelpers'][name]['candidateSha256'] == sha(P / name)
        assert adaptation['preparationHelpers'][name]['diffSha256'] == sha(P / (name + '.diff'))
    materialized = R / 'patches/v224-release-preparation-20261113/materialized'
    manifest = read(materialized / 'MANIFEST.json')
    for name, digest in manifest['files'].items():
        assert sha(materialized / name) == digest, name
    result = read(materialized / 'RESULT.json')
    assert result['productionWritten'] is False and result['reviewed'] is False
    assert result['sources'] == 46 and result['generatedClasses'] == 205
    plan = read(materialized / 'metadata/release-plan.json')
    assert result['cumulativeWhitelist'] == len(plan['allowedChanges']) == 246
    assert plan['reviewed'] is False and plan['enhancementRevision'] == 'V2.0.24'
    assert plan['featureGeneration'] == dict(report=constants['GENERATION'], sha256=constants['GENERATION_SHA'])
    binding_path = R / 'patches/oem-package-diagnostics-mainline-20261113/V224-METADATA-BINDING.json'
    assert sha(binding_path) == constants['BUSINESS_BINDING_SHA']
    assert (materialized / 'ROOT-BINDING.json').read_bytes() == binding_path.read_bytes()
    binding = read(binding_path)
    validation_path = R / binding['validation']['path']
    assert sha(validation_path) == constants['VALIDATION_SHA']
    validation = read(validation_path)
    assert validation['actualTargetDefinitions'] == 11310 and validation['sdkDefinitions'] == 6270
    assert validation['generatedClasses'] == validation['selectedClasses'] == 205
    command = [str(PY), '-X', 'utf8', '-B', str(P / 'freeze_inputs.py'), '--help']
    run = subprocess.run(command, cwd=R, capture_output=True, creationflags=subprocess.CREATE_NO_WINDOW)
    with (P / 'driver-help.stdout.txt').open('xb') as stream:
        stream.write(run.stdout)
    with (P / 'driver-help.stderr.txt').open('xb') as stream:
        stream.write(run.stderr)
    assert run.returncode == 0 and run.stderr == b''
    for option in [b'--approve', b'--freeze', b'--check', b'--metadata-application-sha',
                   b'--final-release-inputs-sha', b'--final-production-snapshot-sha',
                   b'--review-result-sha', b'--review-seal-sha']:
        assert option in run.stdout, option
    checks = dict(status='passed-candidate-preparation-only', syntaxParsedSources=parsed,
                  realHelpCommand=command, realHelpExitCode=run.returncode,
                  helpStdoutSha256=sha(P / 'driver-help.stdout.txt'),
                  helpStderrSha256=sha(P / 'driver-help.stderr.txt'),
                  originFiles=len(origins), materializedManifestSha256=sha(materialized / 'MANIFEST.json'),
                  materializedResultSha256=sha(materialized / 'RESULT.json'),
                  actualMaterializedWhitelist=result['cumulativeWhitelist'], maxReaders=8,
                  astAdaptationSha256=sha(P / 'AST-ADAPTATION.json'),
                  constantOnlyDriverChanges=len(actual_deltas), actualHostDefinitions=validation['actualTargetDefinitions'],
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
