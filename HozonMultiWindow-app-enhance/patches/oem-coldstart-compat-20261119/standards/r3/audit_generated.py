"""Read-only reception of actual r3 artifacts; no generation, assembly, tests or installation."""
from pathlib import Path
import ast
import difflib
import hashlib
import json
import re
import struct
import zipfile
import zlib

R = Path(__file__).resolve().parents[4]
O = Path(__file__).resolve().parent
A = O.parents[1] / 'author-r3'
G = A / 'candidate-generation-z4zartfm'
V = A / 'validation'
VERIFICATION_SHA = '548675367f3f7ea66697154317c151d9c2ebfe977e1be880f72d6c3fbfb12593'
pins = {}


def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def locate(value):
    path = Path(value)
    return path if path.is_absolute() else R / path


def pin(path, expected=None):
    path = path.resolve()
    data = path.read_bytes()
    digest = hashlib.sha256(data).hexdigest()
    assert expected is None or digest == expected, str(path)
    relative = path.relative_to(R).as_posix() if path.is_relative_to(R) else str(path)
    row = dict(path=relative, bytes=len(data), sha256=digest)
    assert relative not in pins or pins[relative] == row
    pins[relative] = row
    return data


def read(path, expected=None):
    return json.loads(pin(path, expected))


def verify(row, field='path', base=None):
    path = base / row[field] if base else locate(row[field])
    data = pin(path, row['sha256'])
    assert 'bytes' not in row or len(data) == row['bytes']
    return path


def guards(source):
    return [ast.dump(node, include_attributes=False) for node in ast.walk(ast.parse(source))
        if isinstance(node, ast.Assert) or isinstance(node, ast.Call)
        and isinstance(node.func, ast.Name) and node.func.id == 'require']


def run_node(source):
    return next(ast.dump(node, include_attributes=False) for node in ast.walk(ast.parse(source))
        if isinstance(node, ast.FunctionDef) and node.name == 'run')


def dex_owners(path):
    data = pin(path)
    assert data[:4] == b'dex\n' and data[7] == 0
    assert len(data) == struct.unpack_from('<I', data, 32)[0]
    assert struct.unpack_from('<I', data, 36)[0] == 112
    assert struct.unpack_from('<I', data, 40)[0] == 0x12345678
    assert data[12:32] == hashlib.sha1(data[32:]).digest()
    assert struct.unpack_from('<I', data, 8)[0] == zlib.adler32(data[12:]) & 0xffffffff
    ns, so, nt, to = struct.unpack_from('<IIII', data, 56)
    nc, co = struct.unpack_from('<II', data, 96)
    def string(index):
        offset = struct.unpack_from('<I', data, so + index * 4)[0]
        while data[offset] & 128:
            offset += 1
        offset += 1
        return data[offset:data.index(0, offset)].decode('utf-8')
    owners = set()
    for index in range(nc):
        type_index = struct.unpack_from('<I', data, co + index * 32)[0]
        assert type_index < nt
        string_index = struct.unpack_from('<I', data, to + type_index * 4)[0]
        assert string_index < ns
        owners.add(string(string_index))
    assert len(owners) == nc
    return owners


def functions(relative, names, namespace):
    path = R / relative
    nodes = [node for node in ast.parse(pin(path)).body if isinstance(node, ast.FunctionDef) and node.name in names]
    assert {node.name for node in nodes} == names
    exec(compile(ast.Module(body=nodes, type_ignores=[]), str(path), 'exec'), namespace)


