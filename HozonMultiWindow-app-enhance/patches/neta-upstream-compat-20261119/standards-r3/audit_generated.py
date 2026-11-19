"""Read-only reception of actual r3 artifacts; writes only independent review receipts."""
from pathlib import Path
import ast
import hashlib
import json
import re
import struct
import zipfile
import zlib

R = Path(__file__).resolve().parents[3]
O = Path(__file__).resolve().parent
A = O.parent / 'author-r3'
G = A / 'candidate-generation-wyhy_p7b'
V = A / 'validation'


def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def read(path):
    return json.loads(path.read_bytes())


def locate(value):
    path = Path(value)
    return path if path.is_absolute() else R / path


def pin(path, kind):
    path = path.resolve()
    return dict(path=path.relative_to(R).as_posix() if path.is_relative_to(R) else str(path),
                kind=kind, bytes=path.stat().st_size, sha256=sha(path))


def verify(row, field='path', base=None):
    path = (base / row[field]) if base else locate(row[field])
    assert sha(path) == row['sha256'], str(path)
    assert 'bytes' not in row or path.stat().st_size == row['bytes'], str(path)
    return path


def guards(source):
    return [ast.dump(node, include_attributes=False) for node in ast.walk(ast.parse(source))
            if isinstance(node, ast.Assert) or isinstance(node, ast.Call)
            and isinstance(node.func, ast.Name) and node.func.id == 'require']


def run_node(source):
    return next(ast.dump(node, include_attributes=False) for node in ast.walk(ast.parse(source))
                if isinstance(node, ast.FunctionDef) and node.name == 'run')


def dex_owners(path):
    data = path.read_bytes()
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
    for i in range(nc):
        type_index = struct.unpack_from('<I', data, co + i * 32)[0]
        assert type_index < nt
        string_index = struct.unpack_from('<I', data, to + type_index * 4)[0]
        assert string_index < ns
        owners.add(string(string_index))
    assert len(owners) == nc
    return owners


def extract_functions(path, names, namespace):
    nodes = [node for node in ast.parse(path.read_bytes()).body
             if isinstance(node, ast.FunctionDef) and node.name in names]
    assert len(nodes) == len(names)
    exec(compile(ast.Module(body=nodes, type_ignores=[]), str(path), 'exec'), namespace)


def canonical_parser():
    # Only the existing read-only parsing/normalization definitions are evaluated.
    namespace = dict(re=re, sha256=lambda raw: hashlib.sha256(raw).hexdigest())
    extract_functions(R / 'scripts/snapshot_log_methods.py', {'parse_methods'}, namespace)
    extract_functions(R / 'scripts/release_contract.py', {'outside_methods'}, namespace)
    extract_functions(R / '.tools/app-enhance/scripts/aep_runtime.py', {'uncomment', 'canonical_smali'}, namespace)
    namespace['_historical_normalized'] = lambda text, signature: (namespace['canonical_smali'](text), None)
    source = R / 'scripts/verify_release.py'
    nodes = [node for node in ast.parse(source.read_bytes()).body
             if isinstance(node, ast.FunctionDef) and node.name in {'canonical_class', 'normalized'}
             or isinstance(node, ast.Assign) and any(isinstance(target, ast.Name)
             and target.id in {'_const4_literal', '_const16_literal'} for target in node.targets)]
    assert len(nodes) == 4
    exec(compile(ast.Module(body=nodes, type_ignores=[]), str(source), 'exec'), namespace)
    return lambda path: namespace['canonical_class'](path.read_bytes(), namespace['normalized'], namespace['canonical_smali'])


def save(path, value):
    with path.open('x', encoding='utf-8', newline='\n') as stream:
        json.dump(value, stream, ensure_ascii=False, indent=2)
        stream.write('\n')


