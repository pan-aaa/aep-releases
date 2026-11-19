"""Receive root production statically; never invokes generation, validation or Git mutations."""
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
P = R / 'patches/oem-coldstart-compat-mainline-20261120'
V = P / 'validation'
helper = O / 'audit_generated.py'
nodes = [node for node in ast.parse(helper.read_bytes()).body if isinstance(node, ast.FunctionDef)]
exec(compile(ast.Module(body=nodes, type_ignores=[]), str(helper), 'exec'), globals())
pins = {}
pin(helper)
accepted = read(O / 'GENERATED-RESULT.json',
    'e540249e3f7c89e7ca21daf9ad64ff266024b25769ff4a6aed17181a78d7f39f')
assert accepted['accepted'] and accepted['findings'] == [] and accepted['counts'] == dict(P1=0, P2=0, P3=0)
tools = read(O / 'TOOLS-RESULT.json', '473f589254d5540a7ffe527fd5e46010f6986ec14575ffb5dc26af78692291d0')
assert tools['accepted'] and tools['findings'] == []
tool_pins = read(locate(tools['inputPinsFile']), tools['inputPinsSha256'])
for name, digest in tools['tools'].items():
    pin(P / name, digest)
application = read(P / 'APPLICATION.json')
execution = read(P / 'PRODUCTION-GENERATION.json')
assert execution['exitCode'] == 0 and execution['productionGeneratorExecutions'] == 1
assert '--install' in execution['command']
gp = verify(dict(path=execution['report'], sha256=execution['sha256']))
G = gp.parent
generation = read(gp)
candidate_path = A / 'candidate-generation-z4zartfm/report.json'
candidate = read(candidate_path, accepted['generationSha256'])
assert generation['status'] == 'passed' and generation['installed'] is True
assert generation['inputsUnchanged'] and not generation['stubInDex']
assert len(generation['commands']) == 9 and all(row['exitCode'] == 0 for row in generation['commands'])
assert not generation['closure']['unresolvedClasses'] and not generation['staticChecks']['errors']
assert len(generation['sources']) == 50 and len(generation['generated']) == len(generation['classInputs']) == 221
candidate_sources = {'target/java/' + row['path'].split('/target/java/', 1)[1]: row['sha256'] for row in candidate['sources']}
assert {row['path']: row['sha256'] for row in generation['sources']} == candidate_sources
for row in generation['sources']:
    verify(row)
    pin(G / 'src' / row['path'].removeprefix('target/java/'), row['sha256'])
for row in generation['classInputs']:
    verify(row, base=G)
assert {row['path'] for row in generation['classInputs']} == {path.relative_to(G).as_posix() for path in (G / 'classes').rglob('*.class')}
selected = {row['class']: row for row in generation['generated']}
isolated = {row['class']: row for row in candidate['generated']}
assert selected.keys() == isolated.keys()
ns, canonical = canonical_parser()
for owner, row in selected.items():
    assert row['sha256'] == isolated[owner]['sha256']
    verify(row, 'generatedPath')
    verify(row)
    pin(V / 'smali' / (owner[1:-1] + '.smali'), row['sha256'])
seal = read(A / 'SOURCE-SEAL.json', '76e59a9059be1e77dfefb9ab23b28745cdaea41c453a72396b31125c6ab29d6d')
host_selected = {}
for row in seal['hostClosure']:
    candidate_host = verify(row)
    actual = R / row['path'].split('/candidate/', 1)[1]
    pin(actual, row['sha256'])
    owner, _ = ns['parse_methods'](actual.read_bytes())
    assert owner not in selected and owner not in host_selected
    host_selected[owner] = actual
    pin(V / 'smali' / (owner[1:-1] + '.smali'), row['sha256'])
all_owners = selected.keys() | host_selected.keys()
assert len(all_owners) == 224
for row in generation['tools'].values():
    verify(row)
for relative, digest in generation['generatorScripts'].items():
    pin(locate(relative), digest)
for group in ['compileOnlyStubs', 'hostContracts', 'preservedHostClasses']:
    for row in generation[group]:
        verify(row)
verify(generation['driver'])
verify(generation['configuration'])
for row in generation['dex']:
    assert dex_owners(verify(row)) == selected.keys() == set(row['classes'])
assert set(generation['dexClasses']) == selected.keys()
template = verify(execution['adapterTemplate'])
adapter = verify(execution['adapter'])
assert pin(template, '28430e6a7e0d87bbde272f3057014aef8c1f8ffb84b663de995093b92bd2b24c') == pin(adapter)
validation_adapter = read(P / 'VALIDATION-ADAPTER.json')
original = verify(validation_adapter['template']).read_text('utf-8')
actual = verify(validation_adapter['adapter']).read_text('utf-8')
reconstructed = original
for before, after in validation_adapter['bindings']:
    assert reconstructed.count(before) == 1
    reconstructed = reconstructed.replace(before, after)
