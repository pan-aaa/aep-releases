"""Prepare an explicit source and necessary evidence list; never stage unrelated files."""
from pathlib import Path
import hashlib
import json
import subprocess
import sys

P = Path(__file__).resolve().parent
R = P.parent.parent
GIT = R.parent
A = R / 'patches/v225-pause-closure-chat-20261115'
def read(path):
    return json.loads(path.read_bytes())
def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()

assert Path.cwd().resolve() == R
assert subprocess.run(['git', '-c', 'core.longpaths=true', 'diff', '--cached', '--quiet'], cwd=GIT).returncode == 0
assert not read(R / 'metadata/release-plan.json')['reviewed']
final = read(P / 'PRODUCTION-INPUTS-FINAL.json')
for name, expected in final.items():
    assert sha(R / name) == expected, name
for name, row in read(P / 'UNRELATED-PREIMAGES.json').items():
    path = R / name
    assert sha(path) == row['sha256'] and path.stat().st_size == row['bytes']

paths = set()
def add(path):
    assert path.is_file() and path.resolve().is_relative_to(GIT.resolve()), path
    assert not path.resolve().is_relative_to(R / 'out'), path
    paths.add(path.resolve())
def top(directory):
    for path in directory.iterdir():
        if path.is_file():
            add(path)

for name in read(P / 'INTEGRATION.json')['changedProductionInputs']:
    add(R / name)
for name in ['docs/app-enhance-work-log.md', 'docs/music-pause-boundary-schema.md',
             'docs/media-static-closure-20261116.md', '../specs/enhancement-roadmap/map.md']:
    add(R / name)
for directory in [P, R / 'patches/v225-static-closure-dispatch-20261115',
    R / 'patches/pause-boundary-standards-review-20261115',
    R / 'patches/pause-boundary-spec-review-20261115',
    R / 'patches/v225-neta-control-closure-chat-20261115',
    R / 'patches/v225-follow-album-closure-chat-20261115',
    R / 'patches/v225-car2-scroll-closure-chat-20261115', A]:
    top(directory)
for directory in [P / 'before', A / 'before', A / 'generated-before', A / 'generated-after', A / 'generated-diffs']:
    for path in directory.rglob('*'):
        if path.is_file():
            add(path)
for row in read(A / 'CHANGES.json'):
    add(A / 'candidate/project' / row['path'])
# Persist reports and text diagnostics, while compiled intermediates and tool copies stay local.
for directory in [P / 'validation-candidate', A / 'validation-candidate']:
    for name in ['REPORT.json', 'SDK-ACTUAL-HOST-ABI.json', 'ACTUAL-HOST-INPUTS.json', 'READBACK-MISMATCHES.json']:
        add(directory / name)
    for path in (directory / 'logs').iterdir():
        if path.is_file():
            add(path)
for name in ['.work/feature-generation-z0e39p5d/report.json']:
    add(R / name)
for name in ['feature-generation-beot8xrt', 'feature-generation-6prn6aw0']:
    add(A / 'candidate/project/.work' / name / 'report.json')
for name in ['SCHEMA.md', 'PLAN.md']:
    assert (A / name).is_file()
unrelated = {(R / n).resolve() for n in read(P / 'UNRELATED-PREIMAGES.json')}
assert not paths & unrelated
assert all('/.local/' not in p.as_posix() and p.suffix.lower() not in ['.apk', '.aep', '.mp4', '.jpg', '.pem', '.jks', '.jar', '.class', '.dex'] for p in paths)
listed = sorted(path.relative_to(GIT).as_posix() for path in paths)
receipt = dict(scope='pause-diagnostic-reviewed-static-integration', paths=listed, count=len(listed),
    files=[dict(path=name, bytes=(GIT / name).stat().st_size, sha256=sha(GIT / name)) for name in listed],
    note='Explicit production and necessary text/source evidence only. Raw logs, tools, compiled intermediates and retained packages remain local. No release approval.')
(P / 'COMMIT-PATHS.json').write_text(json.dumps(receipt, ensure_ascii=False, indent=2) + '\n', encoding='utf-8', newline='\n')
print(json.dumps(dict(status='prepared', paths=len(listed), bytes=sum(r['bytes'] for r in receipt['files']), unrelatedExcluded=len(unrelated))))
