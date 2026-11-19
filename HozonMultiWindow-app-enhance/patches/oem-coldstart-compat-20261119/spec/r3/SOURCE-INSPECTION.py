"""Independent static r3 source/config/tool reception; no generator/validator execution."""
from pathlib import Path
import ast, difflib, hashlib, json, re, sys

P = Path(__file__).resolve().parent
R = P.parents[3]
A = R / 'patches/oem-coldstart-compat-20261119/author-r3'
OLD = A.parent / 'author-r2'
pins = {}
def sha(path): return hashlib.sha256(path.read_bytes()).hexdigest()
def read(path): return json.loads(path.read_bytes())
def pin(path, expected=None, size=None):
    path = path if isinstance(path, Path) else R / path
    row = dict(path=path.relative_to(R).as_posix(), sha256=sha(path), bytes=path.stat().st_size)
    if expected is not None: assert row['sha256'] == expected, row['path']
    if size is not None: assert row['bytes'] == size, row['path']
    if row['path'] in pins: assert pins[row['path']] == row
    pins[row['path']] = row
    return row
def save(name, value):
    path = P / name
    assert not path.exists()
    path.write_text(json.dumps(value, ensure_ascii=False, indent=2) + '\n', encoding='utf-8')

# Keep the prior accepted source and rejected generated revision intact.
old_review = P.parent / 'r2'
pin(old_review / 'SOURCE-INPUT-PINS.json', '88617069831da7c1ce5c8df634a962e056cddfbad6a7d785ffbe239ce466eef7')
for row in read(old_review / 'SOURCE-INPUT-PINS.json'): pin(row['path'], row['sha256'], row['bytes'])
for name in ['SOURCE-RESULT.json', 'SOURCE-REVIEW-SEAL.json', 'GENERATED-RESULT.json', 'GENERATED-REVIEW-SEAL.json']:
    pin(old_review / name)
assert read(old_review / 'SOURCE-RESULT.json')['accepted'] is True
assert read(old_review / 'GENERATED-RESULT.json')['accepted'] is False
pin(A / 'SOURCE-SEAL.json', '76e59a9059be1e77dfefb9ab23b28745cdaea41c453a72396b31125c6ab29d6d')
seal = read(A / 'SOURCE-SEAL.json')
for name, field in [('INPUTS.json', 'inputsSha256'), ('DESIGN.md', 'designSha256'), ('REVIEW-NOTES.md', 'reviewNotesSha256'), ('CANDIDATE.diff', 'diffSha256')]:
    pin(A / name, seal[field])
inputs = read(A / 'INPUTS.json')
assert len(inputs['sourceInputs']) == 49 and len(inputs['hostInputs']) == 3
for group in ['sourceInputs', 'hostInputs', 'watchedFiles', 'baselineReceipts', 'designInputs']:
    for row in inputs[group]: pin(row['path'], row['sha256'], row['bytes'])
assert len(seal['sourceClosure']) == seal['sources'] == 50
assert len(seal['hostClosure']) == seal['hostClasses'] == 3
for row in seal['sourceClosure'] + seal['hostClosure']: pin(row['path'], row['sha256'], row['bytes'])
assert sorted(p.relative_to(R).as_posix() for p in (A / 'candidate/target/java').rglob('*.java')) == sorted(x['path'] for x in seal['sourceClosure'])
assert sorted(p.relative_to(R).as_posix() for p in (A / 'candidate/target/decoded').rglob('*.smali')) == sorted(x['path'] for x in seal['hostClosure'])
baseline = {x['path']: x for x in inputs['sourceInputs'] + inputs['hostInputs']}
changes, diff = [], []
for row in seal['sourceClosure'] + seal['hostClosure']:
    dst = R / row['path']; relative = dst.relative_to(A / 'candidate').as_posix(); src = R / relative
    old = baseline.get(relative)
    if old is None:
        assert not src.exists(); before = []
    else:
        assert sha(src) == old['sha256']; before = src.read_text(encoding='utf-8').splitlines(True)
        if row['sha256'] == old['sha256']: continue
    changes.append(dict(productionPath=relative, baselineSha256=None if old is None else old['sha256'], candidatePath=row['path'], candidateSha256=row['sha256']))
    diff.extend(difflib.unified_diff(before, dst.read_text(encoding='utf-8').splitlines(True), fromfile=relative if old else '/dev/null', tofile=row['path']))
