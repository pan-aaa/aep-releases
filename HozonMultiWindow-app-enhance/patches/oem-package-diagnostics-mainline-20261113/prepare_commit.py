"""Prepare an explicit V224 path list after sealed review and root approval."""
from pathlib import Path
import hashlib
import json
import subprocess

P = Path(__file__).resolve().parent
R = P.parents[1]
G = R.parent
V = R / 'patches/v224-production-independent-review-20261113'
F = R / 'patches/v224-release-freeze-20261113'
read = lambda p: json.loads(p.read_bytes())
sha = lambda p: hashlib.sha256(p.read_bytes()).hexdigest()

receipt = read(P / 'PRODUCTION-REVIEW-RECEPTION.json')
assert receipt['status'] == 'accepted-oem-diagnostic-production-and-v224-release-review'
for name, digest in receipt['reviewPins'].items():
    assert sha(V / name) == digest
approval = read(F / 'REVIEW-RECEIPT.json')
assert approval['status'] == 'approved' and approval['reviewedFlagOnly'] is True
assert read(R / 'metadata/release-plan.json')['reviewed'] is True
delta = read(V / 'PRIOR-PRODUCTION-DELTA.json')
assert not delta['removed'] and not delta.get('unexpected')
paths = {R / name for name in delta['changed']} | {R / name for name in delta['added']}
for name in delta['changed']:
    expected = approval['inputs'][name]
    assert sha(R / name) == expected, name
for name, expected in delta['added'].items():
    assert sha(R / name) == expected, name

generation = read(P / 'GENERATION.json')
assert sha(R / generation['report']) == generation['sha256']
paths.add(R / generation['report'])
paths.update(p for p in P.iterdir() if p.is_file() and p.name not in {'COMMIT-PATHS.txt', 'STAGED-PATHS.txt'})
for folder in ('before', 'metadata-before'):
    paths.update(p for p in (P / folder).rglob('*') if p.is_file())
for name in ('REPORT.json', 'ACTUAL-HOST-INPUTS.json', 'SDK-ACTUAL-HOST-ABI.json', 'READBACK-MISMATCHES.json'):
    paths.add(P / 'validation-candidate' / name)

def payloads(directory):
    value = read(directory / 'MANIFEST.json')
    names = [row['path'] for row in value] if isinstance(value, list) else list(value['files'])
    paths.update(directory / name for name in names)
    paths.update(directory / name for name in ('MANIFEST.json', 'SEAL.json') if (directory / name).is_file())

for name in ('v224-production-independent-review-20261113', 'cross-app-oem-package-diagnostics-r3-review-20261113',
             'v224-release-preparation-20261113', 'v224-release-freeze-20261113'):
    payloads(R / 'patches' / name)
payloads(R / 'patches/v224-release-preparation-20261113/materialized')
paths.add(F / 'REVIEW-RECEIPT.json')
paths.add(R / 'docs/media-v224-v223-comparison.md')
index = subprocess.check_output(['git', '-c', 'core.longpaths=true', 'diff', '--cached', '--name-only'], cwd=G)
assert not index.strip(), 'Existing index must be inspected'
for path in paths:
    assert path.is_file() and path.resolve().is_relative_to(G.resolve()), path
    assert '__pycache__' not in path.parts and path.suffix not in {'.class', '.dex', '.apk', '.aep', '.bin', '.log', '.pyc', '.pem'}, path
output = P / 'COMMIT-PATHS.txt'
output.write_text('\n'.join(sorted(path.relative_to(G).as_posix() for path in paths)) + '\n', encoding='utf-8')
print(json.dumps(dict(status='prepared', files=len(paths), pathspec=str(output))), flush=True)
