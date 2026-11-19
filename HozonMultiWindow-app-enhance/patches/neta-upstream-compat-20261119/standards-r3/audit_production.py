"""Receive root-owned production outputs without executing a generator or validator."""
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
P = R / 'patches/neta-upstream-compat-mainline-20261119'
V = P / 'validation-candidate'
helper = O / 'audit_generated.py'
nodes = [node for node in ast.parse(helper.read_bytes()).body if isinstance(node, ast.FunctionDef)]
exec(compile(ast.Module(body=nodes, type_ignores=[]), str(helper), 'exec'), globals())

accepted = read(O / 'GENERATED-RESULT.json')
assert accepted['accepted'] and accepted['counts'] == dict(P1=0, P2=0, P3=0)
execution = read(P / 'PRODUCTION-GENERATION.json')
gp = verify(dict(path=execution['report'], sha256=execution['sha256']))
G = gp.parent
generation = read(gp)
candidate_path = A / 'candidate-generation-wyhy_p7b/report.json'
candidate = read(candidate_path)
assert sha(candidate_path) == accepted['generationSha256']
assert execution['exitCode'] == 0 and execution['productionGeneratorExecutions'] == 1
assert generation['status'] == 'passed' and generation['installed'] is True
assert generation['inputsUnchanged'] and not generation['stubInDex']
assert len(generation['commands']) == 9 and all(row['exitCode'] == 0 for row in generation['commands'])
assert not generation['closure']['unresolvedClasses'] and not generation['staticChecks']['errors']
assert len(generation['sources']) == 49 and len(generation['generated']) == len(generation['classInputs']) == 211
isources = {'target/java/' + row['path'].split('/target/java/', 1)[1]: row['sha256'] for row in candidate['sources']}
assert {row['path']: row['sha256'] for row in generation['sources']} == isources
for row in generation['sources']:
    verify(row)
    assert sha(G / 'src' / row['path'].removeprefix('target/java/')) == row['sha256']
for row in generation['classInputs']:
    verify(row, base=G)
selected = {row['class']: row for row in generation['generated']}
isolated = {row['class']: row for row in candidate['generated']}
assert selected.keys() == isolated.keys()
for owner, row in selected.items():
    assert row['sha256'] == isolated[owner]['sha256']
    verify(row, 'generatedPath')
    verify(row)
    assert sha(V / 'smali' / (owner[1:-1] + '.smali')) == row['sha256']
for row in generation['tools'].values():
    verify(row)
