"""Read-only artifact hashing and AST-extracted byte comparison for the Spec review.

Does not import or invoke a production generation/validation tool, compile, build,
simulate application events, or operate devices. Writes only this review's evidence.
"""
from pathlib import Path
import ast
import hashlib
import json
import re
import struct
import sys
import zipfile

R = Path(__file__).resolve().parents[2]
O = Path(__file__).resolve().parent
P = R / 'patches/media-recovery-round2-20261118'
W = P / 'validation-candidate'
assert sys.dont_write_bytecode and not sys.flags.optimize

def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()

def read(path):
    return json.loads(path.read_bytes())

def functions(path, names, namespace):
    tree = ast.parse(path.read_bytes())
    nodes = [n for n in tree.body if isinstance(n, ast.FunctionDef) and n.name in names]
    assert len(nodes) == len(names)
    exec(compile(ast.Module(body=nodes, type_ignores=[]), str(path), 'exec'), namespace)

def dex_classes(path):
    data = path.read_bytes()
    assert data[:4] == b'dex\n'
    string_count, string_offset, type_count, type_offset = struct.unpack_from('<IIII', data, 56)
    class_count, class_offset = struct.unpack_from('<II', data, 96)
    strings = []
    for i in range(string_count):
        offset = struct.unpack_from('<I', data, string_offset + i * 4)[0]
        while data[offset] & 128:
            offset += 1
        offset += 1
        strings.append(data[offset:data.index(b'\0', offset)])
    types = [struct.unpack_from('<I', data, type_offset + i * 4)[0] for i in range(type_count)]
    owners = [strings[types[struct.unpack_from('<I', data, class_offset + i * 32)[0]]].decode('ascii')
              for i in range(class_count)]
    assert len(set(owners)) == len(owners)
    return set(owners)

execution = read(P / 'PRODUCTION-GENERATION-EXECUTION.json')
gp = R / execution['report']
assert execution['exitCode'] == 0 and execution['productionGeneratorExecutions'] == 1
assert sha(gp) == execution['sha256'] == '56672ce6f561c8aa673cfbf24d32763fb31df1610b9aa35e3940f1f868b1ccb0'
g = read(gp)
assert g['status'] == 'passed' and g['installed'] and g['inputsUnchanged'] and not g['stubInDex']
assert len(g['commands']) == 9 and all(x['exitCode'] == 0 for x in g['commands'])
assert not g['staticChecks']['errors']
assert not g['closure']['unresolvedClasses']
assert len(g['sources']) == 48 and len(g['compileOnlyStubs']) == 8 and len(g['hostContracts']) == 8
assert len(g['generated']) == 209 and len(g['preservedHostClasses']) == 81

paths = {Path(__file__).resolve(), gp, P / 'APPLICATION.json', P / 'PRODUCTION-GENERATION-EXECUTION.json',
         P / 'GENERATED-DELTAS.json', P / 'inspect_generated.py', P / 'validate_production.py',
         W / 'REPORT.json', W / 'SDK-ACTUAL-HOST-ABI.json', W / 'READBACK-MISMATCHES.json',
         W / 'ACTUAL-HOST-INPUTS.json', W / 'candidate-host.dex', W / 'HostRuntimeDex.java',
         O / 'RESULT.json', O / 'TOOLS-REVIEW.json', O / 'TOOLS-REGISTER-REVIEW.json',
         R / 'metadata/local-tools.json', R / 'scripts/verify_release.py',
         R / 'scripts/snapshot_log_methods.py', R / 'scripts/release_contract.py',
         R / '.tools/app-enhance/scripts/aep_runtime.py', R / '.tools/app-enhance/scripts/RuntimeDex.java',
         R / 'patches/strict-app-owner-mainline-20261112/validate_production.py',
         R / 'patches/selected-observation-lifecycle-candidate-20261112-r2/support/CandidateAssembler.java'}
for group in ['sources', 'compileOnlyStubs', 'hostContracts', 'preservedHostClasses']:
    for row in g[group]:
        path = R / row['path']
        assert sha(path) == row['sha256'], str(path)
        paths.add(path)
for path, digest in g['generatorScripts'].items():
    assert sha(R / path) == digest
    paths.add(R / path)
assert sha(R / g['configuration']['path']) == g['configuration']['sha256']
paths.add(R / g['configuration']['path'])
for row in g['classInputs']:
    path = R / g['work'] / row['path']
    assert sha(path) == row['sha256']
    paths.add(path)
for row in g['dex']:
    path = R / row['path']
    assert sha(path) == row['sha256']
    assert dex_classes(path) == set(row['classes']) == set(g['dexClasses'])
    paths.add(path)

