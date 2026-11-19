"""Capture current production before the separately reviewed session-lyrics candidate.

This writes evidence in this directory only. It cannot apply, generate, approve or build.
"""
from pathlib import Path
import hashlib
import json
import subprocess
import sys

P = Path(__file__).resolve().parent
R = P.parent.parent
sys.path.insert(0, str(R / 'scripts'))
from release_contract import (current_inputs, load_plan, check_changes,
                              check_feature_generation, check_historical_hosts)


def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def save(path, value):
    with path.open('x', encoding='utf-8', newline='\n') as stream:
        json.dump(value, stream, ensure_ascii=False, indent=2)
        stream.write('\n')


assert Path.cwd().resolve() == R and sys.dont_write_bytecode and not sys.flags.optimize
tools = json.loads((R / 'metadata/local-tools.json').read_bytes())
assert Path(sys.executable).resolve() == Path(tools['python']).resolve()
head = subprocess.check_output(['git', '-c', 'core.longpaths=true', 'rev-parse', 'HEAD'], cwd=R).decode().strip()
assert head == '9780d5b92b3eeb96e7bdc0069bc6136cf495f75a'
assert not subprocess.check_output(['git', '-c', 'core.longpaths=true', 'diff', '--cached', '--name-only'], cwd=R).strip()
decoded = current_inputs()
inventory = {'target/decoded/' + key: value for key, value in decoded.items()}
for root, pattern in [('target/java', '*.java'), ('scripts', '*.py'), ('metadata', '*.json')]:
    for path in sorted((R / root).rglob(pattern)):
        inventory[path.relative_to(R).as_posix()] = sha(path)
inventory = dict(sorted(inventory.items()))
previous_inventory = R / 'patches/coldstart-intent-mainline-20261118/PRODUCTION-INPUTS-FINAL.json'
assert inventory == json.loads(previous_inventory.read_bytes()) and len(inventory) == 14734
preservation_path = R / 'patches/pause-boundary-mainline-20261115/PRESERVATION.json'
preservation = json.loads(preservation_path.read_bytes())
assert len(preservation['unrelatedFiles']) == 3
for name, row in preservation['unrelatedFiles'].items():
    assert sha(R / name) == row['sha256'] and (R / name).stat().st_size == row['bytes'], name
plan_path, plan, previous = load_plan(ready=False)
assert plan['reviewed'] is False
changes = check_changes(plan, previous, decoded)
check_feature_generation(plan)
protected, overlays = check_historical_hosts(plan)
assert len(changes) == 250 and len(protected) == 14
generation = R / plan['featureGeneration']['report']
assert sha(generation) == plan['featureGeneration']['sha256']
value = json.loads(generation.read_bytes())
assert len(value['sources']) == 48 and len(value['generated']) == 209
before = P / 'before/metadata/release-plan.json'
before.parent.mkdir(parents=True, exist_ok=True)
with before.open('xb') as stream:
    stream.write(plan_path.read_bytes())
save(P / 'PRODUCTION-INPUTS-BEFORE.json', inventory)
save(P / 'BASELINE.json', dict(
    status='current_production_baseline_captured', head=head, productionInputs=len(inventory),
    inventorySha256=sha(P / 'PRODUCTION-INPUTS-BEFORE.json'),
    previousInventory=dict(path=previous_inventory.relative_to(R).as_posix(), sha256=sha(previous_inventory)),
    previousGeneration=plan['featureGeneration'], sources=48, generatedClasses=209,
    cumulativeAllowedChanges=250, historicalProtected=14, historicalHostOverlays=overlays,
    releasePlanSha256=sha(plan_path), unrelatedPreservationSha256=sha(preservation_path),
    reviewed=False, releaseApproved=False, fullApkBuilt=False, runtimeVerified=False,
    productionWrites=False, deviceOperations=0, unitTestsRun=False, simulatedEvents=False))
print(json.dumps(dict(status='captured', productionInputs=len(inventory),
                      baselineSha256=sha(P / 'BASELINE.json')), ensure_ascii=False))
