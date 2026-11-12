"""Read-only evidence capture and AST checks; never runs a release gate or driver."""
import ast
from concurrent.futures import ThreadPoolExecutor
from datetime import datetime, timedelta, timezone
import hashlib
import json
from pathlib import Path
import sys

ROOT = Path('E:/muwindown/HozonMultiWindow-app-enhance')
HERE = Path(__file__).resolve().parent
EXPECTED = ROOT / 'patches/v222-same-artifact-recovery-review-20261112'
OLD = ROOT / '.work/release-20261112T184333282'
RECORDER = ROOT / 'patches/release-execution-v222-20261112'
FREEZE = ROOT / 'patches/search-diagnostics-release-freeze-20261112/FREEZE.json'
BUILD = 'multiwindow-05.33.33-20261112-184419814'
TZ = timezone(timedelta(hours=8))


def sha(path):
    digest = hashlib.sha256()
    with path.open('rb') as stream:
        for block in iter(lambda: stream.read(1024 * 1024), b''):
            digest.update(block)
    return digest.hexdigest()


def row(path):
    before = path.stat()
    value = {'size': before.st_size, 'sha256': sha(path)}
    after = path.stat()
    assert (before.st_size, before.st_mtime_ns) == (after.st_size, after.st_mtime_ns), path
    return value


def read(path):
    return json.loads(path.read_bytes())


def save(name, value):
    path = HERE / name
    assert path.parent == HERE
    with path.open('x', encoding='utf-8', newline='\n') as stream:
        json.dump(value, stream, ensure_ascii=False, indent=2)
        stream.write('\n')


assert HERE == EXPECTED and Path.cwd().resolve() == ROOT.resolve()
assert Path(sys.executable).resolve() == Path('E:/WorkBuddy/resources/vendor/python/python.exe').resolve()
assert sys.dont_write_bytecode and not sys.flags.optimize
assert not (HERE / 'SEAL.json').exists() and not (HERE / 'RECEPTION-CONTRACT.json').exists()
assert sha(FREEZE) == 'b7809ef7a9bfe4662951b8b9613969213cf5c8e194d6d8b74136f08efe8619d6'
assert sha(OLD / 'invocation.json') == '2dcf781ca25ee3b53f3c42073aa330c3185a1ba9731f28657133803cd9c53e1a'
assert sha(OLD / 'build-result.json') == '204e9ced8856e98c091ee484aa588907e9b2f1583999a170e9de55bd9d44326e'
assert row(OLD / 'verify-console.log') == {'size': 701, 'sha256': '3a18fbe8909ec43372e0a7c7a3c12d6670e2e86f6d98d7dd085926f9d9df7d52'}
assert row(RECORDER / 'original-entry.stderr.txt') == {'size': 225, 'sha256': '18a5c0764414ab5b1844a01a1fbbdd2161e0d342cfff7d78712d55ed927413ae'}
assert sha(ROOT / 'scripts/verify_release.py') == 'c67a6ffa0c381e15bc3d65790064e0b291bc698f1a14f2f9200eca0160bb8073'
inv, build, frozen = read(OLD / 'invocation.json'), read(OLD / 'build-result.json'), read(FREEZE)
assert inv['buildId'] == build['buildId'] == BUILD and build['exitCode'] == 0
assert build['historicalOutUnchanged'] and build['protectedHostsUnchanged']
assert len(build['artifacts']) == 4 and len(inv['protectedHashes']) == 14682
assert len(frozen['inputs']) == 14679 and len(frozen['evidence']) == 11
absent = [(OLD / 'entry-result.json'), (OLD / 'final-verification.json'), (RECORDER / 'original-entry.result.json')]
assert all(not path.exists() for path in absent)
expected_hashes = {Path(text): expected for text, expected in inv['protectedHashes'].items()}
for relative, expected in [*frozen['inputs'].items(), *frozen['evidence'].items()]:
    path = ROOT / relative
    assert path not in expected_hashes or expected_hashes[path] == expected, path
    expected_hashes[path] = expected
def verify_hash(item):
    path, expected = item
    assert sha(path) == expected, path