assert changes == seal['changedFiles'] and len(changes) == 5
assert ''.join(diff).encode() == (A / 'CANDIDATE.diff').read_bytes()

# The only implementation delta is exactly five same-instruction label aliases.
old_seal = read(OLD / 'SOURCE-SEAL.json')
old_rows = {str((R / x['path']).relative_to(OLD / 'candidate')): x for x in old_seal['sourceClosure'] + old_seal['hostClosure']}
changed = []
for row in seal['sourceClosure'] + seal['hostClosure']:
    key = str((R / row['path']).relative_to(A / 'candidate'))
    old = old_rows[key]; pin(old['path'], old['sha256'], old['bytes'])
    if row['sha256'] != old['sha256']: changed.append(key.replace('\\', '/'))
assert changed == ['target/decoded/smali_classes3/com/hozonauto/netahome/dockcard/media/MediaStatusManager.smali']
before_path = OLD / 'candidate' / changed[0]; after_path = A / 'candidate' / changed[0]
expected = before_path.read_bytes()
for label, count in [('recovery_done', 1), ('global_done', 1), ('repeat_done', 3)]:
    before = ('    goto :' + label + '\n').encode(); after = ('    goto :' + label + '_goto\n').encode()
    assert expected.count(before) == count; expected = expected.replace(before, after)
    before = ('    :' + label + '\n    return-void\n').encode()
    after = ('    :' + label + '\n    :' + label + '_goto\n    return-void\n').encode()
    assert expected.count(before) == count; expected = expected.replace(before, after)
assert expected == after_path.read_bytes()
reverse = expected
for label in ['recovery_done', 'global_done', 'repeat_done']:
    reverse = reverse.replace(('    :' + label + '_goto\n').encode(), b'')
    reverse = reverse.replace(('    goto :' + label + '_goto\n').encode(), ('    goto :' + label + '\n').encode())
assert reverse == before_path.read_bytes()
actual_diff = ''.join(difflib.unified_diff(before_path.read_text(encoding='utf-8').splitlines(True), after_path.read_text(encoding='utf-8').splitlines(True), fromfile=before_path.relative_to(R).as_posix(), tofile=after_path.relative_to(R).as_posix())).encode()
pin(A / 'R2-TO-R3.diff', '09901ad9ee975560ef11b156f0ee768d55401c6b5c51616307cc8964239eedae')
assert actual_diff == (A / 'R2-TO-R3.diff').read_bytes()
sys.path[:0] = [str(R / 'scripts')]
from snapshot_log_methods import parse_methods
from release_contract import outside_methods
owner, old_methods = parse_methods(before_path.read_bytes()); after_owner, new_methods = parse_methods(after_path.read_bytes())
assert owner == after_owner and outside_methods(before_path.read_bytes()) == outside_methods(after_path.read_bytes())
assert old_methods.keys() == new_methods.keys()
method_delta = [sig for sig in sorted(old_methods) if old_methods[sig]['text'] != new_methods[sig]['text']]
assert len(method_delta) == 5
assert set(method_delta) == set(read(OLD / 'READBACK-FAILURE.json')['changedMethods'])
for sig in method_delta:
    left, right = old_methods[sig]['text'], new_methods[sig]['text']
    label = next(label for label in ['recovery_done', 'global_done', 'repeat_done'] if ('    goto :' + label + '\n') in left)
    assert right == left.replace('    goto :' + label + '\n', '    goto :' + label + '_goto\n').replace('    :' + label + '\n    return-void\n', '    :' + label + '\n    :' + label + '_goto\n    return-void\n')

