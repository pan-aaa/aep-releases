"""Receive existing generated artifacts; only hashes and pure comparisons execute."""
from pathlib import Path
import ast, difflib, hashlib, json, re, sys, zipfile

P = Path(__file__).resolve().parent
R = P.parents[3]
A = R / 'patches/oem-coldstart-compat-20261119/author-r3'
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

pin(P / 'SOURCE-RESULT.json', '83d23755d4ce7bd895ba0051d1670aa7f316845b4d9173fe81f76e2ce16e9600')
pin(P / 'SOURCE-INPUT-PINS.json', '0342369e6e2bbb1acd9f274175e083cdec3c51e901f998f6952bc4a6ed99561f')
for row in read(P / 'SOURCE-INPUT-PINS.json'): assert pin(row['path'], row['sha256'])['bytes'] == row['bytes']
pin(P / 'SOURCE-REVIEW-SEAL.json'); pin(P / 'TOOLS-RESULT.json'); pin(P / 'TOOLS-REVIEW-SEAL.json')
verification_path = A / 'VERIFICATION.json'
pin(verification_path, '548675367f3f7ea66697154317c151d9c2ebfe977e1be880f72d6c3fbfb12593')
verification = read(verification_path)
assert verification['staticStatus'] == 'passed' and verification['authorStaticAccepted'] is True
assert verification['sourceFiles'] == 50 and verification['modifiedActualHostClasses'] == 3
assert verification['installed'] is False and not verification['productionWrites'] and not verification['runtimeVerified']
for row in verification['artifacts']: pin(row['path'], row['sha256'])
gp = R / verification['generation']['path']; generation = read(gp)
pin(gp, 'ff0bda0cc90ef3095fa4de9d61c07fd5a73055757b44506f49879207325b34a0')
assert generation['status'] == 'passed' and generation['installed'] is False
assert generation['inputsUnchanged'] and not generation['stubInDex']
assert len(generation['sources']) == 50 and len(generation['generated']) == 221
assert len(generation['commands']) == 9 and all(x['exitCode'] == 0 for x in generation['commands'])
assert not generation['closure']['unresolvedClasses'] and not generation['staticChecks']['errors']
# Generated-only checks leave external ancestors for the actual SDK/host union below.
assert len(generation['staticChecks']['unresolvedInheritedMembers']) == 79
assert verification['generationCommands'] == generation['commands']
for row in list(generation['tools'].values()) + [generation['configuration'], generation['driver']]: pin(row['path'], row['sha256'])
assert generation['configuration']['path'] == 'metadata/feature-generation.json'
assert generation['configuration']['sha256'] == '2717a53908e22f8950eee51bdc47a83ca64af986e85364f310d071e841497ca5'
for group in ['sources', 'compileOnlyStubs', 'hostContracts', 'preservedHostClasses', 'dex']:
    for row in generation[group]: pin(row['path'], row['sha256'])
for row in generation['classInputs']: pin(gp.parent / row['path'], row['sha256'])
for name, expected in generation['generatorScripts'].items(): pin(name, expected)
seal = read(A / 'SOURCE-SEAL.json')
assert {x['path']: x['sha256'] for x in seal['sourceClosure']} == {x['path']: x['sha256'] for x in generation['sources']}
for row in generation['sources']:
    relative = row['path'].split('/target/java/', 1)[1]
    copied = gp.parent / 'src' / relative
    pin(copied, row['sha256']); assert copied.read_bytes() == (R / row['path']).read_bytes()
selected = {}
for row in generation['generated']:
    path = R / row['generatedPath']; pin(path, row['sha256']); selected[row['class']] = path
assert len(selected) == 221
sys.path[:0] = [str(R / 'scripts'), str(R / 'patches/selected-observation-lifecycle-candidate-20261112-r2/support')]
from snapshot_log_methods import parse_methods
from release_contract import outside_methods
from aep_runtime import canonical_smali
host_owners = set()
for row in seal['hostClosure']:
    path = R / row['path']; pin(path, row['sha256']); owner = parse_methods(path.read_bytes())[0]
    assert owner not in selected; selected[owner] = path; host_owners.add(owner)
assert len(selected) == 224 and len(host_owners) == 3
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
all_readback = {parse_methods(p.read_bytes())[0]: p for p in (V / 'readback').rglob('*.smali')}
assert all_readback.keys() == selected.keys()
strict_pairs = []
for owner, path in sorted(selected.items()):
    union = V / 'smali' / (owner[1:-1] + '.smali'); pin(union)
    assert union.read_bytes() == path.read_bytes()
    rb = V / 'readback-locals' / (owner[1:-1] + '.smali') if owner in host_owners else all_readback[owner]
    pin(rb); assert canonical(path.read_bytes()) == canonical(rb.read_bytes()), owner
    strict_pairs.append(dict(owner=owner, source=path.relative_to(R).as_posix(), readback=rb.relative_to(R).as_posix(), equal=True))
