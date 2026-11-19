"""Inspect retained formal outputs using hashing and pure canonical comparisons only."""
from pathlib import Path
import ast, hashlib, json, re, sys, zipfile

S = Path(__file__).resolve().parent
R = S.parents[3]
A = R / 'patches/oem-coldstart-compat-20261119/author-r3'
P = R / 'patches/oem-coldstart-compat-mainline-20261120'
V = P / 'validation'
assert sys.dont_write_bytecode and not sys.flags.optimize
pins, digests = {}, {}


def sha(path):
    path = Path(path).resolve()
    if path not in digests:
        h = hashlib.sha256()
        with path.open('rb') as stream:
            for block in iter(lambda: stream.read(1024 * 1024), b''):
                h.update(block)
        digests[path] = h.hexdigest()
    return digests[path]


def read(path):
    return json.loads(Path(path).read_bytes())


def pin(path, expected=None):
    path = Path(path)
    path = (path if path.is_absolute() else R / path).resolve()
    try:
        name = path.relative_to(R).as_posix()
    except ValueError:
        name = path.as_posix()
    row = dict(path=name, sha256=sha(path), bytes=path.stat().st_size)
    assert expected is None or expected == row['sha256'], name
    assert name not in pins or pins[name] == row, name
    pins[name] = row
    return row


def verify(row):
    got = pin(row['path'], row['sha256'])
    assert 'bytes' not in row or got['bytes'] == row['bytes'], row['path']
    return Path(row['path']) if Path(row['path']).is_absolute() else R / row['path']


def save(name, value):
    with (S / name).open('x', encoding='utf-8', newline='\n') as stream:
        json.dump(value, stream, ensure_ascii=False, indent=2)
        stream.write('\n')


# Prior reviews seal immutable reviewer outputs, not their superseded pre-apply targets.
review_seals = {
    'SOURCE-REVIEW-SEAL.json': '25f4def70e5af351f5141f377a9a513955e3ec6dc92b744fec992da8bfe9ed52',
    'TOOLS-REVIEW-SEAL.json': '35e82d1e0a2eca65eb740e1c32d4a753b46a41da2e22be6d5521a1dce344dc70',
    'GENERATED-REVIEW-SEAL.json': '486e607d21b1789ca03df984a79504bb64db5e7081ffde1cae297046b18fb2fe',
}
for name, digest in review_seals.items():
    pin(S / name, digest)
    for row in read(S / name)['inputs']:
        verify(row)
tools = {
    'integrate.py': '11980606d85a84a53ff0f1c4ebdeb2fe69224eb7472d79f31fcdb028dad8b383',
    'prepare_validation.py': '2884e39a8a73dd29a9bc810e43be6938ca7d39b48f0e28ebaacbbbab70618ab1',
    'prepare_commit.py': '0cf944d4b72f33b9069876831df47d2fa50f49d60576ebe175df93f9dead4f26',
    'verify_commit.py': 'acc23b86e6d9a098322819b17bcd2c106ea0a5461f0645e40bbd90a859111391',
}
for name, digest in tools.items():
    pin(P / name, digest)
pin(A / 'SOURCE-SEAL.json', '76e59a9059be1e77dfefb9ab23b28745cdaea41c453a72396b31125c6ab29d6d')
pin(A / 'VERIFICATION.json', '548675367f3f7ea66697154317c151d9c2ebfe977e1be880f72d6c3fbfb12593')
seal = read(A / 'SOURCE-SEAL.json')
verification = read(A / 'VERIFICATION.json')
assert verification['staticStatus'] == 'passed' and verification['authorStaticAccepted'] is True
for row in verification['artifacts']:
    verify(row)
