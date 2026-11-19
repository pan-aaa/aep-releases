"""Freshly bind the original-APK investigation and fixed official source audits."""
from pathlib import Path
import hashlib
import json
import sys
import zipfile

P = Path(__file__).resolve().parent
R = P.parent.parent
assert Path.cwd().resolve() == R and sys.dont_write_bytecode and not sys.flags.optimize


def read(path):
    return json.loads(path.read_bytes())


def pin(path):
    data = path.read_bytes()
    return dict(path=path.relative_to(R).as_posix(), bytes=len(data), sha256=hashlib.sha256(data).hexdigest())


checks = []


def check(path, row):
    actual = pin(path)
    assert actual['sha256'] == row['sha256'] and ('bytes' not in row or actual['bytes'] == row['bytes']), str(path)
    checks.append(actual)


oem = R / 'patches/oem-coldstart-audit-20261119'
seal = read(oem / 'SEAL.json')
assert seal['input_checks_passed'] == 83
for row in seal['files']:
    check(oem / row['path'], row)
inputs = read(oem / 'INPUTS.json')
for row in inputs['files']:
    check(R / row['path'], row)
check(R / inputs['original_apk']['path'], inputs['original_apk'])
snapshot_path = R / 'patches/neta-upstream-contract-audit-20261119/root/UPSTREAM-SNAPSHOT.json'
snapshot = read(snapshot_path)
assert snapshot['commit'] == '4b7c9d7aba59d4d3596b95babd1fc4b08e6f1d2f'
assert len(snapshot['files']) == 978
source_root = Path(snapshot['sourceRoot'])
for relative, row in snapshot['files'].items():
    path = source_root / relative
    check(path, row)
    data = path.read_bytes()
    blob = b'blob ' + str(len(data)).encode('ascii') + b'\0' + data
    assert hashlib.sha1(blob).hexdigest() == row['gitBlobSha1']
author = R / 'patches/neta-upstream-contract-audit-20261119/author'
inputs = read(author / 'INPUTS.json')
assert inputs['head'] == snapshot['commit']
for row in inputs['evidence']:
    check(author / row['localPath'], row)
for row in inputs['productionReadInputs']:
    check(R / row['path'], row)
standards = R / 'patches/neta-upstream-contract-audit-20261119/standards'
for row in read(standards / 'INPUT-PINS.json')['inputs']:
    check(R / row['path'], row)
archive = source_root.parent / 'upstream.zip'
assert hashlib.sha256(archive.read_bytes()).hexdigest() == snapshot['archiveSha256']
assert archive.stat().st_size == snapshot['archiveBytes']
result = dict(status='original_and_official_audits_freshly_received', fixedUpstream=snapshot['commit'],
    originalAuditSeal=pin(oem / 'SEAL.json'), snapshot=pin(snapshot_path),
    authorResult=pin(author / 'RESULT.json'), standardsResult=pin(standards / 'RESULT.json'),
    checks=len(checks), inputPins=checks, originalColdstartFinding='C03, design only; not fixed',
    runtimeVerified=False, fullApkBuilt=False, deviceOperations=0, unitTestsRun=False)
with (P / 'AUDITS-RECEPTION.json').open('x', encoding='utf-8', newline='\n') as stream:
    json.dump(result, stream, ensure_ascii=False, indent=2)
    stream.write('\n')
print(json.dumps(dict(status=result['status'], checks=result['checks'])))
