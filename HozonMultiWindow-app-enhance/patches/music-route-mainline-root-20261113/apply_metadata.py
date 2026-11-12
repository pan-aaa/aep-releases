"""Apply the two materialized metadata files, preserving a fixed receipt."""
from pathlib import Path
import hashlib
import json
import sys

P = Path(__file__).resolve().parent
R = P.parents[1]
C = R / 'patches/v223-release-preparation-builder-20261113/materialized'
sha = lambda p: hashlib.sha256(p.read_bytes()).hexdigest()
read = lambda p: json.loads(p.read_bytes())
encode = lambda value: (json.dumps(value, ensure_ascii=False, indent=2) + '\n').encode()

assert not (P / 'METADATA-APPLICATION.json').exists()
manifest = read(C / 'MANIFEST.json')
for relative, expected in manifest['files'].items():
    assert sha(C / relative) == expected, relative
changes = read(C / 'METADATA-CHANGES.json')['files']
assert {row['path'] for row in changes} == {'metadata/aep.json', 'metadata/release-plan.json'}
assert read(C / 'metadata/release-plan.json')['reviewed'] is False
assert read(C / 'metadata/release-plan.json')['enhancementRevision'] == 'V2.0.23'
sys.path.insert(0, str(R / 'scripts'))
from reverify_release import inventory
before = inventory()
assert before == read(C / 'PRODUCTION-INPUTS-BEFORE.json')
for row in changes:
    assert sha(R / row['path']) == row['beforeSha256']
    assert sha(C / row['path']) == row['afterSha256']
    backup = P / 'metadata-before' / row['path']
    backup.parent.mkdir(parents=True, exist_ok=True)
    backup.write_bytes((R / row['path']).read_bytes())
for row in changes:
    (R / row['path']).write_bytes((C / row['path']).read_bytes())
after = inventory()
assert {key for key in before.keys() | after.keys() if before.get(key) != after.get(key)} == {row['path'] for row in changes}
for row in changes:
    assert sha(R / row['path']) == row['afterSha256']
from release_contract import load_plan, check_changes, check_feature_generation, check_historical_hosts, verify_versions, current_inputs, read_json
_, plan, previous = load_plan(ready=False)
verify_versions(plan, read_json(R / 'metadata/aep.json'))
check_changes(plan, previous, current_inputs())
generation = check_feature_generation(plan)
check_historical_hosts(plan)
assert plan['reviewed'] is False and len(generation['generated']) == 197
(P / 'FINAL-RELEASE-INPUTS.json').write_bytes(encode(after))
snapshot = read(P / 'PRODUCTION-SNAPSHOT.json')
for relative, row in snapshot.items():
    actual = R / relative
    if relative not in {change['path'] for change in changes}:
        assert sha(actual) == row['sha256'] and actual.stat().st_size == row['bytes'], relative
    else:
        snapshot[relative] = dict(sha256=sha(actual), bytes=actual.stat().st_size)
(P / 'FINAL-PRODUCTION-SNAPSHOT.json').write_bytes(encode(snapshot))
receipt = dict(status='metadata-applied-release-contract-passed-awaiting-independent-review',
    files=changes, candidateManifestSha256=sha(C / 'MANIFEST.json'),
    candidateResultSha256=sha(C / 'RESULT.json'),
    inputsBeforeSha256=sha(C / 'PRODUCTION-INPUTS-BEFORE.json'),
    inputsAfterSha256=sha(P / 'FINAL-RELEASE-INPUTS.json'),
    productionSnapshotSha256=sha(P / 'FINAL-PRODUCTION-SNAPSHOT.json'),
    previousRecord=plan['previousRecord'], cumulativeWhitelist=len(plan['allowedChanges']),
    sources=45, generatedClasses=197, reviewed=False, releaseApproved=False,
    fullBuildStarted=False, runtimeVerified=False, crossAppBugFixed=False)
(P / 'METADATA-APPLICATION.json').write_bytes(encode(receipt))
print(json.dumps(receipt, ensure_ascii=False), flush=True)
