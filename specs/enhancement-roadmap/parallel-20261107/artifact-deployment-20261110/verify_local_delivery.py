"""Verify delivered files, local commit, archive restore and preservation receipts."""
import gzip
import hashlib
import json
from pathlib import Path
import subprocess
import urllib.request

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[3]
REPO = HERE / 'aep-releases'

def sha(p):
    with p.open('rb') as f:
        return hashlib.file_digest(f, 'sha256').hexdigest()

def load(p):
    return json.loads((HERE / p).read_text(encoding='utf-8'))

def git(cwd, *args):
    return subprocess.check_output(['git', *args], cwd=cwd).decode('utf-8').strip()

public = load('PUBLIC-FILESET.json')
assert git(REPO, 'rev-parse', 'HEAD') == public['localCommit']
assert git(REPO, 'status', '--porcelain') == ''
assert git(REPO, 'diff', '--check') == ''
for item in public['files']:
    p = REPO / item['path']
    assert p.stat().st_size == item['bytes'] and sha(p) == item['sha256'], item['path']
archive = load('ARCHIVE-RESTORE-RECEIPT.json')
assert sha(Path(archive['archive'])) == archive['archiveSha256']
for item in archive['files']:
    p = Path(archive['restoreDirectory']) / item['path']
    assert p.stat().st_size == item['bytes'] and sha(p) == item['sha256'], item['path']
inventory = load('STORAGE-INVENTORY.json')
compressed = HERE / inventory['inventoryFile']
assert sha(compressed) == inventory['compressedSha256']
with gzip.open(compressed, 'rb') as f:
    digest = hashlib.file_digest(f, 'sha256').hexdigest()
assert digest == inventory['inventoryFileSha256']
protected = load('PROTECTED-REFERENCES.json')
assert sha(ROOT / protected['freezeFile']) == protected['freezeSha256']
assert protected['inputCount'] == 14591 and protected['evidenceCount'] == 4098
aepr = load('AEP-PREUPLOAD-r2-CHECK.json')
assert aepr['exitCode'] == 0 and aepr['verifiedResult']['verificationScope'] == 'structure-signature-only'
assert git(ROOT, 'remote', 'get-url', 'origin') == 'git@gitee.com:cat-fishing-fish/zq-muwin.git'
assert git(ROOT, 'diff', '--cached', '--name-only') == ''
req = urllib.request.Request('https://api.github.com/repos/pan-aaa/aep-releases/branches/master',
                             headers={'User-Agent': 'aep-deployment-audit'})
with urllib.request.urlopen(req, timeout=20) as response:
    remote = json.load(response)['commit']['sha']
assert remote == '6219a0a0acf47c960683810fc2e106eb6e03c811'
manifest = []
for p in sorted(HERE.rglob('*')):
    if not p.is_file() or '.git' in p.parts or 'verify-scratch' in p.parts:
        continue
    if p.name in ('DELIVERY-MANIFEST.json', 'LOCAL-VERIFICATION.json'):
        continue
    manifest.append({'path': p.relative_to(HERE).as_posix(), 'bytes': p.stat().st_size, 'sha256': sha(p)})
(HERE / 'DELIVERY-MANIFEST.json').write_text(json.dumps(manifest, ensure_ascii=False, indent=2) + '\n', encoding='utf-8')
result = {'status': 'passed', 'publicFilesVerified': len(public['files']),
    'localArtifactCommit': public['localCommit'], 'remoteArtifactCommit': remote,
    'remoteDeploymentComplete': False, 'sourcePushExecuted': False,
    'archiveRestoredFilesVerified': len(archive['files']), 'inventoryFiles': inventory['totalFiles'],
    'inventoryCompressedReadbackMatched': True, 'freezeFileUnchanged': True,
    'sourceIndexEmptyAtVerification': True, 'sourceOriginUnchanged': True,
    'projectDataDeleted': False, 'manifestFiles': len(manifest), 'unitTestsRun': False,
    'limits': ['Checks validate this delivery; full live production input hashes and all external references are not reaudited.']}
(HERE / 'LOCAL-VERIFICATION.json').write_text(json.dumps(result, ensure_ascii=False, indent=2) + '\n', encoding='utf-8')
print(json.dumps(result, ensure_ascii=False))