execution = read(P / 'PRODUCTION-GENERATION.json')
pin(P / 'PRODUCTION-GENERATION.json')
assert execution['exitCode'] == 0 and execution['productionGeneratorExecutions'] == 1
assert execution['command'][-1] == '--install'
assert Path(execution['command'][-2]).resolve() == (P / 'regenerate_features_relative.py').resolve()
gp = R / execution['report']
pin(gp, '233fc12845ff9fa4611fbd8953fc7dd092a6f67c20ed06e5b64966835a800dd0')
assert sha(gp) == execution['sha256']
g = read(gp)
cgp = verify(verification['generation'])
assert sha(cgp) == 'ff0bda0cc90ef3095fa4de9d61c07fd5a73055757b44506f49879207325b34a0'
c = read(cgp)
d = read(P / 'GENERATED-DELTAS.json')
pin(P / 'GENERATED-DELTAS.json')
assert d['status'] == 'all_production_classes_match_reviewed_candidate'
assert verify(d['generation']).resolve() == gp.resolve()
assert verify(d['candidateGeneration']).resolve() == cgp.resolve()
oldgp = verify(d['previousGeneration'])
assert sha(oldgp) == '0d7c2e1b4eed5619d920b2c6cbef93f19d62ee12b724028c52e588de7d7123f2'
old = read(oldgp)
assert g['status'] == c['status'] == old['status'] == 'passed'
assert g['installed'] is True and c['installed'] is False
assert g['inputsUnchanged'] and not g['stubInDex']
assert len(g['commands']) == 9 and all(row['exitCode'] == 0 for row in g['commands'])
assert not g['closure']['unresolvedClasses'] and not g['staticChecks']['errors']
assert len(g['staticChecks']['unresolvedInheritedMembers']) == 79
assert g['executionAdapter']['successfulInstallAttempt'] == g['executionAdapter']['totalGenerationAttempt'] == 1
assert verify(execution['adapter']).read_bytes() == verify(execution['adapterTemplate']).read_bytes()
assert execution['adapter']['sha256'] == '28430e6a7e0d87bbde272f3057014aef8c1f8ffb84b663de995093b92bd2b24c'
pin(g['executionAdapter']['originalPath'], g['executionAdapter']['originalSha256'])

source = {row['path']: row['sha256'] for row in g['sources']}
candidate_source = {'target/java/' + row['path'].split('/target/java/', 1)[1]: row['sha256'] for row in c['sources']}
sealed_source = {'target/java/' + row['path'].split('/target/java/', 1)[1]: row['sha256'] for row in seal['sourceClosure']}
assert len(source) == 50 and source == candidate_source == sealed_source
for row in g['sources'] + c['sources'] + seal['sourceClosure']:
    path = verify(row)
    suffix = row['path'].split('target/java/', 1)[1]
    copied = gp.parent / 'src' / suffix
    pin(copied, row['sha256'])
    assert copied.read_bytes() == path.read_bytes()
for row in seal['changedFiles']:
    pin(row['candidatePath'], row['candidateSha256'])
    pin(row['productionPath'], row['candidateSha256'])
    assert (R / row['candidatePath']).read_bytes() == (R / row['productionPath']).read_bytes()

cfg = read(A / 'CONFIGURATION-BINDING.json')
pin(A / 'CONFIGURATION-BINDING.json', '6fd237ecab14ef043b8e4c697ba1b78bebf6ad6b523e707df7dcdc384a6333a9')
candidate_cfg = verify(cfg['candidateConfiguration'])
installed_cfg = verify(g['configuration'])
assert sha(installed_cfg) == 'c323940c2989592a32dcb4e1aa780afa5632a21c509925b207f28337a2ec7ecc'
assert installed_cfg.read_bytes() == candidate_cfg.read_bytes()
before_cfg = P / 'before/metadata/feature-generation.json'
pin(before_cfg, cfg['productionConfiguration']['sha256'])
transformed, replacements = before_cfg.read_bytes(), 0
for left, right in {(x['before'], x['after']) for x in cfg['changes']}:
    replacements += transformed.count(left.encode())
    transformed = transformed.replace(left.encode(), right.encode())