marker = 'P=Path(__file__).resolve().parent;R=P.parent.parent;C=R\n'
assert reconstructed.count(marker) == 1
reconstructed = reconstructed.replace(marker, marker + 'A=R/' + repr(A.relative_to(R).as_posix()) + '\n')
assert reconstructed == actual
assert run_node(original) == run_node(actual)
assert len(guards(original)) == len(guards(actual)) == 23
assert validation_adapter['sourceGeneration'] == dict(path=execution['report'], sha256=execution['sha256'], installed=True)
assert "generation['installed'] is True" in actual
assert "path=R/row['path'].split('/candidate/',1)[1];assert sha(path)==row['sha256']" in actual
validation = read(V / 'REPORT.json')
assert validation['status'] == 'passed' and validation['sourceGenerationSha256'] == sha(gp)
assert validation['selectedClasses'] == 224 and validation['generatedClasses'] == 221 and validation['hostClasses'] == 3
assert validation['sdkDefinitions'] == 6270
assert len(validation['commands']) == 5 and all(row['exitCode'] == 0 for row in validation['commands'])
assert validation['strictDebugOnlyReadbackEqual'] and validation['actualTargetUnchangedDuringValidation']
assert validation['canonicalSourceSha256'] == sha(R / 'scripts/verify_release.py')
assert validation['candidateNotInstalled'] is False and validation['productionWrites'] is False
abi = read(V / 'SDK-ACTUAL-HOST-ABI.json')
assert abi['errors'] == abi['unresolvedInheritedMembers'] == []
assert read(V / 'READBACK-MISMATCHES.json') == []
assert sha(V / 'candidate-host.dex') == validation['assembledDexSha256']
assert dex_owners(V / 'candidate-host.dex') == all_owners
assert pin(V / 'candidate-host.dex') == pin(A / 'validation/candidate-host.dex')
for folder in ['smali', 'readback', 'readback-locals']:
    files = list((V / folder).rglob('*.smali'))
    assert len(files) == 224 and {ns['parse_methods'](pin(path))[0] for path in files} == all_owners
for owner, row in selected.items():
    assert canonical(locate(row['generatedPath'])) == canonical(V / 'readback' / (owner[1:-1] + '.smali')), owner
for owner, path in host_selected.items():
    assert canonical(path) == canonical(V / 'readback-locals' / (owner[1:-1] + '.smali')), owner
deltas = read(P / 'GENERATED-DELTAS.json')
independent = {row['owner']: row for row in accepted['generatedDeltas']}
assert {row['owner'] for row in deltas['classes']} == independent.keys()
assert deltas['rawChangedClasses'] == 20 and deltas['semanticChangedClasses'] == 13
assert len(deltas['addedClasses']) == 10 and deltas['removedClasses'] == []
for row in deltas['classes']:
    assert all(row[key] == independent[row['owner']][key] for key in ['path', 'beforeSha256', 'afterSha256', 'semanticChanged'])
for name in ['generation', 'candidateGeneration', 'previousGeneration']:
    verify(deltas[name])
previous = read(locate(deltas['previousGeneration']['path']))
prior_classes = {row['class']: row for row in previous['generated']}
assert prior_classes.keys() <= selected.keys()
assert set(deltas['addedClasses']) == selected.keys() - prior_classes.keys()
for owner, row in selected.items():
    prior = prior_classes.get(owner)
    semantic = prior is None or canonical(locate(prior['generatedPath'])) != canonical(locate(row['generatedPath']))
    if owner in independent:
        assert semantic == independent[owner]['semanticChanged']
    else:
        assert prior is not None and not semantic and prior['sha256'] == row['sha256']
hosts = read(V / 'ACTUAL-HOST-INPUTS.json')
assert len(hosts) == validation['actualTargetDefinitions'] == 11326
assert hosts.keys() == {path.relative_to(R).as_posix() for path in (R / 'target/decoded').glob('smali*/**/*.smali')}
owners = set()
for index, (relative, digest) in enumerate(hosts.items(), 1):
    data = (R / relative).read_bytes()
    assert hashlib.sha256(data).hexdigest() == digest, relative
    owner = ns['parse_methods'](data)[0]
    assert owner not in owners
    owners.add(owner)
    if index % 4000 == 0:
        print(json.dumps(dict(formalHostHashesAndOwnersVerified=index)), flush=True)
with zipfile.ZipFile(locate(generation['tools']['android']['path'])) as archive:
    assert sum(name.endswith('.class') for name in archive.namelist()) == 6270
