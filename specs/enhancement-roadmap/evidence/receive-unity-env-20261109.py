"""Receive the sealed environment consumer slice without rewriting its verification evidence."""
from pathlib import Path
from datetime import datetime
import hashlib
import json
import subprocess
import sys

ROADMAP = Path(__file__).resolve().parents[1]
SOURCE = ROADMAP / 'parallel-20261107/geometry-lcc/unity-env-consumer-20261108'


def sha(path):
    with path.open('rb') as stream:
        return hashlib.file_digest(stream, 'sha256').hexdigest()


def read(path):
    return json.loads(path.read_text(encoding='utf-8'))


def require(condition, message):
    if not condition:
        raise RuntimeError(message)


require(Path(sys.executable).resolve() == Path('E:/WorkBuddy/resources/vendor/python/python.exe').resolve(), 'Use fixed Python')
destination = Path(__file__).with_name('unity-env-20261109-receipt.json')
require(not destination.exists(), 'Preserve previous receipt')
argv = [sys.executable, '-X', 'utf8', '-B', str(SOURCE / 'audit_seal.py')]
process = subprocess.run(argv, capture_output=True, text=True, encoding='utf-8')
require(process.returncode == 0, 'Sealed delivery audit failed: ' + process.stderr)
audit = json.loads(process.stdout)
require(audit['status'] == 'PASS' and audit['sealedFiles'] == 139, 'Unexpected seal')
verification = read(SOURCE / 'VERIFICATION.json')
require(verification['status'] == 'PASS' and all(row['pass'] for row in verification['checks']), 'Static verification incomplete')
fields = read(SOURCE / 'ENV-JAVA-FIELDS.json')['fields']
require(len(fields) == len({row['javaKey'] for row in fields}) == 35, 'Unexpected field contract')
coordinates = read(SOURCE / 'NNP-COORDINATE-CONTRACT.json')['coordinates']
require([coordinates[key] for key in ['x', 'y', 'z']] == ['-n_y', 'n_z', 'n_x'], 'Coordinate contract differs')
stable = []
drift = []
for row in read(SOURCE / 'INPUT-SHA256.json')['sources']:
    observed = row.get('finalObservation', row)
    path = Path(row['path'])
    current = sha(path)
    if current == observed['sha256']:
        stable.append(row['path'])
    else:
        require(path.resolve() == (ROADMAP / 'map.md').resolve(), 'Non-context source changed')
        drift.append({'path': row['path'], 'sealedObservationSha256': observed['sha256'], 'currentSha256': current})
receipt = {'status': 'passed', 'at': datetime.now().astimezone().isoformat(),
           'audit': {'argv': argv, 'exitCode': process.returncode, 'result': audit},
           'staticVerificationSha256': sha(SOURCE / 'VERIFICATION.json'), 'fields': len(fields),
           'coordinates': {key: coordinates[key] for key in ['x', 'y', 'z']},
           'currentSourceMatches': len(stable), 'contextOnlyDrift': drift,
           'productionDiffRequiredForFieldsAndTransport': 0,
           'conditionalRendererBoundaries': ['all zero points reach empty-list first-item access', 'ACC retains 15 points then can access index15'],
           'runtimeVerified': False, 'productionWritten': False, 'deviceOperated': False, 'unitTestsRun': False,
           'boundary': 'Static chain and sealed contracts received; exception coverage, live scene, physical units, hiding and pixels remain unproved.'}
destination.write_text(json.dumps(receipt, ensure_ascii=False, indent=2) + '\n', encoding='utf-8')
print(json.dumps({'status': 'passed', 'sealedFiles': audit['sealedFiles'], 'fields': len(fields),
                  'currentSourceMatches': len(stable), 'contextOnlyDrift': len(drift)}))