assert replacements == 4 and transformed == installed_cfg.read_bytes()
assert len(transformed) == cfg['candidateBytes'] == cfg['productionBytes'] == 31143
assert transformed.count(b'\r\n') == cfg['candidateCrlfCount'] == 523
for row in g['compileOnlyStubs'] + g['hostContracts'] + g['preservedHostClasses'] + g['dex'] + [g['driver']]:
    verify(row)
for rel, digest in g['generatorScripts'].items():
    pin(rel, digest)
for name, row in g['tools'].items():
    verify(row)

current = {row['class']: row for row in g['generated']}
isolated = {row['class']: row for row in c['generated']}
previous = {row['class']: row for row in old['generated']}
assert len(current) == 221 and current.keys() == isolated.keys() and len(previous) == 211
assert previous.keys() <= current.keys()
for owner, row in current.items():
    assert row['sha256'] == isolated[owner]['sha256']
    for rel in [row['path'], row['generatedPath'], isolated[owner]['generatedPath']]:
        pin(rel, row['sha256'])
    assert (R / row['path']).read_bytes() == (R / row['generatedPath']).read_bytes() == (R / isolated[owner]['generatedPath']).read_bytes()
    if owner in previous:
        pin(previous[owner]['generatedPath'], previous[owner]['sha256'])
assert len(g['classInputs']) == len(c['classInputs']) == 221
assert g['classInputs'] == c['classInputs']
for row in g['classInputs']:
    pin(gp.parent / row['path'], row['sha256'])
    pin(cgp.parent / row['path'], row['sha256'])
print('source50/generated221/installed contracts/tools byte bindings confirmed', flush=True)

# Extract only the four original pure strict canonical helpers; never run a validator.
sys.path[:0] = [str(R / 'scripts'), str(R / 'patches/selected-observation-lifecycle-candidate-20261112-r2/support')]
from snapshot_log_methods import parse_methods
from release_contract import outside_methods
from aep_runtime import canonical_smali
canonical_source = R / 'scripts/verify_release.py'
pin(canonical_source, 'c67a6ffa0c381e15bc3d65790064e0b291bc698f1a14f2f9200eca0160bb8073')
nodes = [n for n in ast.parse(canonical_source.read_bytes()).body
    if isinstance(n, ast.FunctionDef) and n.name in ['canonical_class', 'normalized']
    or isinstance(n, ast.Assign) and any(isinstance(t, ast.Name) and t.id in ['_const4_literal', '_const16_literal'] for t in n.targets)]
assert len(nodes) == 4
namespace = dict(re=re, parse_methods=parse_methods, outside_methods=outside_methods,
    _historical_normalized=lambda text, sig: (canonical_smali(text), None))
exec(compile(ast.Module(body=nodes, type_ignores=[]), str(canonical_source), 'exec'), namespace)


def canonical(path):
    return namespace['canonical_class'](Path(path).read_bytes(), namespace['normalized'], canonical_smali)


changes = []
for owner, row in sorted(current.items()):
    prior = previous.get(owner)
    before_sha = prior['sha256'] if prior else None
    if before_sha == row['sha256']:
        continue
    semantic = prior is None or canonical(R / prior['generatedPath']) != canonical(R / row['generatedPath'])
    changes.append(dict(owner=owner, path=row['path'], beforeSha256=before_sha,
        afterSha256=row['sha256'], newClass=prior is None, semanticChanged=semantic))
assert changes == d['classes']
assert len(changes) == d['rawChangedClasses'] == 20
assert sum(row['semanticChanged'] for row in changes) == d['semanticChangedClasses'] == 13
assert d['sources'] == 50 and d['generatedClasses'] == 221
assert sorted(current.keys() - previous.keys()) == d['addedClasses'] and len(d['addedClasses']) == 10
assert sorted(previous.keys() - current.keys()) == d['removedClasses'] == []
for row in changes:
    if row['semanticChanged']:
        assert re.match(r'^Lcom/hozonauto/netahome/dockcard/media/sources/(SourceRuntime|OemConnectionRecovery)(\$|;)', row['owner'])
sr = 'Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;'