seal = read(A / 'SOURCE-SEAL.json')
generation = read(G / 'report.json')
validation = read(V / 'REPORT.json')
verification = read(A / 'VERIFICATION.json')
assert sha(A / 'VERIFICATION.json') == '740850a8c6ff10a754e96c97741dd6ae76900e2459e1dea7cc9678a3c7415a4a'
assert sha(G / 'report.json') == '753cdcbb1263c47a5d9aad5ede09ba83e7d33977e294346ec7f1872d0d155231'
assert sha(R / 'patches/neta-upstream-compat-mainline-20261119/integrate.py') == '9b375d15097ffd509598c15da9102f4e3193226807fefb184469addb206b45ca'
assert verification['staticStatus'] == 'passed' and verification['authorStaticAccepted'] is True
for row in verification['artifacts']:
    verify(row)
assert generation['status'] == validation['status'] == 'passed'
assert generation['installed'] is False and generation['inputsUnchanged'] and not generation['stubInDex']
assert len(generation['sources']) == 49 and len(generation['generated']) == len(generation['classInputs']) == 211
assert len(generation['commands']) == 9 and len(validation['commands']) == 5
assert all(row['exitCode'] == 0 for row in generation['commands'] + validation['commands'])
assert verification['generationCommands'] == generation['commands'] and verification['validationCommands'] == validation['commands']
assert not generation['closure']['unresolvedClasses'] and not generation['staticChecks']['errors']
assert validation['strictDebugOnlyReadbackEqual'] and validation['actualTargetUnchangedDuringValidation']
assert validation['sourceGenerationSha256'] == sha(G / 'report.json')
assert validation['selectedClasses'] == validation['generatedClasses'] == 211 and validation['hostClasses'] == 0
assert validation['actualTargetDefinitions'] == 11316 and validation['sdkDefinitions'] == 6270
assert validation['canonicalSourceSha256'] == sha(R / 'scripts/verify_release.py')
abi = read(V / 'SDK-ACTUAL-HOST-ABI.json')
assert abi['errors'] == abi['unresolvedInheritedMembers'] == []
assert read(V / 'READBACK-MISMATCHES.json') == []

adapter_results = {}
for receipt, expected_guards in [('GENERATION-ADAPTER.json', 31), ('VALIDATION-ADAPTER.json', 19)]:
    manifest = read(A / receipt)
    template = verify(manifest['template']).read_text('utf-8')
    actual = verify(manifest['adapter']).read_text('utf-8')
    reconstructed = template
    for binding in manifest['bindings']:
        assert reconstructed.count(binding['before']) == binding.get('occurrences', 1)
        reconstructed = reconstructed.replace(binding['before'], binding['after'])
    assert reconstructed == actual
    assert len(guards(template)) == len(guards(actual)) == expected_guards
    if receipt.startswith('GENERATION'):
        assert guards(template) == guards(actual)
    assert run_node(template) == run_node(actual)
    adapter_results[receipt] = dict(exactReconstruction=True, guards=expected_guards,
                                    runFunctionAstUnchanged=True, allOtherCodeBoundByReconstruction=True)

for row in generation['tools'].values():
    verify(row)
for path, digest in generation['generatorScripts'].items():
    assert sha(locate(path)) == digest
verify(generation['configuration'])
verify(generation['driver'])
assert generation['driver']['api'] == 28
for group in ['compileOnlyStubs', 'hostContracts', 'preservedHostClasses']:
    for row in generation[group]:
        verify(row)
for row in generation['compileOnlyStubs']:
    assert sha(G / 'stub-src' / Path(row['path']).name) == row['sha256']
for row in generation['sources']:
    verify(row)
    relative = row['path'].split('/target/java/', 1)[1]
    assert sha(G / 'src' / relative) == row['sha256']
assert {row['path']: row['sha256'] for row in generation['sources']} == {row['path']: row['sha256'] for row in seal['sourceClosure']}
compile_command = next(row for row in generation['commands'] if row['label'] == 'compile-features')
assert {str(Path(arg).resolve()) for arg in compile_command['argv'] if arg.endswith('.java')} == {str(path.resolve()) for path in (G / 'src').rglob('*.java')}
for row in generation['classInputs']:
    verify(row, base=G)