def canonical_parser():
    namespace = dict(re=re, sha256=lambda raw: hashlib.sha256(raw).hexdigest())
    functions('scripts/snapshot_log_methods.py', {'parse_methods'}, namespace)
    functions('scripts/release_contract.py', {'outside_methods'}, namespace)
    functions('patches/selected-observation-lifecycle-candidate-20261112-r2/support/aep_runtime.py',
        {'uncomment', 'canonical_smali'}, namespace)
    namespace['_historical_normalized'] = lambda text, signature: (namespace['canonical_smali'](text), None)
    path = R / 'scripts/verify_release.py'
    nodes = [node for node in ast.parse(pin(path)).body
        if isinstance(node, ast.FunctionDef) and node.name in {'canonical_class', 'normalized'}
        or isinstance(node, ast.Assign) and any(isinstance(target, ast.Name)
            and target.id in {'_const4_literal', '_const16_literal'} for target in node.targets)]
    assert len(nodes) == 4
    exec(compile(ast.Module(body=nodes, type_ignores=[]), str(path), 'exec'), namespace)
    return namespace, lambda path: namespace['canonical_class'](pin(path), namespace['normalized'], namespace['canonical_smali'])


source = read(O / 'SOURCE-RESULT.json', 'ebb8a467f381f3b6856b5f006e05e067b8e8159208ab144b00b441089cd4c9ec')
assert source['accepted'] and source['findings'] == []
source_pins = read(locate(source['inputPinsFile']), source['inputPinsSha256'])
assert len(source_pins['inputs']) == source['inputPinsCount'] == 388
for row in source_pins['inputs']:
    verify(row)
seal = read(A / 'SOURCE-SEAL.json', '76e59a9059be1e77dfefb9ab23b28745cdaea41c453a72396b31125c6ab29d6d')
generation = read(G / 'report.json', 'ff0bda0cc90ef3095fa4de9d61c07fd5a73055757b44506f49879207325b34a0')
validation = read(V / 'REPORT.json', '07d9bee085a22692b133244576697e2e155b7e441935f707801a163f9d039d22')
verification = read(A / 'VERIFICATION.json', VERIFICATION_SHA)
assert verification['staticStatus'] == 'passed' and verification['authorStaticAccepted'] is True
for row in verification['artifacts']:
    verify(row)
assert generation['status'] == validation['status'] == 'passed'
assert generation['installed'] is False and generation['inputsUnchanged'] and not generation['stubInDex']
assert len(generation['sources']) == 50 and len(generation['generated']) == len(generation['classInputs']) == 221
assert len(generation['commands']) == 9 and len(validation['commands']) == 5
assert all(row['exitCode'] == 0 for row in generation['commands'] + validation['commands'])
assert verification['generationCommands'] == generation['commands'] and verification['validationCommands'] == validation['commands']
assert not generation['closure']['unresolvedClasses'] and not generation['staticChecks']['errors']
assert validation['strictDebugOnlyReadbackEqual'] and validation['actualTargetUnchangedDuringValidation']
assert validation['sourceGenerationSha256'] == sha(G / 'report.json')
assert validation['selectedClasses'] == 224 and validation['generatedClasses'] == 221 and validation['hostClasses'] == 3
assert validation['actualTargetDefinitions'] == 11316 and validation['sdkDefinitions'] == 6270
assert validation['canonicalSourceSha256'] == sha(R / 'scripts/verify_release.py')
abi = read(V / 'SDK-ACTUAL-HOST-ABI.json', '915ec7e05a9154a6aa61abef6b795e40de89e4aa47ae3dc12d49c2cbebdb739d')
assert abi['errors'] == abi['unresolvedInheritedMembers'] == []
assert read(V / 'READBACK-MISMATCHES.json') == []
adapter_results = {}
for name in ['GENERATION-ADAPTER.json', 'VALIDATION-ADAPTER.json']:
    manifest = read(A / name)
    template = verify(manifest['template']).read_text('utf-8')
    actual = verify(manifest['adapter']).read_text('utf-8')
    reconstructed = template
    for binding in manifest['bindings']:
        assert reconstructed.count(binding['before']) == binding.get('occurrences', 1)
        reconstructed = reconstructed.replace(binding['before'], binding['after'])
    if name.startswith('VALIDATION'):
        marker = '    hostOwners=set()\n'
        assert reconstructed.count(marker) == 1
        reconstructed = reconstructed.replace(marker, marker + manifest['hostUnionInjection'])
    assert reconstructed == actual
    assert run_node(template) == run_node(actual)
    if name.startswith('GENERATION'):
        assert guards(template) == guards(actual) and len(guards(actual)) == 31
    else:
        without_injection = actual.replace(manifest['hostUnionInjection'], '')
        bound = template
        for binding in manifest['bindings']:
            bound = bound.replace(binding['before'], binding['after'])
        assert without_injection == bound
        assert len(guards(template)) == 19
    adapter_results[name] = dict(exactReconstruction=True, originalGuardsUnchanged=True,
        runFunctionAstUnchanged=True, originalGuards=len(guards(template)), actualGuards=len(guards(actual)))
