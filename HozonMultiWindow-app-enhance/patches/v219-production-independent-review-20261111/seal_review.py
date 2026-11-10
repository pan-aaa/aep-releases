"""One-shot own review sealing after a fresh read-only live preseal validation."""
from datetime import datetime, timezone
import hashlib
import json
from pathlib import Path
import subprocess
import sys

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[1]


def sha(raw):
    return hashlib.sha256(raw).hexdigest()


def save(path, value):
    with path.open('x', encoding='utf-8', newline='\n') as stream:
        json.dump(value, stream, ensure_ascii=False, indent=2)
        stream.write('\n')


def main():
    assert not (HERE / 'SHA256.json').exists() and not (HERE / 'SEAL.json').exists()
    destination = HERE / 'commands/final-preseal'
    destination.mkdir(parents=True, exist_ok=False)
    command = [sys.executable, '-X', 'utf8', '-B', str(HERE / 'verify_review.py'), '--preseal', '--live-production']
    started = datetime.now(timezone.utc).isoformat()
    result = subprocess.run(command, cwd=ROOT, capture_output=True)
    channels = {}
    for label, raw in [('stdout', result.stdout), ('stderr', result.stderr)]:
        path = destination / (label + '.txt')
        with path.open('xb') as stream:
            stream.write(raw)
        channels[label] = {'path': path.relative_to(HERE).as_posix(), 'bytes': len(raw), 'sha256': sha(raw)}
    record = {'argv': command, 'cwd': str(ROOT), 'startedAtUtc': started,
              'finishedAtUtc': datetime.now(timezone.utc).isoformat(), 'exitCode': result.returncode, **channels}
    save(destination / 'COMMAND.json', record)
    print(json.dumps(record), flush=True)
    if result.returncode != 0:
        print(result.stdout.decode('utf-8', errors='replace'))
        print(result.stderr.decode('utf-8', errors='replace'), file=sys.stderr)
        raise SystemExit(result.returncode)
    assert not result.stderr
    check = json.loads(result.stdout)
    assert check['status'] == 'verified' and check['mode'] == 'preseal' and check['liveProductionVerified'] is True
    save(HERE / 'PRESEAL-CHECK.json', check)
    rows = {}
    for path in sorted(HERE.rglob('*')):
        if path.is_file() and path.relative_to(HERE).as_posix() not in {'SHA256.json', 'SEAL.json'}:
            raw = path.read_bytes()
            rows[path.relative_to(HERE).as_posix()] = {'bytes': len(raw), 'sha256': sha(raw)}
    save(HERE / 'SHA256.json', {'algorithm': 'SHA-256', 'exclusions': ['SEAL.json', 'SHA256.json'], 'files': rows})
    seal = {'manifestSha256': sha((HERE / 'SHA256.json').read_bytes()),
            'reviewSha256': sha((HERE / 'REVIEW.json').read_bytes()), 'payloadFiles': len(rows),
            'payloadBytes': sum(row['bytes'] for row in rows.values()),
            'sealedAtUtc': datetime.now(timezone.utc).isoformat(), 'reviewStatus': 'passed',
            'finalReleaseReview': True, 'findings': 0, 'releaseApproved': False,
            'runtimeVerified': False, 'srRecoveryProven': False, 'realPositiveSamples': 0}
    save(HERE / 'SEAL.json', seal)
    print(json.dumps(seal), flush=True)


if __name__ == '__main__':
    main()