def accessors(path):
    return {sig: namespace['normalized'](row['text'], sig)[0]
        for sig, row in parse_methods(path.read_bytes())[1].items() if re.match(r'access\$[0-9]+\(', sig)}


old_access = accessors(R / previous[sr]['generatedPath'])
new_access = accessors(R / current[sr]['generatedPath'])
assert old_access == new_access and len(old_access) == 25

# Verify the complete declared production validator substitution, AST and guard count.
va = read(P / 'VALIDATION-ADAPTER.json')
pin(P / 'VALIDATION-ADAPTER.json')
template = verify(va['template'])
adapted = verify(va['adapter'])
assert sha(template) == '6a1c0404013d0a69ab5d9a84bbc45b2b65693c4fe70f1719437d70dcd7ab8862'
assert sha(adapted) == '9065fb35ae1b161b2ae47f29352316eade7d181611b01eab6205f71fd22b8372'
original_text = template.read_text(encoding='utf-8')
bound = original_text
for before, after in va['bindings']:
    assert bound.count(before) == 1
    bound = bound.replace(before, after)
marker = 'P=Path(__file__).resolve().parent;R=P.parent.parent;C=R\n'
assert bound.count(marker) == 1
bound = bound.replace(marker, marker + "A=R/'patches/oem-coldstart-compat-20261119/author-r3'\n")
assert bound == adapted.read_text(encoding='utf-8')


def run_ast(text):
    return next(ast.dump(n, include_attributes=False) for n in ast.walk(ast.parse(text))
        if isinstance(n, ast.FunctionDef) and n.name == 'run')


assert run_ast(original_text) == run_ast(bound)
assert sum(isinstance(n, ast.Assert) for n in ast.walk(ast.parse(original_text))) == sum(isinstance(n, ast.Assert) for n in ast.walk(ast.parse(bound)))
v = read(V / 'REPORT.json')
assert v['status'] == 'passed' and v['candidateNotInstalled'] is False
assert v['sourceGenerationSha256'] == sha(gp) and v['canonicalSourceSha256'] == sha(canonical_source)
assert v['selectedClasses'] == 224 and v['generatedClasses'] == 221 and v['hostClasses'] == 3
assert v['actualTargetDefinitions'] == 11326 and v['sdkDefinitions'] == 6270
assert len(v['commands']) == 5 and all(x['exitCode'] == 0 for x in v['commands'])
assert v['parameterWordChecks'] and v['strictDebugOnlyReadbackEqual'] and v['actualTargetUnchangedDuringValidation']
assert not v['runtimeVerified'] and not v['unitTestsRun'] and not v['applicationSimulated'] and not v['fullApkBuilt'] and not v['productionWrites'] and v['deviceOperations'] == 0
abi = read(V / 'SDK-ACTUAL-HOST-ABI.json')
assert abi['errors'] == abi['unresolvedInheritedMembers'] == []
assert read(V / 'READBACK-MISMATCHES.json') == []
with zipfile.ZipFile(g['tools']['android']['path']) as archive:
    assert sum(name.endswith('.class') for name in archive.namelist()) == 6270
selected = {owner: R / row['path'] for owner, row in current.items()}
host_owners = set()
for row in seal['hostClosure']:
    candidate = verify(row)
    actual = R / row['path'].split('/candidate/', 1)[1]
    pin(actual, row['sha256'])
    assert actual.read_bytes() == candidate.read_bytes()
    owner = parse_methods(actual.read_bytes())[0]
    assert owner not in selected
    selected[owner] = actual
    host_owners.add(owner)
assert len(host_owners) == 3 and len(selected) == 224
readbacks = {parse_methods(path.read_bytes())[0]: path for path in (V / 'readback').rglob('*.smali')}
assert readbacks.keys() == selected.keys()
strict_pairs = []
for owner, source_path in sorted(selected.items()):
    copied = V / 'smali' / (owner[1:-1] + '.smali')
    pin(copied, sha(source_path))
    assert copied.read_bytes() == source_path.read_bytes()
    rb = V / 'readback-locals' / (owner[1:-1] + '.smali') if owner in host_owners else readbacks[owner]
    pin(rb)
    assert canonical(source_path) == canonical(rb), owner
    strict_pairs.append(dict(owner=owner, source=source_path.relative_to(R).as_posix(), readback=rb.relative_to(R).as_posix(), equal=True))