print(json.dumps({'collectingUniqueReadOnlyHashes': len(expected_hashes), 'workers': 8}), flush=True)
with ThreadPoolExecutor(max_workers=8) as pool:
    list(pool.map(verify_hash, expected_hashes.items()))
print(json.dumps({'staticProtectedHashes': 14682, 'frozenInputs': 14679}), flush=True)

v221_path = ROOT / 'patches/release-execution-v221-20261112/RESULT.json'
assert sha(v221_path) == 'd564f0f49ffd8cd9e140ecd223e7a417ade023cc6d6a196c02bd4c85da473545'
v221 = read(v221_path)
assert v221['status'] == 'passed-local-build-and-final-verification'
assert v221['buildId'] == 'multiwindow-05.33.33-20261112-162212652'
for artifact in build['artifacts'] + v221['artifacts']:
    assert row(Path(artifact['path'])) == {'size': artifact['size'], 'sha256': artifact['sha256']}
audit_paths = []
for path in sorted(OLD.rglob('*')):
    assert not path.is_symlink() and not path.is_junction(), path
    if path.is_file():
        audit_paths.append(path)
print(json.dumps({'collectingOriginalAuditFiles': len(audit_paths), 'workers': 8}), flush=True)
with ThreadPoolExecutor(max_workers=8) as pool:
    audit_rows = list(pool.map(row, audit_paths))
audit_files = {path.relative_to(OLD).as_posix(): value for path, value in zip(audit_paths, audit_rows)}
save('ORIGINAL-AUDIT-FILES.json', {'originalAudit': OLD.relative_to(ROOT).as_posix(),
     'files': audit_files, 'fileCount': len(audit_files), 'totalBytes': sum(r['size'] for r in audit_files.values()),
     'originalEntryExitCode': None, 'originalFinalVerificationExitCode': None})
print(json.dumps({'originalAuditFiles': len(audit_files)}), flush=True)

sources = [FREEZE, FREEZE.parent / 'freeze_inputs.py', FREEZE.parent / 'REVIEW-RECEIPT.json', v221_path]
sources += [RECORDER / name for name in [
    'execute.py', 'collect_result.py', 'BUILD-STARTED.json', 'PROVENANCE.json',
    'original-entry.process.json', 'original-entry.stdout.txt', 'original-entry.stderr.txt',
    'freeze-precheck.result.json', 'freeze-precheck.stdout.txt', 'freeze-precheck.stderr.txt',
    'INPUT-FREEZE.json', 'INPUT-REVIEW-RECEIPT.json', 'V221-ARTIFACTS-BEFORE.json']]
