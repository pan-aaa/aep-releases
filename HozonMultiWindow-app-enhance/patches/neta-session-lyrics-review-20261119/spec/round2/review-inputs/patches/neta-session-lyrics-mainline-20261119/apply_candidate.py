"""Apply only the exact, independently reviewed source deltas over the captured HEAD."""
from pathlib import Path
import difflib
import hashlib
import json
import os
import subprocess
import sys

P = Path(__file__).resolve().parent
R = P.parent.parent
S = R / 'patches/neta-source-static-20261119'
REVIEW = R / 'patches/neta-session-lyrics-review-20261119'
FILES = {
    'target/java/com/hozonauto/netahome/dockcard/media/ExternalLyrics.java',
    'target/java/com/hozonauto/netahome/dockcard/media/NetaSessionLyrics.java',
    'target/java/com/hozonauto/netahome/dockcard/media/sources/BrowserSession.java',
    'target/java/com/hozonauto/netahome/dockcard/media/sources/SourceCapabilities.java',
}
NEW = 'target/java/com/hozonauto/netahome/dockcard/media/NetaSessionLyrics.java'


def read(path):
    return json.loads(path.read_bytes())


def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def save(path, value):
    with path.open('x', encoding='utf-8', newline='\n') as stream:
        json.dump(value, stream, ensure_ascii=False, indent=2)
        stream.write('\n')


def verify_pin(row):
    path = Path(row['path'])
    path = path if path.is_absolute() else R / path
    assert path.is_file() and sha(path) == row['sha256'], str(path)
    assert 'bytes' not in row or path.stat().st_size == row['bytes'], str(path)
    return path


assert Path.cwd().resolve() == R and sys.dont_write_bytecode and not sys.flags.optimize
assert Path(sys.executable).resolve() == Path(read(R / 'metadata/local-tools.json')['python']).resolve()
assert not (P / 'APPLICATION.json').exists(), 'Application is one-shot'
head = subprocess.check_output(['git', '-c', 'core.longpaths=true', 'rev-parse', 'HEAD'], cwd=R).decode().strip()
assert head == read(P / 'BASELINE.json')['head'] == '9780d5b92b3eeb96e7bdc0069bc6136cf495f75a'
assert not subprocess.check_output(['git', '-c', 'core.longpaths=true', 'diff', '--cached', '--name-only'], cwd=R).strip()
manifest_path = S / 'CANDIDATE.json'
manifest = read(manifest_path)
assert manifest['rootSpecifiedHead'] == head and manifest['newProductionHelperAbsent'] is True
rows = manifest['candidateFiles']
assert len(rows) == 4 and {row['relative'] for row in rows} == FILES
expected = {row['relative']: row['candidate']['sha256'] for row in rows}
for key in ['baseline', 'design', 'apiFacts', 'diff']:
    verify_pin(manifest[key])
reviews = []
for axis in ['standards', 'spec']:
    result_path = REVIEW / axis / 'RESULT.json'
    result = read(result_path)
    assert result['acceptedForStaticIntegration'] is True
    assert result['candidateManifestSha256'] == sha(manifest_path)
    assert result['candidateFiles'] == expected
    assert all(result[level] == 0 for level in ['P1', 'P2', 'P3']) and result['findings'] == []
    covered = {verify_pin(pin).resolve() for pin in result['inputPins']}
    assert {R / row['candidate']['path'] for row in rows} <= covered
    assert manifest_path.resolve() in covered and Path(__file__).resolve() in covered
    reviews.append(dict(path=result_path.relative_to(R).as_posix(), sha256=sha(result_path)))
sys.path.insert(0, str(R / 'scripts'))
from release_contract import current_inputs
inventory = {'target/decoded/' + name: value for name, value in current_inputs().items()}
for root, pattern in [('target/java', '*.java'), ('scripts', '*.py'), ('metadata', '*.json')]:
    for path in (R / root).rglob(pattern):
        inventory[path.relative_to(R).as_posix()] = sha(path)
assert inventory == read(P / 'PRODUCTION-INPUTS-BEFORE.json') and len(inventory) == 14734
preserved = read(R / 'patches/pause-boundary-mainline-20261115/PRESERVATION.json')['unrelatedFiles']
for name, row in preserved.items():
    assert sha(R / name) == row['sha256'] and (R / name).stat().st_size == row['bytes'], name
pending = []
changes = {}
for row in rows:
    relative = row['relative']
    target = R / relative
    candidate_path = verify_pin(row['candidate'])
    assert candidate_path.resolve() == (S / 'candidate' / relative).resolve()
    candidate = candidate_path.read_bytes()
    assert row['new'] == (relative == NEW)
    if row['new']:
        assert row['baseline'] is None and not target.exists()
        result = candidate
        edits = 1
    else:
        baseline_path = verify_pin(row['baseline'])
        assert baseline_path.resolve() == (S / 'baseline' / relative).resolve()
        original = target.read_bytes()
        assert original == baseline_path.read_bytes()
        before = original.splitlines(keepends=True)
        after = candidate.splitlines(keepends=True)
        rebuilt = []
        edits = 0
        for tag, i, j, x, y in difflib.SequenceMatcher(None, before, after, autojunk=False).get_opcodes():
            rebuilt.extend(before[i:j] if tag == 'equal' else after[x:y])
            if tag != 'equal':
                edits += 1
        result = b''.join(rebuilt)
        assert result == candidate and edits > 0
        backup = P / 'before' / relative
        backup.parent.mkdir(parents=True, exist_ok=True)
        with backup.open('xb') as stream:
            stream.write(original)
    assert not target.with_suffix(target.suffix + '.new').exists()
    pending.append((target, result))
    changes[relative] = dict(sha256=hashlib.sha256(result).hexdigest(), deltaHunks=edits, new=row['new'])
for target, result in pending:
    temporary = target.with_suffix(target.suffix + '.new')
    with temporary.open('xb') as stream:
        stream.write(result)
    os.replace(temporary, target)
assert all(sha(R / name) == value for name, value in expected.items())
save(P / 'APPLICATION.json', dict(status='reviewed_session_lyrics_source_deltas_applied',
    candidateManifest=dict(path=manifest_path.relative_to(R).as_posix(), sha256=sha(manifest_path)),
    sources=expected, changes=changes, reviews=reviews, reviewed=False, releaseApproved=False,
    fullApkBuilt=False, runtimeVerified=False, unitTestsRun=False, deviceOperations=0))
print(json.dumps(dict(status='applied', sourceFiles=len(changes), newSources=1)))
