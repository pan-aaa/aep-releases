"""Seal the independent A review or audit its payload and fixed sources read-only."""
from pathlib import Path
import argparse
import hashlib
import json
import sys

sys.dont_write_bytecode = True
R = Path(__file__).resolve().parent
EXCLUDED = {'SHA256.json', 'SEAL-RECEIPT.json'}
def sha(path):
    result = hashlib.sha256()
    with path.open('rb') as stream:
        for chunk in iter(lambda: stream.read(1048576), b''):
            result.update(chunk)
    return result.hexdigest()
def read(path): return json.loads(path.read_text(encoding='utf-8-sig'))
def rows(root, exclusions):
    result = {}
    for path in sorted(root.rglob('*')):
        assert not path.is_symlink() and path.resolve().is_relative_to(root.resolve())
        relative = path.relative_to(root).as_posix()
        if path.is_file() and relative not in exclusions:
            result[relative] = {'bytes': path.stat().st_size, 'sha256': sha(path)}
    return result

parser = argparse.ArgumentParser()
parser.add_argument('mode', choices=['seal', 'audit'])
parser.add_argument('--sources', action='store_true')
args = parser.parse_args()
assert not sys.flags.optimize
review = read(R / 'REVIEW.json')
assert review['status'] == 'passed' and review['independentReview']
assert not review['productionApplicationApproved'] and not review['finalReleaseReview']
assert all(review[key] == {'status': 'passed', 'findingCount': 0, 'findings': []} for key in ('standards', 'spec'))
for relative, expected in review['evidence'].items():
    assert sha(R / relative) == expected
payload = rows(R, EXCLUDED)
if args.mode == 'seal':
    assert not (R / 'SHA256.json').exists() and not (R / 'SEAL-RECEIPT.json').exists()
    seal = {'schemaVersion': 1, 'scope': 'independent nav quality CLI review', 'files': payload, 'reviewSha256': sha(R / 'REVIEW.json')}
    with (R / 'SHA256.json').open('x', encoding='utf-8') as stream:
        json.dump(seal, stream, ensure_ascii=False, indent=2)
        stream.write('\n')
else:
    seal = read(R / 'SHA256.json')
    assert payload == seal['files'] and sha(R / 'REVIEW.json') == seal['reviewSha256']
    receipt = read(R / 'SEAL-RECEIPT.json')
    assert receipt['sealSha256'] == sha(R / 'SHA256.json')
original_count = 0
candidate_count = 0
if args.sources or args.mode == 'seal':
    bindings = read(R / 'SOURCE-BINDINGS.json')
    C = Path(bindings['candidate'])
    assert sha(C / 'SHA256.json') == bindings['candidateSealSha256']
    assert sha(R / 'nav_quality_report.py') == sha(C / 'nav_quality_report.py') == bindings['candidateToolSha256']
    assert rows(C, {'SHA256.json', 'SEAL-RECEIPT.json'}) == bindings['candidateFiles']
    candidate_count = len(bindings['candidateFiles'])
    for item in bindings['sources']:
        for path in (Path(item['originalPath']), C / item['snapshotPath']):
            assert path.stat().st_size == item['bytes'] and sha(path) == item['sha256']
        original_count += 1
    for item in bindings['copies']:
        assert sha(Path(item['original'])) == item['sha256'] == sha(R / item['snapshot'])
result = {'status': 'passed-independent-review-seal' if args.mode == 'seal' else 'passed-read-only-independent-review-audit', 'payloadFiles': len(payload), 'payloadBytes': sum(x['bytes'] for x in payload.values()), 'candidatePayloadFiles': candidate_count, 'originalSourceFiles': original_count, 'reviewSha256': sha(R / 'REVIEW.json'), 'sealSha256': sha(R / 'SHA256.json'), 'actualCliCommands': 24, 'standardsFindings': 0, 'specFindings': 0, 'productionWrites': False, 'readOnly': args.mode == 'audit'}
if args.mode == 'seal':
    with (R / 'SEAL-RECEIPT.json').open('x', encoding='utf-8') as stream:
        json.dump(result, stream, ensure_ascii=False, indent=2)
        stream.write('\n')
print(json.dumps(result))