for row in generation['tools'].values():
    verify(row)
for path, digest in generation['generatorScripts'].items():
    pin(locate(path), digest)
verify(generation['configuration'])
verify(generation['driver'])
assert generation['driver']['api'] == 28
for group in ['compileOnlyStubs', 'hostContracts', 'preservedHostClasses']:
    for row in generation[group]:
        verify(row)
for row in generation['compileOnlyStubs']:
    pin(G / 'stub-src' / Path(row['path']).name, row['sha256'])
for row in generation['sources']:
    verify(row)
    pin(G / 'src' / row['path'].split('/target/java/', 1)[1], row['sha256'])
assert {row['path']: row['sha256'] for row in generation['sources']} == {row['path']: row['sha256'] for row in seal['sourceClosure']}
command = next(row for row in generation['commands'] if row['label'] == 'compile-features')
assert {str(Path(arg).resolve()) for arg in command['argv'] if arg.endswith('.java')} == {
    str(path.resolve()) for path in (G / 'src').rglob('*.java')}
for row in generation['classInputs']:
    verify(row, base=G)
assert {row['path'] for row in generation['classInputs']} == {path.relative_to(G).as_posix() for path in (G / 'classes').rglob('*.class')}
selected = {row['class']: row for row in generation['generated']}
host_selected = {}
ns, canonical = canonical_parser()
for row in seal['hostClosure']:
    path = verify(row)
    owner, _ = ns['parse_methods'](path.read_bytes())
    assert owner not in selected and owner not in host_selected
    host_selected[owner] = path
all_owners = selected.keys() | host_selected.keys()
for owner, row in selected.items():
    verify(row, 'generatedPath')
    pin(V / 'smali' / (owner[1:-1] + '.smali'), row['sha256'])
    assert (G / 'classes' / (owner[1:-1] + '.class')).is_file()
for owner, path in host_selected.items():
    pin(V / 'smali' / (owner[1:-1] + '.smali'), sha(path))
for folder, expected in [(G / 'smali/classes', selected.keys()), (V / 'smali', all_owners),
                         (V / 'readback', all_owners), (V / 'readback-locals', all_owners)]:
    files = list(folder.rglob('*.smali'))
    assert len(files) == len(expected)
    owners = {ns['parse_methods'](pin(path))[0] for path in files}
    assert owners == expected
for row in generation['dex']:
    path = verify(row)
    assert dex_owners(path) == set(row['classes']) == selected.keys()
assert set(generation['dexClasses']) == selected.keys()
assert dex_owners(V / 'candidate-host.dex') == all_owners
assert sha(V / 'candidate-host.dex') == validation['assembledDexSha256'] == verification['assembledDexSha256']
revision = read(A / 'REVISION-DELTA.json')
prior_dex = verify(revision['preservedPriorUnionDex'])
assert pin(V / 'candidate-host.dex') == pin(prior_dex)
assert verification['priorRevisionUnionDexByteEqual'] is True
for owner, row in selected.items():
    assert canonical(locate(row['generatedPath'])) == canonical(V / 'readback' / (owner[1:-1] + '.smali')), owner
