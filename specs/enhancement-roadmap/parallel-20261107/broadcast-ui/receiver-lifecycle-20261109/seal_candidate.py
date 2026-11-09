"""Seal or audit candidate files and verify the V212 input freeze is still intact."""
from pathlib import Path
import hashlib
import json
import sys

HERE = Path(__file__).resolve().parent
PROJECT = HERE.parents[4]/'HozonMultiWindow-app-enhance'
MANIFEST = HERE/'SHA256.json'

def sha(path):
    with path.open('rb') as stream:
        return hashlib.file_digest(stream,'sha256').hexdigest()

assert len(sys.argv) == 2 and sys.argv[1] in {'seal','audit'}
check = json.loads((HERE/'CHECK.json').read_text('utf-8'))
assert check['status'] == 'passed' and check['productionUnchanged']
freeze = json.loads((PROJECT/'patches/theme-next-20261109/FREEZE.json').read_text('utf-8'))
for relative,digest in freeze['inputs'].items():
    assert sha(PROJECT/relative) == digest, relative
assert len(freeze['inputs']) == 14580
for host in check['hosts']:
    assert sha(HERE/'before'/host['path']) == host['beforeSha256']
    assert sha(HERE/'candidate'/host['path']) == host['candidateSha256']
items = {p.relative_to(HERE).as_posix():sha(p) for p in sorted(HERE.rglob('*'))
         if p.is_file() and p != MANIFEST and p.name != 'REVIEW.md'}
if sys.argv[1] == 'seal':
    assert not MANIFEST.exists(), 'Existing seal must be preserved'
    MANIFEST.write_bytes((json.dumps(items,ensure_ascii=False,indent=2)+'\n').encode('utf-8'))
else:
    assert items == json.loads(MANIFEST.read_text('utf-8')), 'Candidate seal changed'
print(json.dumps({'status':'passed','files':len(items),'v212FrozenInputsUnchanged':len(freeze['inputs']),
                 'manifestSha256':sha(MANIFEST),'reviewSeparate':True,'runtimeVerified':False}))