sources += list((ROOT / 'scripts').glob('*.py'))
sources += list((ROOT / '.tools/app-enhance/scripts').glob('*.py'))
sources += list((ROOT / '.tools/app-enhance/scripts').glob('*.java'))
sources += [ROOT / 'metadata/build-baseline.json', ROOT / 'metadata/local-tools.json', ROOT / 'metadata/release-plan.json']
pins = {path.relative_to(ROOT).as_posix(): row(path) for path in sorted(set(sources))}
contract = {
    'schemaVersion': 1, 'scope': 'v222-only-same-artifact-recovery', 'preparedAt': datetime.now(TZ).isoformat(),
    'formalDirectory': HERE.relative_to(ROOT).as_posix(),
    'stagingMigratedFrom': 'C:/Users/W/.codex/build-cache/v222-recovery-review-staging-20261112/',
    'mainlineThreadId': '01a1b16b-8c6a-7ee3-92f2-d395f939e163',
    'builderThreadId': '01a1b52c-b023-7ea1-a393-445e36c96569',
    'buildId': BUILD, 'originalAudit': OLD.relative_to(ROOT).as_posix(),
    'originalInvocation': row(OLD / 'invocation.json'), 'originalBuildResult': row(OLD / 'build-result.json'),
    'originalBuildExitCode': 0, 'originalEntryExitCode': None, 'originalFinalVerificationExitCode': None,
    'outerTerminalObservation': {'sessionId': 59789, 'exitCode': 1,
        'source': 'mainline delegation; outer tool/recorder terminal only', 'independentlyRecoveredFromMissingEntry': False},
    'absentOriginalResults': [p.relative_to(ROOT).as_posix() for p in absent],
    'artifacts': build['artifacts'], 'v221Artifacts': v221['artifacts'],
    'v221Result': {'path': v221_path.relative_to(ROOT).as_posix(), **row(v221_path)},
    'productionFreeze': {'path': FREEZE.relative_to(ROOT).as_posix(), 'sha256': sha(FREEZE),
                         'inputSetSha256': frozen['inputSetSha256'], 'inputCount': 14679},
    'sourcePins': pins,
    'freezeCheckScript': (FREEZE.parent / 'freeze_inputs.py').relative_to(ROOT).as_posix(),
    'unchangedVerifier': {'path': 'scripts/verify_release.py', **row(ROOT / 'scripts/verify_release.py')},
    'originalAuditFilesManifest': {'path': 'ORIGINAL-AUDIT-FILES.json', **row(HERE / 'ORIGINAL-AUDIT-FILES.json')},
    'originalAuditFileCount': len(audit_files), 'originalAuditBytes': sum(r['size'] for r in audit_files.values()),
    'allowedProductionDelta': [], 'originalProtectedCount': 14682, 'minimumFreeBytes': 2 * 1024**3,
    'verifierCommandTemplate': [str(Path(sys.executable)), '-X', 'utf8', '-B', str(ROOT / 'scripts/verify_release.py'), '<new direct .work audit>'],
    'v221Comparison': {'scope': 'signed-APK ZIP entry SHA256 and AEP identity',
                       'allowedNonSignatureChanges': ['classes3.dex'], 'methodLevelComparison': False},
    'historicalProductionGate': {'record': 'out/multiwindow-05.33.33-20261106-185723972.json', 'unchanged': True},
    'futureWrites': [HERE.relative_to(ROOT).as_posix() + '/RECOVERY-STARTED.json', '.work/reverify-v222-recovery-*/'],
    'newFullBuildInvocations': 0, 'continuationExecuted': False, 'deviceOperations': 0, 'gitOperations': 0,
    'remoteOperations': 0, 'unitTestsRun': False, 'applicationExecuted': False,
    'runtimeVerified': False, 'releaseAccepted': False,
}
save('RECEPTION-CONTRACT.json', contract)
snapshots = HERE / 'source-snapshots'
snapshots.mkdir()
for name in ['invocation.json', 'build-result.json', 'verify-console.log']:
    with (snapshots / name).open('xb') as output:
        output.write((OLD / name).read_bytes())
syntax = []
for path in [HERE / 'recovery_driver.py', HERE / 'prepare.py', HERE / 'seal_preparation.py']:
    data = path.read_text(encoding='utf-8')
    parsed = ast.parse(data, filename=str(path))
    compile(parsed, str(path), 'exec')
    syntax.append({'path': path.name, **row(path), 'astParsedAndCompiledWithoutExecution': True})
driver = ast.parse((HERE / 'recovery_driver.py').read_text(encoding='utf-8'))
capture_calls = [node for node in ast.walk(driver) if isinstance(node, ast.Call)
                 and isinstance(node.func, ast.Name) and node.func.id == 'capture']
assert [node.args[1].value for node in capture_calls] == ['freeze-precheck', 'verify', 'freeze-postcheck']
assert not any(isinstance(n, ast.Call) and isinstance(n.func, ast.Name) and n.func.id in {'eval', 'exec'}
               for n in ast.walk(driver))
save('STATIC-SELF-CHECK.json', {'status': 'passed-preparation-only', 'syntax': syntax,
     'captureStages': ['freeze-precheck', 'verify', 'freeze-postcheck'],
     'sourceDependencyPins': len(pins), 'originalProtectedHashesActuallyRead': 14682,
     'frozenInputsActuallyRead': 14679, 'originalAuditFilesActuallyHashed': len(audit_files),
     'eightArtifactHashesActuallyRead': True, 'driverExecuted': False, 'releaseGateExecuted': False,
     'fullBuildExecuted': False, 'unitTestsRun': False, 'deviceUsed': False, 'gitUsed': False})
print(json.dumps({'status': 'prepared', 'contractSha256': sha(HERE / 'RECEPTION-CONTRACT.json'),
                  'originalAuditFiles': len(audit_files), 'syntaxFiles': len(syntax)}, ensure_ascii=False))