expected_dex = '91129bba9bacd03c5df451022ac07f94a54c311f7ecb9d1fd30c044f5392b24a'
pin(V / 'candidate-host.dex', expected_dex)
assert v['assembledDexSha256'] == expected_dex == sha(A / 'validation/candidate-host.dex')
assert (V / 'candidate-host.dex').read_bytes() == (A / 'validation/candidate-host.dex').read_bytes()
print('strict224/readback/ABI0+0/SDK6270/DEX byte equality confirmed', flush=True)

# Exhaustive current inventory comparison: only the six applied files plus raw generated deltas.
baseline = read(P / 'BASELINE.json')
assert baseline['head'] == '2eb23e0aa1793c684a035aeeeb38e3f3a490fc73'
verify(baseline['carriedInventory'])
before = read(P / 'PRODUCTION-INPUTS-BEFORE.json')
assert before == read(R / baseline['carriedInventory']['path']) and len(before) == baseline['inputCount'] == 14737
inventory = {}
for path in (R / 'target/decoded').rglob('*'):
    if path.is_file() and not any(x in {'build', 'dist', '__pycache__'} for x in path.relative_to(R / 'target/decoded').parts):
        inventory[path.relative_to(R).as_posix()] = pin(path)['sha256']
for folder, pattern in [('target/java', '*.java'), ('scripts', '*.py'), ('metadata', '*.json')]:
    for path in (R / folder).rglob(pattern):
        inventory[path.relative_to(R).as_posix()] = pin(path)['sha256']
actual_changes = {rel for rel in before.keys() | inventory.keys() if before.get(rel) != inventory.get(rel)}
application = read(P / 'APPLICATION.json')
assert verify(execution['application']).resolve() == (P / 'APPLICATION.json').resolve()
assert len(application['applied']) == 6 and all(inventory[rel] == digest for rel, digest in application['applied'].items())
assert actual_changes == set(application['applied']) | {row['path'] for row in changes}
assert len(actual_changes) == 26 and len(inventory) == 14748
manifest = read(V / 'ACTUAL-HOST-INPUTS.json')
actual_members = {path.relative_to(R).as_posix() for path in (R / 'target/decoded').rglob('*.smali')}
assert len(manifest) == len(actual_members) == 11326 and manifest.keys() == actual_members
owners = set()
for rel, digest in manifest.items():
    assert inventory[rel] == digest, rel
    owner = parse_methods((R / rel).read_bytes())[0]
    assert owner not in owners, owner
    owners.add(owner)
plan_path = R / 'metadata/release-plan.json'
assert plan_path.read_bytes() == (P / 'before/metadata/release-plan.json').read_bytes()
plan = read(plan_path)
assert plan['reviewed'] is False and len(plan['allowedChanges']) == 252
preservation = R / 'patches/pause-boundary-mainline-20261115/PRESERVATION.json'
pin(preservation)
for rel, row in read(preservation)['unrelatedFiles'].items():
    assert pin(rel, row['sha256'])['bytes'] == row['bytes']
assert len(read(preservation)['unrelatedFiles']) == 3
print('full production inventory14748/host11326/exact26 changes/preservation confirmed', flush=True)