for name, digest in generation['generatorScripts'].items():
    assert sha(locate(name)) == digest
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
assert template.read_text('utf-8').count('totalGenerationAttempt=2') == 1
assert template.read_text('utf-8').replace('totalGenerationAttempt=2', 'totalGenerationAttempt=1') == adapter.read_text('utf-8')
assert '--install' in execution['command']
vtemplate = read(P / 'VALIDATION-TEMPLATE.json')
before = verify(vtemplate['template']).read_text('utf-8')
after = verify(vtemplate['driver']).read_text('utf-8')
assert before.count('PRODUCTION-GENERATION-R2-EXECUTION.json') == 1
assert before.replace('PRODUCTION-GENERATION-R2-EXECUTION.json', 'PRODUCTION-GENERATION.json') == after
assert guards(before) == guards(after)
driver_receipt = read(P / 'PRODUCTION-VALIDATION-DRIVER.json')
inner_template = locate(driver_receipt['template'])
assert sha(inner_template) == driver_receipt['templateSha256'] == 'b122ca2c551d30a6da35022bed962beff722b4d1c1fe938b5d9288ba35257c60'
inner_before = inner_template.read_text('utf-8')
binding_before = "    gp=R/'.work/feature-generation-7ou7p3ud/report.json'\n    assert sha(gp)=='5a2e080fb0981c21d522a8dd4616cb8f6dff9ce8270d4d265416274b6afe39fd'"
binding_after = '    gp=R/' + repr(execution['report']) + '\n    assert sha(gp)==' + repr(execution['sha256'])
assert inner_before.count(binding_before) == 1
inner_after = inner_before.replace(binding_before, binding_after)
assert hashlib.sha256(inner_after.encode()).hexdigest() == driver_receipt['adaptedSha256']
assert len(guards(inner_before)) == len(guards(inner_after)) and run_node(inner_before) == run_node(inner_after)
assert driver_receipt['generationSha256'] == sha(gp)
validation = read(V / 'REPORT.json')
assert validation['status'] == 'passed' and validation['sourceGenerationSha256'] == sha(gp)
assert validation['selectedClasses'] == validation['generatedClasses'] == 211
assert validation['hostClasses'] == 0 and validation['actualTargetDefinitions'] == 11316 and validation['sdkDefinitions'] == 6270
assert len(validation['commands']) == 5 and all(row['exitCode'] == 0 for row in validation['commands'])
assert validation['strictDebugOnlyReadbackEqual'] and validation['actualTargetUnchangedDuringValidation']
assert validation['canonicalSourceSha256'] == sha(R / 'scripts/verify_release.py')
abi = read(V / 'SDK-ACTUAL-HOST-ABI.json')
assert abi['errors'] == abi['unresolvedInheritedMembers'] == []
assert read(V / 'READBACK-MISMATCHES.json') == []
assert sha(V / 'candidate-host.dex') == validation['assembledDexSha256']
assert dex_owners(V / 'candidate-host.dex') == selected.keys()
canonical = canonical_parser()
for folder in ['smali', 'readback', 'readback-locals']:
    files = list((V / folder).rglob('*.smali'))
    assert len(files) == 211
    assert {re.search(rb'^\.class\s+[^\r\n]*?(L[^\s;]+;)\s*$', path.read_bytes(), re.M)[1].decode() for path in files} == selected.keys()
for owner, row in selected.items():
    assert canonical(locate(row['generatedPath'])) == canonical(V / 'readback' / (owner[1:-1] + '.smali')), owner

deltas = read(P / 'GENERATED-DELTAS.json')
assert deltas['rawChangedClasses'] == 7 and deltas['semanticChangedClasses'] == 3
assert deltas['addedClasses'] == deltas['removedClasses'] == []
independent = {row['owner']: row for row in accepted['generatedDeltas']}
assert {row['owner'] for row in deltas['classes']} == independent.keys()
for row in deltas['classes']:
    old = independent[row['owner']]
    assert all(row[key] == old[key] for key in ['path', 'beforeSha256', 'afterSha256', 'semanticChanged'])
for name in ['generation', 'candidateGeneration', 'previousGeneration']:
    verify(deltas[name])
hosts = read(V / 'ACTUAL-HOST-INPUTS.json')
assert len(hosts) == 11316
assert hosts.keys() == {path.relative_to(R).as_posix() for path in (R / 'target/decoded').glob('smali*/**/*.smali')}
for index, (name, digest) in enumerate(hosts.items(), 1):
    assert sha(R / name) == digest, name
    if index % 4000 == 0:
        print(json.dumps(dict(formalHostHashesVerified=index)), flush=True)

baseline_path = R / 'patches/neta-upstream-contract-audit-20261119/root/PRODUCTION-BASELINE.json'
baseline = read(baseline_path)['inputs']
expected = dict(baseline)
expected.update(isources)
expected.update({row['path']: row['afterSha256'] for row in deltas['classes']})
actual = {}
for path in (R / 'target/decoded').rglob('*'):
    if path.is_file() and not any(part in {'build', 'dist', '__pycache__'} for part in path.relative_to(R / 'target/decoded').parts):
        actual[path.relative_to(R).as_posix()] = sha(path)
for folder, pattern in [('target/java', '*.java'), ('scripts', '*.py'), ('metadata', '*.json')]:
    for path in (R / folder).rglob(pattern):
        actual[path.relative_to(R).as_posix()] = sha(path)