ns = dict(re=re, sha256=lambda data: hashlib.sha256(data).hexdigest())
functions(R / 'scripts/snapshot_log_methods.py', {'parse_methods'}, ns)
functions(R / 'scripts/release_contract.py', {'outside_methods'}, ns)
functions(R / '.tools/app-enhance/scripts/aep_runtime.py', {'uncomment', 'canonical_smali'}, ns)
ns['_historical_normalized'] = lambda text, sig: (ns['canonical_smali'](text), None)
tree = ast.parse((R / 'scripts/verify_release.py').read_bytes())
nodes = [n for n in tree.body if isinstance(n, ast.FunctionDef) and n.name in {'canonical_class', 'normalized'}
         or isinstance(n, ast.Assign) and any(isinstance(t, ast.Name) and t.id in {'_const4_literal', '_const16_literal'} for t in n.targets)]
assert len(nodes) == 4
exec(compile(ast.Module(body=nodes, type_ignores=[]), 'review-extracted-canonical-functions', 'exec'), ns)
canonical = lambda data: ns['canonical_class'](data, ns['normalized'], ns['canonical_smali'])

owners = set()
selected = {}
canonical_current = {}
for row in g['generated']:
    owner = row['class']
    assert owner not in owners
    owners.add(owner)
    production, generated = R / row['path'], R / row['generatedPath']
    assert sha(production) == sha(generated) == row['sha256']
    relative = owner[1:-1] + '.smali'
    selected[owner] = production
    staged, readback, locals_readback = (W / folder / relative for folder in ['smali', 'readback', 'readback-locals'])
    assert production.read_bytes() == staged.read_bytes()
    assert ns['parse_methods'](production.read_bytes())[0] == owner
    a, b = canonical(production.read_bytes()), canonical(readback.read_bytes())
    assert a == b, owner
    canonical_current[owner] = a
    paths.update([production, generated, staged, readback, locals_readback])
for folder in ['smali', 'readback', 'readback-locals']:
    found = {ns['parse_methods'](x.read_bytes())[0] for x in (W / folder).rglob('*.smali')}
    assert found == owners and len(list((W / folder).rglob('*.smali'))) == 209
assert dex_classes(W / 'candidate-host.dex') == owners

app = read(P / 'APPLICATION.json')
oldp = R / app['beforeGeneration']['path']
assert sha(oldp) == app['beforeGeneration']['sha256']
paths.add(oldp)
old = read(oldp)
old_sources = {x['path']: x['sha256'] for x in old['sources']}
new_sources = {x['path']: x['sha256'] for x in g['sources']}
assert old_sources.keys() == new_sources.keys()
assert {x for x in old_sources if old_sources[x] != new_sources[x]} == {x['path'] for x in app['sources']}
assert all(new_sources[x['path']] == x['sha256'] for x in app['sources'])
assert old['generatorScripts'] == g['generatorScripts'] and old['configuration'] == g['configuration']
deltas = read(P / 'GENERATED-DELTAS.json')
assert deltas['generationSha256'] == sha(gp) and deltas['rawChangedClasses'] == 10 and deltas['executableChangedClasses'] == 5
assert deltas['classSetsEqual'] and deltas['allOtherFieldsAndMethodsEqual']
before = {row['class']: row for row in old['generated']}
assert before.keys() == owners
raw_changes = set()
canonical_previous = {}
for owner, row in before.items():
    path = R / row['generatedPath']
    assert sha(path) == row['sha256']
    paths.add(path)
    canonical_previous[owner] = canonical(path.read_bytes())
    if row['sha256'] != sha(selected[owner]):
        raw_changes.add(owner)
assert raw_changes == {x['className'] for x in deltas['classes']}
renames = deltas['bridgeRenames']
assert len(renames) == 12 and len(set(renames.values())) == 12
def rewrite(text):
    pattern = '|'.join(re.escape(k) for k in sorted(renames, key=len, reverse=True))
    return re.sub(pattern, lambda match: renames[match[0]], text)
prefix = 'Lcom/hozonauto/netahome/dockcard/media/sources/'
B, N, S = (prefix + x + ';' for x in ['BrowserSession', 'NetaControls', 'SourceRuntime'])
expected_added = {B: {'recoverNetaControls()V', 'access$900(' + B + ')V'},
                  N: {'retryable()Z', 'access$602(' + N + 'Z)Z'},
                  S: {'browserRouteAttached(' + B + prefix + 'SelectionGuard$Stamp;)V'}}
expected_changed = {B: {'attach(Landroid/media/session/MediaController;)V'},
                    prefix + 'BrowserSession$2;': {'onMetadataChanged(Landroid/media/MediaMetadata;)V', 'onPlaybackStateChanged(Landroid/media/session/PlaybackState;)V'},
                    prefix + 'NetaControls$3;': {'onSessionDestroyed()V'}}
semantic = set()
for owner in sorted(owners):
    a, b = canonical_previous[owner], canonical_current[owner]
    assert a[0] == b[0] and a[1][0] == b[1][0]
    af, bf = a[1][1], b[1][1]
    if owner == N:
        assert set(bf) - set(af) == {'sessionDestroyed:Z'} and not set(af) - set(bf)
        assert bf['sessionDestroyed:Z'] == ('.field private sessionDestroyed:Z',)
        assert all(bf[k] == v for k, v in af.items())
    else:
        assert af == bf
    am = {}
    for key, text in a[2].items():
        new_key = renames.get(owner + '->' + key, owner + '->' + key).split('->', 1)[1]
        first, *body = text.splitlines()
        first = first.replace(' ' + key, ' ' + new_key)
        assert new_key not in am
        am[new_key] = '\n'.join([first, *rewrite('\n'.join(body)).splitlines()])
        if new_key != key:
            assert text.splitlines()[1:] == b[2][new_key].splitlines()[1:]
    added = set(b[2]) - set(am)
    changed = {k for k in am if am[k] != b[2].get(k)}
    assert not set(am) - set(b[2])
    assert added == expected_added.get(owner, set())
    assert changed == expected_changed.get(owner, set())
    if added or changed:
        semantic.add(owner)
