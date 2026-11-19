"""Prepare an exact text-only commit manifest after verified static integration.

This tool writes evidence only. Staging and committing remain separate root actions.
"""
from pathlib import Path
import hashlib
import json
import subprocess
import sys

P = Path(__file__).resolve().parent
R = P.parent.parent
G = R.parent


def read(path):
    return json.loads(path.read_bytes())


def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def git(*args):
    return subprocess.check_output(['git', '-c', 'core.longpaths=true', *args], cwd=R)


assert Path.cwd().resolve() == R and sys.dont_write_bytecode and not sys.flags.optimize
assert Path(sys.executable).resolve() == Path(read(R / 'metadata/local-tools.json')['python']).resolve()
assert git('rev-parse', '--show-toplevel').decode().strip().replace('\\', '/') == G.as_posix()
head = git('rev-parse', 'HEAD').decode().strip()
assert head == read(P / 'BASELINE.json')['head'] == '9780d5b92b3eeb96e7bdc0069bc6136cf495f75a'
assert not git('diff', '--cached', '--name-only').strip()
assert not (P / 'COMMIT-MANIFEST.json').exists()
receipt = read(P / 'INTEGRATION.json')
assert receipt['status'] == 'neta_session_lyrics_static_integration_verified'
assert receipt['reviewed'] is False and receipt['runtimeVerified'] is False
assert receipt['fullApkBuilt'] is False and receipt['cumulativeAllowedChanges'] == 252
inventory = read(P / 'PRODUCTION-INPUTS-FINAL.json')
assert len(inventory) == 14737
for path in receipt['changedProductionInputs']:
    assert sha(R / path) == inventory[path], path
preserved = read(R / 'patches/pause-boundary-mainline-20261115/PRESERVATION.json')['unrelatedFiles']
for path, pin in preserved.items():
    assert sha(R / path) == pin['sha256'] and (R / path).stat().st_size == pin['bytes'], path

scopes = [
    P,
    R / 'patches/neta-source-static-20261119',
    R / 'patches/neta-session-lyrics-review-20261119',
    R / 'patches/neta-session-lyrics-design-review-20261119',
    R / 'patches/netease-state-static-20261119',
    R / 'patches/pause-preserve-static-20261119',
]
suffixes = {'.py', '.java', '.smali', '.md', '.json', '.txt', '.diff', '.patch'}
files = {path for scope in scopes for path in scope.rglob('*')
         if path.is_file() and path.suffix in suffixes
         and not {'validation-candidate', '__pycache__'} & set(path.relative_to(scope).parts)}
files.update(R / path for path in receipt['changedProductionInputs'])
files.update([R / 'docs/app-enhance-work-log.md', R / 'docs/media-neta-session-lyrics-20261119.md'])
execution = read(P / 'PRODUCTION-GENERATION-R2-EXECUTION.json')
files.add(R / execution['report'])
candidate = read(R / 'patches/neta-source-static-20261119/VERIFICATION-r2.json')
files.add(R / candidate['generation']['path'])
files.add(R / candidate['validation']['path'])
files.add(R / '.work/neta-source-static-20261119/candidate-generation-r1-m55ahi90/report.json')
files.add(R / '.work/feature-generation-j12mij_7/report.json')
files.update((R / '.work/feature-generation-j12mij_7/logs').glob('*.txt'))
for name in ['REPORT.json', 'SDK-ACTUAL-HOST-ABI.json', 'ACTUAL-HOST-INPUTS.json',
             'READBACK-MISMATCHES.json', 'HostRuntimeDex.java', 'ReadSelectedDex.java']:
    path = P / 'validation-candidate' / name
    if path.is_file():
        files.add(path)
for folder in [P / 'validation-candidate' / 'logs',
               R / '.work/neta-source-static-20261119/candidate-generation-r1-m55ahi90/logs',
               R / '.work/neta-source-static-20261119/candidate-generation-r2-2e3yexgs/logs']:
    files.update(path for path in folder.glob('*.txt') if path.is_file())
assert all(path.is_file() and path.is_relative_to(R) for path in files)
assert all(path.suffix in suffixes for path in files)
assert not {R / path for path in preserved} & files
assert not any({'.local', 'out', 'input', 'reference'} & set(path.relative_to(R).parts) for path in files)
rows = []
for path in sorted(files):
    data = path.read_bytes()
    assert b'\x00' not in data and b'-----BEGIN PRIVATE KEY-----' not in data, str(path)
    data.decode('utf-8-sig')
    rows.append(dict(path=path.relative_to(G).as_posix(), sha256=hashlib.sha256(data).hexdigest(), bytes=len(data)))
result = dict(status='exact_static_integration_commit_manifest', baseCommit=head,
              files=rows, fileCount=len(rows), sourceAndGeneratedProductionInputs=19,
              runtimeVerified=False, fullApkBuilt=False, releaseApproved=False,
              unrelatedFilesPreserved=3)
with (P / 'COMMIT-MANIFEST.json').open('x', encoding='utf-8', newline='\n') as stream:
    json.dump(result, stream, ensure_ascii=False, indent=2)
    stream.write('\n')
paths = [row['path'] for row in rows] + [(P / 'COMMIT-MANIFEST.json').relative_to(G).as_posix()]
with (P / 'COMMIT-PATHS.z').open('xb') as stream:
    stream.write(b'\0'.join(path.encode('utf-8') for path in paths) + b'\0')
print(json.dumps(dict(status=result['status'], files=len(paths), bytes=sum(row['bytes'] for row in rows))))