# Exact four hash bindings, byte-preserving CRLF configuration.
pin(A / 'CONFIGURATION-BINDING.json', '6fd237ecab14ef043b8e4c697ba1b78bebf6ad6b523e707df7dcdc384a6333a9')
cfg = read(A / 'CONFIGURATION-BINDING.json')
assert cfg['sourceSealSha256'] == sha(A / 'SOURCE-SEAL.json') and cfg['changedValues'] == 4
old_cfg = R / cfg['productionConfiguration']['path']; new_cfg = R / cfg['candidateConfiguration']['path']
pin(old_cfg, cfg['productionConfiguration']['sha256']); pin(new_cfg, cfg['candidateConfiguration']['sha256'])
expected = old_cfg.read_bytes()
for value in set(x['before'] for x in cfg['changes']):
    subset = [x for x in cfg['changes'] if x['before'] == value]; assert len(set(x['after'] for x in subset)) == 1
    left, right = ('"' + value + '"').encode(), ('"' + subset[0]['after'] + '"').encode()
    assert expected.count(left) == len(subset); expected = expected.replace(left, right)
assert expected == new_cfg.read_bytes() and len(expected) == 31143 and expected.count(b'\r\n') == 523
for row in cfg['changes']:
    host = next(x for x in changes if x['productionPath'] == row['path'])
    assert host['baselineSha256'] == row['before'] and host['candidateSha256'] == row['after']
assert [row['jsonPath'] for row in cfg['changes']] == ['preservedHostClasses[38].sha256', 'preservedHostClasses[39].sha256', 'preservedHostClasses[44].sha256', 'compileOnlyStubs[6].hostSha256']
pin(A / 'CONFIGURATION.diff', cfg['diffSha256'])
pin(cfg['previousSourceBinding']['path'], cfg['previousSourceBinding']['sha256'])

# Tools are frozen before reception, with the earlier drift history explicitly retained.
pin(A / 'TOOL-SEAL.json', '29fbefd9f79ff5f4ca0a2d430459db38d83e094ac7795d25c067e6a22e71a3f7')
tool_seal = read(A / 'TOOL-SEAL.json'); assert tool_seal['sourceSealSha256'] == sha(A / 'SOURCE-SEAL.json')
assert len(tool_seal['tools']) == 9 and tool_seal['frozenBeforeSourceReview'] and tool_seal['toolsWillNotBeEditedAfterSeal']
for row in tool_seal['tools']:
    pin(row['path'], row['sha256'], row['bytes']); ast.parse((R / row['path']).read_bytes())
pin(tool_seal['toolHistory']['path'], tool_seal['toolHistory']['sha256'], tool_seal['toolHistory']['bytes'])
history = read(A / 'TOOL-HISTORY.json')
for row in history['earlierVersions'] + [history['r2CurrentFinalizer']]: pin(row['path'], row['sha256'], row['bytes'])
restoration_path = OLD / 'history/finalizer-drift-20261120/RESTORATION.json'
pin(restoration_path, 'f7f5f5ee6ae326e863a1e483da8a87bc0a7e1893ceb733e53f13d90945f82509')
restoration = read(restoration_path)
for row in restoration['versions']: pin(row['path'], row['sha256'], row['bytes'])
pin(restoration['restoredPath'], restoration['restoredSha256'])
finalizer = (A / 'finalize_verification.py').read_text(encoding='utf-8')
assert "sys.path[:0] = [str(R / 'scripts'), str(R / 'patches/selected-observation-lifecycle-candidate-20261112-r2/support')]" in finalizer
assert "assert sha(prior_dex) == revision['preservedPriorUnionDex']['sha256']" in finalizer
assert "assert sha(P / 'validation/candidate-host.dex') == sha(prior_dex), 'Label-only revision must retain exact prior union DEX bytes'" in finalizer
pin(A / 'GENERATION-ADAPTER.json'); adapter = read(A / 'GENERATION-ADAPTER.json')
pin(adapter['template']['path'], adapter['template']['sha256']); pin(adapter['adapter']['path'], adapter['adapter']['sha256'])
template = (R / adapter['template']['path']).read_text(encoding='utf-8'); adapted = (R / adapter['adapter']['path']).read_text(encoding='utf-8'); expected = template
for row in adapter['bindings']:
    assert expected.count(row['before']) == row['occurrences']; expected = expected.replace(row['before'], row['after'])