assert len(semantic) == 5
assert canonical_current[B][2]['access$900(' + B + ')V'].splitlines()[1:-1] == ['.registers 1', 'invoke-direct {p0}, ' + B + '->recoverNetaControls()V', 'return-void']
assert canonical_current[N][2]['access$602(' + N + 'Z)Z'].splitlines()[1:-1] == ['.registers 2', 'iput-boolean p1, p0, ' + N + '->sessionDestroyed:Z', 'return p1']

v = read(W / 'REPORT.json')
assert v['status'] == 'passed' and v['sourceGenerationSha256'] == sha(gp)
assert v['strictDebugOnlyReadbackEqual'] and v['actualTargetUnchangedDuringValidation']
assert v['selectedClasses'] == v['generatedClasses'] == 209 and v['hostClasses'] == 0
assert v['actualTargetDefinitions'] == 11314 and v['sdkDefinitions'] == 6270
assert len(v['commands']) == 5 and all(x['exitCode'] == 0 for x in v['commands'])
assert sha(W / 'candidate-host.dex') == v['assembledDexSha256'] == '342d276a9800729bf22204ee9d7ff929552bb0d11c13c4a8787d392867879787'
assert sha(R / 'scripts/verify_release.py') == v['canonicalSourceSha256'] == deltas['canonicalSourceSha256']
abi = read(W / 'SDK-ACTUAL-HOST-ABI.json')
assert not abi['errors'] and not abi['unresolvedInheritedMembers']
assert read(W / 'READBACK-MISMATCHES.json') == []
host_inputs = read(W / 'ACTUAL-HOST-INPUTS.json')
assert len(host_inputs) == 11314
assert all(sha(R / path) == digest for path, digest in host_inputs.items())
cfg = read(R / 'metadata/local-tools.json')
android = Path(cfg['androidJar'])
with zipfile.ZipFile(android) as archive:
    assert len([x for x in archive.namelist() if x.endswith('.class')]) == 6270
assert sha(android) == g['tools']['android']['sha256']
driver = (R / '.tools/app-enhance/scripts/RuntimeDex.java').read_text(encoding='utf-8')
expected_driver = driver.replace('public final class RuntimeDex', 'public final class HostRuntimeDex').replace('Baksmali.disassembleDexFile(dex, new File(args[1]), 1, new BaksmaliOptions());', 'BaksmaliOptions options = new BaksmaliOptions(); options.localsDirective = true; Baksmali.disassembleDexFile(dex, new File(args[1]), 1, options);')
assert expected_driver == (W / 'HostRuntimeDex.java').read_text(encoding='utf-8')
paths.update((W / 'logs').glob('*.txt'))
paths.update((W / 'driver').glob('*.class'))
assert len(list((W / 'logs').glob('*.txt'))) == 10

pins = [{'path': x.relative_to(R).as_posix(), 'sha256': sha(x), 'bytes': x.stat().st_size}
        for x in sorted(paths, key=lambda x: x.relative_to(R).as_posix())]
result = {'schema': 'spec-read-only-generated-evidence-v1', 'status': 'passed',
          'generationSha256': sha(gp), 'sources': 48, 'compileOnlyStubs': 8, 'hostContracts': 8,
          'generatedClasses': 209, 'rawChangedClasses': 10, 'semanticChangedClasses': 5,
          'exactBridgeRenames': 12, 'strictReadbackComparisons': 209, 'actualHostHashesRechecked': 11314,
          'sdkDefinitions': 6270, 'actualSdkSha256': sha(android), 'abiErrors': 0, 'unresolvedInheritedMembers': 0,
          'validationCommands': 5, 'allValidationCommandsExitedZero': True,
          'assembledDexSha256': sha(W / 'candidate-host.dex'), 'inputPins': pins,
          'runtimeVerified': False, 'fullApkBuilt': False, 'deviceOperations': 0,
          'boundary': 'Read-only hashes, DEX table parsing, AST-extracted pure canonical comparisons, and actual saved execution evidence; no tool execution or device behavior proof.'}
output = O / 'GENERATED-EVIDENCE.json'
with output.open('x', encoding='utf-8', newline='\n') as handle:
    json.dump(result, handle, ensure_ascii=False, indent=2)
    handle.write('\n')
print(json.dumps({'path': output.relative_to(R).as_posix(), 'sha256': sha(output), 'pins': len(pins),
                  'strictReadbackComparisons': 209, 'actualHostHashesRechecked': 11314}))
