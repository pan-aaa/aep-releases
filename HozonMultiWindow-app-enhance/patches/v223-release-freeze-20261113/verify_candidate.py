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
    'patches/search-diagnostics-release-freeze-20261112/freeze_inputs.py',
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
    assert origins[SOURCES[0]]['sha256'] == 'f2e60a041422f4bca7034c5fd598d682b1a2f8ab2ec2beaf4f64ed3a5efc8b23'
    assert origins['scripts/build_release.py']['sha256'] == '0caf648daa15caf96d8194c8cc8b8bfb1f573681f318c6b556125fdbed5228d6'
    save('ORIGINS.json', dict(scope='v223-freeze-driver-read-only-origins', files=origins,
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
    assert constants['MAX_READERS'] == 8 and constants['REVISION'] == 'V2.0.23'
    assert constants['BUILD_OWNER'] == '01a1b52c-b023-7ea1-a393-445e36c96569'
    assert constants['GENERATION_SHA'] == '206a192a607f9082039ce5260bdf8f3c3292bde0c48b6d27275cd0f97d4c1ea8'
    assert constants['VALIDATION_SHA'] == 'd9500409584bc02ad1cebe40fb35bb7e045f744495a35fd591f509c9e168dd0a'
    materialized = R / 'patches/v223-release-preparation-builder-20261113/materialized'
    manifest = read(materialized / 'MANIFEST.json')
    for name, digest in manifest['files'].items():
        assert sha(materialized / name) == digest, name
    result = read(materialized / 'RESULT.json')
    assert result['productionWritten'] is False and result['reviewed'] is False
    assert result['sources'] == 45 and result['generatedClasses'] == 197
    plan = read(materialized / 'metadata/release-plan.json')
    assert result['cumulativeWhitelist'] == len(plan['allowedChanges'])
    assert plan['reviewed'] is False and plan['enhancementRevision'] == 'V2.0.23'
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