assert len(actual) == len(expected) == 14737 and actual == expected
assert (R / 'metadata/release-plan.json').read_bytes() == (P / 'before/metadata/release-plan.json').read_bytes()
assert sha(P / 'integrate.py') == '9b375d15097ffd509598c15da9102f4e3193226807fefb184469addb206b45ca'

paths = [(path, 'formalGenerationArtifact') for path in G.rglob('*') if path.is_file()]
paths += [(path, 'formalValidationArtifact') for path in V.rglob('*') if path.is_file()]
paths += [(P / name, 'formalIntegrationEvidence') for name in ['APPLICATION.json', 'PRODUCTION-GENERATION.json', 'GENERATED-DELTAS.json', 'integrate.py', 'validate_production.py', 'VALIDATION-TEMPLATE.json', 'PRODUCTION-VALIDATION-DRIVER.json']]
paths += [(locate(row['path']), 'formalProductionSource') for row in generation['sources']]
paths += [(locate(row['path']), 'formalInstalledClass') for row in generation['generated']]
paths += [(locate(row['path']), 'acceptedIsolatedSource') for row in candidate['sources']]
paths += [(locate(row['generatedPath']), 'acceptedIsolatedClass') for row in candidate['generated']]
paths += [(O / name, 'independentReview') for name in ['SOURCE-RESULT.json', 'SOURCE-INPUT-PINS.json', 'GENERATED-RESULT.json', 'GENERATED-INPUT-PINS.json', 'audit_generated.py', 'audit_production.py']]
paths += [(template, 'formalGeneratorTemplate'), (adapter, 'formalGeneratorAdapter'), (verify(vtemplate['template']), 'formalValidationTemplate'), (inner_template, 'originalActualHostValidator'), (baseline_path, 'fixedProductionBaseline'), (R / 'scripts/verify_release.py', 'strictCanonicalSource'), (R / '.tools/app-enhance/scripts/aep_runtime.py', 'strictCanonicalSupport'), (R / 'scripts/snapshot_log_methods.py', 'strictCanonicalParser'), (R / 'scripts/release_contract.py', 'strictCanonicalParser')]
paths += [(locate(row['path']), 'fixedTool') for row in generation['tools'].values()]
rows = {}
for path, kind in paths:
    row = pin(path, kind)
    rows[row['path']] = row
summary = dict(productionSourcesEqualIsolated=49, productionClassesEqualIsolated=211,
               actualHostHashesIndependentlyVerified=11316, sdkDefinitions=6270,
               actualReadbackClasses=211, localsReadbackClasses=211,
               strictCanonicalComparisonIndependentlyRepeated=True, dexOwnerAndChecksumVerified=True,
               rawChangedClasses=7, semanticChangedClasses=3, classesAdded=0, classesRemoved=0,
               productionGeneratorExecutions=1, generatorCommandExits=[row['exitCode'] for row in generation['commands']],
               validationCommandExits=[row['exitCode'] for row in validation['commands']],
               abiErrors=0, unresolvedInheritedMembers=0, strictReadbackMismatches=0,
               fullProductionInventoryVerified=14737, releasePlanStillUnmodified=True)
save(O / 'PRODUCTION-RECEPTION.json', dict(review='neta-upstream-compat-standards-r3-production-20261120',
     accepted=True, P1=0, P2=0, P3=0, findings=[], generationSha256=sha(gp),
     inputPins=sorted(rows.values(), key=lambda row: row['path']),
     transitiveInputs=[dict(manifest=pin(V / 'ACTUAL-HOST-INPUTS.json', 'actualHostManifest'), independentlyVerifiedMembers=11316)],
     verified=summary, productionWrittenOnlyByRoot=True, testsRunByReviewer=False,
     buildOrGenerationRunByReviewer=False, runtimeVerified=False, deviceOperationsByReviewer=0,
     boundary='Exact formal static integration received; release-plan finalization remains root-owned and device behavior is unverified.'))
print(json.dumps(dict(receipt=pin(O / 'PRODUCTION-RECEPTION.json', 'formalProductionReception'), verified=summary, directPins=len(rows)), indent=2), flush=True)
