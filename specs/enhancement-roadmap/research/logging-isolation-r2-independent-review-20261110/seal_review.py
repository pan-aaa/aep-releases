"""Seal this completed independent review or independently rehash it without writes."""
from pathlib import Path
import argparse
import hashlib
import json
import sys

sys.dont_write_bytecode = True
ROOT = Path('E:/muwindown')
HERE = Path(__file__).resolve().parent
EXCLUDED = {'SHA256.json', 'SEAL-RECEIPT.json'}


def read(path):
    return json.loads(path.read_bytes())


def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def binding(path):
    return {'sizeBytes': path.stat().st_size, 'sha256': sha(path)}


def payload():
    rows = {}
    for path in sorted(HERE.rglob('*')):
        assert not path.is_symlink() and path.resolve().is_relative_to(HERE.resolve())
        relative = path.relative_to(HERE).as_posix()
        if path.is_file() and relative not in EXCLUDED:
            rows[relative] = binding(path)
    return rows


def verify_sources():
    sources = read(HERE / 'REVIEW-SOURCES.json')
    for relative, expected in sources['files'].items():
        path = ROOT / relative
        assert path.resolve().is_relative_to(ROOT.resolve())
        assert binding(path) == expected, relative
    return len(sources['files'])


parser = argparse.ArgumentParser(description=__doc__)
parser.add_argument('mode', choices=('seal', 'audit'))
parser.add_argument('--sources', action='store_true')
parser.add_argument('--expected-seal-sha256')
args = parser.parse_args()
assert not sys.flags.optimize and Path.cwd() == ROOT
review = read(HERE / 'REVIEW.json')
assert review['status'] == 'passed' and review['independentReview']
for axis in ('standards', 'spec', 'tools'):
    assert review[axis]['status'] == 'passed' and review[axis]['findingCount'] == 0
    assert review[axis]['findings'] == []
assert not review['finalReleaseReview'] and review['actualIsolationRuns'] == 0
for relative, expected in review['evidence'].items():
    assert sha(HERE / relative) == expected, relative
rows = payload()
source_count = verify_sources() if args.sources or args.mode == 'seal' else 0
if args.mode == 'seal':
    assert not (HERE / 'SHA256.json').exists() and not (HERE / 'SEAL-RECEIPT.json').exists()
    manifest = {'schemaVersion': 1, 'scope': 'independent offline logging-isolation r2 review only',
                'files': rows, 'reviewSha256': sha(HERE / 'REVIEW.json'),
                'candidateSealSha256': review['candidateSealSha256']}
    with (HERE / 'SHA256.json').open('x', encoding='utf-8') as stream:
        json.dump(manifest, stream, ensure_ascii=False, indent=2)
        stream.write('\n')
else:
    manifest = read(HERE / 'SHA256.json')
    assert manifest['files'] == rows
    assert manifest['reviewSha256'] == sha(HERE / 'REVIEW.json')
    assert manifest['candidateSealSha256'] == review['candidateSealSha256']
    assert read(HERE / 'SEAL-RECEIPT.json')['sealSha256'] == sha(HERE / 'SHA256.json')
if args.expected_seal_sha256:
    assert sha(HERE / 'SHA256.json') == args.expected_seal_sha256
result = {'status': 'passed-review-integrity', 'independentReview': review['status'],
          'standardsFindings': 0, 'specFindings': 0, 'toolsFindings': 0,
          'payloadFiles': len(rows), 'payloadBytes': sum(i['sizeBytes'] for i in rows.values()),
          'consumedSourceFilesChecked': source_count,
          'reviewSha256': sha(HERE / 'REVIEW.json'), 'sealSha256': sha(HERE / 'SHA256.json'),
          'candidateSealSha256': review['candidateSealSha256'],
          'actualCliCalls': review['actualCliCalls'], 'runtimeRuns': 0, 'timingSamples': 0,
          'unitTestsRun': False, 'productionWrites': False,
          'readOnly': args.mode == 'audit', 'runtimeBranchExercised': False}
if args.mode == 'seal':
    with (HERE / 'SEAL-RECEIPT.json').open('x', encoding='utf-8') as stream:
        json.dump(result, stream, ensure_ascii=False, indent=2)
        stream.write('\n')
print(json.dumps(result, ensure_ascii=False, indent=2))
