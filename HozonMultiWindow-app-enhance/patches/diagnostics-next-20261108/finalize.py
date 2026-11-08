"""Bind the reviewed V211 delta to exact historic and V210 inputs; no build or approval."""
from pathlib import Path
import json
import sys
from datetime import datetime

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[1]
sys.path.insert(0, str(ROOT / 'scripts'))
from release_contract import (read_json, sha, require, file_map, method_delta, outside_methods, digest,
                              check_changes, check_feature_generation, check_historical_hosts, verify_versions)
from reverify_release import inventory


def write_json(path, value):
    newline = '\r\n' if path.exists() and b'\r\n' in path.read_bytes() else '\n'
    path.write_bytes((json.dumps(value, ensure_ascii=False, indent=2) + '\n').replace('\n', newline).encode('utf-8'))


integration = read_json(HERE / 'INTEGRATION.json')
baseline = integration['inputsBefore']
verification = read_json(HERE / 'verification.json')
require(verification['status'] == 'passed' and sha(ROOT / verification['report']) == verification['sha256'], 'Combined check missing')
combined = read_json(ROOT / verification['report'])
require(all(sha(ROOT / p) == h for p, h in combined['inputs'].items()), 'Combined checked bytes changed')
feature_path = ROOT / combined['featureReport']
feature = read_json(feature_path)
require(feature['status'] == 'passed' and feature['installed'] and len(feature['generated']) == 92, 'Feature closure differs')
plan_path = ROOT / 'metadata/release-plan.json'
plan = read_json(plan_path)
require(not plan['reviewed'] and plan['enhancementRevision'] == 'V2.0.11', 'Unexpected plan')
plan['featureGeneration'] = {'report': feature_path.relative_to(ROOT).as_posix(), 'sha256': sha(feature_path)}
current = inventory()
source_scope = {i['path'] for i in integration['writes']}
generated_scope = {i['path'] for i in feature['generated']}
delta = {p for p in current.keys() | baseline.keys() if current.get(p) != baseline.get(p)}
require(delta <= source_scope | generated_scope, 'Unexpected production change: ' + str(sorted(delta - source_scope - generated_scope)))
require(all(p in current for p in baseline), 'Production deletion')
require(all(current[i['path']] == i['afterSha256'] for i in integration['writes']), 'Source changed since integration')
protected = [p for p in baseline if p.startswith(('target/java/com/hozonauto/netahome/',
              'target/decoded/smali_classes3/com/hozonauto/netahome/', 'target/decoded/smali_classes3/com/hozonauto/multiwindow/ui/'))]
require(all(current[p] == baseline[p] for p in protected), 'Music or icons changed')
logger = read_json(ROOT / 'metadata/logging-generation-dependencies.json')
for item in logger['sources'] + logger['generated_smali']:
    require(sha(ROOT / item['path']) == item['sha256'], 'Logger changed')
require(current['target/java/com/hozonauto/multiwindow/collection/NavLogStore.java'] == baseline['target/java/com/hozonauto/multiwindow/collection/NavLogStore.java'], 'NavLogStore changed')

history = read_json(ROOT / plan['previousRecord']['path'])
old = file_map(history)
decoded = {p[len('target/decoded/'):]: h for p, h in current.items() if p.startswith('target/decoded/')}
existing = {i['path']: i for i in plan['allowedChanges']}
actual = {p for p in old.keys() | decoded.keys() if old.get(p) != decoded.get(p)}
permitted = {p[len('target/decoded/'):] for p in source_scope | generated_scope if p.startswith('target/decoded/')}
require(actual <= existing.keys() | permitted, 'Unexpected historical delta')
allowed = []
for relative in sorted(actual):
    path = ROOT / 'target/decoded' / relative
    item = dict(existing.get(relative, {}))
    item.update(path=relative, beforeSha256=old.get(relative), afterSha256=decoded.get(relative))
    if relative.endswith('.smali') and old.get(relative) is not None:
        before_path = ROOT / item['beforeFile'] if 'beforeFile' in item else HERE / 'before-production/target/decoded' / relative
        require(sha(before_path) == old[relative], 'Historical preimage differs: ' + relative)
        item['beforeFile'] = before_path.relative_to(ROOT).as_posix()
        left, right = before_path.read_bytes(), path.read_bytes()
        item['methods'] = method_delta(left, right)
        item['outsideMethodsBeforeSha256'] = digest(outside_methods(left).encode())
        item['outsideMethodsAfterSha256'] = digest(outside_methods(right).encode())
    allowed.append(item)
plan['allowedChanges'] = allowed
check_changes(plan, history)
check_feature_generation(plan)
check_historical_hosts(plan)
verify_versions(plan, read_json(ROOT / 'metadata/aep.json'))
write_json(plan_path, plan)
current = inventory()
delta = {p for p in current.keys() | baseline.keys() if current.get(p) != baseline.get(p)}
receipt = {'status': 'passed', 'at': datetime.now().astimezone().isoformat(), 'revision': 'V2.0.11',
    'featureGeneration': plan['featureGeneration'], 'loggingGeneration': plan['loggingGeneration'],
    'combinedVerification': verification, 'featureClasses': len(feature['generated']),
    'changedProductionFiles': {p: {'beforeSha256': baseline.get(p), 'afterSha256': current.get(p)} for p in sorted(delta)},
    'preservedProductionFiles': sum(current.get(p) == h for p, h in baseline.items()),
    'preservedMusicAndIconFiles': protected, 'loggersUnchanged': True, 'navLogStoreUnchanged': True,
    'turnDiagnosticsIncluded': True, 'collectionStageDiagnosticsIncluded': True, 'newLampBehaviorIncluded': False,
    'runtimeVerified': False, 'unitTestsRun': False, 'fullBuildStarted': False,
    'boundary': 'Integrated source/generation/ABI/isolated assembly passed; final APK/AEP and vehicle behavior pending.'}
write_json(HERE / 'production-verification.json', receipt)
print(json.dumps({'status': 'passed', 'featureClasses': len(feature['generated']), 'changedFiles': len(delta),
                  'preservedFiles': receipt['preservedProductionFiles']}))
