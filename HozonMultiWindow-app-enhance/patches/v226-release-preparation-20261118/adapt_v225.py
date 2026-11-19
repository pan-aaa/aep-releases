"""Reproduce literal-only V226 script candidates from pinned V225 snapshots.

This does not import or execute the candidate scripts. It never writes production.
"""
from pathlib import Path
import argparse
import ast
import hashlib
import json

P = Path(__file__).resolve().parent


def require(ok, message):
    if not ok:
        raise ValueError(message)


def sha(data):
    return hashlib.sha256(data).hexdigest()


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--check', action='store_true', help='Compare existing outputs without writing')
    args = parser.parse_args()
    specification = json.loads((P / 'ADAPTATION.json').read_bytes())
    outputs = {}
    for row in specification['files']:
        source = P / 'sources' / row['source']
        raw = source.read_bytes()
        require(sha(raw) == row['sourceSha256'], 'Pinned source snapshot differs: ' + row['source'])
        text = raw.decode('utf-8')
        for change in row['replacements']:
            require(text.count(change['before']) == change['count'],
                    'Replacement context/count differs: ' + row['output'] + ': ' + change['before'])
            text = text.replace(change['before'], change['after'])
        data = text.encode('utf-8')
        ast.parse(data, filename=row['output'])
        destination = P / row['output']
        require(destination.resolve().is_relative_to(P), 'Output escapes preparation directory')
        require(sha(data) == row['candidateSha256'], 'Candidate bytes differ from reviewable adaptation')
        outputs[row['output']] = data
    # Validate every output before any creation. Existing outputs are never replaced.
    if args.check:
        for name, data in outputs.items():
            require((P / name).read_bytes() == data, 'Existing candidate differs: ' + name)
    else:
        require(all(not (P / name).exists() for name in outputs), 'Candidate already exists; use --check')
        for name, data in outputs.items():
            with (P / name).open('xb') as stream:
                stream.write(data)
    print(json.dumps(dict(status='literal-adaptations-checked' if args.check else 'literal-adaptations-created',
                          files=len(outputs), productionWritten=False, candidatesExecuted=False)))


if __name__ == '__main__':
    main()
