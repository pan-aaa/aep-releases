"""Receive existing r2 failure outputs using pure hashes and canonical comparisons."""
from pathlib import Path
import ast, hashlib, json, re, sys

P = Path(__file__).resolve().parent
R = P.parents[3]
A = R / 'patches/oem-coldstart-compat-20261119/author-r2'
V = A / 'validation'
pins = {}
def sha(path): return hashlib.sha256(path.read_bytes()).hexdigest()
def read(path): return json.loads(path.read_bytes())
def pin(path, expected=None):
    path = path if isinstance(path, Path) else Path(path)
    path = path if path.is_absolute() else R / path
    try: name = path.relative_to(R).as_posix()
    except ValueError: name = path.as_posix()
    row = dict(path=name, sha256=sha(path), bytes=path.stat().st_size)
    if expected is not None: assert row['sha256'] == expected, name
    if name in pins: assert pins[name] == row
    pins[name] = row
    return row
def save(name, value):
    path = P / name
    assert not path.exists()
    path.write_text(json.dumps(value, ensure_ascii=False, indent=2) + '\n', encoding='utf-8')

pin(P / 'SOURCE-RESULT.json', '3df9dfd56f183f68b33f2f7fcc769a13826a80108f60221cf1e01147cb46d1d3')
pin(P / 'SOURCE-REVIEW-SEAL.json', '947ef33002dbad5669506452a2c0f1638a6aee46161b5cb997c5d92376afe031')
pin(P / 'SOURCE-INPUT-PINS.json', '88617069831da7c1ce5c8df634a962e056cddfbad6a7d785ffbe239ce466eef7')
for row in read(P / 'SOURCE-INPUT-PINS.json'):
    assert pin(row['path'], row['sha256'])['bytes'] == row['bytes']
gp = A / 'candidate-generation-z0wtaw0i/report.json'
pin(gp, '6d516a8b38827be52bdb68e6dae539a43a93aa6f09c7c296815848cf01ac0a97')
generation = read(gp)
assert generation['status'] == 'passed' and generation['installed'] is False
assert generation['inputsUnchanged'] and not generation['stubInDex']
assert len(generation['sources']) == 50 and len(generation['generated']) == 221
assert len(generation['commands']) == 9 and all(row['exitCode'] == 0 for row in generation['commands'])
assert not generation['closure']['unresolvedClasses'] and not generation['staticChecks']['errors']
for row in list(generation['tools'].values()) + [generation['configuration'], generation['driver']]:
    pin(row['path'], row['sha256'])
for group in ['sources', 'compileOnlyStubs', 'hostContracts', 'preservedHostClasses', 'dex']:
    for row in generation[group]: pin(row['path'], row['sha256'])
for row in generation['classInputs']:
    pin(gp.parent / row['path'], row['sha256'])
for path, expected in generation['generatorScripts'].items(): pin(path, expected)
seal = read(A / 'SOURCE-SEAL.json')
assert {row['path']: row['sha256'] for row in seal['sourceClosure']} == {row['path']: row['sha256'] for row in generation['sources']}
selected = {}
for row in generation['generated']:
    path = R / row['generatedPath']; pin(path, row['sha256'])
    selected[row['class']] = path
sys.path[:0] = [str(R / 'scripts'), str(R / 'patches/selected-observation-lifecycle-candidate-20261112-r2/support')]
from snapshot_log_methods import parse_methods
from release_contract import outside_methods
from aep_runtime import canonical_smali
for row in seal['hostClosure']:
    path = R / row['path']; pin(path, row['sha256'])
    owner = parse_methods(path.read_bytes())[0]
    assert owner not in selected
    selected[owner] = path
assert len(selected) == 224
canonical_source = R / 'scripts/verify_release.py'
pin(canonical_source, 'c67a6ffa0c381e15bc3d65790064e0b291bc698f1a14f2f9200eca0160bb8073')
nodes = [n for n in ast.parse(canonical_source.read_bytes()).body
    if isinstance(n, ast.FunctionDef) and n.name in ['canonical_class', 'normalized']
    or isinstance(n, ast.Assign) and any(isinstance(t, ast.Name) and t.id in ['_const4_literal', '_const16_literal'] for t in n.targets)]
assert len(nodes) == 4
namespace = dict(re=re, parse_methods=parse_methods, outside_methods=outside_methods,
    _historical_normalized=lambda text, sig: (canonical_smali(text), None))
exec(compile(ast.Module(body=nodes, type_ignores=[]), str(canonical_source), 'exec'), namespace)
canonical = lambda data: namespace['canonical_class'](data, namespace['normalized'], canonical_smali)
host_owners = {parse_methods((R / row['path']).read_bytes())[0] for row in seal['hostClosure']}
all_readback = {parse_methods(path.read_bytes())[0]: path for path in (V / 'readback').rglob('*.smali')}
assert all_readback.keys() == selected.keys()
mismatches = []
changed_methods = {}
for owner, path in sorted(selected.items()):
    union = V / 'smali' / (owner[1:-1] + '.smali')
    assert union.read_bytes() == path.read_bytes(); pin(union)
    rb = V / 'readback-locals' / (owner[1:-1] + '.smali') if owner in host_owners else all_readback[owner]
    pin(rb)
    left, right = canonical(path.read_bytes()), canonical(rb.read_bytes())
    if left != right:
        mismatches.append(owner)
        assert left[:2] == right[:2]
        assert left[2].keys() == right[2].keys()
        changed_methods[owner] = sorted(sig for sig in left[2] if left[2][sig] != right[2][sig])