for owner, path in host_selected.items():
    assert canonical(path) == canonical(V / 'readback-locals' / (owner[1:-1] + '.smali')), owner

audited = read(A / 'GENERATED-INVENTORY.json', '2a67c9f4fe8c69c1a8fa2442bfbc5a1b9a738d2f0bf325ca8c8866212e8d9bdf')
author_map = {row['class']: row for row in audited['inventory']}
assert author_map.keys() == selected.keys()
changed, semantic_changed, new_owners, delta_diff = [], [], [], []
families = ['Lcom/hozonauto/netahome/dockcard/media/sources/' + name for name in ['SourceRuntime', 'OemConnectionRecovery']]
for owner, row in selected.items():
    before, after = locate(row['path']), locate(row['generatedPath'])
    prior = sha(before) if before.exists() else None
    raw = prior != row['sha256']
    semantic = prior is None or canonical(before) != canonical(after)
    declared = author_map[owner]
    assert declared['baselineSha256'] == prior and declared['sha256'] == row['sha256']
    assert declared['newClass'] == (prior is None) and declared['rawChanged'] == raw
    assert declared['strictCanonicalChanged'] == semantic
    assert not semantic or any(owner == family + ';' or owner.startswith(family + '$') for family in families), owner
    if prior is None:
        new_owners.append(owner)
    if raw:
        changed.append(dict(owner=owner, path=row['path'], beforeSha256=prior,
            afterSha256=row['sha256'], semanticChanged=semantic))
        delta_diff.extend(difflib.unified_diff(before.read_text('utf-8').splitlines(True) if prior else [],
            after.read_text('utf-8').splitlines(True), fromfile=row['path'] if prior else '/dev/null', tofile=row['generatedPath']))
    if semantic:
        semantic_changed.append(owner)
assert len(changed) == audited['rawDeltaCount'] == verification['generatedRawDeltaCount']
assert len(semantic_changed) == audited['strictCanonicalDeltaCount'] == verification['generatedStrictCanonicalDeltaCount']
assert len(new_owners) == audited['newClassCount'] == verification['newClassCount'] == 10
assert ''.join(delta_diff).encode() == pin(A / 'GENERATED-DELTA.diff')
assert {row['class'] for row in audited['rawDeltas']} == {row['owner'] for row in changed}
assert {row['class'] for row in audited['strictCanonicalDeltas']} == set(semantic_changed)

accessor_receipt = read(A / 'SOURCE-RUNTIME-ACCESSORS.json')
def accessors(path):
    _, methods = ns['parse_methods'](pin(path))
    result = {}
    for signature, method in methods.items():
        if re.match(r'access\$[0-9]+\(', signature):
            text = ns['normalized'](method['text'], signature)[0]
            body = re.sub(r'(?m)^(\.method\s+.*?)(access\$[0-9]+)(\()', r'\1ACCESSOR\3', text)
            result[signature] = body
    return result
before_access = accessors(verify(accessor_receipt['baseline']))
after_access = accessors(verify(accessor_receipt['candidate']))
assert len(before_access) == accessor_receipt['oldAccessorCount'] and len(after_access) == accessor_receipt['newAccessorCount']
for row in accessor_receipt['matches']:
    actual = [key for key, body in after_access.items() if body == before_access[row['before']]]
    assert actual == row['matchingAfter']
    assert hashlib.sha256(before_access[row['before']].encode()).hexdigest() == row['identicalNormalizedBodySha256']
with zipfile.ZipFile(locate(generation['tools']['android']['path'])) as archive:
    assert sum(name.endswith('.class') for name in archive.namelist()) == 6270
