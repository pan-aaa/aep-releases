"""Seal preparation files only; never executes the recovery driver or a verifier."""
import hashlib
import json
from pathlib import Path
from datetime import datetime, timezone, timedelta

HERE = Path(__file__).resolve().parent


def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def read(path):
    return json.loads(path.read_bytes())


def save(name, obj):
    with (HERE / name).open('x', encoding='utf-8', newline='\n') as output:
        json.dump(obj, output, ensure_ascii=False, indent=2)
        output.write('\n')


assert not (HERE / 'PREPARATION-MANIFEST.json').exists() and not (HERE / 'SEAL.json').exists()
assert not (HERE / 'RECOVERY-STARTED.json').exists()
contract = read(HERE / 'RECEPTION-CONTRACT.json')
check = read(HERE / 'STATIC-SELF-CHECK.json')
assert check['status'] == 'passed-preparation-only' and not check['driverExecuted']
assert not contract['continuationExecuted'] and not contract['allowedProductionDelta']
assert contract['originalEntryExitCode'] is None and contract['originalFinalVerificationExitCode'] is None
for r in check['syntax']:
    assert sha(HERE / r['path']) == r['sha256']
assert sha(HERE / 'ORIGINAL-AUDIT-FILES.json') == contract['originalAuditFilesManifest']['sha256']
assert not list(HERE.rglob('*.pyc'))
files = {p.relative_to(HERE).as_posix(): {'size': p.stat().st_size, 'sha256': sha(p)}
         for p in sorted(HERE.rglob('*')) if p.is_file()}
save('PREPARATION-MANIFEST.json', {'schemaVersion': 1, 'scope': 'v222-same-artifact-recovery-preparation',
     'files': files, 'continuationExecuted': False, 'fullBuildExecuted': False})
save('SEAL.json', {'at': datetime.now(timezone(timedelta(hours=8))).isoformat(),
     'manifestSha256': sha(HERE / 'PREPARATION-MANIFEST.json'),
     'contractSha256': sha(HERE / 'RECEPTION-CONTRACT.json'),
     'files': len(files), 'bytes': sum(r['size'] for r in files.values()),
     'continuationExecuted': False, 'fullBuildExecuted': False, 'releaseAccepted': False})
assert all(sha(HERE / name) == r['sha256'] and (HERE / name).stat().st_size == r['size']
           for name, r in files.items())
print(json.dumps({'status': 'preparation-sealed-only', 'manifestSha256': sha(HERE / 'PREPARATION-MANIFEST.json'),
                  'sealSha256': sha(HERE / 'SEAL.json'), 'contractSha256': sha(HERE / 'RECEPTION-CONTRACT.json'),
                  'files': len(files), 'bytes': sum(r['size'] for r in files.values())}))
