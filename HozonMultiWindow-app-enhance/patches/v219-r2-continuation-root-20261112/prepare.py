"""Rebind the unchanged signed comparator; prepare a minimal actual-result driver adapter."""
from pathlib import Path
import ast, difflib, hashlib, json

ROOT = Path('E:/muwindown/HozonMultiWindow-app-enhance')
HERE = Path(__file__).resolve().parent
OLD = ROOT / 'patches/v219-v218-signed-comparison-tool-20261111'
FREEZE = 'patches/verify-const16-v219-r2-20261111/FREEZE.json'
FROZEN_SHA = '4e6ab426b31facae4ca9aa8ad6f68bfcc05caec8b180259f409301da09818e21'

def sha(path): return hashlib.sha256(path.read_bytes()).hexdigest()
def read(path): return json.loads(path.read_bytes())
def save(path, value):
    path.parent.mkdir(parents=True, exist_ok=True)
    raw = value if isinstance(value, bytes) else (json.dumps(value, ensure_ascii=False, indent=2) + '\n').encode()
    with path.open('xb') as stream: stream.write(raw)
def row(path): return dict(sha256=sha(path), sizeBytes=path.stat().st_size)

assert Path.cwd().resolve() == ROOT and __import__('sys').dont_write_bytecode
assert sha(ROOT / FREEZE) == FROZEN_SHA
assert sha(OLD / 'SHA256.json') == '3a5fa860801735fa4f96964921e9414b8aa42c3de5a69566715cd6dd00aed0b5'
freeze, contract = read(ROOT / FREEZE), read(OLD / 'CONTRACT.json')
old_files = read(OLD / 'SHA256.json')['files']
for path in [OLD / 'CONTRACT.json', OLD / 'compare_signed.py']:
    assert row(path) == old_files[path.relative_to(ROOT).as_posix()]
assert freeze['inputSetSha256'] == '9dc2dba71ff9df7f3daa4222cc5bd9ad3167d39edd627a9cbc8c1b868971140b'
assert len(freeze['inputs']) == 14645
assert hashlib.sha256(json.dumps(freeze['inputs'], sort_keys=True, separators=(',', ':')).encode()).hexdigest() == freeze['inputSetSha256']
comparator = HERE / 'comparator'
save(comparator / 'compare_signed.py', (OLD / 'compare_signed.py').read_bytes())
save(comparator / 'before-CONTRACT.json', (OLD / 'CONTRACT.json').read_bytes())
for source, expected in contract['sources'].items():
    snapshot = OLD / expected['snapshot']
    assert row(snapshot) == {k: expected[k] for k in ('sha256', 'sizeBytes')}
    assert sha(ROOT / source) == expected['sha256']
    save(comparator / expected['snapshot'], snapshot.read_bytes())
contract['previousVerifierCandidateManifest'] = freeze['candidateManifest']
contract['verificationFreezePath'] = FREEZE
contract['verifierChanges'] = freeze['changes']
save(comparator / 'CONTRACT.json', contract)
changed = [key for key in contract if contract[key] != read(OLD / 'CONTRACT.json')[key]]
assert set(changed) == {'previousVerifierCandidateManifest', 'verificationFreezePath', 'verifierChanges'}
assert sha(comparator / 'compare_signed.py') == 'ba6c3a588e86809b8aaa5ce8f03711eabc90b50cd0bbe6b23795f7176e8feb91'
assert contract['expectedOldClasses'] == 11242 and contract['expectedNativeLibraries'] == 10
files = {p.relative_to(ROOT).as_posix(): row(p) for p in sorted(comparator.rglob('*')) if p.is_file()}
manifest = dict(schemaVersion=1, scope='signed-comparison-tool-candidate', algorithm='SHA256', revision='V2.0.19', files=files, comparisonRun=False, releaseAccepted=False, excludedRootFiles=['SHA256.json','SEAL.json'])
save(comparator / 'SHA256.json', manifest)
save(comparator / 'SEAL.json', dict(manifestSha256=sha(comparator / 'SHA256.json'), comparisonScriptSha256=sha(comparator / 'compare_signed.py'), changedContractKeys=changed, comparisonRun=False, releaseAccepted=False))