assert {row['path'] for row in generation['classInputs']} == {path.relative_to(G).as_posix() for path in (G / 'classes').rglob('*.class')}
selected = {row['class']: row for row in generation['generated']}
assert len(selected) == 211
for owner, row in selected.items():
    source = verify(row, 'generatedPath')
    assert sha(V / 'smali' / (owner[1:-1] + '.smali')) == row['sha256']
    assert (G / 'classes' / (owner[1:-1] + '.class')).is_file()
for folder in [G / 'smali/classes', V / 'smali', V / 'readback', V / 'readback-locals']:
    files = list(folder.rglob('*.smali'))
    assert len(files) == 211
    assert {re.search(rb'^\.class\s+[^\r\n]*?(L[^\s;]+;)\s*$', path.read_bytes(), re.M)[1].decode() for path in files} == selected.keys()
for row in generation['dex']:
    path = verify(row)
    assert dex_owners(path) == set(row['classes']) == selected.keys()
assert set(generation['dexClasses']) == selected.keys()
assert dex_owners(V / 'candidate-host.dex') == selected.keys()
assert sha(V / 'candidate-host.dex') == validation['assembledDexSha256'] == verification['assembledDexSha256']

canonical = canonical_parser()
changed = []
for owner, row in selected.items():
    generated = locate(row['generatedPath'])
    assert canonical(generated) == canonical(V / 'readback' / (owner[1:-1] + '.smali')), owner
    production = locate(row['path'])
    if sha(production) != row['sha256']:
        semantic = canonical(production) != canonical(generated)
        assert not semantic or owner.startswith(('Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics', 'Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics'))
        changed.append(dict(owner=owner, path=row['path'], beforeSha256=sha(production), afterSha256=row['sha256'], semanticChanged=semantic))
assert {row['owner'] for row in changed} == {row['class'] for row in verification['generatedDeltas']}
assert len(changed) == verification['generatedDeltaCount'] == 7
assert all(row['sha256'] == selected[row['class']]['sha256'] for row in verification['generatedDeltas'])
with zipfile.ZipFile(locate(generation['tools']['android']['path'])) as archive:
    assert sum(name.endswith('.class') for name in archive.namelist()) == 6270

host_inputs = read(V / 'ACTUAL-HOST-INPUTS.json')
assert len(host_inputs) == 11316
actual_host_paths = {path.relative_to(R).as_posix() for path in (R / 'target/decoded').glob('smali*/**/*.smali')}
assert actual_host_paths == host_inputs.keys()
host_owners = set()
for index, (relative, digest) in enumerate(host_inputs.items(), 1):
    path = R / relative
    data = path.read_bytes()
    assert hashlib.sha256(data).hexdigest() == digest, relative
    owner = re.search(rb'^\xef\xbb\xbf?\.class\s+[^\r\n]*?(L[^\s;]+;)\s*$', data, re.M)
    if owner is None:
        owner = re.search(rb'^\.class\s+[^\r\n]*?(L[^\s;]+;)\s*$', data, re.M)
    assert owner is not None and owner[1] not in host_owners, relative
    host_owners.add(owner[1])
    if index % 4000 == 0:
        print(json.dumps(dict(actualHostHashesVerified=index)), flush=True)
assert len(host_owners) == 11316

source_pins = read(O / 'SOURCE-INPUT-PINS.json')
for row in source_pins['inputs']:
    verify(row)
rows = {row['path']: row for row in source_pins['inputs']}
paths = [(path, 'actualGenerationArtifact') for path in G.rglob('*') if path.is_file()]
paths += [(path, 'actualValidationArtifact') for path in V.rglob('*') if path.is_file()]
paths += [(path, 'authorReceiptOrDriver') for path in A.iterdir() if path.is_file()]
paths += [(locate(row['path']), 'fixedTool') for row in generation['tools'].values()]
paths += [(locate(path), 'generatorScript') for path in generation['generatorScripts']]
for group in ['compileOnlyStubs', 'hostContracts', 'preservedHostClasses']:
    paths += [(locate(row['path']), group) for row in generation[group]]
