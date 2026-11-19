"""Bind only the reviewed combined generation, preserving disabled issuance and the full inventory."""
from common import *

value = contract()
applied = application(value)
sys.path.insert(0, str(R / 'scripts'))
from release_contract import (load_plan, current_inputs, file_map, check_changes, check_feature_generation,
                              check_historical_hosts, verify_versions, method_delta, outside_methods)

assert not (P / 'INTEGRATION.json').exists()
execution = read(P / 'PRODUCTION-GENERATION-EXECUTION.json')
gp = R / execution['report']
assert execution['exitCode'] == 0 and execution['productionGeneratorExecutions'] == 1 and sha(gp) == execution['sha256']
generation = read(gp)
assert generation['status'] == 'passed' and generation['installed'] and generation['inputsUnchanged'] and not generation['stubInDex']
deltas = read(P / 'GENERATED-DELTAS.json')
assert deltas['status'] == 'exact_c01_c02_generated_contract_verified'
assert deltas['generationSha256'] == sha(gp) and deltas['contractSha256'] == sha(P / 'CONTRACT.json')
assert deltas['executableChangedClasses'] == len(value['classContracts']) == 3
v = read(P / 'validation-candidate/REPORT.json')
assert v['status'] == 'passed' and v['sourceGenerationSha256'] == sha(gp)
assert v['strictDebugOnlyReadbackEqual'] and v['actualTargetUnchangedDuringValidation']
assert v['selectedClasses'] == v['generatedClasses'] == 209
assert v['actualTargetDefinitions'] == 11314 and v['sdkDefinitions'] == 6270
assert len(v['commands']) == 5 and all(row['exitCode'] == 0 for row in v['commands'])
assert read(P / 'validation-candidate/READBACK-MISMATCHES.json') == []
abi = read(P / 'validation-candidate/SDK-ACTUAL-HOST-ABI.json')
assert not abi['errors'] and not abi['unresolvedInheritedMembers']
assert sha(P / 'validation-candidate/candidate-host.dex') == v['assembledDexSha256']
for row in generation['sources'] + generation['generated']:
    assert sha(R / row['path']) == row['sha256'], row['path']
for row in applied['reviews']:
    assert sha(R / row['path']) == row['sha256']
generated_review_summary = generated_reviews(execution)
preserve_unrelated()
plan_path = R / 'metadata/release-plan.json'
old_bytes = (P / 'before/metadata/release-plan.json').read_bytes()
assert plan_path.read_bytes() == old_bytes and b'\r\n' not in old_bytes
old_plan = read(plan_path)
assert old_plan['reviewed'] is False and len(old_plan['allowedChanges']) == 250
plan = read(plan_path)
previous = read(R / plan['previousRecord']['path'])
before = file_map(previous)
current = current_inputs()
changed = {p for p in before.keys() | current.keys() if before.get(p) != current.get(p)}
allowed = {row['path']: row.copy() for row in plan['allowedChanges']}
assert changed == allowed.keys() and len(changed) == 250
changed_generated = {row['path'].removeprefix('target/decoded/') for row in deltas['classes']}
updated = []
for rel, row in allowed.items():
    if row['afterSha256'] == current[rel]:
        continue
    assert rel in changed_generated, rel
    row['afterSha256'] = current[rel]
    if row['beforeSha256'] is not None and rel.endswith('.smali'):
        original = (R / row['beforeFile']).read_bytes()
        actual = (R / 'target/decoded' / rel).read_bytes()
        assert hashlib.sha256(original).hexdigest() == row['beforeSha256']
        row['methods'] = method_delta(original, actual)
        row['outsideMethodsBeforeSha256'] = hashlib.sha256(outside_methods(original).encode()).hexdigest()
        row['outsideMethodsAfterSha256'] = hashlib.sha256(outside_methods(actual).encode()).hexdigest()
    updated.append(rel)
assert set(updated) == changed_generated
plan['allowedChanges'] = [allowed[row['path']] for row in plan['allowedChanges']]
plan['featureGeneration'] = dict(report=execution['report'], sha256=sha(gp))
assert {k for k in plan if plan[k] != old_plan[k]} == {'allowedChanges', 'featureGeneration'}
encoded = (json.dumps(plan, ensure_ascii=False, indent=2) + '\n').encode('utf-8')
assert b'\r\n' not in encoded and json.loads(encoded) == plan and plan['reviewed'] is False
actual_inputs = full_inventory(current)
actual_inputs['metadata/release-plan.json'] = hashlib.sha256(encoded).hexdigest()
baseline = read(R / value['baselineInventory']['path'])
delta = {p for p in baseline.keys() | actual_inputs.keys() if baseline.get(p) != actual_inputs.get(p)}
expected = {'metadata/release-plan.json'} | set(applied['sources']) | {row['path'] for row in deltas['classes']}
assert delta == expected, sorted(delta ^ expected)
assert actual_inputs.keys() - baseline.keys() == set(value['newProductionPaths'])
assert baseline.keys() - actual_inputs.keys() == set(value['removedProductionPaths'])
assert len(actual_inputs) == 14734
verify_versions(plan, read(R / 'metadata/aep.json'))
cumulative = check_changes(plan, previous, current)
check_feature_generation(plan)
protected, overlays = check_historical_hosts(plan)
assert len(cumulative) == 250 and len(protected) == 14
# Every source/script and unrelated production input is checked before the metadata write.
plan_path.write_bytes(encoded)
_, checked, checked_previous = load_plan(ready=False)
assert checked == plan and checked_previous == previous and checked['reviewed'] is False
preserve_unrelated()
assert sha(plan_path) == actual_inputs['metadata/release-plan.json']
save(P / 'PRODUCTION-INPUTS-FINAL.json', dict(sorted(actual_inputs.items())))
receipt = dict(status='coldstart_intent_static_integration_verified', generation=dict(path=execution['report'], sha256=sha(gp)),
    sourceFiles=48, generatedClasses=209, rawChangedClasses=deltas['rawChangedClasses'], executableChangedClasses=3,
    actualHostDefinitions=11314, sdkDefinitions=6270, strictReadbackEqual=True, assembledDexSha256=v['assembledDexSha256'],
    productionInputs=len(actual_inputs), changedProductionInputs=sorted(delta), cumulativeAllowedChanges=len(cumulative),
    protectedHistoricalInputs=len(protected), historicalHostOverlays=overlays, unrelatedFilesPreserved=3,
    generatedReviewReception=generated_review_summary, reviewed=False, releaseApproved=False, newRevisionAssigned=False,
    fullApkBuilt=False, deviceOperations=0, unitTestsRun=False, simulatedRows=False, runtimeVerified=False,
    incidentRootCauseConfirmed=False)
save(P / 'INTEGRATION.json', receipt)
print(json.dumps(receipt, ensure_ascii=False))
