"""Read-only r2 strict-readback failure reception; never invokes author tools."""
from pathlib import Path
import ast
import hashlib
import json
import re

R = Path(__file__).resolve().parents[4]
O = Path(__file__).resolve().parent
A = O.parents[1] / 'author-r2'
G = A / 'candidate-generation-z0wtaw0i'
V = A / 'validation'
pins = {}


def sha(data):
    return hashlib.sha256(data).hexdigest()


def pin(path, expected=None):
    path = path.resolve()
    data = path.read_bytes()
    digest = sha(data)
    assert expected is None or digest == expected, str(path)
    pins[path.relative_to(R).as_posix()] = dict(path=path.relative_to(R).as_posix(),
        bytes=len(data), sha256=digest)
    return data


def read(path, expected=None):
    return json.loads(pin(path, expected))


def functions(relative, names, namespace):
    path = R / relative
    tree = ast.parse(pin(path))
    nodes = [node for node in tree.body if isinstance(node, ast.FunctionDef) and node.name in names]
    assert {node.name for node in nodes} == names
    exec(compile(ast.Module(body=nodes, type_ignores=[]), str(path), 'exec'), namespace)


ns = dict(re=re, sha256=sha)
functions('scripts/snapshot_log_methods.py', {'parse_methods'}, ns)
functions('scripts/release_contract.py', {'outside_methods'}, ns)
functions('.tools/app-enhance/scripts/aep_runtime.py', {'uncomment', 'canonical_smali'}, ns)
ns['_historical_normalized'] = lambda text, signature: (ns['canonical_smali'](text), None)
path = R / 'scripts/verify_release.py'
tree = ast.parse(pin(path, 'c67a6ffa0c381e15bc3d65790064e0b291bc698f1a14f2f9200eca0160bb8073'))
nodes = [node for node in tree.body
    if isinstance(node, ast.FunctionDef) and node.name in {'canonical_class', 'normalized'}
    or isinstance(node, ast.Assign) and any(isinstance(target, ast.Name)
        and target.id in {'_const4_literal', '_const16_literal'} for target in node.targets)]
assert len(nodes) == 4
exec(compile(ast.Module(body=nodes, type_ignores=[]), str(path), 'exec'), ns)


def canonical(path):
    return ns['canonical_class'](pin(path), ns['normalized'], ns['canonical_smali'])


def instruction_targets(text):
    """Diagnosis only: preserve opcodes/registers/directives; resolve labels to instruction ordinal."""
    rows = text.splitlines()
    ordinal, labels = 0, {}
    for line in rows:
        if line.startswith(':'):
            assert line not in labels
            labels[line] = ordinal
        elif not line.startswith('.'):
            ordinal += 1
    resolved = []
    for line in rows:
        if line.startswith(':'):
            continue
        resolved.append(re.sub(r':label_[0-9]+', lambda match: '@' + str(labels[match[0]]), line))
    return resolved, ordinal


source = read(O / 'SOURCE-RESULT.json', '6b5e24e593205572382d707781295fd69c92402dde197e6e6de248c4f5bef5ab')
assert source['accepted'] and source['findings'] == []
source_pins = read(R / source['inputPinsFile'], source['inputPinsSha256'])
assert len(source_pins['inputs']) == source['inputPinsCount'] == 295
source_pin_drifts = []
for row in source_pins['inputs']:
    data = pin(R / row['path'])
    if sha(data) != row['sha256'] or len(data) != row['bytes']:
        source_pin_drifts.append(dict(path=row['path'], beforeSha256=row['sha256'],
            afterSha256=sha(data), beforeBytes=row['bytes'], afterBytes=len(data)))
assert [row['path'] for row in source_pin_drifts] == [
    'patches/oem-coldstart-compat-20261119/author-r2/finalize_verification.py']
seal = read(A / 'SOURCE-SEAL.json', '58c7ae9d996578b23a0b1e55716093da0bcc0adb058a16c14b252da2453f9c96')
generation = read(G / 'report.json', '6d516a8b38827be52bdb68e6dae539a43a93aa6f09c7c296815848cf01ac0a97')
validation = read(V / 'REPORT.json')
assert generation['status'] == 'passed' and generation['installed'] is False
assert generation['inputsUnchanged'] and not generation['stubInDex']
assert len(generation['sources']) == 50 and len(generation['generated']) == 221
assert len(generation['commands']) == 9 and len(validation['commands']) == 5
assert all(row['exitCode'] == 0 for row in generation['commands'] + validation['commands'])
assert validation['status'] == 'failed' and validation['failure'] == "AssertionError('Strict readback differs')"
assert validation['candidateNotInstalled'] and not validation['productionWrites']
abi = read(V / 'SDK-ACTUAL-HOST-ABI.json')
assert abi['errors'] == abi['unresolvedInheritedMembers'] == []
expected = read(V / 'READBACK-MISMATCHES.json')
assert expected == ['Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;']
assert all(sha(pin(R / row['path'])) == row['sha256'] for row in generation['sources'])
selected = {row['class']: (R / row['generatedPath'], V / 'readback' / (row['class'][1:-1] + '.smali'))
    for row in generation['generated']}