old_driver = ROOT / 'patches/v219-same-artifact-reverification-20261111/resume_driver.py'
assert sha(old_driver) == '9e06507e6906810f1d65ad11d9b0f6d96d359dc938631bb0c6e45016e8d59324'
original = old_driver.read_text(encoding='utf-8')
before = """    require(validation['terminal'] is True and type(validation['exitCode']) is int and validation['exitCode'] == 0
            and bool(validation['session']) and bool(validation['completionChunk']),'Mainline precheck has no actual terminal zero')
"""
after = """    require(validation['terminalSource'] == 'exclusive-actual-preflight-result'
            and validation['evidence'] == authorization['precheckRecord'],
            'Mainline precheck has no fixed actual-result evidence')
"""
assert original.count(before) == 1
updated = original.replace(before, after)
before = """    require(precheck['terminal'] is True and type(precheck['exitCode']) is int and precheck['exitCode'] == 0
            and precheck['session'] == validation['session'] and precheck['completionChunk'] == validation['completionChunk']
            and precheck['freezeSha256'] == contract['verificationFreeze']['sha256']
            and precheck['inputSetSha256'] == contract['inputSetSha256'],'Precheck facts do not match real start notification')
"""
after = """    require(precheck['status'] == 'passed' and type(precheck['exitCode']) is int and precheck['exitCode'] == 0
            and precheck['freezeSha256'] == contract['verificationFreeze']['sha256']
            and precheck['inputs'] == contract['inputCount'] == 14645
            and precheck['protectedFiles'] == 16794 and precheck['fullEntryStarted'] is False
            and precheck['releaseAccepted'] is False,
            'Actual exclusive preflight result does not match the approved freeze')
"""
assert updated.count(before) == 1
updated = updated.replace(before, after)
save(HERE / 'driver-template/before.py', old_driver.read_bytes())
save(HERE / 'driver-template/resume_driver.py', updated.encode('utf-8'))
save(HERE / 'driver-template/CHANGE.diff', ''.join(difflib.unified_diff(original.splitlines(True), updated.splitlines(True), fromfile='before/resume_driver.py', tofile='candidate/resume_driver.py')).encode())
old_ast, new_ast = ast.parse(original), ast.parse(updated)
def funcs(tree): return {n.name: ast.dump(n) for n in tree.body if isinstance(n, ast.FunctionDef)}
changed_functions = [k for k in funcs(old_ast) if funcs(old_ast)[k] != funcs(new_ast)[k]]
assert changed_functions == ['run']
preflight = ROOT / 'patches/verify-const16-v219-r2-20261111/ACTUAL-PREFLIGHT.json'
actual = read(preflight)
assert actual['status'] == 'passed' and actual['exitCode'] == 0 and actual['freezeSha256'] == FROZEN_SHA
for name in ('ACTUAL-PREFLIGHT.json','ACTUAL-PREFLIGHT-STARTED.json','run_actual_preflight.py'):
    path = preflight.parent / name
    save(HERE / 'actual-preflight-evidence' / name, path.read_bytes())
save(HERE / 'PREPARATION.json', dict(scope='r2-continuation-candidate-preparation', comparatorManifest=dict(path=(comparator/'SHA256.json').relative_to(ROOT).as_posix(),sha256=sha(comparator/'SHA256.json')), comparatorScriptUnchanged=True, comparatorChangedKeys=changed, driverChangedFunctions=changed_functions, driverChangedScope='Only actual precheck receipt schema: retain all single-entry, complete-final, audit and artifact protection checks.', driverSha256=sha(HERE/'driver-template/resume_driver.py'), preflight=dict(path=preflight.relative_to(ROOT).as_posix(),**row(preflight)), originalSessionHandleLost=True, originalCommandCompletionChunkUnknown=True, actualResultReadChunk='ca81e9', reviewCreated=False, entryStarted=False, comparisonRun=False, productionWrites=False))
print(json.dumps(read(HERE / 'PREPARATION.json'), ensure_ascii=False))