for path in [P / 'BASELINE.json', P / 'PRODUCTION-INPUTS-BEFORE.json', P / 'APPLICATION.json',
    P / 'production-generation.stdout.txt', P / 'production-generation.stderr.txt',
    P / 'before/metadata/release-plan.json', V / 'REPORT.json', V / 'SDK-ACTUAL-HOST-ABI.json',
    V / 'ACTUAL-HOST-INPUTS.json', V / 'READBACK-MISMATCHES.json', V / 'HostRuntimeDex.java',
    R / 'scripts/snapshot_log_methods.py', R / 'scripts/release_contract.py',
    R / 'patches/selected-observation-lifecycle-candidate-20261112-r2/support/aep_runtime.py',
    R / 'patches/selected-observation-lifecycle-candidate-20261112-r2/support/CandidateAssembler.java',
    Path(__file__)]:
    pin(path)
for folder in [gp.parent / 'logs', gp.parent / 'driver', V / 'logs', V / 'driver', V / 'readback', V / 'readback-locals']:
    for path in folder.rglob('*'):
        if path.is_file():
            pin(path)
save('PRODUCTION-STRICT-READBACK-PAIRS.json', strict_pairs)
pin(S / 'PRODUCTION-STRICT-READBACK-PAIRS.json')
pin_rows = sorted(pins.values(), key=lambda row: row['path'])
save('PRODUCTION-INPUT-PINS.json', pin_rows)
pins_path = S / 'PRODUCTION-INPUT-PINS.json'
result = dict(axis='Spec', revision='r3', verdict='ACCEPT_FORMAL_PRODUCTION_STATIC', accepted=True,
    findings=[], counts=dict(P1=0, P2=0, P3=0), P1=0, P2=0, P3=0,
    inputPins='PRODUCTION-INPUT-PINS.json', inputPinsFile=pins_path.relative_to(R).as_posix(),
    inputPinsSha256=sha(pins_path), inputPinsCount=len(pin_rows), generationSha256=sha(gp),
    generation=dict(path=gp.relative_to(R).as_posix(), sha256=sha(gp)),
    sources=50, sourceCandidateAndInstalledByteEqual=True, generatedClasses=221,
    generatedCandidateAndInstalledByteEqual=True, modifiedHostClasses=3, selectedClasses=224,
    generationCommandsExitZero=9, validationCommandsExitZero=5, productionGeneratorExecutions=1,
    rawGeneratedChanges=20, semanticGeneratedChanges=13, addedClasses=10, removedClasses=0,
    semanticFamilies=['SourceRuntime', 'OemConnectionRecovery'], sourceRuntimeAccessors=25,
    sameAccessorNamesAndBodies=True, installedConfigurationHashBindings=4,
    strictExistingReadbackPairsCompared=224, strictExistingReadbackEqual=True, comparatorUnchanged=True,
    assembledDexSha256=expected_dex, isolatedUnionDexByteEqual=True, actualHostDefinitions=11326,
    actualHostManifestExhaustivelyRehashed=True, actualHostMembershipExact=True, duplicateOwners=0,
    sdkDefinitions=6270, actualAbiErrors=0, actualAbiUnresolvedInheritedMembers=0,
    productionInventoryEntries=14748, productionChangedPaths=26, productionChangesExactlyAppliedPlusGenerated=True,
    acceptedRootToolsUnmodified=True, exactValidatorAdaptation=True, preservedUnrelatedDirtyFiles=3,
    releasePlanStillBeforeFinalize=True, releasePlanAllowedChanges=252, reviewed=False,
    releaseApproved=False, productionWrites=False, generationExecutedByReviewer=False,
    validatorExecutedByReviewer=False, unitTestsRun=False, syntheticEvents=False, fullApkBuilt=False,
    deviceOperations=0, runtimeVerified=False,
    boundary='Static reception of existing formal generation and actual SDK/host/API28 validation artifacts. Only hashing, inventory reads and pure original strict canonical helpers executed; no production tool, test, event, packaging, network or device operation was run by the reviewer.')
save('PRODUCTION-RECEPTION.json', result)
print(json.dumps(dict(accepted=True, path=(S / 'PRODUCTION-RECEPTION.json').relative_to(R).as_posix(),
    sha256=sha(S / 'PRODUCTION-RECEPTION.json'), inputPinsSha256=sha(pins_path), inputPinsCount=len(pin_rows))), flush=True)
