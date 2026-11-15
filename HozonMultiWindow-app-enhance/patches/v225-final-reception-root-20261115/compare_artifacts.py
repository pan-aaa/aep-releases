"""Independently hash actual V225 artifacts and decompressed APK entries against V224."""
from pathlib import Path
import argparse
import hashlib
import json
import zipfile

P = Path(__file__).resolve().parent
R = P.parents[1]
read = lambda p: json.loads(p.read_bytes())


def sha(path):
    with path.open('rb') as stream:
        return hashlib.file_digest(stream, 'sha256').hexdigest()


def entries(path):
    with zipfile.ZipFile(path) as archive:
        rows = {}
        for info in archive.infolist():
            assert info.filename not in rows, info.filename
            with archive.open(info) as stream:
                digest = hashlib.file_digest(stream, 'sha256').hexdigest()
            rows[info.filename] = dict(bytes=info.file_size, sha256=digest)
        return rows


parser = argparse.ArgumentParser(description=__doc__)
parser.add_argument('--record', required=True)
args = parser.parse_args()
record_path = (R / args.record).resolve()
assert record_path.parent == (R / 'out').resolve()
assert not (P / 'ARTIFACT-HASHES.json').exists()
baseline_path = R / 'out/multiwindow-05.33.33-20261114-190655486.json'
baseline_receipt = read(R / 'patches/v224-final-reception-root-20261114/FINAL-RECEPTION.json')
for row in baseline_receipt['artifacts']:
    path = Path(row['path'])
    assert path.is_file() and path.stat().st_size == row['size'] and sha(path) == row['sha256']
baseline = read(baseline_path)
record = read(record_path)
assert record['id'] != baseline['id']
assert record['target'] == baseline['target'] == 'ep32-2.0.0'
assert record['originalApkSha256'] == baseline['originalApkSha256']
apk = record_path.parent / record['apk']
assert apk.name == record['id'] + '.apk'
assert apk.stat().st_size == record['filesize'] and sha(apk) == record['sha256']
sidecar_path = record_path.with_name(record['id'] + '.aep.json')
sidecar = read(sidecar_path)
aep = record_path.parent / sidecar['file']
assert aep.parent == record_path.parent and aep.suffix == '.aep'
assert aep.stat().st_size == sidecar['filesize'] and sha(aep) == sidecar['sha256']
assert sidecar['apkSha256'] == record['sha256'] and sidecar['apkSize'] == record['filesize']
assert sidecar['releaseId'] == record['id']
old_sidecar = read(baseline_path.with_name(baseline['id'] + '.aep.json'))
stable = ('authorKeyFingerprint', 'enhancementId', 'activationMode', 'keyId', 'recipientKeyId',
          'hostMinVersionCode', 'authorProfileSha256', 'platformPublicKeySha256', 'platformConfigSha256')
assert all(sidecar[key] == old_sidecar[key] for key in stable)
assert sidecar['payloadVerified'] is True and sidecar['apkSignatureVerified'] is True
old = entries(baseline_path.parent / baseline['apk'])
new = entries(apk)
added, removed = sorted(new.keys() - old.keys()), sorted(old.keys() - new.keys())
changed = sorted(name for name in old.keys() & new.keys() if old[name] != new[name])
expected = {'META-INF/APP-ENHA.RSA', 'META-INF/APP-ENHA.SF', 'META-INF/MANIFEST.MF', 'classes3.dex'}
passed = not added and not removed and set(changed) == expected
result = dict(status='passed-independent-actual-artifact-comparison' if passed else 'unexpected-apk-entry-delta',
    buildId=record['id'], baselineBuildId=baseline['id'],
    artifacts=[dict(path=str(path), size=path.stat().st_size, sha256=sha(path))
               for path in (apk, aep, record_path, sidecar_path)],
    baselineEntries=old, candidateEntries=new,
    changedEntries=changed, addedEntries=added, removedEntries=removed,
    manifestResourcesAssetsNativeLibrariesUnchanged=passed,
    stableAepIdentityFields=list(stable), createSelfCheck=sidecar,
    runtimeVerified=False, deviceOperations=0, published=False)
with (P / 'ARTIFACT-HASHES.json').open('x', encoding='utf-8', newline='\n') as stream:
    json.dump(result, stream, ensure_ascii=False, indent=2)
    stream.write('\n')
print(json.dumps(dict(status=result['status'], buildId=record['id'], changedEntries=changed,
                     addedEntries=added, removedEntries=removed, artifacts=result['artifacts']), ensure_ascii=False))
assert passed, 'Unexpected decompressed APK content difference; inspect ARTIFACT-HASHES.json'
