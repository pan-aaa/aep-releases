"""Prepare a bounded text artifact list; Git mutations are separate root operations."""
from pathlib import Path
import hashlib
import json
import subprocess
import sys

P = Path(__file__).resolve().parent
R = P.parent.parent
G = R.parent
assert Path.cwd().resolve() == R and sys.dont_write_bytecode and not sys.flags.optimize


def read(path):
    return json.loads(path.read_bytes())


def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def git(*args):
    return subprocess.check_output(['git', '-c', 'core.longpaths=true', *args], cwd=R)


head = git('rev-parse', 'HEAD').decode().strip()
assert head == '596b4ec1a9f8df217f050b14a39d6e97d23219b5'
assert not git('diff', '--cached', '--name-only', '-z')
receipt = read(P / 'INTEGRATION.json')
assert receipt['status'] == 'upstream_compat_static_integration_verified'
assert not receipt['runtimeVerified'] and not receipt['releaseApproved'] and not receipt['fullApkBuilt']
inventory = read(P / 'PRODUCTION-INPUTS-FINAL.json')
for relative, digest in inventory.items():
    assert sha(R / relative) == digest, relative
preserved = read(R / 'patches/pause-boundary-mainline-20261115/PRESERVATION.json')['unrelatedFiles']
for relative, row in preserved.items():
    assert sha(R / relative) == row['sha256'] and (R / relative).stat().st_size == row['bytes']

scopes = [P, R / 'patches/neta-upstream-compat-20261119',
          R / 'patches/neta-upstream-contract-audit-20261119', R / 'patches/oem-coldstart-audit-20261119']
suffixes = {'.py', '.java', '.kt', '.smali', '.md', '.json', '.txt', '.diff', '.patch'}
files = set()
for scope in scopes:
    for path in scope.rglob('*'):
        if not path.is_file() or path.suffix not in suffixes:
            continue
        parts = path.relative_to(scope).parts
        if '__pycache__' in parts or any(part.startswith('validation') for part in parts[:-1]):
            continue
        files.add(path)
    for report in scope.rglob('REPORT.json'):
        if not any(part.startswith('validation') for part in report.relative_to(scope).parts[:-1]):
            continue
        folder = report.parent
        for name in ['REPORT.json', 'SDK-ACTUAL-HOST-ABI.json', 'ACTUAL-HOST-INPUTS.json',
                     'READBACK-MISMATCHES.json', 'HostRuntimeDex.java']:
            path = folder / name
            if path.is_file():
                files.add(path)
        files.update((folder / 'logs').glob('*.txt'))
files.update(R / path for path in receipt['changedProductionInputs'])
files.update([R / 'docs/app-enhance-work-log.md', R / 'docs/media-oem-neta-compat-20261119.md'])
generation = R / read(P / 'PRODUCTION-GENERATION.json')['report']
files.add(generation)
files.update((generation.parent / 'logs').glob('*.txt'))
assert all(path.is_file() and path.is_relative_to(R) and path.suffix in suffixes for path in files)
assert not any({'.local', 'out', 'input', 'reference'} & set(path.relative_to(R).parts) for path in files)
assert not {R / relative for relative in preserved} & files
rows = []
for path in sorted(files):
    data = path.read_bytes()
    assert b'\0' not in data
    assert not any(line.strip() == b'-----BEGIN PRIVATE KEY-----' for line in data.splitlines())
    encoding = 'utf-8-sig'
    try:
        data.decode(encoding)
    except UnicodeDecodeError:
        assert path.name == 'compile-features.stderr.txt' and path.parent.name == 'logs', str(path)
        data.decode('cp936'); encoding = 'cp936'
    rows.append(dict(path=path.relative_to(G).as_posix(), bytes=len(data), sha256=hashlib.sha256(data).hexdigest(),
        gitBlobSha1=hashlib.sha1(b'blob ' + str(len(data)).encode('ascii') + b'\0' + data).hexdigest(), textEncoding=encoding))
value = dict(status='exact_static_compat_commit_manifest', baseCommit=head, files=rows, fileCount=len(rows),
             productionInputs=len(receipt['changedProductionInputs']), runtimeVerified=False, releaseApproved=False,
             fullApkBuilt=False, unrelatedFilesPreserved=3)
with (P / 'COMMIT-MANIFEST.json').open('x', encoding='utf-8', newline='\n') as stream:
    json.dump(value, stream, ensure_ascii=False, indent=2); stream.write('\n')
paths = [row['path'] for row in rows] + [(P / 'COMMIT-MANIFEST.json').relative_to(G).as_posix()]
with (P / 'COMMIT-PATHS.z').open('xb') as stream:
    stream.write(b'\0'.join(path.encode('utf-8') for path in paths) + b'\0')
print(json.dumps(dict(status=value['status'], files=len(paths), bytes=sum(row['bytes'] for row in rows))))
