"""Reviewer-only static hashing/comparison. Executes no author tool or validator."""
from pathlib import Path
import ast
import difflib
import hashlib
import json
import re

P = Path(__file__).resolve().parent
R = P.parents[3]
A = R / 'patches/oem-coldstart-compat-20261119/author-r2'
OLD = A.parent / 'author'

def digest(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()

def load(path):
    return json.loads(path.read_bytes())

def save(path, value):
    assert path.parent == P
    assert not path.exists(), path
    path.write_text(json.dumps(value, ensure_ascii=False, indent=2) + '\n', encoding='utf-8')

pins = {}
def pin(path, expected=None, size=None):
    path = path if isinstance(path, Path) else R / path
    row = dict(path=path.relative_to(R).as_posix(), sha256=digest(path), bytes=path.stat().st_size)
    if expected is not None:
        assert row['sha256'] == expected, row['path']
    if size is not None:
        assert row['bytes'] == size, row['path']
    if row['path'] in pins:
        assert pins[row['path']] == row
    pins[row['path']] = row
    return row

# Recheck all r1 source-review inputs; the rejected record remains immutable.
prior_pins = R / 'patches/oem-coldstart-compat-20261119/spec/r1/SOURCE-INPUT-PINS.json'
pin(prior_pins, '6d131abdf73410739399934d0e851649b0b38ab5d82be5ffd7a5e973198a7eff')
for row in load(prior_pins)['inputs']:
    pin(row['path'], row['sha256'], row['bytes'])
for name in ['SOURCE-RESULT.json', 'SOURCE-REVIEW.md', 'SEAL.json']:
    pin(prior_pins.parent / name)
seal_path = A / 'SOURCE-SEAL.json'
pin(seal_path, '58c7ae9d996578b23a0b1e55716093da0bcc0adb058a16c14b252da2453f9c96')
seal = load(seal_path)
pin(A / 'INPUTS.json', seal['inputsSha256'])
pin(A / 'DESIGN.md', seal['designSha256'])
pin(A / 'REVIEW-NOTES.md', seal['reviewNotesSha256'])
pin(A / 'CANDIDATE.diff', seal['diffSha256'])
inputs = load(A / 'INPUTS.json')
for group in ['sourceInputs', 'hostInputs', 'watchedFiles', 'baselineReceipts', 'designInputs']:
    for row in inputs[group]:
        pin(row['path'], row['sha256'], row['bytes'])
assert len(inputs['sourceInputs']) == 49 and len(inputs['hostInputs']) == 3
assert len(seal['sourceClosure']) == seal['sources'] == 50
assert len(seal['hostClosure']) == seal['hostClasses'] == 3
for row in seal['sourceClosure'] + seal['hostClosure']:
    pin(row['path'], row['sha256'], row['bytes'])
actual_sources = sorted(p.relative_to(R).as_posix() for p in (A / 'candidate/target/java').rglob('*.java'))
actual_hosts = sorted(p.relative_to(R).as_posix() for p in (A / 'candidate/target/decoded').rglob('*.smali'))
assert actual_sources == sorted(x['path'] for x in seal['sourceClosure'])
assert actual_hosts == sorted(x['path'] for x in seal['hostClosure'])

# Reconstruct the full production-to-candidate diff from actual fixed bytes.
baseline = {x['path']: x for x in inputs['sourceInputs'] + inputs['hostInputs']}
changes, diff = [], []
for row in seal['sourceClosure'] + seal['hostClosure']:
    target = R / row['path']
    relative = target.relative_to(A / 'candidate').as_posix()
    source = R / relative
    old = baseline.get(relative)
    if old is None:
        assert not source.exists()
        before = []
    else:
        assert digest(source) == old['sha256']
        before = source.read_text(encoding='utf-8').splitlines(True)
        if row['sha256'] == old['sha256']:
            continue
    changes.append(dict(productionPath=relative, baselineSha256=None if old is None else old['sha256'],
                        candidatePath=row['path'], candidateSha256=row['sha256']))
    diff.extend(difflib.unified_diff(before, target.read_text(encoding='utf-8').splitlines(True),
                                    fromfile=relative if old else '/dev/null', tofile=row['path']))
assert changes == seal['changedFiles'] and len(changes) == 5
assert ''.join(diff).encode() == (A / 'CANDIDATE.diff').read_bytes()

# Independently prove the r1-to-r2 implementation delta is the reviewed reset only.
old_seal = load(OLD / 'SOURCE-SEAL.json')
old_rows = {str((R / x['path']).relative_to(OLD / 'candidate')): x for x in old_seal['sourceClosure'] + old_seal['hostClosure']}
changed = []
for row in seal['sourceClosure'] + seal['hostClosure']:
    key = str((R / row['path']).relative_to(A / 'candidate'))
    old = old_rows[key]
    pin(old['path'], old['sha256'], old['bytes'])
    if old['sha256'] != row['sha256']:
        changed.append(key.replace('\\', '/'))
assert changed == ['target/java/com/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery.java']
relative = Path(changed[0])
old_source, new_source = (OLD / 'candidate' / relative), (A / 'candidate' / relative)
before = b'            try { queue(captured.manager.get(), new GlobalPlan(captured)); }'
after = b'''            try {
                if (!liveConnection(captured)) return;
                Object owner = captured.manager.get();
                // Preserve the original BT failure default before the first read-only query.
                SourceDirectory.set(owner, "mBtConnectState", Integer.valueOf(0));
                queue(owner, new GlobalPlan(captured));
            }'''
assert old_source.read_bytes().count(before) == 1
assert new_source.read_bytes() == old_source.read_bytes().replace(before, after)
actual_delta = ''.join(difflib.unified_diff(old_source.read_text().splitlines(True), new_source.read_text().splitlines(True),
    fromfile=old_source.relative_to(R).as_posix(), tofile=new_source.relative_to(R).as_posix())).encode()
pin(A / 'R1-TO-R2.diff', 'a742593b38425335968dca15a305889abd2238d1affcff8061ea6bf1949d6235')
assert actual_delta == (A / 'R1-TO-R2.diff').read_bytes()
source = new_source.read_text()
accept = source[source.index('    private static void acceptConnection('):source.index('    /** Disconnect,')]
assert accept.index('SelectionGuard.main();') < accept.index('if (connection != captured || !liveConnection(captured)) return;')
assert accept.index('if (!liveConnection(captured)) return;') < accept.index('SourceDirectory.set(owner, "mBtConnectState", Integer.valueOf(0));') < accept.index('queue(owner, new GlobalPlan(captured));')
assert not any(x in accept for x in ['event.run()', 'state(', 'MAIN.post(', 'deliver(', 'updateMediaView', 'repeatModeChanged'])
live = source[source.index('    private static boolean liveConnection('):source.index('    /** Worker-safe:')]
for token in ['captured.revoked', 'captured != connection', '!captured.binder.isBinderAlive()', 'owner == singleton()',
              'Boolean.TRUE.equals(SourceDirectory.field(owner, "mediaConnected"))',
              'SourceDirectory.field(owner, COMMON) == captured.common',
              '((IInterface) captured.common).asBinder() == captured.binder']:
    assert token in live
assert 'if (Looper.myLooper() == Looper.getMainLooper()) acceptConnection(captured);' in source
assert 'else MAIN.post(new Connected(captured));' in source
assert '@Override public void run() { acceptConnection(captured); }' in source

# Receive the corrected CRLF configuration rebound to this source seal.
binding_path = A / 'CONFIGURATION-BINDING.json'
pin(binding_path, 'd35abc17878dbebd4c434852b7aab405fedd58ce674194bb7369b4feaf82f652')
binding = load(binding_path)
assert binding['sourceSealSha256'] == digest(seal_path)
config_before = R / binding['productionConfiguration']['path']
config_after = R / binding['candidateConfiguration']['path']
pin(config_before, binding['productionConfiguration']['sha256'])
pin(config_after, binding['candidateConfiguration']['sha256'])
expected = config_before.read_bytes()
for old in set(x['before'] for x in binding['changes']):
    subset = [x for x in binding['changes'] if x['before'] == old]
    assert len(set(x['after'] for x in subset)) == 1
    old_bytes, new_bytes = ('"' + old + '"').encode(), ('"' + subset[0]['after'] + '"').encode()
    assert expected.count(old_bytes) == len(subset)
    expected = expected.replace(old_bytes, new_bytes)
assert config_after.read_bytes() == expected
assert len(expected) == 31143 and expected.count(b'\r\n') == 523
assert config_before.read_bytes().count(b'\r\n') == 523
def leaves(a, b, prefix=''):
    if isinstance(a, dict) and isinstance(b, dict):
        assert a.keys() == b.keys()
        return [x for k in a for x in leaves(a[k], b[k], prefix + ('.' if prefix else '') + k)]
    if isinstance(a, list) and isinstance(b, list):
        assert len(a) == len(b)
        return [x for i, (left, right) in enumerate(zip(a, b)) for x in leaves(left, right, prefix + '[' + str(i) + ']')]
    return [] if a == b else [dict(jsonPath=prefix, before=a, after=b)]
structural = leaves(load(config_before), load(config_after))
assert sorted(structural, key=lambda row: row['jsonPath']) == sorted(
    [{k: row[k] for k in ['jsonPath', 'before', 'after']} for row in binding['changes']], key=lambda row: row['jsonPath'])
assert len(structural) == binding['changedValues'] == 4
for row in binding['changes']:
    host = next(x for x in seal['changedFiles'] if x['productionPath'] == row['path'])
    assert host['baselineSha256'] == row['before'] and host['candidateSha256'] == row['after']
pin(A / 'CONFIGURATION.diff', binding['diffSha256'])
for row in binding['preservedEarlierArtifacts']:
    pin(row['path'], row['sha256'])
pin(binding['previousCorrectBinding']['path'], binding['previousCorrectBinding']['sha256'])
previous_config = OLD / 'configuration-r2/candidate/metadata/feature-generation.json'
pin(previous_config, '3d1e5909d71cbdfb51290b0c6344aa26c7bd21f7ccf354b28dd784f489961dc3')
assert config_after.read_bytes() == previous_config.read_bytes()

# Read-only verification of reflected declarations against actual smali text.
reflection = A / 'REFLECTION-CONTRACTS.json'
pin(reflection, 'bce0a1e4eced996591f1228aa009b4a7ce8feb6732a0d847eec55e241e7a2c65')
contracts = load(reflection)
assert contracts['status'] == 'passed'
for contract in contracts['contracts']:
    pin(contract['path'], contract['sha256'])
    text = (R / contract['path']).read_text()
    assert re.search(r'^\.class[^\n]* ' + re.escape(contract['owner']) + r'\s*$', text, re.M)
    for method in contract['methods']:
        assert method['declaration'] in text.splitlines()
    for field in contract['fields']:
        assert '.field ' + field['declaration'] in text.splitlines()

# Pin every current author source/config tool, never execute them.
for path in sorted(A.glob('*.py')):
    pin(path)
for name in ['REVISION.md', 'REVISION-DELTA.json', 'GENERATION-AUTHORIZATION.json', 'GENERATION-ADAPTER.json']:
    pin(A / name)
adapter = load(A / 'GENERATION-ADAPTER.json')
template = R / adapter['template']['path']
adapted = R / adapter['adapter']['path']
pin(template, adapter['template']['sha256'])
pin(adapted, adapter['adapter']['sha256'])
expected = template.read_text()
for row in adapter['bindings']:
    assert expected.count(row['before']) == row['occurrences']
    expected = expected.replace(row['before'], row['after'])
assert expected == adapted.read_text()
def guards(text):
    return [ast.dump(n, include_attributes=False) for n in ast.walk(ast.parse(text))
            if isinstance(n, ast.Assert) or isinstance(n, ast.Call) and isinstance(n.func, ast.Name) and n.func.id == 'require']
def run_node(text):
    return next(ast.dump(n, include_attributes=False) for n in ast.walk(ast.parse(text)) if isinstance(n, ast.FunctionDef) and n.name == 'run')
assert len(guards(template.read_text())) == 31
assert guards(template.read_text()) == guards(adapted.read_text())
assert run_node(template.read_text()) == run_node(adapted.read_text())
assert adapter['sourceSealSha256'] == digest(seal_path)
pin(R / 'patches/neta-source-static-20261119/validate_candidate_r2.py')
for name in ['aep_runtime.py', 'platform_abi.py']:
    pin(R / 'patches/selected-observation-lifecycle-candidate-20261112-r2/support' / name)
pin(Path(__file__))

pin_rows = sorted(pins.values(), key=lambda row: row['path'])
pin_path = P / 'SOURCE-INPUT-PINS.json'
save(pin_path, pin_rows)
result = dict(axis='Spec', revision='r2', verdict='ACCEPT_SOURCE_STATIC', accepted=True,
    counts=dict(P1=0, P2=0, P3=0), P1=0, P2=0, P3=0, findings=[],
    inputPins=pin_path.name, inputPinsFile=pin_path.relative_to(R).as_posix(), inputPinsSha256=digest(pin_path), inputPinsCount=len(pin_rows), inputCount=len(pin_rows),
    sourceSealSha256=digest(seal_path), configurationBindingSha256=digest(binding_path),
    sourceClosure=50, hostClasses=3, changedImplementationFilesFromR1=1,
    allOther49SourceAnd3HostBytesIdentical=True, actualProductionDiffMatched=True,
    btDefault=dict(mainThread=True, exactLiveConnectionBeforeReset=True, value=0, beforeGlobalPlanQueue=True, extraUiEvent=False),
    configuration=dict(changedHashValues=4, bytes=31143, crlfCount=523, allOtherBytesRetained=True, boundToR2Source=True),
    generationDriver=dict(guards=31, guardsAstIdentical=True, runFunctionAstIdentical=True),
    resolvedPriorFindings=['S-C03-R1-01', 'S-C03-CONFIG-01'],
    productionWrites=False, generationExecuted=False, validatorExecuted=False, testsRun=False,
    syntheticEvents=False, fullApkBuilt=False, deviceOperations=0, runtimeVerified=False,
    remainingGate='Independent reception of existing isolated generation/actual SDK-host union/API28 strict locals outputs and formal production integration.')
save(P / 'SOURCE-RESULT.json', result)
print(json.dumps(dict(verdict=result['verdict'], counts=result['counts'], sourceResultSha256=digest(P / 'SOURCE-RESULT.json'),
    inputPinsSha256=digest(pin_path), inputCount=len(pin_rows), changedImplementationFiles=changed,
    sourceSealSha256=digest(seal_path), configurationSha256=digest(config_after)), ensure_ascii=False))
