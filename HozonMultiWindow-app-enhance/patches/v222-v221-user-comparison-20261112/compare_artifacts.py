"""Read signed release artifacts; record exact V221 to V222 archive differences."""
from pathlib import Path
from datetime import datetime
import hashlib
import json
import zipfile
import sys
import re
assert len(sys.argv) == 3 and re.fullmatch('[0-9a-f]{64}', sys.argv[1]) and re.fullmatch(r'multiwindow-05\.33\.33-20261112-[0-9]{9}',sys.argv[2]), 'Provide final receipt SHA256 and actual V222 build ID'

HERE = Path(__file__).resolve().parent
ROOT = HERE.parent.parent
OLD = 'multiwindow-05.33.33-20261112-162212652'
NEW = sys.argv[2]

def sha(path):
    value = hashlib.sha256()
    with path.open('rb') as stream:
        for block in iter(lambda: stream.read(1048576), b''):
            value.update(block)
    return value.hexdigest()

def read(path):
    return json.loads(path.read_bytes())

def release(build):
    record_path = ROOT / 'out' / (build + '.json')
    record = read(record_path)
    apk = ROOT / 'out' / record['apk']
    assert sha(apk) == record['sha256'] and apk.stat().st_size == record['filesize']
    sidecar = read(ROOT / 'out' / (build + '.aep.json'))
    assert sidecar == record['aep']
    aep = ROOT / 'out' / sidecar['file']
    assert sha(aep) == sidecar['sha256'] and aep.stat().st_size == sidecar['filesize']
    assert sidecar['apkSha256'] == record['sha256'] and sidecar['apkSize'] == record['filesize']
    files = {}
    with zipfile.ZipFile(apk) as archive:
        for info in archive.infolist():
            if info.is_dir():
                continue
            assert info.filename not in files
            files[info.filename] = hashlib.sha256(archive.read(info)).hexdigest()
    return record, sidecar, files, {
        'buildId': build, 'apk': apk.relative_to(ROOT).as_posix(),
        'apkSha256': record['sha256'], 'apkBytes': apk.stat().st_size,
        'aep': aep.relative_to(ROOT).as_posix(), 'aepSha256': sidecar['sha256'],
        'aepBytes': aep.stat().st_size, 'recordSha256': sha(record_path),
    }

old_record, old_sidecar, old_files, old = release(OLD)
new_record, new_sidecar, new_files, new = release(NEW)
receipt_path = ROOT / 'patches/release-execution-v222-20261112/RESULT.json'
assert sha(receipt_path) == sys.argv[1]
receipt = read(receipt_path)
assert receipt['status'] == 'passed-local-build-and-final-verification'
assert receipt['buildId'] == NEW and receipt['entryInvocations'] == 1 and not receipt['entryRerun']
exit_codes = {key: receipt[key] for key in ('freezePrecheckExitCode', 'buildExitCode', 'entryExitCode',
    'finalVerificationExitCode', 'aepIndependentStructureExitCode', 'freezePostcheckExitCode')}
assert all(value == 0 for value in exit_codes.values())
for row in receipt['artifacts']:
    path = Path(row['path'])
    assert path.stat().st_size == row['size'] and sha(path) == row['sha256']
audit = Path(receipt['auditDirectory'])
entry = read(audit / 'entry-result.json')
assert entry['buildId'] == NEW and entry['exitCode'] == entry['buildExitCode'] == entry['finalVerificationExitCode'] == 0
for row in read(receipt_path.parent / 'AUDIT-EVIDENCE.json')['files']:
    path = ROOT / row['path']
    assert path.stat().st_size == row['size'] and sha(path) == row['sha256']
assert old['apkSha256'] == '6759773f4dd202cb2d2a3b578b4a6f7220ff3371808162f3e9b660f8e15b4ddd'
assert old['aepSha256'] == '2a83d01138e01d8eb6d3714539d16849784cac5ff5f54962ddda68f4fd01b539'
assert any(Path(row['path']).name == NEW + '.apk' and row['sha256'] == new['apkSha256'] for row in receipt['artifacts'])
identity_fields = ['enhancementId', 'authorKeyFingerprint', 'activationMode',
                   'hostMinVersionCode', 'authorProfileSha256',
                   'platformPublicKeySha256', 'platformConfigSha256']
assert all(old_sidecar[key] == new_sidecar[key] for key in identity_fields)
assert old_record['target'] == new_record['target']
assert old_record['originalApkSha256'] == new_record['originalApkSha256']
changed = {name: {'old': old_files.get(name), 'new': new_files.get(name)}
           for name in sorted(old_files.keys() | new_files.keys())
           if old_files.get(name) != new_files.get(name)}
report = {
    'scope': 'exact-signed-APK-archive-and-AEP-identity-comparison',
    'status': 'passed-artifact-comparison',
    'at': datetime.now().astimezone().isoformat(timespec='seconds'),
    'baselineRevision': 'V2.0.21', 'newRevision': 'V2.0.22',
    'baseline': old, 'new': new, 'changedArchiveEntries': changed,
    'addedEntries': sorted(new_files.keys() - old_files.keys()),
    'removedEntries': sorted(old_files.keys() - new_files.keys()),
    'identityUnchanged': identity_fields,
    'manifestUnchanged': old_files['AndroidManifest.xml'] == new_files['AndroidManifest.xml'],
    'resourcesUnchanged': all(old_files.get(p) == new_files.get(p)
        for p in old_files.keys() | new_files.keys() if p.startswith('res/') or p == 'resources.arsc'),
    'nativeLibrariesUnchanged': all(old_files.get(p) == new_files.get(p)
        for p in old_files.keys() | new_files.keys() if p.startswith('lib/')),
    'nativeLibraryCount': sum(p.startswith('lib/') and p.endswith('.so') for p in new_files),
    'runtimeVerified': False,
    'finalReleaseReceiptSha256': sha(receipt_path),
    'releaseExitCodes': exit_codes,
    'boundary': 'Archive and identity evidence only; final release gates and real vehicle scenarios are separate.',
}
with (HERE / 'FINAL-ARTIFACT-COMPARISON.json').open('x', encoding='utf-8', newline='\n') as stream:
    json.dump(report, stream, ensure_ascii=False, indent=2)
    stream.write('\n')
print(json.dumps({key: value for key, value in report.items()
                 if key not in ['baseline', 'new', 'changedArchiveEntries']}, ensure_ascii=False))
print(json.dumps({'changedArchiveEntries': list(changed)}, ensure_ascii=False))