host_inputs = read(V / 'ACTUAL-HOST-INPUTS.json')
assert len(host_inputs) == 11316
assert {path.relative_to(R).as_posix() for path in (R / 'target/decoded').glob('smali*/**/*.smali')} == host_inputs.keys()
host_owners = set()
for index, (relative, digest) in enumerate(host_inputs.items(), 1):
    data = (R / relative).read_bytes()
    assert hashlib.sha256(data).hexdigest() == digest, relative
    owner = ns['parse_methods'](data)[0]
    assert owner not in host_owners
    host_owners.add(owner)
    if index % 4000 == 0:
        print(json.dumps(dict(actualHostHashesAndOwnersVerified=index)), flush=True)
assert len(host_owners) == 11316

for folder in [G, V]:
    for path in folder.rglob('*'):
        if path.is_file():
            pin(path)
for path in A.iterdir():
    if path.is_file():
        pin(path)
for relative in ['patches/selected-observation-lifecycle-candidate-20261112-r2/support/CandidateAssembler.java',
                 'patches/selected-observation-lifecycle-candidate-20261112-r2/support/platform_abi.py',
                 '.tools/app-enhance/scripts/RuntimeDex.java',
                 'patches/oem-coldstart-compat-mainline-20261120/integrate.py']:
    pin(R / relative)
pin(Path(__file__))
summary = dict(sourceFiles=50, compileSourceCopies=50, compiledClasses=221, generatedClasses=221,
    modifiedActualHostClasses=3, selectedSmali=224, actualReadbackClasses=224, localsReadbackClasses=224,
    actualHostHashesIndependentlyVerified=11316, actualHostOwnersIndependentlyVerified=11316,
    sdkDefinitionsIndependentlyCounted=6270, generatorCommands=9, validationCommands=5,
    allCommandExitsZero=True, abiErrors=0, unresolvedInheritedMembers=0, strictReadbackMismatches=0,
    strictCanonicalComparisonIndependentlyRepeated=True, dexOwnersAndHeaderSignaturesVerified=True,
    r3UnionDexByteEqualFailedR2Union=True, rawChangedClasses=len(changed),
    strictCanonicalChangedClasses=len(semantic_changed), addedClasses=len(new_owners), removedClasses=0,
    entireGeneratedDeltaDiffReconstructed=True, accessorReceiptIndependentlyMatched=True, adapters=adapter_results)


def save(path, value):
    with path.open('x', encoding='utf-8', newline='\n') as stream:
        json.dump(value, stream, ensure_ascii=False, indent=2)
        stream.write('\n')


save(O / 'GENERATED-INPUT-PINS.json', dict(inputs=sorted(pins.values(), key=lambda row: row['path']), verified=summary,
    transitiveInputs=[dict(manifest=(V / 'ACTUAL-HOST-INPUTS.json').relative_to(R).as_posix(),
        independentlyVerifiedMembers=11316, unchanged=True)]))
save(O / 'GENERATED-RESULT.json', dict(accepted=True, findings=[], counts=dict(P1=0, P2=0, P3=0),
    sourceSealSha256=sha(A / 'SOURCE-SEAL.json'), generationSha256=sha(G / 'report.json'),
    verificationSha256=sha(A / 'VERIFICATION.json'),
    inputPinsFile=(O / 'GENERATED-INPUT-PINS.json').relative_to(R).as_posix(),
    inputPinsSha256=sha(O / 'GENERATED-INPUT-PINS.json'), inputPinsCount=len(pins), inputPinsArrayKey='inputs',
    verified=summary, generatedDeltas=changed, runtimeVerified=False, testsRun=False, syntheticEvents=False,
    generationOrAssemblyRunByReviewer=False, productionWritesByReviewer=False, deviceOperationsByReviewer=0,
    boundary='Actual isolated generation, actual SDK/host ABI and unchanged strict API28 roundtrip accepted. No APK, ART/device behavior, or incident root-cause certification.'))
print(json.dumps(dict(status='actual_r3_generated_artifacts_accepted', resultSha256=sha(O / 'GENERATED-RESULT.json'),
    inputPinsSha256=sha(O / 'GENERATED-INPUT-PINS.json'), inputPinsCount=len(pins), verified=summary)), flush=True)
