"""Receive existing bounded static/device evidence without changing its seal."""
from pathlib import Path
import datetime
import hashlib
import json
import subprocess
import sys

ROOT = Path(__file__).resolve().parents[3]
BASE = ROOT / 'specs/enhancement-roadmap/parallel-20261107'

def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()

def read(path):
    return json.loads(path.read_text(encoding='utf-8'))

checks = []
def check(name, ok):
    checks.append({'name': name, 'passed': bool(ok)})

def manifest(directory, name):
    data = read(directory / name)
    for row in data['files']:
        path = directory / row['path']
        check(str(path.relative_to(ROOT)), path.is_file()
              and path.stat().st_size == row.get('bytes', row.get('size'))
              and sha(path) == row['sha256'])
    return len(data['files'])

receiver = BASE / 'geometry-lcc/unity-receiver-contract-20261108'
receiver_files = manifest(receiver, 'OUTPUT-SHA256.json')
command = [sys.executable, '-X', 'utf8', '-B', str(receiver / 'verify_evidence.py'), '--check-seal']
result = subprocess.run(command, capture_output=True, cwd=ROOT)
check('receiver read-only verifier exit code', result.returncode == 0)
receiver_result = json.loads(result.stdout.decode('utf-8').splitlines()[0])
check('receiver static checks', receiver_result['status'] == 'passed' and receiver_result['failureCount'] == 0)
check('receiver verifier stderr empty', not result.stderr)

car = BASE / 'verification/car2-netease-source-20261108'
car_files = manifest(car, 'MANIFEST.json')
car_check = read(car / 'EVIDENCE-CHECK.json')
check('car2 recorded seal matches', sha(car / 'MANIFEST.json') == car_check['manifestSha256'])
check('car2 recorded integrity check', car_check['exitCode'] == 0 and not car_check['errors'])
check('car2 recovery remains unverified', car_check['functionalRecoveryVerified'] is False)

passed = all(row['passed'] for row in checks)
receipt = {
    'at': datetime.datetime.now(datetime.timezone(datetime.timedelta(hours=8))).isoformat(),
    'status': 'passed' if passed else 'failed',
    'checks': checks,
    'checkCount': len(checks),
    'receiver': {'sealedFiles': receiver_files, 'command': command, 'exitCode': result.returncode,
                 'stdout': result.stdout.decode('utf-8'), 'stderr': result.stderr.decode('utf-8'),
                 'verifierSha256': sha(receiver / 'verify_evidence.py')},
    'car2': {'sealedFiles': car_files, 'deviceCommandsExecutedByThisScript': 0,
             'observationsAreHistorical': True, 'functionalRecoveryVerified': False},
    'runtimeVerified': False,
    'scope': 'Recheck sealed bytes and the existing read-only receiver verifier. No independent complete native semantic analysis, application execution, device changes or new package.',
}
output = Path(__file__).with_name('static-followups-20261108-receipt.json')
output.write_text(json.dumps(receipt, ensure_ascii=False, indent=2) + '\n', encoding='utf-8')
print(json.dumps({'status': receipt['status'], 'checks': len(checks),
                  'receiverStaticChecks': receiver_result['checkCount'],
                  'failures': [row for row in checks if not row['passed']]}, ensure_ascii=False))
raise SystemExit(0 if passed else 1)
