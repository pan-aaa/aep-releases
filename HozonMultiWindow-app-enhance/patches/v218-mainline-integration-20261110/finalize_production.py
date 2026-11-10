"""Finalize only a reviewed, precisely applied cumulative production candidate."""
from pathlib import Path
import argparse
import json
import sys

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[1]
sys.dont_write_bytecode = True
sys.path.insert(0, str(ROOT / 'scripts'))
from reverify_release import inventory
from release_contract import (read_json, sha, require, located, file_map, method_delta,
                              outside_methods, digest, check_changes,
                              check_feature_generation, check_historical_hosts, verify_versions)

parser = argparse.ArgumentParser()
parser.add_argument('--generation', required=True)
parser.add_argument('--combined', required=True)
args = parser.parse_args()
require(Path.cwd().resolve() == ROOT.resolve(), 'Run from the actual mainline app root')
require(not (HERE / 'production-verification.json').exists(), 'Preserve completed production receipt')
received = read_json(HERE / 'RECEPTION.json')
require(received['status'] == 'reviewed-sources-applied-generation-pending', 'Unreviewed reception')
require(received['revision'] == 'V2.0.18', 'Unexpected revision')
for review in received['independentReviews']:
    require(sha(located(review['path'])) == review['sha256'], 'Review receipt changed')
require(received['candidateAccepted'] is True, 'Candidate not accepted by mainline')
before = read_json(HERE / 'INPUTS-BEFORE.json')
generation_path, combined_path = located(args.generation), located(args.combined)
generation, combined = read_json(generation_path), read_json(combined_path)
expected = received['expectedGeneration']
require(generation['status'] == 'passed' and generation['installed'] and generation['inputsUnchanged'],
        'Generation failed or was not installed')
require(len(generation['sources']) == expected['sources']
        and len(generation['generated']) == len(generation['dexClasses']) == expected['classes'],
        'Generation differs from the exact independently reviewed closure')
source_hashes = {x['path']: x['sha256'] for x in generation['sources']}
generated_hashes = {x['path']: x['sha256'] for x in generation['generated']}
require(len(source_hashes) == expected['sources']
        and source_hashes == expected['sourceSha256'], 'Reviewed Java source set/hash mismatch')
require(len(generated_hashes) == expected['classes']
        and generated_hashes == expected['generatedSha256'], 'Reviewed generated class set/hash mismatch')
for path, value in {**source_hashes, **generated_hashes}.items():
    require(sha(located(path)) == value, 'Actual source/generated file differs from reviewed closure')
require(combined['status'] == 'passed' and combined['featureReportSha256'] == sha(generation_path),
        'Actual production combined verification binding failed')
require(not combined['staticChecks']['errors']
        and not combined['staticChecks']['unresolvedInheritedMembers'], 'Production platform checks failed')
require(all(x['exitCode'] == 0 for x in generation['commands'] + combined['commands']),
        'A production tool command failed')
require(all(sha(ROOT / path) == value for path, value in combined['inputs'].items()),
        'Production verification inputs drifted')
current = inventory()
targets = {x['target'] for x in received['targets']}
require(len(targets) == len(received['targets']), 'Duplicate accepted target')
generated = {x['path'] for x in generation['generated']}
allowed = targets | generated | {'metadata/release-plan.json', 'metadata/aep.json', 'metadata/feature-generation.json'}
delta = {p for p in before.keys() | current.keys() if before.get(p) != current.get(p)}
require(delta <= allowed and not before.keys() - current.keys(), 'Unaccepted production mutation/deletion')
for row in received['targets']:
    require(before.get(row['target']) == row['beforeSha256']
            and sha(ROOT / row['target']) == row['afterSha256'], 'Accepted target hash differs')
plan_path = ROOT / 'metadata/release-plan.json'
plan = read_json(plan_path)
require(not plan['reviewed'] and plan['enhancementRevision'] == received['revision'],
        'Release preparation must remain unapproved')
plan['featureGeneration'] = {'report': args.generation, 'sha256': sha(generation_path)}
history_path = located(plan['previousRecord']['path'])
require(sha(history_path) == plan['previousRecord']['sha256'], 'Historical release changed')
history = read_json(history_path)
old = file_map(history)
listed = {x['path']: x for x in plan['allowedChanges']}
require(len(listed) == len(plan['allowedChanges']), 'Duplicate historical allowlist')
snapshots = received['productionPreimages']
for path in sorted(delta):
    if not path.startswith('target/decoded/'):
        continue
    relative = path.removeprefix('target/decoded/')
    if relative in listed:
        continue
    require(path in targets | generated, 'New release change absent from accepted application')
    item = {'path': relative, 'beforeSha256': old.get(relative), 'afterSha256': current[path]}
    if item['beforeSha256'] is not None and path.endswith('.smali'):
        require(path in snapshots, 'Existing host needs a trusted historical preimage')
        preimage = located(snapshots[path])
        require(sha(preimage) == old[relative], 'New host preimage is not the actual historical input')
        item['beforeFile'] = snapshots[path]
    plan['allowedChanges'].append(item)
    listed[relative] = item
for item in plan['allowedChanges']:
    path = ROOT / 'target/decoded' / item['path']
    item['afterSha256'] = sha(path)
    if item['beforeSha256'] is not None and path.suffix == '.smali':
        left, right = located(item['beforeFile']).read_bytes(), path.read_bytes()
        require(digest(left) == item['beforeSha256'], 'Never refresh trusted historical preimages')
        item['methods'] = method_delta(left, right)
        item['outsideMethodsBeforeSha256'] = digest(outside_methods(left).encode())
        item['outsideMethodsAfterSha256'] = digest(outside_methods(right).encode())
check_changes(plan, history)
check_feature_generation(plan)
check_historical_hosts(plan)
meta_path = ROOT / 'metadata/aep.json'
meta = read_json(meta_path)
require(meta['description'] == received['approvedDescription'], 'Description differs from accepted scope')
verify_versions(plan, meta)
plan_path.write_text(json.dumps(plan, ensure_ascii=False, indent=2) + '\n', encoding='utf-8')
current = inventory()
delta = {p for p in before.keys() | current.keys() if before.get(p) != current.get(p)}
require(delta <= allowed and not before.keys() - current.keys(), 'Unexpected finalized production delta')
result = {'status': 'passed', 'revision': received['revision'],
          'featureGeneration': plan['featureGeneration'],
          'combinedVerification': {'report': args.combined, 'sha256': sha(combined_path)},
          'featureClasses': len(generation['generated']), 'inputs': current,
          'changedProductionFiles': {p: {'beforeSha256': before.get(p), 'afterSha256': current[p]}
                                     for p in sorted(delta)},
          'preservedInputs': len(current) - len(delta),
          'independentReviews': received['independentReviews'],
          'receptionSha256': sha(HERE / 'RECEPTION.json'),
          'reviewedReleaseApproved': False, 'fullBuildStarted': False,
          'runtimeVerified': False, 'unitTestsRun': False,
          'sourceFollowIncluded': True, 'pauseRetentionIncluded': True,
          'srRecoveryProven': False, 'strictNativeSupplyComplete': False,
          'srPositionDiagnosticsIncluded': True}
(HERE / 'production-verification.json').write_text(
    json.dumps(result, ensure_ascii=False, indent=2) + '\n', encoding='utf-8')
print(json.dumps({'status': 'passed', 'changedInputs': len(delta),
                  'featureClasses': len(generation['generated'])}, ensure_ascii=False))