for row in generation['generated']:
    pin(R / row['generatedPath'], row['sha256'])
for row in seal['hostClosure']:
    candidate = R / row['path']
    owner, _ = ns['parse_methods'](pin(candidate, row['sha256']))
    assert owner not in selected
    selected[owner] = (candidate, V / 'readback-locals' / (owner[1:-1] + '.smali'))
assert len(selected) == 224
mismatches, changed_methods = [], []
for owner, (candidate, readback) in selected.items():
    before, after = canonical(candidate), canonical(readback)
    if before == after:
        continue
    mismatches.append(owner)
    assert before[:2] == after[:2] and before[2].keys() == after[2].keys()
    for signature, old_text in before[2].items():
        new_text = after[2][signature]
        if old_text == new_text:
            continue
        left, count = instruction_targets(old_text)
        right, other_count = instruction_targets(new_text)
        assert left == right and count == other_count
        # The only additional representation is one alias at the terminal return.
        old_rows, new_rows = old_text.splitlines(), new_text.splitlines()
        assert len(new_rows) == len(old_rows) + 1
        assert new_rows[-2] == old_rows[-2] == 'return-void'
        changed_methods.append(dict(owner=owner, signature=signature, instructions=count,
            instructionRegisterDirectiveAndTargetSequenceEqual=True, extraSameInstructionAlias=1))
assert mismatches == expected and len(changed_methods) == 5
failure = read(A / 'READBACK-FAILURE.json')
pin(A / 'READBACK-FAILURE.diff')
assert set(failure['changedMethods']) == {row['signature'] for row in changed_methods}
assert failure['outsideMethodsAndFieldsEqual'] and not failure['comparatorChanged']
pin(Path(__file__))


def save(path, value):
    with path.open('x', encoding='utf-8', newline='\n') as stream:
        json.dump(value, stream, ensure_ascii=False, indent=2)
        stream.write('\n')


summary = dict(candidateJava=50, generatedClasses=221, modifiedHosts=3,
    strictComparisonsIndependentlyRepeated=224, strictMismatchedClasses=1,
    mismatchedNewHostMethods=5, generatorCommands=9, validationCommands=5,
    allCommandExitsZero=True, abiErrors=0, unresolvedInheritedMembers=0,
    exactInstructionRegisterDirectiveAndControlFlowTargetsRetained=True,
    sourceTextAcceptanceRetained=True, priorSourceReceiptAllPinsCurrent=False,
    changedNonSourcePreparationTools=len(source_pin_drifts), comparatorUnchanged=True)
save(O / 'GENERATED-INPUT-PINS.json', dict(inputs=sorted(pins.values(), key=lambda row: row['path']), verified=summary))
save(O / 'GENERATED-RESULT.json', dict(accepted=False, counts=dict(P1=0, P2=1, P3=0),
    findings=[dict(priority='P2', title='Strict API28 readback gate fails for the modified MediaStatusManager',
        path=failure['candidate']['path'],
        body='The unchanged strict comparator independently reports one class mismatch across five new methods. Each difference is a terminal if/goto label alias at the same instruction, with identical opcode, register, directive and resolved control-flow target sequence. This is a static acceptance blocker; source acceptance remains valid. A separately sealed revision must pass the existing comparator.')],
    sourceSealSha256=sha((A / 'SOURCE-SEAL.json').read_bytes()), generationSha256=sha((G / 'report.json').read_bytes()),
    inputPinsFile=(O / 'GENERATED-INPUT-PINS.json').relative_to(R).as_posix(),
    inputPinsSha256=sha((O / 'GENERATED-INPUT-PINS.json').read_bytes()), inputPinsCount=len(pins),
    inputPinsArrayKey='inputs', verified=summary, methodDiagnostics=changed_methods,
    priorSourceInputPinDrifts=source_pin_drifts,
    runtimeVerified=False, testsRun=False, syntheticEvents=False,
    buildOrGenerationRunByReviewer=False, productionWritesByReviewer=False, deviceOperationsByReviewer=0,
    boundary='Read-only reception of actual artifacts and pure parsing only. Diagnostic instruction-target equality does not replace or relax strict acceptance.'))
print(json.dumps(dict(status='r2_actual_strict_failure_confirmed', summary=summary,
    resultSha256=sha((O / 'GENERATED-RESULT.json').read_bytes()),
    inputPinsSha256=sha((O / 'GENERATED-INPUT-PINS.json').read_bytes()), inputPinsCount=len(pins))))
