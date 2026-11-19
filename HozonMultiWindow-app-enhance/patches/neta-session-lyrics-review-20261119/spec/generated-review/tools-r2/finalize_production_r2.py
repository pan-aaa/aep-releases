"""Bind the exact reviewed generation while keeping release authorization disabled."""
from pathlib import Path
import hashlib
import json
import sys

P = Path(__file__).resolve().parent
R = P.parent.parent
sys.path.insert(0, str(R / 'scripts'))
from release_contract import (current_inputs, file_map, check_changes, check_feature_generation,
    check_historical_hosts, verify_versions, method_delta, outside_methods, load_plan)


def read(path):
    return json.loads(path.read_bytes())


def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def pin(path):
    return dict(path=path.relative_to(R).as_posix(), sha256=sha(path))


def save(path, value):
    with path.open('x', encoding='utf-8', newline='\n') as stream:
        json.dump(value, stream, ensure_ascii=False, indent=2)
        stream.write('\n')


assert Path.cwd().resolve() == R and sys.dont_write_bytecode and not sys.flags.optimize
assert Path(sys.executable).resolve() == Path(read(R / 'metadata/local-tools.json')['python']).resolve()
assert not (P / 'INTEGRATION.json').exists()
execution = read(P / 'PRODUCTION-GENERATION-R2-EXECUTION.json')
assert execution['exitCode'] == 0 and execution['productionGeneratorExecutions'] == 1
gp = R / execution['report']
assert sha(gp) == execution['sha256']
generation = read(gp)
assert generation['status'] == 'passed' and generation['installed'] is True
assert generation['inputsUnchanged'] and not generation['stubInDex']
assert len(generation['sources']) == 49 and len(generation['generated']) == 211
assert all(sha(R / row['path']) == row['sha256'] for row in generation['sources'] + generation['generated'])
application = read(P / 'APPLICATION.json')
assert all(sha(R / row['path']) == row['sha256'] for row in application['reviews'])
assert sha(R / application['candidateManifest']['path']) == application['candidateManifest']['sha256']
deltas = read(P / 'GENERATED-DELTAS.json')
assert deltas['status'] == 'every_production_class_matches_fixed_candidate'
assert deltas['productionGeneration'] == pin(gp)
assert deltas['generatedClasses'] == 211 and len(deltas['addedClasses']) == 2 and not deltas['removedClasses']
assert deltas['rawChangedClasses'] == 14
validation = P / 'validation-candidate'
v = read(validation / 'REPORT.json')
assert v['status'] == 'passed' and v['sourceGenerationSha256'] == sha(gp)
assert v['strictDebugOnlyReadbackEqual'] and v['actualTargetUnchangedDuringValidation']
assert v['selectedClasses'] == v['generatedClasses'] == 211
assert v['actualTargetDefinitions'] == 11316 and v['sdkDefinitions'] == 6270
assert len(v['commands']) == 5 and all(row['exitCode'] == 0 for row in v['commands'])
assert read(validation / 'READBACK-MISMATCHES.json') == []
abi = read(validation / 'SDK-ACTUAL-HOST-ABI.json')
assert not abi['errors'] and not abi['unresolvedInheritedMembers']
assert sha(validation / 'candidate-host.dex') == v['assembledDexSha256']
required = {gp.resolve(), (P / 'GENERATED-DELTAS.json').resolve(), Path(__file__).resolve(),
            (P / 'validate_production_r2.py').resolve(), (P / 'inspect_generated_r2.py').resolve()}
required.update((validation / name).resolve() for name in
    ['REPORT.json', 'SDK-ACTUAL-HOST-ABI.json', 'ACTUAL-HOST-INPUTS.json', 'READBACK-MISMATCHES.json'])
reviews = []
for axis in ['standards', 'spec']:
    path = R / 'patches/neta-session-lyrics-review-20261119' / axis / 'GENERATED-RECEPTION.json'
    result = read(path)
    assert result['accepted'] is True and result['generationSha256'] == sha(gp)
    assert result['findings'] == [] and all(result[level] == 0 for level in ['P1', 'P2', 'P3'])
    covered = set()
    for row in result['inputPins']:
        item = Path(row['path'])
        item = item if item.is_absolute() else R / item
        assert sha(item) == row['sha256'] and ('bytes' not in row or item.stat().st_size == row['bytes']), str(item)
        covered.add(item.resolve())
    assert required <= covered
    reviews.append(pin(path))
for name, row in read(R / 'patches/pause-boundary-mainline-20261115/PRESERVATION.json')['unrelatedFiles'].items():
    assert sha(R / name) == row['sha256'] and (R / name).stat().st_size == row['bytes'], name