assert read(V / 'READBACK-MISMATCHES.json') == []
report = read(V / 'REPORT.json'); pin(V / 'REPORT.json', '07d9bee085a22692b133244576697e2e155b7e441935f707801a163f9d039d22')
assert report['status'] == 'passed' and report['candidateNotInstalled'] is True
assert report['sourceGenerationSha256'] == sha(gp)
assert report['selectedClasses'] == 224 and report['generatedClasses'] == 221 and report['hostClasses'] == 3
assert report['actualTargetDefinitions'] == 11316 and report['sdkDefinitions'] == 6270
assert report['strictDebugOnlyReadbackEqual'] and report['actualTargetUnchangedDuringValidation']
assert len(report['commands']) == 5 and all(row['exitCode'] == 0 for row in report['commands'])
assert verification['validationCommands'] == report['commands']
abi_path = V / 'SDK-ACTUAL-HOST-ABI.json'; pin(abi_path, '915ec7e05a9154a6aa61abef6b795e40de89e4aa47ae3dc12d49c2cbebdb739d')
abi = read(abi_path); assert not abi['errors'] and not abi['unresolvedInheritedMembers']
with zipfile.ZipFile(generation['tools']['android']['path']) as archive:
    assert sum(name.endswith('.class') for name in archive.namelist()) == 6270
revision = read(A / 'REVISION-DELTA.json'); prior_dex = R / revision['preservedPriorUnionDex']['path']
pin(prior_dex, '91129bba9bacd03c5df451022ac07f94a54c311f7ecb9d1fd30c044f5392b24a')
pin(V / 'candidate-host.dex', report['assembledDexSha256'])
assert (V / 'candidate-host.dex').read_bytes() == prior_dex.read_bytes()
assert verification['priorRevisionUnionDexByteEqual'] is True

# The new validator exactly retains original guards and run implementation.
adapter = read(A / 'VALIDATION-ADAPTER.json')
template = R / adapter['template']['path']; adapted = R / adapter['adapter']['path']
pin(template, adapter['template']['sha256']); pin(adapted, adapter['adapter']['sha256'])
source = template.read_text(encoding='utf-8'); bound = source
for row in adapter['bindings']:
    assert bound.count(row['before']) == 1; bound = bound.replace(row['before'], row['after'])
assert bound.count('    hostOwners=set()\n') == 1
bound = bound.replace('    hostOwners=set()\n', '    hostOwners=set()\n' + adapter['hostUnionInjection'])
assert bound == adapted.read_text(encoding='utf-8')
def run_ast(text): return next(ast.dump(n, include_attributes=False) for n in ast.walk(ast.parse(text)) if isinstance(n, ast.FunctionDef) and n.name == 'run')
assert run_ast(source) == run_ast(bound)
assert sum(isinstance(n, ast.Assert) for n in ast.walk(ast.parse(source))) == adapter['originalGuardCount'] == 19
assert adapter['sourceSealSha256'] == sha(A / 'SOURCE-SEAL.json')

# Recompute every generated raw/strict delta against the exact post-lyrics production baseline.
inventory_path = A / 'GENERATED-INVENTORY.json'; pin(inventory_path, '2a67c9f4fe8c69c1a8fa2442bfbc5a1b9a738d2f0bf325ca8c8866212e8d9bdf')
audited = read(inventory_path); rows, raw, semantic, new, delta = [], [], [], [], []
families = ['Lcom/hozonauto/netahome/dockcard/media/sources/' + name for name in ['SourceRuntime', 'OemConnectionRecovery']]
for row in generation['generated']:
    before, after = R / row['path'], R / row['generatedPath']; exists = before.exists()
    baseline_sha = sha(before) if exists else None
    if exists: pin(before, baseline_sha)
    raw_changed = baseline_sha != row['sha256']
    semantic_changed = not exists or canonical(before.read_bytes()) != canonical(after.read_bytes())
    item = dict(row, baselineSha256=baseline_sha, newClass=not exists, rawChanged=raw_changed, strictCanonicalChanged=semantic_changed)
    rows.append(item)
    if not exists: new.append(item)
    if raw_changed:
        raw.append(item)
        delta.extend(difflib.unified_diff(before.read_text(encoding='utf-8').splitlines(True) if exists else [], after.read_text(encoding='utf-8').splitlines(True), fromfile=row['path'] if exists else '/dev/null', tofile=row['generatedPath']))
    if semantic_changed:
        assert any(row['class'] == f + ';' or row['class'].startswith(f + '$') for f in families), row['class']
        semantic.append(item)
