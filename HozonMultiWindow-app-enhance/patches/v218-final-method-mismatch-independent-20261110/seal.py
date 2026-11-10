"""Seal this diagnosis, or audit it read-only with an externally supplied pin."""
import argparse
import datetime
import hashlib
import json
from pathlib import Path
import sys

sys.dont_write_bytecode = True
HERE = Path(__file__).resolve().parent


def sha(raw):
    return hashlib.sha256(raw).hexdigest()


def load(path):
    return json.loads(path.read_bytes())


def save(name, value):
    with (HERE / name).open('x', encoding='utf-8', newline='\n') as stream:
        json.dump(value, stream, ensure_ascii=False, indent=2); stream.write('\n')


def files():
    return {path.relative_to(HERE).as_posix(): path for path in HERE.rglob('*')
            if path.is_file() and path.relative_to(HERE).as_posix() not in {'SHA256.json', 'SEAL.json'}}


def verify_sources(originals):
    pins = [*load(HERE / 'SOURCE-PINS.json')['sources'], *load(HERE / 'SUPPLEMENT-SOURCE-PINS.json')['sources']]
    for row in pins:
        if 'snapshot' in row:
            raw = (HERE / row['snapshot']).read_bytes()
            assert len(raw) == row['bytes'] and sha(raw) == row['sha256'], row['snapshot']
        if originals:
            raw = Path(row['source']).read_bytes()
            assert len(raw) == row['bytes'] and sha(raw) == row['sha256'], row['source']
    return len(pins)


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument('action', choices=['seal', 'audit'])
    parser.add_argument('--expected-seal')
    parser.add_argument('--sources', action='store_true')
    args = parser.parse_args()
    if args.action == 'seal':
        assert load(HERE / 'CANDIDATE-VERIFICATION-r2.json')['remainingMismatches'] == 0
        assert not load(HERE / 'VERIFICATION-FREEZE-DRAFT.json')['frozen']
        pin_count = verify_sources(True)
        payload = []
        for relative, path in sorted(files().items()):
            raw = path.read_bytes()
            payload.append(dict(path=relative, bytes=len(raw), sha256=sha(raw)))
        save('SHA256.json', dict(schema='v218-const4-independent-candidate-payload-v1', files=payload))
        digest = sha((HERE / 'SHA256.json').read_bytes())
        save('SEAL.json', dict(sealedAt=datetime.datetime.now(datetime.timezone.utc).isoformat(), manifestSha256=digest,
                              files=len(payload), bytes=sum(row['bytes'] for row in payload), sourcePins=pin_count,
                              formalCandidate='CANDIDATE-r2.json', approved=False, resumed=False))
        print(json.dumps(dict(manifestSha256=digest, files=len(payload), bytes=sum(row['bytes'] for row in payload),
                              sourcePins=pin_count, candidateSha256=sha((HERE / 'CANDIDATE-r2.json').read_bytes()))))
    else:
        assert args.expected_seal and sha((HERE / 'SHA256.json').read_bytes()) == args.expected_seal
        assert load(HERE / 'SEAL.json')['manifestSha256'] == args.expected_seal
        rows = load(HERE / 'SHA256.json')['files']
        assert set(files()) == {row['path'] for row in rows}
        for row in rows:
            raw = (HERE / row['path']).read_bytes()
            assert len(raw) == row['bytes'] and sha(raw) == row['sha256'], row['path']
        count = verify_sources(args.sources)
        print(json.dumps(dict(status='passed', payloadFiles=len(rows), sourcePins=count,
                              originalSourcesChecked=args.sources, writes=False, formalCandidate='r2',
                              candidateApproved=False, fullVerificationResumed=False)))


if __name__ == '__main__':
    main()
