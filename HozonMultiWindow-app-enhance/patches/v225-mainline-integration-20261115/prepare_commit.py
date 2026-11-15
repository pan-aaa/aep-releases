"""Prepare an explicit V225 Git path list after independent review and root approval."""
from pathlib import Path
import hashlib
import json
import subprocess

P = Path(__file__).resolve().parent
R = P.parents[1]
G = R.parent
F = R / 'patches/v225-release-freeze-20261115'
read = lambda path: json.loads(path.read_bytes())
sha = lambda path: hashlib.sha256(path.read_bytes()).hexdigest()
parameters = read(P / 'ROOT-PARAMETERS.json')
V = R / parameters['reviewDirectory']
receipt = read(P / 'FINAL-REVIEW-RECEPTION.json')
assert receipt['status'] == 'received-independent-v225-static-review'
assert sha(V / 'RESULT.json') == receipt['reviewResultSha256']
assert sha(V / 'SEAL.json') == receipt['reviewSealSha256']
approval = read(F / 'REVIEW-RECEIPT.json')
assert approval['status'] == 'approved' and approval['reviewedFlagOnly'] is True
assert read(R / 'metadata/release-plan.json')['reviewed'] is True
frozen = read(R / 'patches/v224-release-freeze-20261113/FREEZE.json')['inputs']
approved = approval['inputs']
assert not frozen.keys() - approved.keys()
changed = {name for name, digest in approved.items() if frozen.get(name) != digest}
paths = {R / name for name in changed}
for name in changed:
    assert sha(R / name) == approved[name], name
for name, row in read(P / 'UNRELATED-DIRTY-INPUTS.json').items():
    assert sha(R / name) == row['sha256'] and (R / name).stat().st_size == row['bytes'], name
paths.add(R / read(P / 'GENERATION.json')['report'])
paths.update(R / row['path'] for row in read(P / 'APPLICATION-CONTRACT.json')['files'])
paths.update(R / name for name in read(P / 'FINAL-REVIEW-PINS.json')['files'])
for folder in ('coldstart-combined-mainline-prep-20261115',
               'cross-app-authority-isolation-20261115', 'v225-album-tie-resolution-20261115-r2'):
    paths.update(R / 'patches' / folder / name for name in ('MANIFEST.json', 'RESULT.json', 'SEAL.json'))
paths.update(path for path in P.iterdir() if path.is_file()
             and path.name not in {'COMMIT-PATHS.txt', 'STAGED-PATHS.txt', 'COMMIT-RESULT.json'})
for folder in ('before', 'metadata-before', 'history'):
    paths.update(path for path in (P / folder).rglob('*') if path.is_file())
for name in ('REPORT.json', 'ACTUAL-HOST-INPUTS.json', 'SDK-ACTUAL-HOST-ABI.json', 'READBACK-MISMATCHES.json'):
    paths.add(P / 'validation-candidate' / name)


def payloads(directory):
    value = read(directory / 'MANIFEST.json')
    names = [row['path'] for row in value] if isinstance(value, list) else list(value['files'])
    paths.update(directory / name for name in names)
    paths.update(directory / name for name in ('MANIFEST.json', 'SEAL.json') if (directory / name).is_file())


for directory in (V, R / 'patches/v225-production-standards-20261115',
                  R / 'patches/v225-production-spec-20261115',
                  R / 'patches/v225-release-preparation-20261115', F,
                  R / 'patches/v225-release-preparation-20261115/materialized'):
    payloads(directory)
for folder in ('v225-mainline-application-audit-20261115', 'v225-root-binding-audit-20261115',
               'v225-commit-path-audit-20261115',
               'v225-existing-behavior-evidence-20261115', 'v225-album-implementation-standards-20261115-r2',
               'v225-album-implementation-spec-20261115-r2'):
    directory = R / 'patches' / folder
    # These are numeric/structural review records. Raw device logs stay in ignored .work.
    paths.update(path for path in directory.rglob('*') if path.is_file())
paths.add(F / 'REVIEW-RECEIPT.json')
paths.update([R / 'docs/media-v225-v224-comparison.md', R / 'docs/app-enhance-work-log.md',
              G / 'specs/enhancement-roadmap/map.md'])
index = subprocess.check_output(['git', '-c', 'core.longpaths=true', 'diff', '--cached', '--name-only', '-z'], cwd=G)
assert not index, 'Inspect the existing index before staging'
for path in paths:
    assert path.is_file() and path.resolve().is_relative_to(G.resolve()), path
    assert '__pycache__' not in path.parts
    assert path.suffix.lower() not in {'.class', '.dex', '.apk', '.aep', '.bin', '.log', '.pyc', '.pem', '.key', '.jks'}, path
    if path.resolve().is_relative_to((R / '.work').resolve()):
        assert path == R / read(P / 'GENERATION.json')['report'], path
excluded = {(R / name).resolve() for name in read(P / 'UNRELATED-DIRTY-INPUTS.json')}
assert not {path.resolve() for path in paths} & excluded
with (P / 'COMMIT-PATHS.txt').open('x', encoding='utf-8', newline='\n') as stream:
    stream.write('\n'.join(sorted(path.relative_to(G).as_posix() for path in paths)) + '\n')
print(json.dumps(dict(status='prepared-exact-v225-paths', files=len(paths), productionChanges=len(changed),
    pathspec=str(P / 'COMMIT-PATHS.txt'), unrelatedFilesPreserved=len(excluded))), flush=True)
