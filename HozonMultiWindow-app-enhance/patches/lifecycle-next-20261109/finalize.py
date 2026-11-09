"""Bind the lifecycle integration to combined SDK/OEM checks and the release contract."""
from pathlib import Path
import json
import sys

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[1]
sys.path.insert(0, str(ROOT/'scripts'))
from release_contract import (read_json, sha, require, check_changes,
    check_feature_generation, check_historical_hosts, verify_versions)
from reverify_release import inventory
import snapshot_log_methods

destination = HERE/'production-verification.json'
require(not destination.exists(), 'Preserve the original integration verification')
received = read_json(HERE/'RECEPTION.json')
require(received['status'] == 'integrated_full_verification_pending'
        and received['productionWrites'], 'Integration receipt missing')
current = inventory()
require(current == received['inputs'], 'Integrated inputs changed')
delta = {p for p in current.keys() | received['inputsBefore'].keys()
         if current.get(p) != received['inputsBefore'].get(p)}
require(delta == set(received['changes']) and len(delta) == 4, 'Unexpected production delta')
for relative, values in received['changes'].items():
    require(current[relative] == values['afterSha256']
            and sha(HERE/'before'/relative) == values['beforeSha256'], 'Integration baseline differs')
verification = read_json(HERE/'verification.json')
require(verification['status'] == 'passed', 'Combined verification failed')
report_path = ROOT/verification['report']
require(sha(report_path) == verification['sha256'], 'Combined report changed')
report = read_json(report_path)
require(report['status'] == 'passed' and report['checkedClasses'] == 104, 'Unexpected verified closure')
require(not report['staticChecks']['errors'] and not report['staticChecks']['unresolvedInheritedMembers'],
        'Combined SDK/OEM check failed')
require(all(row['exitCode'] == 0 for row in report['commands']), 'Combined assembly failed')
require(all(sha(ROOT/p) == value for p, value in report['inputs'].items()), 'Combined input changed')
plan = read_json(ROOT/'metadata/release-plan.json')
require(not plan['reviewed'] and plan['enhancementRevision'] == 'V2.0.13', 'Unexpected release state')
history_path = ROOT/plan['previousRecord']['path']
require(sha(history_path) == plan['previousRecord']['sha256'], 'Historical release changed')
check_changes(plan, read_json(history_path))
check_feature_generation(plan)
check_historical_hosts(plan)
verify_versions(plan, read_json(ROOT/'metadata/aep.json'))
feature_path = ROOT/plan['featureGeneration']['report']
feature = read_json(feature_path)
require(sha(feature_path) == report['featureReportSha256'], 'Combined generation binding differs')
require(len(feature['generated']) == len(feature['dexClasses']) == 94, 'Feature closure changed')
snapshot = received['currentLoggingSnapshot']
require(sha(ROOT/snapshot['path']) == snapshot['sha256'], 'Current snapshot evidence changed')
require(snapshot_log_methods.capture() == read_json(ROOT/snapshot['path']),
        'Logging host snapshot differs')
require(inventory() == current, 'Verification modified production')
result = {
    'status': 'passed', 'revision': 'V2.0.13',
    'candidateManifestSha256': received['candidateManifestSha256'],
    'candidateReview': received['review'],
    'currentLoggingSnapshot': snapshot,
    'historicalLoggingSnapshotPreserved': True,
    'integrationReceiptSha256': sha(HERE/'RECEPTION.json'),
    'combinedVerification': verification,
    'featureGeneration': plan['featureGeneration'], 'featureClasses': 94,
    'combinedClasses': 104, 'loggingGeneration': plan['loggingGeneration'],
    'changedProductionFiles': received['changes'],
    'preservedProductionFiles': len(current) - len(delta),
    'inputs': current, 'runtimeVerified': False, 'unitTestsRun': False,
    'fullBuildStarted': False, 'reviewedReleaseApproved': False,
    'scope': 'Lifecycle integration and static combined checks only; further source integration, review and new freeze precede packaging.',
}
destination.write_text(json.dumps(result, ensure_ascii=False, indent=2)+'\n', encoding='utf-8')
print(json.dumps({'status': 'passed', 'changedInputs': len(delta),
                  'preservedInputs': result['preservedProductionFiles'], 'combinedClasses': 104}))
