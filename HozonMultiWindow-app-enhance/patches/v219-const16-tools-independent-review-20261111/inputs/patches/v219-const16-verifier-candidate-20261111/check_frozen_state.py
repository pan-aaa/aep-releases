"""Verify actual unchanged production, complete original audit and four signed outputs."""
import argparse
import hashlib
import json
from datetime import datetime
from pathlib import Path

ROOT = Path('E:/muwindown/HozonMultiWindow-app-enhance').resolve()
HERE = Path(__file__).resolve().parent
FAILURE = ROOT / 'patches/v219-sr-routing-diagnostics-release-20261111'
AUDIT = ROOT / '.work/release-20261111T022726137'


def sha(path):
    h = hashlib.sha256()
    with path.open('rb') as stream:
        for block in iter(lambda: stream.read(1024 * 1024), b''):
            h.update(block)
    return h.hexdigest()


def read(path):
    return json.loads(path.read_bytes())


def inventory():
    values = {}
    for path in (ROOT / 'target/decoded').rglob('*'):
        if path.is_file() and not any(p in {'build', 'dist', '__pycache__'} for p in path.relative_to(ROOT / 'target/decoded').parts):
            values[path.relative_to(ROOT).as_posix()] = sha(path)
    for relative, pattern in [('target/java', '*.java'), ('scripts', '*.py'), ('metadata', '*.json')]:
        for path in (ROOT / relative).rglob(pattern):
            values[path.relative_to(ROOT).as_posix()] = sha(path)
    return dict(sorted(values.items()))


def main(stage):
    assert Path.cwd().resolve() == ROOT
    started = datetime.now().astimezone().isoformat(timespec='milliseconds')
    assert sha(FAILURE / 'FAILED-SHA256.json') == 'a80ee43af5227f49cc82978b0169385bfd1cb1570145ab16c7d53e536e3c6d19'
    manifest = read(FAILURE / 'FAILED-SHA256.json')['files']
    frozen = read(HERE / 'provenance/FREEZE.snapshot.json')
    assert sha(HERE / 'provenance/FREEZE.snapshot.json') == 'fb36ce22638eb083b0c74b6d7e447c65dab0c0489924dae42b7a9c6c69b2772e'
    current = inventory()
    assert current == frozen['inputs'], 'Candidate phase changed frozen production inputs'
    prefix = AUDIT.relative_to(ROOT).as_posix() + '/'
    expected_audit = {p[len(prefix):]: row for p, row in manifest.items() if p.startswith(prefix)}
    files = {p.relative_to(AUDIT).as_posix(): p for p in AUDIT.rglob('*') if p.is_file()}
    assert files.keys() == expected_audit.keys()
    hashes = {}
    for relative, path in sorted(files.items()):
        row = expected_audit[relative]
        assert sha(path) == row['sha256'] and path.stat().st_size == row['sizeBytes'], relative
        hashes[relative] = row['sha256']
    assert not (AUDIT / 'final-verification.json').exists()
    build = read(AUDIT / 'build-result.json')
    entry = read(AUDIT / 'entry-result.json')
    assert build['exitCode'] == entry['buildExitCode'] == 0 and entry['finalVerificationExitCode'] == entry['exitCode'] == 1
    outputs = {}
    for row in build['artifacts']:
        path = Path(row['path'])
        assert path.stat().st_size == row['size'] and sha(path) == row['sha256']
        outputs[path.relative_to(ROOT).as_posix()] = dict(sha256=row['sha256'], size=row['size'], mtimeNs=path.stat().st_mtime_ns)
    all_out = {p.name: dict(size=p.stat().st_size, mtimeNs=p.stat().st_mtime_ns) for p in (ROOT / 'out').iterdir() if p.is_file()}
    result = dict(status='passed', stage=stage, startedAt=started,
        endedAt=datetime.now().astimezone().isoformat(timespec='milliseconds'),
        inputCount=len(current), inputSetSha256=hashlib.sha256(json.dumps(current, sort_keys=True, separators=(',', ':')).encode()).hexdigest(),
        originalAudit= AUDIT.relative_to(ROOT).as_posix(), originalAuditFiles=len(files),
        originalAuditTree=dict(sha256=hashlib.sha256(json.dumps(hashes, sort_keys=True, separators=(',', ':')).encode()).hexdigest(), files=len(files)),
        artifacts=outputs, allOutputs=all_out, originalBuildExitCode=0, originalEntryExitCode=1,
        originalFailureManifestSha256=sha(FAILURE / 'FAILED-SHA256.json'), productionEdits=False, originalAuditWrites=False)
    if stage == 'after':
        before = read(HERE / 'STATE-BEFORE.json')
        for key in ('inputCount', 'inputSetSha256', 'originalAudit', 'originalAuditTree', 'artifacts', 'allOutputs'):
            assert result[key] == before[key], ('Candidate validation drift', key)
    with (HERE / ('STATE-' + stage.upper() + '.json')).open('x', encoding='utf-8') as output:
        json.dump(result, output, ensure_ascii=False, indent=2)
        output.write('\n')
    print(json.dumps({k: result[k] for k in ('status', 'stage', 'inputCount', 'inputSetSha256', 'originalAuditTree')}, ensure_ascii=False), flush=True)


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--stage', choices=['before', 'after'], required=True)
    main(parser.parse_args().stage)