assert expected == adapted
def guards(text): return [ast.dump(n, include_attributes=False) for n in ast.walk(ast.parse(text)) if isinstance(n, ast.Assert) or isinstance(n, ast.Call) and isinstance(n.func, ast.Name) and n.func.id == 'require']
def run_node(text): return next(ast.dump(n, include_attributes=False) for n in ast.walk(ast.parse(text)) if isinstance(n, ast.FunctionDef) and n.name == 'run')
assert len(guards(template)) == 31 and guards(template) == guards(adapted) and run_node(template) == run_node(adapted)
pin(A / 'REFLECTION-CONTRACTS.json', '1ba2e6f823537daf026654195c0c4a9d7609c6e022641a03430d189c89074e4d')
for contract in read(A / 'REFLECTION-CONTRACTS.json')['contracts']:
    pin(contract['path'], contract['sha256']); text = (R / contract['path']).read_text(encoding='utf-8')
    for method in contract['methods']: assert method['declaration'] in text.splitlines()
    for field in contract['fields']: assert '.field ' + field['declaration'] in text.splitlines()
for name in ['REVISION.md', 'REVISION-DELTA.json', 'R1-TO-R2.diff']: pin(A / name)
revision = read(A / 'REVISION-DELTA.json')
pin(revision['preservedPriorUnionDex']['path'], revision['preservedPriorUnionDex']['sha256'], revision['preservedPriorUnionDex']['bytes'])
pin(Path(__file__))
rows = sorted(pins.values(), key=lambda row: row['path']); save('SOURCE-INPUT-PINS.json', rows)
pins_path = P / 'SOURCE-INPUT-PINS.json'
result = dict(axis='Spec', revision='r3', verdict='ACCEPT_SOURCE_STATIC', accepted=True, findings=[], counts=dict(P1=0, P2=0, P3=0), P1=0, P2=0, P3=0,
    inputPins='SOURCE-INPUT-PINS.json', inputPinsFile=pins_path.relative_to(R).as_posix(), inputPinsSha256=sha(pins_path), inputPinsCount=len(rows),
    sourceSealSha256=sha(A / 'SOURCE-SEAL.json'), configurationBindingSha256=sha(A / 'CONFIGURATION-BINDING.json'), sourceClosure=50, hostClasses=3,
    sourceFilesIdenticalToR2=50, otherHostFilesIdenticalToR2=2, changedHostFiles=1, changedMethods=method_delta,
    exactAliasOnlyTransform=True, aliasesAtSameTerminalInstruction=True, opcodeRegisterTryAndCfgChanges=0,
    btDefaultFixRetainedByteIdentical=True, configurationChangedValues=4, configurationCrlf=523, frozenAuthorTools=9,
    priorToolDriftExplicitlyRetained=True, productionWrites=False, generationExecuted=False, validatorExecuted=False, testsRun=False,
    syntheticEvents=False, fullApkBuilt=False, deviceOperations=0, runtimeVerified=False,
    remainingGate='Existing actual r3 generation, SDK/host ABI, API28 strict locals readback and exact prior-union DEX identity reception; later formal production integration.')
save('SOURCE-RESULT.json', result)
print(json.dumps(dict(verdict=result['verdict'], resultSha256=sha(P / 'SOURCE-RESULT.json'), inputPinsSha256=sha(pins_path), inputPinsCount=len(rows))))