baseline_meta = read(P / 'BASELINE.json')
before = read(P / 'PRODUCTION-INPUTS-BEFORE.json')
carried = verify(baseline_meta['carriedInventory'])
assert read(carried) == before and len(before) == 14737
expected = dict(before)
assert len(application['applied']) == 6
expected.update(application['applied'])
expected.update({row['path']: row['afterSha256'] for row in deltas['classes']})
inventory = {}
decoded = R / 'target/decoded'
for path in decoded.rglob('*'):
    if path.is_file() and not any(part in {'build', 'dist', '__pycache__'} for part in path.relative_to(decoded).parts):
        inventory[path.relative_to(R).as_posix()] = sha(path)
for folder, pattern in [('target/java', '*.java'), ('scripts', '*.py'), ('metadata', '*.json')]:
    for path in (R / folder).rglob(pattern):
        inventory[path.relative_to(R).as_posix()] = sha(path)
assert inventory == expected and len(inventory) == 14748
plan_before = pin(P / 'before/metadata/release-plan.json')
assert pin(R / 'metadata/release-plan.json') == plan_before
old_plan = json.loads(plan_before)
assert old_plan['reviewed'] is False and len(old_plan['allowedChanges']) == 252
preservation = read(R / 'patches/pause-boundary-mainline-20261115/PRESERVATION.json')
for relative, row in preservation['unrelatedFiles'].items():
    data = (R / relative).read_bytes()
    assert hashlib.sha256(data).hexdigest() == row['sha256'] and len(data) == row['bytes']
for folder in [G, V, P / 'before']:
    for path in folder.rglob('*'):
        if path.is_file():
            pin(path)
for row in generation['sources'] + generation['generated']:
    verify(row)
for name in ['SOURCE-RESULT.json', 'SOURCE-INPUT-PINS.json', 'GENERATED-RESULT.json', 'GENERATED-INPUT-PINS.json',
             'TOOLS-RESULT.json', 'TOOLS-INPUT-PINS.json']:
    pin(O / name)
for name in ['APPLICATION.json', 'PRODUCTION-GENERATION.json', 'GENERATED-DELTAS.json', 'VALIDATION-ADAPTER.json',
             'validate_production.py', 'prepare_validation.py', 'integrate.py', 'prepare_commit.py', 'verify_commit.py']:
    pin(P / name)
pin(Path(__file__))
summary = dict(productionSourcesEqualIsolated=50, productionClassesEqualIsolated=221, modifiedHostsEqualIsolated=3,
    actualHostHashesAndOwnersIndependentlyVerified=11326, sdkDefinitionsIndependentlyCounted=6270,
    strictCanonicalComparisonsIndependentlyRepeated=224, strictReadbackMismatches=0,
    formalUnionDexByteEqualAcceptedIsolated=True, dexOwnersAndHeaderSignaturesVerified=True,
    rawChangedClasses=20, strictCanonicalChangedClasses=13, addedClasses=10, removedClasses=0,
    formalValidatorExactNineBindingReconstruction=True, formalValidatorRunAstAnd23GuardsRetained=True,
    installedTrueAndActualProductionHostMappingVerified=True, productionGeneratorExecutions=1,
    generatorCommands=9, validationCommands=5, allCommandExitsZero=True,
    abiErrors=0, unresolvedInheritedMembers=0, fullProductionInventoryIndependentlyVerified=14748,
    exactlySixAppliedFilesAndTwentyGeneratedDeltas=True, releasePlanStillUnmodified=True,
    unrelatedFilesPreserved=3)
save(O / 'PRODUCTION-INPUT-PINS.json', dict(inputs=sorted(pins.values(), key=lambda row: row['path']), verified=summary,
    transitiveInputs=[dict(manifest=(V / 'ACTUAL-HOST-INPUTS.json').relative_to(R).as_posix(), independentlyVerifiedMembers=11326),
        dict(manifest=(P / 'PRODUCTION-INPUTS-BEFORE.json').relative_to(R).as_posix(), independentlyVerifiedProductionInputs=14748)]))
save(O / 'PRODUCTION-RECEPTION.json', dict(accepted=True, findings=[], counts=dict(P1=0, P2=0, P3=0),
    generationSha256=sha(gp), inputPinsFile=(O / 'PRODUCTION-INPUT-PINS.json').relative_to(R).as_posix(),
    inputPinsSha256=sha(O / 'PRODUCTION-INPUT-PINS.json'), inputPinsCount=len(pins), inputPinsArrayKey='inputs',
    verified=summary, runtimeVerified=False, testsRunByReviewer=False, generationOrAssemblyRunByReviewer=False,
    productionWritesByReviewer=False, deviceOperationsByReviewer=0,
    boundary='Exact formal generation, installed hosts, actual ABI and strict API28 roundtrip accepted. Release-plan finalization remains root-owned; runtime/device behavior unverified.'))
print(json.dumps(dict(status='formal_production_received', resultSha256=sha(O / 'PRODUCTION-RECEPTION.json'),
    inputPinsSha256=sha(O / 'PRODUCTION-INPUT-PINS.json'), inputPinsCount=len(pins), verified=summary)), flush=True)