assert mismatches == read(V / 'READBACK-MISMATCHES.json') == ['Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;']
failure = read(A / 'READBACK-FAILURE.json')
assert changed_methods[mismatches[0]] == failure['changedMethods'] and len(failure['changedMethods']) == 5
for field in ['candidate', 'readback', 'comparatorSource']:
    pin(failure[field]['path'], failure[field]['sha256'])
report = read(V / 'REPORT.json')
assert report['status'] == 'failed' and report['failure'] == "AssertionError('Strict readback differs')"
assert len(report['commands']) == 5 and all(row['exitCode'] == 0 for row in report['commands'])
assert report['actualTargetDefinitions'] == 11316 and report['sdkDefinitions'] == 6270
abi = read(V / 'SDK-ACTUAL-HOST-ABI.json')
assert not abi['errors'] and not abi['unresolvedInheritedMembers']
adapter = read(A / 'VALIDATION-ADAPTER.json')
pin(adapter['template']['path'], adapter['template']['sha256'])
pin(adapter['adapter']['path'], adapter['adapter']['sha256'])
bound = (R / adapter['template']['path']).read_text()
for row in adapter['bindings']:
    assert bound.count(row['before']) == 1
    bound = bound.replace(row['before'], row['after'])
assert bound.count('    hostOwners=set()\n') == 1
bound = bound.replace('    hostOwners=set()\n', '    hostOwners=set()\n' + adapter['hostUnionInjection'])
assert bound == (R / adapter['adapter']['path']).read_text()
for name in ['READBACK-FAILURE.json', 'READBACK-FAILURE.diff', 'VALIDATION-ADAPTER.json']:
    pin(A / name)
for name in ['REPORT.json', 'SDK-ACTUAL-HOST-ABI.json', 'ACTUAL-HOST-INPUTS.json', 'READBACK-MISMATCHES.json', 'candidate-host.dex', 'HostRuntimeDex.java']:
    pin(V / name)
for folder in [gp.parent / 'logs', V / 'logs']:
    for path in sorted(folder.glob('*.txt')): pin(path)
for path in sorted((V / 'readback-locals').rglob('*.smali')): pin(path)
for path in sorted((V / 'readback').rglob('*.smali')): pin(path)
pin(Path(__file__))
rows = sorted(pins.values(), key=lambda row: row['path'])
save('GENERATED-INPUT-PINS.json', rows)
pins_path = P / 'GENERATED-INPUT-PINS.json'
finding = dict(id='S-C03-R2-G01', priority=2, title='Strict host readback differs in five new methods',
    path=(V / 'READBACK-MISMATCHES.json').relative_to(R).as_posix(),
    body='The unchanged strict comparator rejects MediaStatusManager: five added methods share a terminal branch label in the candidate, while the actual API28 locals readback contains distinct conditional/goto aliases at the same terminal position. All 221 generated and the other two host classes compare equal. Preserve this failed revision and supply a separately sealed host representation that passes the existing comparator.')
result = dict(axis='Spec', revision='r2', verdict='REJECT_GENERATED_STATIC', accepted=False,
    findings=[finding], counts=dict(P1=0, P2=1, P3=0), P1=0, P2=1, P3=0,
    inputPins='GENERATED-INPUT-PINS.json', inputPinsFile=pins_path.relative_to(R).as_posix(),
    inputPinsSha256=sha(pins_path), inputPinsCount=len(rows),
    sourceSealSha256=sha(A / 'SOURCE-SEAL.json'), sourceStaticAccepted=True,
    generation=dict(path=gp.relative_to(R).as_posix(), sha256=sha(gp), sources=50, generatedClasses=221, commands=9, allExitZero=True, installed=False),
    validation=dict(commands=5, allExitZero=True, selectedClasses=224, generatedClasses=221, hostClasses=3,
        actualHostDefinitions=11316, sdkDefinitions=6270, abiErrors=0, unresolvedInheritedMembers=0,
        strictReadbackEqual=False, mismatchClasses=mismatches, changedMethods=changed_methods),
    comparatorUnchanged=True, actualHostManifestExhaustivelyRehashed=False,
    generationExecuted=False, validatorExecuted=False, productionWrites=False, testsRun=False,
    syntheticEvents=False, fullApkBuilt=False, deviceOperations=0, runtimeVerified=False)
save('GENERATED-RESULT.json', result)
print(json.dumps(dict(verdict=result['verdict'], resultSha256=sha(P / 'GENERATED-RESULT.json'),
    inputPinsSha256=sha(pins_path), inputPinsCount=len(rows), mismatches=mismatches)))
