"""Bind the received source unit and generated classes to the actual combined check."""
from pathlib import Path
import datetime
import hashlib
import json
import sys

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[1]
sys.path.insert(0, str(ROOT / 'scripts'))
from reverify_release import inventory

def read(path):
    return json.loads(path.read_text(encoding='utf-8'))

def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()

def require(ok, message):
    if not ok:
        raise RuntimeError(message)

integration = read(HERE / 'SODA-INTEGRATION.json')
pointer = read(HERE / 'verification.json')
require(pointer['status'] == 'passed' and sha(ROOT / pointer['report']) == pointer['sha256'], 'Combined report changed')
combined = read(ROOT / pointer['report'])
require(combined['status'] == 'passed', 'Combined verification failed')
feature = read(ROOT / combined['featureReport'])
require(sha(ROOT / combined['featureReport']) == combined['featureReportSha256'], 'Generation report changed')
require(feature['status'] == 'passed' and feature['installed'] and feature['inputsUnchanged'], 'Generation incomplete')
require(len(feature['generated']) == 93, 'Expected the new MatchFailure class in the full 93-class closure')
require(feature['stubInDex'] is False, 'Compile-only stub leaked')
current = inventory()
before = integration['inputsBefore']
changed = {p for p in current.keys() | before.keys() if current.get(p) != before.get(p)}
allowed = {row['path'] for row in integration['writes']} | {row['path'] for row in feature['generated']}
require(changed <= allowed, 'Unexpected production changes: ' + str(sorted(changed - allowed)))
require(not (before.keys() - current.keys()), 'Production deletion')
require(all(current[row['path']] == row['afterSha256'] for row in integration['writes']), 'Received source changed')
require(all(sha(ROOT / p) == h for p, h in combined['inputs'].items()), 'Combined checked bytes changed')
require(not combined['staticChecks']['errors'] and not combined['staticChecks']['unresolvedInheritedMembers'], 'Combined static failures')
require(all(row['exitCode'] == 0 for row in combined['commands'] + feature['commands']), 'Verification command failed')
require(read(ROOT / 'metadata/release-plan.json')['reviewed'] is False, 'Intermediate sources must not be release approved')
for relative in ['target/java/com/hozonauto/multiwindow/roadtest/RoadTestLog.java',
                 'target/java/com/hozonauto/multiwindow/roadtest/SrLogStore.java']:
    require(current[relative] == before[relative], 'Log source changed')
require(any('HistoricalLyricsClient$MatchFailure.smali' in p for p in changed), 'New exception absent')
receipt = {
    'at': datetime.datetime.now(datetime.timezone(datetime.timedelta(hours=8))).isoformat(),
    'status': 'passed', 'sourceUnit': 'soda-card-repair-20261108',
    'generation': {'report': combined['featureReport'], 'sha256': combined['featureReportSha256'], 'classes': 93},
    'combined': pointer, 'checkedClasses': combined['checkedClasses'],
    'staticChecks': combined['staticChecks'],
    'changedInputs': [{'path': p, 'beforeSha256': before.get(p), 'afterSha256': current[p]} for p in sorted(changed)],
    'preservedInputCount': sum(current.get(p) == h for p, h in before.items()),
    'releaseApproved': False, 'fullBuildStarted': False, 'runtimeVerified': False,
    'pending': ['merge availability diagnostics', 'update exact release contract and metadata', 'independent combined review', 'new freeze and full final APK/AEP checks', 'device pixel and lifecycle checks'],
}
(HERE / 'SODA-PRODUCTION-CHECK.json').write_text(json.dumps(receipt, ensure_ascii=False, indent=2) + '\n', encoding='utf-8')
print(json.dumps({'status': 'passed', 'classes': 93, 'combinedClasses': combined['checkedClasses'], 'changedInputs': len(changed), 'preservedInputs': receipt['preservedInputCount']}))
