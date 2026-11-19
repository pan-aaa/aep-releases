"""Verify exact Git staging or committed blobs; never stage, commit, or change production."""
from pathlib import Path
import hashlib
import json
import subprocess
import sys

P = Path(__file__).resolve().parent
R = P.parent.parent
G = R.parent
assert Path.cwd().resolve() == R and sys.dont_write_bytecode and not sys.flags.optimize
assert len(sys.argv) == 2 and sys.argv[1] in ['stage', 'post']


def read(path):
    return json.loads(path.read_bytes())


def git(*args):
    return subprocess.check_output(['git', '-c', 'core.longpaths=true', *args], cwd=G)


def blob(data):
    return hashlib.sha1(b'blob ' + str(len(data)).encode('ascii') + b'\0' + data).hexdigest()


manifest_path = P / 'COMMIT-MANIFEST.json'
manifest = read(manifest_path)
rows = {row['path']: row for row in manifest['files']}
manifest_relative = manifest_path.relative_to(G).as_posix()
paths = (P / 'COMMIT-PATHS.z').read_bytes().split(b'\0')
assert paths.pop() == b''
expected = {path.decode('utf-8') for path in paths}
assert len(paths) == len(expected) == len(rows) + 1
assert expected == set(rows) | {manifest_relative}
for relative, row in rows.items():
    data = (G / relative).read_bytes()
    assert len(data) == row['bytes'] and hashlib.sha256(data).hexdigest() == row['sha256'], relative
    assert blob(data) == row['gitBlobSha1'], relative
expected_blobs = {relative: row['gitBlobSha1'] for relative, row in rows.items()}
expected_blobs[manifest_relative] = blob(manifest_path.read_bytes())
head = git('rev-parse', 'HEAD').decode().strip()
if sys.argv[1] == 'stage':
    assert head == manifest['baseCommit']
    changed = git('diff', '--cached', '--name-only', '-z').split(b'\0')
    assert changed.pop() == b''
    assert {path.decode('utf-8') for path in changed} == expected
    entries = git('ls-files', '--stage', '-z').split(b'\0')
    assert entries.pop() == b''
    actual = {}
    for entry in entries:
        info, relative = entry.split(b'\t', 1)
        path = relative.decode('utf-8')
        if path in expected:
            mode, digest, stage = info.decode('ascii').split()
            assert mode == '100644' and stage == '0', path
            actual[path] = digest
    assert actual == expected_blobs
else:
    assert git('rev-parse', 'HEAD^').decode().strip() == manifest['baseCommit']
    assert not git('diff', '--cached', '--name-only', '-z')
    changed = git('diff-tree', '--no-commit-id', '--name-only', '-r', '-z', 'HEAD').split(b'\0')
    assert changed.pop() == b''
    assert {path.decode('utf-8') for path in changed} == expected
    entries = git('ls-tree', '-r', '-z', 'HEAD').split(b'\0')
    assert entries.pop() == b''
    actual = {}
    for entry in entries:
        info, relative = entry.split(b'\t', 1)
        path = relative.decode('utf-8')
        if path in expected:
            mode, kind, digest = info.decode('ascii').split()
            assert mode == '100644' and kind == 'blob', path
            actual[path] = digest
    assert actual == expected_blobs
    sys.path[:0] = [str(R / 'scripts')]
    from release_contract import current_inputs
    current = {'target/decoded/' + path: value for path, value in current_inputs().items()}
    for folder, pattern in [('target/java', '*.java'), ('scripts', '*.py'), ('metadata', '*.json')]:
        for path in (R / folder).rglob(pattern):
            current[path.relative_to(R).as_posix()] = hashlib.sha256(path.read_bytes()).hexdigest()
    assert len(current) == read(P / 'INTEGRATION.json')['productionInputs'] and current == read(P / 'PRODUCTION-INPUTS-FINAL.json')
preserved = read(R / 'patches/pause-boundary-mainline-20261115/PRESERVATION.json')['unrelatedFiles']
for relative, row in preserved.items():
    data = (R / relative).read_bytes()
    assert len(data) == row['bytes'] and hashlib.sha256(data).hexdigest() == row['sha256'], relative
print(json.dumps(dict(status='exact_git_' + sys.argv[1] + '_verified', head=head,
    files=len(expected), unrelatedFilesPreserved=3, runtimeVerified=False, releaseApproved=False)))