plan_path = R / 'metadata/release-plan.json'
old_bytes = (P / 'before/metadata/release-plan.json').read_bytes()
assert plan_path.read_bytes() == old_bytes and b'\r\n' not in old_bytes
old_plan = read(plan_path)
assert old_plan['reviewed'] is False and len(old_plan['allowedChanges']) == 250
plan = read(plan_path)
previous = read(R / plan['previousRecord']['path'])
assert sha(R / plan['previousRecord']['path']) == plan['previousRecord']['sha256']
original = file_map(previous)
current = current_inputs()
actual = {path for path in original.keys() | current.keys() if original.get(path) != current.get(path)}
allowed = {row['path']: row.copy() for row in plan['allowedChanges']}
generated_changes = {row['path'].removeprefix('target/decoded/'): row for row in deltas['classes']}
added_paths = {row['path'].removeprefix('target/decoded/') for row in deltas['classes'] if row['new']}
assert actual - allowed.keys() == added_paths and len(added_paths) == 2
assert not allowed.keys() - actual and len(actual) == 252
updated = set()
for relative in sorted(actual):
    if relative not in allowed:
        assert relative in added_paths and original.get(relative) is None
        allowed[relative] = dict(path=relative, beforeSha256=None, afterSha256=current[relative])
        updated.add(relative)
        continue
    row = allowed[relative]
    if row['afterSha256'] == current[relative]:
        continue
    assert relative in generated_changes
    row['afterSha256'] = current[relative]
    if row['beforeSha256'] is not None and relative.endswith('.smali'):
        before = (R / row['beforeFile']).read_bytes()
        after = (R / 'target/decoded' / relative).read_bytes()
        assert hashlib.sha256(before).hexdigest() == row['beforeSha256']
        row['methods'] = method_delta(before, after)
        row['outsideMethodsBeforeSha256'] = hashlib.sha256(outside_methods(before).encode()).hexdigest()
        row['outsideMethodsAfterSha256'] = hashlib.sha256(outside_methods(after).encode()).hexdigest()
    updated.add(relative)
assert updated == generated_changes.keys()
plan['allowedChanges'] = [allowed[row['path']] for row in plan['allowedChanges']]
plan['allowedChanges'].extend(allowed[path] for path in sorted(added_paths))
plan['featureGeneration'] = dict(report=execution['report'], sha256=sha(gp))
assert {key for key in plan if plan[key] != old_plan[key]} == {'allowedChanges', 'featureGeneration'}
assert plan['reviewed'] is False
encoded = (json.dumps(plan, ensure_ascii=False, indent=2) + '\n').encode('utf-8')
inventory = {'target/decoded/' + path: digest for path, digest in current.items()}
for directory, pattern in [('target/java', '*.java'), ('scripts', '*.py'), ('metadata', '*.json')]:
    for path in (R / directory).rglob(pattern):
        inventory[path.relative_to(R).as_posix()] = sha(path)
baseline = read(P / 'PRODUCTION-INPUTS-BEFORE.json')
assert len(baseline) == 14734 and len(inventory) == 14737
changed = {path for path in baseline.keys() | inventory.keys() if baseline.get(path) != inventory.get(path)}
expected = set(application['sources']) | {row['path'] for row in deltas['classes']}
assert changed == expected
assert inventory.keys() - baseline.keys() == {path for path in application['sources'] if path not in baseline} | {
    'target/decoded/' + path for path in added_paths}
assert not baseline.keys() - inventory.keys()
inventory['metadata/release-plan.json'] = hashlib.sha256(encoded).hexdigest()
verify_versions(plan, read(R / 'metadata/aep.json'))
assert len(check_changes(plan, previous, current)) == 252
check_feature_generation(plan)
protected, overlays = check_historical_hosts(plan)
assert len(protected) == 14
plan_path.write_bytes(encoded)
_, checked, checked_previous = load_plan(ready=False)
assert checked == plan and checked_previous == previous and sha(plan_path) == inventory['metadata/release-plan.json']
save(P / 'PRODUCTION-INPUTS-FINAL.json', dict(sorted(inventory.items())))
receipt = dict(status='neta_session_lyrics_static_integration_verified', sources=49, generatedClasses=211,
    generation=pin(gp), rawChangedClasses=14, semanticChangedClasses=deltas['semanticChangedClasses'],
    addedClasses=deltas['addedClasses'], actualHostDefinitions=11316, sdkDefinitions=6270,
    strictReadbackEqual=True, assembledDexSha256=v['assembledDexSha256'], generatedReviews=reviews,
    productionInputs=14737, changedProductionInputs=sorted(expected | {'metadata/release-plan.json'}),
    cumulativeAllowedChanges=252, historicalProtected=14, historicalHostOverlays=overlays,
    unrelatedFilesPreserved=3, reviewed=False, releaseApproved=False, fullApkBuilt=False,
    runtimeVerified=False, incidentRootCauseConfirmed=False, unitTestsRun=False, deviceOperations=0)
save(P / 'INTEGRATION.json', receipt)
print(json.dumps({key: receipt[key] for key in ['status', 'sources', 'generatedClasses',
    'productionInputs', 'cumulativeAllowedChanges', 'runtimeVerified']}, ensure_ascii=False))
