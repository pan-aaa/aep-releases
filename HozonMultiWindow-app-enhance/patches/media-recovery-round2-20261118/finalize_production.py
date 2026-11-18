"""Update only the fresh generation binding and cumulative hashes; keep issuance disabled."""
from pathlib import Path
import hashlib
import json
import sys

P = Path(__file__).resolve().parent
R = P.parent.parent
sys.path.insert(0, str(R / 'scripts'))
from release_contract import (load_plan, current_inputs, file_map, check_changes, check_feature_generation,
                              check_historical_hosts, verify_versions, method_delta, outside_methods)


def read(path):
    return json.loads(path.read_bytes())


def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def save(path, value):
    with path.open('x', encoding='utf-8', newline='\n') as stream:
        json.dump(value, stream, ensure_ascii=False, indent=2)
        stream.write('\n')


assert Path.cwd().resolve() == R and sys.dont_write_bytecode and not sys.flags.optimize
assert not (P / 'INTEGRATION.json').exists()
execution = read(P / 'PRODUCTION-GENERATION-EXECUTION.json')
gp = R / execution['report']
assert execution['exitCode'] == 0 and execution['productionGeneratorExecutions'] == 1 and sha(gp) == execution['sha256']
generation = read(gp)
assert generation['status'] == 'passed' and generation['installed'] and generation['inputsUnchanged'] and not generation['stubInDex']
deltas = read(P / 'GENERATED-DELTAS.json')
assert deltas['generationSha256'] == sha(gp) and deltas['executableChangedClasses'] == 5
v = read(P / 'validation-candidate/REPORT.json')
assert v['status'] == 'passed' and v['sourceGenerationSha256'] == sha(gp)
assert v['strictDebugOnlyReadbackEqual'] and v['actualTargetUnchangedDuringValidation']
assert v['selectedClasses'] == v['generatedClasses'] == 209 and v['sdkDefinitions'] == 6270
assert len(v['commands']) == 5 and all(row['exitCode'] == 0 for row in v['commands'])
assert read(P / 'validation-candidate/READBACK-MISMATCHES.json') == []
abi = read(P / 'validation-candidate/SDK-ACTUAL-HOST-ABI.json')
assert not abi['errors'] and not abi['unresolvedInheritedMembers']
assert sha(P / 'validation-candidate/candidate-host.dex') == v['assembledDexSha256']
for row in generation['sources'] + generation['generated']:
    assert sha(R / row['path']) == row['sha256'], row['path']
for name in ['media-recovery-round2-standards-20261118', 'media-recovery-round2-spec-20261118']:
    review = read(R / 'patches' / name / 'GENERATED-RECEPTION.json')
    assert review['accepted'] is True and review['generationSha256'] == sha(gp), name
plan_path = R / 'metadata/release-plan.json'
old_bytes = (P / 'before/release-plan.json').read_bytes()
assert plan_path.read_bytes() == old_bytes and b'\r\n' not in old_bytes
old_plan = read(plan_path)
assert old_plan['reviewed'] is False
plan = read(plan_path)
previous = read(R / plan['previousRecord']['path'])
before = file_map(previous)
current = current_inputs()
changed = {p for p in before.keys() | current.keys() if before.get(p) != current.get(p)}
allowed = {row['path']: row.copy() for row in plan['allowedChanges']}
assert changed == allowed.keys(), 'No new or removed cumulative paths expected'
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
assert b'\r\n' not in encoded and json.loads(encoded) == plan
assert read(P / 'GENERATED-REVIEW-RECEPTION.json')['status'] == 'both_generated_reviews_received'
plan_path.write_bytes(encoded)
_, checked, checked_previous = load_plan(ready=False)
assert checked == plan and checked_previous == previous and checked['reviewed'] is False
verify_versions(plan, read(R / 'metadata/aep.json'))
cumulative = check_changes(plan, previous, current)
check_feature_generation(plan)
protected, overlays = check_historical_hosts(plan)
# Reuse the exact just-hashed decoded inventory within this invocation, avoiding a second full read.
actual_inputs = {'target/decoded/' + name: value for name, value in current.items()}
for root, pattern in [('target/java', '*.java'), ('scripts', '*.py'), ('metadata', '*.json')]:
    for path in sorted((R / root).rglob(pattern)):
        actual_inputs[path.relative_to(R).as_posix()] = sha(path)
actual_inputs = dict(sorted(actual_inputs.items()))
baseline = read(R / 'patches/media-static-continuation-20261118/PRODUCTION-INPUTS-FINAL.json')
delta = {p for p in baseline.keys() | actual_inputs.keys() if baseline.get(p) != actual_inputs.get(p)}
expected = {'metadata/release-plan.json'} | {row['path'] for row in read(P / 'APPLICATION.json')['sources']}
expected.update(row['path'] for row in deltas['classes'])
assert delta == expected and actual_inputs.keys() == baseline.keys(), sorted(delta ^ expected)
preserved = read(R / 'patches/pause-boundary-mainline-20261115/PRESERVATION.json')
for name, row in preserved['unrelatedFiles'].items():
    assert sha(R / name) == row['sha256'] and (R / name).stat().st_size == row['bytes'], name
save(P / 'PRODUCTION-INPUTS-FINAL.json', actual_inputs)
receipt = dict(status='media_recovery_round2_static_integration_verified',
    generation=dict(path=execution['report'], sha256=sha(gp)), sourceFiles=len(generation['sources']),
    generatedClasses=len(generation['generated']), rawChangedClasses=deltas['rawChangedClasses'],
    executableChangedClasses=deltas['executableChangedClasses'], actualHostDefinitions=v['actualTargetDefinitions'], sdkDefinitions=v['sdkDefinitions'],
    strictReadbackEqual=True, assembledDexSha256=v['assembledDexSha256'],
    productionInputs=len(actual_inputs), changedProductionInputs=sorted(delta), cumulativeAllowedChanges=len(cumulative),
    protectedHistoricalInputs=len(protected), historicalHostOverlays=overlays, unrelatedFilesPreserved=3,
    reviewed=False, releaseApproved=False, newRevisionAssigned=False, fullApkBuilt=False,
    deviceOperations=0, unitTestsRun=False, simulatedRows=False, runtimeVerified=False,
    incidentRootCauseConfirmed=False)
save(P / 'INTEGRATION.json', receipt)
print(json.dumps(receipt, ensure_ascii=False))
