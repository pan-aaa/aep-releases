"""Apply the two fixed unapproved V225 metadata candidates; never approve or build."""
from pathlib import Path
import hashlib
import json
import sys

P = Path(__file__).resolve().parent
R = P.parents[1]
C = R / 'patches/v225-release-preparation-20261115/materialized'
sha = lambda path: hashlib.sha256(path.read_bytes()).hexdigest()
read = lambda path: json.loads(path.read_bytes())
encode = lambda value: (json.dumps(value, ensure_ascii=False, indent=2) + '\n').encode('utf-8')

assert Path.cwd().resolve() == R
assert Path(sys.executable).resolve() == Path('E:/WorkBuddy/resources/vendor/python/python.exe').resolve()
assert not sys.flags.optimize and sys.dont_write_bytecode
assert not (P / 'METADATA-APPLICATION.json').exists()
assert not (P / 'metadata-before').exists()
parameters = read(P / 'ROOT-PARAMETERS.json')
binding = read(P / 'V225-METADATA-BINDING.json')
assert parameters['businessBinding'] == dict(path=(P / 'V225-METADATA-BINDING.json').relative_to(R).as_posix(),
                                            sha256=sha(P / 'V225-METADATA-BINDING.json'))
manifest = read(C / 'MANIFEST.json')
for relative, expected in manifest['files'].items():
    assert sha(C / relative) == expected, relative
assert (C / 'ROOT-BINDING.json').read_bytes() == (P / 'V225-METADATA-BINDING.json').read_bytes()
materialized = read(C / 'RESULT.json')
assert materialized['rootParameters'] == dict(path=(P / 'ROOT-PARAMETERS.json').relative_to(R).as_posix(),
                                            sha256=sha(P / 'ROOT-PARAMETERS.json'))
assert materialized['productionWritten'] is False and materialized['reviewed'] is False
changes = read(C / 'METADATA-CHANGES.json')['files']
assert len(changes) == 2 and {row['path'] for row in changes} == {'metadata/aep.json', 'metadata/release-plan.json'}
candidate_plan = read(C / 'metadata/release-plan.json')
assert candidate_plan['reviewed'] is False and candidate_plan['enhancementRevision'] == 'V2.0.25'
assert candidate_plan['featureGeneration'] == dict(report=binding['generation']['path'],
                                                  sha256=binding['generation']['sha256'])
before_plan, before_aep = read(R / 'metadata/release-plan.json'), read(R / 'metadata/aep.json')
assert before_plan['reviewed'] is False and before_plan['enhancementRevision'] == 'V2.0.24'
assert {name for name in before_plan if before_plan[name] != candidate_plan[name]} <= {
    'reviewed', 'enhancementRevision', 'allowedChanges', 'featureGeneration'}
assert read(C / 'metadata/aep.json') == dict(before_aep,
    description=(P / 'AEP-DESCRIPTION-PREFIX.txt').read_text('utf-8') + before_aep['description'].split('\n', 2)[2])
sys.path.insert(0, str(R / 'scripts'))
from reverify_release import inventory
before = inventory()
assert before == read(C / 'PRODUCTION-INPUTS-BEFORE.json')
for row in changes:
    assert sha(R / row['path']) == row['beforeSha256'] == parameters['metadataPreimages'][row['path']]
    assert sha(C / row['path']) == row['afterSha256']
    backup = P / 'metadata-before' / row['path']
    backup.parent.mkdir(parents=True, exist_ok=True)
    with backup.open('xb') as stream:
        stream.write((R / row['path']).read_bytes())
for row in changes:
    (R / row['path']).write_bytes((C / row['path']).read_bytes())
after = inventory()
assert before.keys() == after.keys()
assert {key for key in before if before[key] != after[key]} == {row['path'] for row in changes}
for row in changes:
    assert sha(R / row['path']) == row['afterSha256']
from release_contract import (load_plan, check_changes, check_feature_generation,
                              check_historical_hosts, verify_versions, current_inputs, read_json)
_, plan, previous = load_plan(ready=False)
verify_versions(plan, read_json(R / 'metadata/aep.json'))
check_changes(plan, previous, current_inputs())
generation = check_feature_generation(plan)
check_historical_hosts(plan)
assert plan == candidate_plan and plan['reviewed'] is False
assert len(generation['sources']) == materialized['sources']
assert len(generation['generated']) == materialized['generatedClasses']
with (P / 'FINAL-RELEASE-INPUTS.json').open('xb') as stream:
    stream.write(encode(after))
snapshot = read(P / 'PRODUCTION-SNAPSHOT.json')
for relative, row in snapshot.items():
    actual = R / relative
    if relative not in {change['path'] for change in changes}:
        assert sha(actual) == row['sha256'] and actual.stat().st_size == row['bytes'], relative
    else:
        snapshot[relative] = dict(sha256=sha(actual), bytes=actual.stat().st_size)
with (P / 'FINAL-PRODUCTION-SNAPSHOT.json').open('xb') as stream:
    stream.write(encode(snapshot))
receipt = dict(status='metadata-applied-release-contract-passed-awaiting-independent-review',
    files=changes, candidateManifestSha256=sha(C / 'MANIFEST.json'), candidateResultSha256=sha(C / 'RESULT.json'),
    inputsBeforeSha256=sha(C / 'PRODUCTION-INPUTS-BEFORE.json'),
    inputsAfterSha256=sha(P / 'FINAL-RELEASE-INPUTS.json'),
    productionSnapshotSha256=sha(P / 'FINAL-PRODUCTION-SNAPSHOT.json'),
    previousRecord=plan['previousRecord'], cumulativeWhitelist=len(plan['allowedChanges']),
    sources=len(generation['sources']), generatedClasses=len(generation['generated']),
    reviewed=False, releaseApproved=False, fullBuildStarted=False, runtimeVerified=False, crossAppBugFixed=False)
with (P / 'METADATA-APPLICATION.json').open('xb') as stream:
    stream.write(encode(receipt))
print(json.dumps(receipt, ensure_ascii=False), flush=True)
