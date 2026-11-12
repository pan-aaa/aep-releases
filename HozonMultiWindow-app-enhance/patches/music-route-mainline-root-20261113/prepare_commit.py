"""Prepare a precise local Git path list, excluding raw logs and compiled caches."""
from pathlib import Path
import hashlib
import json
import subprocess

P = Path(__file__).resolve().parent
R = P.parents[1]
G = R.parent
V = R / 'patches/final-media-fusion-production-independent-review-20261113'
read = lambda path: json.loads(path.read_bytes())
sha = lambda path: hashlib.sha256(path.read_bytes()).hexdigest()
receipt = read(P / 'PRODUCTION-REVIEW-RECEPTION.json')
assert receipt['status'] == 'accepted-final-media-production-and-v223-release-review'
for relative, digest in receipt['reviewPins'].items():
    assert sha(V / relative) == digest
assert read(R / 'metadata/release-plan.json')['reviewed'] is True
approval = read(R / 'patches/v223-release-freeze-20261113/REVIEW-RECEIPT.json')
assert approval['status'] == 'approved' and approval['reviewedFlagOnly'] is True
delta = read(V / 'CAR2-BASE-DELTA.json')
assert not delta.get('removed') and not delta.get('unexpected')
paths = {R / relative for relative in delta['changed']} | {R / relative for relative in delta['added']}
for generation_root in (P, R / 'patches/car1-package-update-mainline-root-20261113'):
    record = read(generation_root / 'GENERATION.json')
    assert sha(R / record['report']) == record['sha256']
    paths.add(R / record['report'])
    paths.update(path for path in generation_root.iterdir() if path.is_file() and path.name not in {'COMMIT-PATHS.txt', 'STAGED-PATHS.txt'})
    for folder in ('before', 'diffs', 'metadata-before'):
        paths.update(path for path in (generation_root / folder).rglob('*') if path.is_file())
    for name in ('REPORT.json', 'SDK-ACTUAL-HOST-ABI.json', 'READBACK-MISMATCHES.json', 'ACTUAL-HOST-INPUTS.json'):
        paths.add(generation_root / 'validation-candidate' / name)
    for row in read(generation_root / 'PREPARATION.json')['files']:
        paths.add(R / row['source'])

def manifest_payloads(directory):
    manifest = read(directory / 'MANIFEST.json')
    if isinstance(manifest, list):
        names = [row['path'] for row in manifest]
    else:
        names = list(manifest['files'])
    for name in names + ['MANIFEST.json', 'SEAL.json']:
        paths.add(directory / name)
    for name in ('POST-SEAL.json', 'POST-SEAL-VERIFICATION.json'):
        if (directory / name).is_file():
            paths.add(directory / name)

for relative in ('final-media-fusion-production-independent-review-20261113',
                 'car1-package-update-independent-review-20261113',
                 'cross-app-oem-follow-diagnostics-independent-review-20261113',
                 'v223-release-preparation-builder-20261113', 'v223-release-freeze-20261113'):
    manifest_payloads(R / 'patches' / relative)
builder = R / 'patches/v223-release-preparation-builder-20261113/materialized'
paths.update(builder / name for name in read(builder / 'MANIFEST.json')['files'])
paths.add(builder / 'MANIFEST.json')
paths.add(R / 'patches/v223-release-freeze-20261113/REVIEW-RECEIPT.json')
for relative in ('car1-neta-update-coldstart-followup-20261112', 'car1-package-update-exporter-r2-20261113',
                 'cross-app-oem-follow-diagnostics-20261113', 'cross-app-oem-follow-diagnostics-r2-20261113'):
    author = R / 'patches' / relative
    paths.update(path for path in author.iterdir() if path.is_file() and
        (path.suffix in {'.py', '.md'} or path.name in {'MANIFEST.json', 'SEAL.json', 'RESULT.json', 'CHANGES.json', 'CHANGESET.json'}))
paths.update([R / 'docs/app-enhance-work-log.md', G / 'specs/enhancement-roadmap/map.md'])
pending = subprocess.run(['git', '-c', 'core.longpaths=true', 'diff', '--cached', '--name-only'],
                         cwd=G, capture_output=True, check=True)
assert not pending.stdout.strip(), 'Inspect the existing index first'
for path in paths:
    assert path.is_file() and path.resolve().is_relative_to(G.resolve()), path
    assert '__pycache__' not in path.parts and path.suffix not in {'.class', '.dex', '.apk', '.aep', '.bin', '.log', '.pyc', '.pem'}, path
text = '\n'.join(sorted(path.relative_to(G).as_posix() for path in paths)) + '\n'
(P / 'COMMIT-PATHS.txt').write_text(text, encoding='utf-8')
print(json.dumps(dict(status='precise-paths-prepared', files=len(paths), pathspec=str(P / 'COMMIT-PATHS.txt'))), flush=True)
