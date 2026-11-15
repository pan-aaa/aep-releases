"""Bind the fresh production generation while keeping release approval disabled."""
from pathlib import Path
import hashlib
import json
import sys

P = Path(__file__).resolve().parent
R = P.parent.parent
A = R / 'patches/v225-pause-closure-chat-20261115'
sys.path.insert(0, str(R / 'scripts'))
from reverify_release import inventory
from release_contract import (load_plan, current_inputs, file_map, check_changes, check_feature_generation,
                              check_historical_hosts, verify_versions, method_delta, outside_methods)

def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()

def read(path):
    return json.loads(path.read_bytes())

def save(path, value):
    path.write_text(json.dumps(value, ensure_ascii=False, indent=2) + '\n', encoding='utf-8')

assert Path.cwd().resolve() == R and not sys.flags.optimize and sys.dont_write_bytecode
assert not (P / 'INTEGRATION.json').exists()
execution = read(P / 'PRODUCTION-GENERATION-EXECUTION.json')
assert execution['exitCode'] == 0 and execution['productionGeneratorExecutions'] == 1
gp = R / execution['report']
assert sha(gp) == execution['sha256']
g = read(gp)
assert g['status'] == 'passed' and g['installed'] and g['inputsUnchanged'] and not g['stubInDex']
validation_path = P / 'validation-candidate/REPORT.json'
v = read(validation_path)
assert v['status'] == 'passed' and v['sourceGenerationSha256'] == sha(gp)
assert v['strictDebugOnlyReadbackEqual'] and v['actualTargetUnchangedDuringValidation']
assert v['selectedClasses'] == v['generatedClasses'] == len(g['generated']) == 209
assert v['sdkDefinitions'] == 6270
assert len(v['commands']) == 5 and all(c['exitCode'] == 0 for c in v['commands'])
assert read(P / 'validation-candidate/READBACK-MISMATCHES.json') == []
abi = read(P / 'validation-candidate/SDK-ACTUAL-HOST-ABI.json')
assert not abi['errors'] and not abi['unresolvedInheritedMembers']
assert sha(P / 'validation-candidate/candidate-host.dex') == v['assembledDexSha256']
assert v['assembledDexSha256'] == read(A / 'validation-candidate/REPORT.json')['assembledDexSha256']
host_inputs = read(P / 'validation-candidate/ACTUAL-HOST-INPUTS.json')
assert len(host_inputs) == v['actualTargetDefinitions']
for name, expected in host_inputs.items():
    assert sha(R / name) == expected, name
candidate = read(A / 'candidate/project/.work/feature-generation-beot8xrt/report.json')
assert {r['path']: r['sha256'] for r in g['sources']} == {r['path']: r['sha256'] for r in candidate['sources']}
assert {r['class']: r['sha256'] for r in g['generated']} == {r['class']: r['sha256'] for r in candidate['generated']}
for row in g['sources'] + g['generated']:
    assert sha(R / row['path']) == row['sha256'], row['path']
contract = read(P / 'APPLICATION-CONTRACT.json')
for row in contract['files']:
    assert sha(R / row['path']) == sha(R / row['source']) == row['after'], row['path']
old_plan = read(P / 'before/release-plan.json')
assert old_plan['reviewed'] is True
plan_path = R / 'metadata/release-plan.json'
plan = read(plan_path)
assert dict(plan, reviewed=True) == old_plan and plan['reviewed'] is False
before_binding = plan_path.read_bytes()
before = file_map(read(R / plan['previousRecord']['path']))
current = current_inputs()
changed = {p for p in before.keys() | current.keys() if before.get(p) != current.get(p)}
allowed = {row['path']: row.copy() for row in plan['allowedChanges']}
generated_paths = {row['path'].removeprefix('target/decoded/') for row in g['generated']}
assert allowed.keys() <= changed and changed - allowed.keys() <= generated_paths
for rel in sorted(changed):
    if rel not in allowed:
        assert before.get(rel) is None and rel in generated_paths
        allowed[rel] = dict(path=rel, beforeSha256=None, afterSha256=current[rel])
    row = allowed[rel]
    if row['afterSha256'] != current[rel]:
        assert rel in generated_paths, rel
        row['afterSha256'] = current[rel]
        if row['beforeSha256'] is not None and rel.endswith('.smali'):
            original = (R / row['beforeFile']).read_bytes()
            actual = (R / 'target/decoded' / rel).read_bytes()
            assert hashlib.sha256(original).hexdigest() == row['beforeSha256']
            row['methods'] = method_delta(original, actual)
            row['outsideMethodsBeforeSha256'] = hashlib.sha256(outside_methods(original).encode()).hexdigest()
            row['outsideMethodsAfterSha256'] = hashlib.sha256(outside_methods(actual).encode()).hexdigest()
