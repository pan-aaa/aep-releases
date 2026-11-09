"""Bind the exact theme fix to its old approved inputs and cumulative release contract."""
from pathlib import Path
import json
import sys

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[1]
OLD = HERE.parent / 'media-next-20261108'
sys.path.insert(0, str(ROOT / 'scripts'))
from release_contract import (read_json, sha, require, file_map, method_delta,
    outside_methods, digest, check_changes, check_feature_generation, check_historical_hosts, verify_versions)
from reverify_release import inventory

def write(path, value):
    ending = '\r\n' if path.exists() and b'\r\n' in path.read_bytes() else '\n'
    path.write_bytes((json.dumps(value, ensure_ascii=False, indent=2) + '\n').replace('\n', ending).encode('utf-8'))

require(not (HERE / 'production-verification.json').exists(), 'Preserve existing completion receipt')
received = read_json(HERE / 'RECEPTION.json')
require(sha(ROOT / received['supersedesApproval']['path']) == received['supersedesApproval']['sha256'], 'Prior approval changed')
verification = read_json(HERE / 'verification.json')
require(verification['status'] == 'passed' and sha(ROOT / verification['report']) == verification['sha256'], 'Combined check missing')
combined = read_json(ROOT / verification['report'])
require(combined['status'] == 'passed' and all(sha(ROOT / p) == h for p, h in combined['inputs'].items()), 'Combined inputs changed')
feature_path = ROOT / combined['featureReport']
require(sha(feature_path) == combined['featureReportSha256'], 'Generation report changed')
feature = read_json(feature_path)
require(feature['status'] == 'passed' and feature['installed'] and feature['inputsUnchanged'] and not feature['stubInDex'], 'Generation failed')
require(len(feature['generated']) == len(feature['dexClasses']) == 94, 'Unexpected feature closure')
require(all(c['exitCode'] == 0 for c in feature['commands'] + combined['commands']), 'Verification command failed')
require(not combined['staticChecks']['errors'] and not combined['staticChecks']['unresolvedInheritedMembers'], 'ABI errors')
current = inventory()
before = received['inputsBefore']
generated_scope = {i['path'] for i in feature['generated'] if i['class'].startswith('Lcom/hozonauto/netahome/dockcard/media/LyricHost')
                   or i['class'] == 'Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;'}
allowed_scope = set(received['writes']) | generated_scope
delta = {p for p in before.keys() | current.keys() if before.get(p) != current.get(p)}
require(delta <= allowed_scope and not before.keys() - current.keys(), 'Unexpected theme delta: ' + str(delta - allowed_scope))
require(all(current[p] == row['afterSha256'] for p, row in received['writes'].items()), 'Received sources changed')
plan_path = ROOT / 'metadata/release-plan.json'
plan = read_json(plan_path)
require(not plan['reviewed'] and plan['enhancementRevision'] == 'V2.0.12', 'Wrong release state')
plan['featureGeneration'] = {'report': feature_path.relative_to(ROOT).as_posix(), 'sha256': sha(feature_path)}
history = read_json(ROOT / plan['previousRecord']['path'])
historical = file_map(history)
existing = {i['path']: i for i in plan['allowedChanges']}
decoded = {p[len('target/decoded/'):]: h for p, h in current.items() if p.startswith('target/decoded/')}
actual = {p for p in historical.keys() | decoded.keys() if historical.get(p) != decoded.get(p)}
require(actual == existing.keys(), 'Theme fix changed cumulative path scope')
for relative, item in existing.items():
    item['afterSha256'] = decoded[relative]
    if relative.endswith('.smali') and item['beforeSha256'] is not None:
        left, right = (ROOT / item['beforeFile']).read_bytes(), (ROOT / 'target/decoded' / relative).read_bytes()
        item['methods'] = method_delta(left, right)
        item['outsideMethodsBeforeSha256'] = digest(outside_methods(left).encode())
        item['outsideMethodsAfterSha256'] = digest(outside_methods(right).encode())
plan['allowedChanges'] = [existing[p] for p in sorted(existing)]
check_changes(plan, history)
check_feature_generation(plan)
check_historical_hosts(plan)
verify_versions(plan, read_json(ROOT / 'metadata/aep.json'))
write(plan_path, plan)
current = inventory()
baseline = read_json(OLD / 'SODA-INTEGRATION.json')['inputsBefore']
total = {p for p in baseline.keys() | current.keys() if baseline.get(p) != current.get(p)}
receipt = {'status': 'passed', 'revision': 'V2.0.12', 'featureGeneration': plan['featureGeneration'],
    'loggingGeneration': plan['loggingGeneration'], 'combinedVerification': verification, 'featureClasses': 94,
    'themeColorFixIncluded': True, 'sodaSmallCardRepairIncluded': True, 'neteaseAvailabilityDiagnosticsIncluded': True,
    'themeDelta': {p: {'beforeSha256': before.get(p), 'afterSha256': current[p]} for p in sorted(delta)},
    'changedProductionFiles': {p: {'beforeSha256': baseline.get(p), 'afterSha256': current[p]} for p in sorted(total)},
    'preservedProductionFiles': sum(current.get(p) == h for p, h in baseline.items()), 'inputs': current,
    'runtimeVerified': False, 'unitTestsRun': False, 'fullBuildStarted': False}
write(HERE / 'production-verification.json', receipt)
print(json.dumps({'status': 'passed', 'themeDelta': len(delta), 'totalDelta': len(total), 'featureClasses': 94}))
