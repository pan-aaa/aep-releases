"""List only accepted Car2 integration and its bounded evidence for local commit."""
from pathlib import Path
import hashlib, json, subprocess
P = Path(__file__).resolve().parent
R = P.parents[1]
read = lambda p: json.loads(p.read_bytes())
sha = lambda p: hashlib.sha256(p.read_bytes()).hexdigest()
receipt = read(P / 'PRODUCTION-REVIEW-RECEPTION.json')
assert receipt['status'] == 'accepted-car2-production-integration' and not receipt['releaseApproved']
V = R / 'patches/car2-gap-production-independent-review-20261113'
for rel, digest in receipt['reviewPins'].items():
    assert sha(V / rel) == digest
delta = read(V / 'OWNER-BASE-DELTA.json')
assert not delta['removed'] and not delta['unexpected']
paths = set(delta['changed']) | set(delta['added'])
for rel, row in delta['changed'].items():
    assert sha(R / rel) == row['after'], rel
for rel, digest in delta['added'].items():
    assert sha(R / rel) == digest, rel
for row in read(P / 'APPLICATION.json')['files']:
    assert sha(R / row['path']) == row['afterSha256'], row['path']
    paths.add(row['path'])
generation = read(P / 'GENERATION.json')
assert sha(R / generation['report']) == generation['sha256']
paths.add(generation['report'])
for folder in (P / 'before', P / 'diffs'):
    paths.update(p.relative_to(R).as_posix() for p in folder.rglob('*') if p.is_file())
paths.update(p.relative_to(R).as_posix() for p in P.iterdir() if p.is_file() and p.name != 'COMMIT-PATHS.txt')
for rel in ('REPORT.json', 'SDK-ACTUAL-HOST-ABI.json', 'READBACK-MISMATCHES.json', 'ACTUAL-HOST-INPUTS.json'):
    paths.add((P / 'validation-candidate' / rel).relative_to(R).as_posix())
for review in (V, R / 'patches/car2-lyric-gap-independent-review-20261112'):
    manifest = read(review / 'MANIFEST.json')['files']
    entries = manifest.keys() if isinstance(manifest, dict) else (row['path'] for row in manifest)
    for rel in list(entries) + ['MANIFEST.json', 'SEAL.json', 'POST-SEAL-VERIFICATION.json']:
        p = review / rel
        assert p.is_file(), p
        paths.add(p.relative_to(R).as_posix())
author = R / 'patches/car2-lyric-gap-implementation-20261112-r2'
for name in ('CHANGESET.json', 'CURRENT-BASE-RECEIPT.json', 'F1-AFTER.json', 'F1-BEFORE.json',
             'MANIFEST.json', 'SEAL.json', 'SEAL-VERIFICATION.json', 'PATH-COVERAGE.md',
             'REPORT.md', 'RESULT.json', 'REVIEW-HANDOFF.md', 'ROOT-CAUSE.md', 'REVISION-CHANGESET.json'):
    paths.add((author / name).relative_to(R).as_posix())
paths.update(row['source'] for row in read(P / 'PREPARATION.json')['files'])
paths.update(['docs/app-enhance-work-log.md', 'docs/roadmap-static-frontier-v222-20261112.md',
              '../specs/enhancement-roadmap/map.md'])
pending = subprocess.run(['git', '-c', 'core.longpaths=true', 'diff', '--cached', '--name-only'],
                         cwd=R, capture_output=True, check=True)
assert not pending.stdout.strip(), 'Inspect an existing index rather than overwriting it'
for rel in paths:
    assert (R / rel).is_file() and '__pycache__' not in rel and not rel.endswith('.pyc'), rel
(P / 'COMMIT-PATHS.txt').write_text('\n'.join(sorted(paths)) + '\n', encoding='utf-8')
print(json.dumps(dict(status='exact-paths-prepared', files=len(paths),
                     pathspec=(P / 'COMMIT-PATHS.txt').relative_to(R).as_posix())), flush=True)
