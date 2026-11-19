"""Apply only frozen, independently reviewed C02 bytes over the already-applied C01."""
import shutil
import subprocess
from common import *

value = contract()
assert not (P / 'APPLICATION.json').exists()
assert subprocess.check_output(['git', '-c', 'core.longpaths=true', 'rev-parse', 'HEAD'], cwd=R).decode().strip() == value['baseCommit']
assert not subprocess.check_output(['git', '-c', 'core.longpaths=true', 'diff', '--cached', '--name-only'], cwd=R)
reviews = review_inputs(value)
baseline = read(R / value['baselineInventory']['path'])
assert len(baseline) == value['counts']['oldInventory']
before_inventory = full_inventory()
assert before_inventory.keys() == baseline.keys()
delta = {name for name in baseline if baseline[name] != before_inventory[name]}
assert delta == {SOURCE} and before_inventory[SOURCE] == C01_SHA, sorted(delta)
c01 = read(C01 / 'APPLICATION.json')
assert c01['status'] == 'reviewed_source_applied' and c01['source'] == dict(path=SOURCE, sha256=C01_SHA)
old_path = R / c01['beforeGeneration']['path']
assert sha(old_path) == c01['beforeGeneration']['sha256']
old = read(old_path)
assert old['status'] == 'passed' and old['installed'] and old['inputsUnchanged'] and not old['stubInDex']
assert len(old['sources']) == 48 and len(old['generated']) == 209
for row in old['sources']:
    expected = C01_SHA if row['path'] == SOURCE else row['sha256']
    assert sha(R / row['path']) == expected, row['path']
for row in old['generated']:
    assert sha(R / row['path']) == sha(R / row['generatedPath']) == row['sha256'], row['path']
plan = read(R / 'metadata/release-plan.json')
assert plan['reviewed'] is False and len(plan['allowedChanges']) == 250
assert plan['featureGeneration'] == dict(report=c01['beforeGeneration']['path'], sha256=c01['beforeGeneration']['sha256'])
preserve_unrelated()
for name, digest in value['beforeFiles'].items():
    assert sha(R / name) == digest and sha(C02 / 'before' / name) == digest, name
assert not (R / 'scripts/export_selection_intent.py').exists()
assert not (P / 'before').exists()
for name in ['metadata/release-plan.json'] + sorted(value['beforeFiles']):
    destination = P / 'before' / name
    destination.parent.mkdir(parents=True, exist_ok=True)
    shutil.copyfile(R / name, destination)
save(P / 'PRODUCTION-INPUTS-BEFORE.json', before_inventory)
for name, digest in value['candidateFiles'].items():
    shutil.copyfile(C02 / 'candidate' / name, R / name)
    assert sha(R / name) == digest, name
receipt = dict(status='reviewed_c02_sources_applied_over_c01', sources=value['candidateFiles'],
    beforeGeneration=c01['beforeGeneration'], reviews=reviews, c01Application=pin(C01 / 'APPLICATION.json'),
    c02Seal=pin(C02 / 'SEAL.json'), contractSha256=sha(P / 'CONTRACT.json'),
    reviewed=False, fullApkBuilt=False, deviceOperations=0, runtimeVerified=False)
save(P / 'APPLICATION.json', receipt)
print(json.dumps(receipt, ensure_ascii=False))