paths += [(R / 'patches/neta-source-static-20261119/validate_candidate_r2.py', 'validationTemplate'),
          (R / 'patches/selected-observation-lifecycle-candidate-20261112-r2/support/CandidateAssembler.java', 'api28Assembler'),
          (R / 'patches/selected-observation-lifecycle-candidate-20261112-r2/support/platform_abi.py', 'actualAbiParser'),
          (R / '.tools/app-enhance/scripts/aep_runtime.py', 'strictCanonicalSupport'),
          (R / '.tools/app-enhance/scripts/RuntimeDex.java', 'runtimeDexReader'),
          (R / 'scripts/verify_release.py', 'strictCanonicalSource'),
          (O / 'SOURCE-RESULT.json', 'sourceReception'), (O / 'SOURCE-INPUT-PINS.json', 'sourceReception'),
          (O / 'SOURCE-REVIEW.md', 'sourceReview'), (Path(__file__), 'readOnlyReceptionDriver')]
for path, kind in paths:
    row = pin(path, kind)
    rows[row['path']] = row
summary = dict(sourceFiles=49, compileSourceCopies=49, compiledClasses=211, generatedClasses=211,
               selectedSmali=211, actualReadbackClasses=211, localsReadbackClasses=211,
               actualHostHashesIndependentlyVerified=11316, actualHostOwnersIndependentlyVerified=11316,
               sdkDefinitionsIndependentlyCounted=6270, generatorCommands=9, validationCommands=5,
               allCommandExitsZero=True, abiErrors=0, unresolvedInheritedMembers=0,
               strictReadbackMismatches=0, strictCanonicalComparisonIndependentlyRepeated=True,
               dexOwnerSetsAndHeaderSignaturesVerified=True, rawChangedClasses=len(changed),
               semanticChangedClasses=sum(row['semanticChanged'] for row in changed), addedClasses=0, removedClasses=0,
               adapters=adapter_results)
save(O / 'GENERATED-INPUT-PINS.json', dict(review='neta-upstream-compat-standards-r3-generated-20261120',
     inputs=sorted(rows.values(), key=lambda row: row['path']),
     transitiveInputs=[dict(manifest=pin(V / 'ACTUAL-HOST-INPUTS.json', 'actualHostManifest'),
                           independentlyVerifiedMembers=11316, unchanged=True)], verified=summary))
save(O / 'GENERATED-RESULT.json', dict(review='neta-upstream-compat-standards-r3-generated-20261120',
     accepted=True, verdict='ACCEPT_ACTUAL_GENERATED_ARTIFACTS', counts=dict(P1=0, P2=0, P3=0), findings=[],
     sourceSealSha256=sha(A / 'SOURCE-SEAL.json'), generationSha256=sha(G / 'report.json'),
     verificationSha256=sha(A / 'VERIFICATION.json'), inputPins='GENERATED-INPUT-PINS.json',
     inputPinsSha256=sha(O / 'GENERATED-INPUT-PINS.json'), verified=summary, generatedDeltas=changed,
     productionApplication='PENDING_ROOT', runtimeVerified=False, testsRun=False, syntheticEvents=False,
     buildOrGenerationRunByReviewer=False, deviceOperationsByReviewer=0,
     boundary='Actual static outputs and strict existing canonical API28 roundtrip accepted; no APK or device behavior certification.'))
print(json.dumps(dict(summary=summary, directPins=len(rows), artifacts=[pin(O / name, 'reviewReceipt')
      for name in ['GENERATED-RESULT.json', 'GENERATED-INPUT-PINS.json']]), ensure_ascii=False, indent=2), flush=True)