assert rows == audited['inventory'] and raw == audited['rawDeltas'] and semantic == audited['strictCanonicalDeltas'] and new == audited['newClasses']
assert len(rows) == 221 and len(raw) == 20 and len(semantic) == 13 and len(new) == 10
assert ''.join(delta).encode() == (A / 'GENERATED-DELTA.diff').read_bytes()
old_generation_path = R / 'patches/oem-coldstart-compat-20261119/author-r2/candidate-generation-z0wtaw0i/report.json'
pin(old_generation_path, '6d516a8b38827be52bdb68e6dae539a43a93aa6f09c7c296815848cf01ac0a97')
old_generated = {x['class']: x for x in read(old_generation_path)['generated']}
assert old_generated.keys() == {x['class'] for x in generation['generated']}
assert all(old_generated[x['class']]['sha256'] == x['sha256'] for x in generation['generated'])
access_path = A / 'SOURCE-RUNTIME-ACCESSORS.json'; pin(access_path, '31cdae989988a0d1056f9e5a3141741cb9479f7fb6ebec4a5e64183f55ea6839')
access = read(access_path)
def accessors(path):
    _, methods = parse_methods(path.read_bytes())
    return {sig: namespace['normalized'](row['text'], sig)[0] for sig, row in methods.items() if re.match(r'access\$[0-9]+\(', sig)}
old_access = accessors(R / access['baseline']['path']); new_access = accessors(R / access['candidate']['path'])
assert old_access == new_access and len(old_access) == access['oldAccessorCount'] == access['newAccessorCount'] == 25
assert all(row['matchingAfter'] == [row['before']] and not row['renumbered'] for row in access['matches'])

# Exhaustively compare the current actual-host manifest, including membership.
manifest_path = V / 'ACTUAL-HOST-INPUTS.json'; pin(manifest_path, '0f432de7047893383ba16b68530f016e1bca02e453fbea929fea6d8a0e380a60')
actual_hosts = read(manifest_path)
current_hosts = {p.relative_to(R).as_posix() for p in (R / 'target/decoded').rglob('*.smali')}
assert current_hosts == actual_hosts.keys() and len(actual_hosts) == 11316
print(json.dumps(dict(phase='rehashing_actual_host_manifest', members=len(actual_hosts))), flush=True)
for index, (relative, expected) in enumerate(sorted(actual_hosts.items()), 1):
    pin(relative, expected)
    if index % 2500 == 0: print(json.dumps(dict(phase='actual_host_hashes', checked=index)), flush=True)
for name in ['GENERATION-AUTHORIZATION.json', 'VALIDATION-ADAPTER.json']: pin(A / name)
for path in sorted((V / 'readback-locals').rglob('*.smali')): pin(path)
for path in sorted((V / 'readback').rglob('*.smali')): pin(path)
for folder in [gp.parent / 'logs', V / 'logs']:
    for path in sorted(folder.glob('*.txt')): pin(path)
for path in [V / 'HostRuntimeDex.java', R / 'patches/selected-observation-lifecycle-candidate-20261112-r2/support/CandidateAssembler.java']:
    pin(path)
pin(Path(__file__))
pin_rows = sorted(pins.values(), key=lambda row: row['path']); save('GENERATED-INPUT-PINS.json', pin_rows)
pins_path = P / 'GENERATED-INPUT-PINS.json'
save('STRICT-READBACK-PAIRS.json', strict_pairs)
result = dict(axis='Spec', revision='r3', verdict='ACCEPT_GENERATED_STATIC', accepted=True, findings=[], counts=dict(P1=0, P2=0, P3=0), P1=0, P2=0, P3=0,
    inputPins='GENERATED-INPUT-PINS.json', inputPinsFile=pins_path.relative_to(R).as_posix(), inputPinsSha256=sha(pins_path), inputPinsCount=len(pin_rows),
    sourceSealSha256=sha(A / 'SOURCE-SEAL.json'), verificationSha256=sha(verification_path), generation=dict(path=gp.relative_to(R).as_posix(), sha256=sha(gp)),
    sources=50, generatedClasses=221, hostClasses=3, selectedClasses=224, generationCommands=9, validationCommands=5, allCommandExitsZero=True,
    actualHostDefinitions=11316, actualHostManifestExhaustivelyRehashed=True, actualHostMembershipExact=True, sdkDefinitions=6270,
    abiErrors=0, unresolvedInheritedMembers=0, strictReadbackPairs=224, strictReadbackEqual=True, comparatorUnchanged=True,
    assembledDexSha256=sha(V / 'candidate-host.dex'), priorRevisionUnionDexByteEqual=True,
    rawGeneratedChanges=20, semanticGeneratedChanges=13, addedClasses=10, removedClasses=0,
    semanticFamilies=['SourceRuntime', 'OemConnectionRecovery'], sourceRuntimeAccessors=dict(before=25, after=25, sameNamesAndBodies=True),
    generatedBytesIdenticalToR2=True, installed=False, productionWrites=False, generationExecuted=False, validatorExecuted=False,
    testsRun=False, syntheticEvents=False, fullApkBuilt=False, deviceOperations=0, runtimeVerified=False)
save('GENERATED-RESULT.json', result)
print(json.dumps(dict(verdict=result['verdict'], resultSha256=sha(P / 'GENERATED-RESULT.json'), inputPinsSha256=sha(pins_path), inputPinsCount=len(pin_rows))), flush=True)
