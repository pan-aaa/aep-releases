"""Read-only receipt of the sealed artifact study; never provisions or publishes storage."""
from pathlib import Path
from datetime import datetime
import hashlib
import json

ROADMAP = Path(__file__).resolve().parents[1]
SOURCE = ROADMAP / 'parallel-20261107/artifact-storage-research-20261108'


def sha(path):
    with path.open('rb') as stream:
        return hashlib.file_digest(stream, 'sha256').hexdigest()


def read(path):
    return json.loads(path.read_text(encoding='utf-8'))


def require(condition, message):
    if not condition:
        raise RuntimeError(message)


delivery_path = SOURCE / 'RESEARCH-DELIVERY.json'
delivery = read(delivery_path)
require(delivery['status'] == 'research-delivered', 'Research not complete')
checks = []
for item in delivery['artifacts']:
    path = SOURCE / item['path']
    require(path.resolve().is_relative_to(SOURCE.resolve()), 'Path escapes research')
    require(path.stat().st_size == item['bytes'] and sha(path) == item['sha256'], 'Research artifact changed')
    checks.append(item)
local = read(SOURCE / 'LOCAL-INPUTS-RECHECK.json')
require(local['status'] == 'passed' and len(local['checks']) == 7, 'Local input check incomplete')
for item in local['checks']:
    require(sha(Path(item['path'])) == item['expected'] == item['current'], 'Local public input drifted: ' + item['path'])
sources = read(SOURCE / 'SOURCES.json')['sources']
require(len(sources) == delivery['officialSourcesBound'] == 15, 'Official source set differs')
for item in sources:
    require((SOURCE / item['receipt']).exists() and item['url'].startswith('https://'), 'Missing source receipt')
require(not any(delivery[key] for key in ['productionIntegrated', 'updaterImplemented', 'remoteResourcesCreated',
                                         'uploadExecuted', 'deviceOperationsExecuted', 'unitTestsRun']), 'Research scope differs')
receipt = {'status': 'passed', 'at': datetime.now().astimezone().isoformat(),
           'delivery': {'path': delivery_path.relative_to(ROADMAP).as_posix(), 'sha256': sha(delivery_path)},
           'sealedArtifactsChecked': len(checks), 'publicLocalInputsChecked': 7, 'officialSourceReceipts': len(sources),
           'remoteConfigured': False, 'updaterImplemented': False, 'productionWritten': False,
           'deviceOperated': False, 'unitTestsRun': False,
           'boundary': 'Sealed study received; account, region, live client contract and vehicle network remain unverified.'}
destination = Path(__file__).with_name('artifact-storage-20261109-receipt.json')
require(not destination.exists(), 'Preserve existing reception receipt')
destination.write_text(json.dumps(receipt, ensure_ascii=False, indent=2) + '\n', encoding='utf-8')
print(json.dumps(receipt))