plan['allowedChanges'] = [allowed[row['path']] for row in plan['allowedChanges']]
plan['allowedChanges'] += [allowed[p] for p in sorted(changed - {r['path'] for r in old_plan['allowedChanges']})]
plan['featureGeneration'] = dict(report=execution['report'], sha256=sha(gp))
assert plan['reviewed'] is False
assert {k for k in plan if plan[k] != old_plan[k]} == {'reviewed', 'allowedChanges', 'featureGeneration'}
(P / 'PLAN-BEFORE-GENERATION-BINDING.json').write_bytes(before_binding)
save(plan_path, plan)
_, checked, previous = load_plan(ready=False)
assert checked == plan
verify_versions(plan, read(R / 'metadata/aep.json'))
cumulative = check_changes(plan, previous, current)
verified_generation = check_feature_generation(plan)
protected, overlays = check_historical_hosts(plan)
frozen = read(R / 'patches/v225-release-freeze-20261115/FREEZE.json')['inputs']
actual = inventory()
delta = {p for p in frozen.keys() | actual.keys() if frozen.get(p) != actual.get(p)}
permitted = {r['path'] for r in contract['files'] if r['path'].startswith(('target/', 'scripts/'))}
permitted.update(r['path'] for r in read(A / 'GENERATED-DELTAS.json')['classes'])
permitted.add('metadata/release-plan.json')
assert delta == permitted, sorted(delta ^ permitted)
assert not frozen.keys() - actual.keys()
save(P / 'PRODUCTION-INPUTS.json', actual)
save(P / 'INTEGRATION.json', dict(status='diagnostic_static_integration_verified',
    sourceDeltas=6, schemaPaths=1, generatedRawDeltas=19, generatedCanonicalDeltas=6,
    generation=dict(path=execution['report'], sha256=sha(gp)),
    validation=dict(path=validation_path.relative_to(R).as_posix(), sha256=sha(validation_path)),
    sourceFiles=len(g['sources']), generatedClasses=len(g['generated']),
    actualHostDefinitions=len(host_inputs), sdkDefinitions=v['sdkDefinitions'],
    strictReadbackEqual=True, assembledDexSha256=v['assembledDexSha256'],
    reviewedCandidateByteEqual=True, cumulativeAllowedChanges=len(cumulative),
    productionInputs=len(actual), changedProductionInputs=sorted(delta),
    protectedHistoricalInputs=len(protected), historicalHostOverlays=overlays,
    metadataChanges=['reviewed', 'featureGeneration', 'allowedChanges'],
    reviewed=False, releaseApproved=False, newRevisionAssigned=False,
    fullApkBuilt=False, deviceOperations=0, unitTestsRun=False, simulatedRows=False,
    runtimeVerified=False, businessRootCauseConfirmed=False,
    candidatePackaged=False, retainedV225PackageUnchanged=True,
    next='Analyze user-provided real recurrence interval; no current connection retries or full build.'))
print(json.dumps(dict(status='diagnostic_static_integration_verified', sourceFiles=len(g['sources']),
    generatedClasses=len(g['generated']), productionInputs=len(actual), changedInputs=len(delta),
    cumulativeAllowedChanges=len(cumulative), reviewed=False, runtimeVerified=False)))
