"""Receive the sealed OEM/V211/current empty-line attribution without executing application code."""
from pathlib import Path
from datetime import datetime
import hashlib
import json
import subprocess
import sys

ROADMAP = Path(__file__).resolve().parents[1]
SOURCE = ROADMAP / 'parallel-20261107/geometry-lcc/unity-empty-line-boundary-20261109'
DESTINATION = Path(__file__).with_name('unity-empty-boundary-20261109-receipt.json')

def read(path):
    return json.loads(path.read_text(encoding='utf-8'))

def sha(path):
    with path.open('rb') as stream:
        return hashlib.file_digest(stream, 'sha256').hexdigest()

def require(value, message):
    if not value:
        raise ValueError(message)

require(Path(sys.executable).resolve() == Path('E:/WorkBuddy/resources/vendor/python/python.exe').resolve(), 'Use fixed Python')
require(not DESTINATION.exists(), 'Preserve prior reception')
manifest = SOURCE / 'OUTPUT-SHA256.json'
require(sha(manifest) == '8841cd7d9280e963c69146d7774cee4dc1359f407273507491a37d48427b56d8', 'Unexpected sealed delivery')
process = subprocess.run([sys.executable, '-X', 'utf8', '-B', str(SOURCE / 'seal_delivery.py'), 'audit'],
    capture_output=True, text=True, encoding='utf-8')
require(process.returncode == 0, 'Read-only seal audit failed: ' + process.stderr)
audit = json.loads(process.stdout)
require(audit['audit'] == 'PASS' and audit['readOnly'] and audit['files'] == 165
    and audit['priorSealFilesUnchanged'] == 139, 'Unexpected seal scope')
verification = read(SOURCE / 'VERIFICATION.json')
require(verification['result'] == 'PASS' and not verification['sourceChanges'], 'Static verification failed')
require(verification['equalSelectedMethods'] == 7 and verification['dexInstructionRecords'] == 1422
    and verification['dexConditionalAndGotoTargets'] == 195 and verification['serializedObjects'] == 23
    and verification['metadataSlotEntries'] == 16, 'Unexpected verification coverage')
stable = []
for row in read(SOURCE / 'INPUT-SHA256.json')['sources']:
    path = Path(row['path'])
    require(sha(path) == row['sha256'], 'Source changed: ' + str(path))
    stable.append(str(path))
commands = read(SOURCE / 'COMMAND-RUNS.json')
require(len(commands) == 26 and sum(r['exitCode'] == 0 for r in commands) == 25
    and sum(r['exitCode'] == 1 for r in commands) == 1, 'Original command history differs')
receipt = {'status': 'passed', 'at': datetime.now().astimezone().isoformat(), 'manifestSha256': sha(manifest),
    'sealAudit': audit, 'auditExitCode': process.returncode, 'currentSourceMatches': len(stable),
    'verificationSha256': sha(SOURCE / 'VERIFICATION.json'), 'equalSelectedMethods': 7,
    'dexInstructions': 1422, 'dexBranchTargets': 195, 'serializedObjects': 23, 'metadataSlotEntries': 16,
    'recordedCommands': {'count': 26, 'passed': 25, 'preservedFailures': 1},
    'attribution': {'M0AndAccM15': 'OEM conditional branches',
        'zero64Replacement': 'enhancement behavior already present in V211',
        'currentComparedMethods': 'seven normalized instruction sequences equal to V211'},
    'runtimeVerified': False, 'productionWritten': False, 'deviceOperated': False, 'unitTestsRun': False,
    'boundary': 'No proof of actual draw invocation, EH coverage, live scene, frame atomicity or pixel fault. No empty-array/NaN/zero protocol adopted.'}
with DESTINATION.open('x', encoding='utf-8') as stream:
    stream.write(json.dumps(receipt, ensure_ascii=False, indent=2) + '\n')
print(json.dumps({'status': 'passed', 'sealedFiles': 165, 'priorFilesUnchanged': 139,
    'currentSourceMatches': len(stable), 'normalizedEqualMethods': 7}))
