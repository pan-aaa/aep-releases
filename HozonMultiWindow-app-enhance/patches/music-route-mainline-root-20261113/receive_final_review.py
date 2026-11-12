"""Receive the sealed independent review; approval remains a separate gate."""
from pathlib import Path
import argparse
import hashlib
import json

P = Path(__file__).resolve().parent
R = P.parents[1]
V = R / 'patches/final-media-fusion-production-independent-review-20261113'
sha = lambda path: hashlib.sha256(path.read_bytes()).hexdigest()
read = lambda path: json.loads(path.read_bytes())
parser = argparse.ArgumentParser(description=__doc__)
parser.add_argument('--result-sha', required=True)
parser.add_argument('--seal-sha', required=True)
args = parser.parse_args()
assert not (P / 'PRODUCTION-REVIEW-RECEPTION.json').exists()
assert sha(V / 'RESULT.json') == args.result_sha and sha(V / 'SEAL.json') == args.seal_sha
seal = read(V / 'SEAL.json')
for name, key in [('RESULT.json', 'resultSha256'), ('MANIFEST.json', 'manifestSha256'),
                  ('REVIEW.md', 'reviewSha256'), ('ROOT-PINS.json', 'rootPinsSha256'),
                  ('PRODUCTION-SNAPSHOT.json', 'productionSnapshotSha256')]:
    assert sha(V / name) == seal[key], name
rows = read(V / 'MANIFEST.json')
assert isinstance(rows, list) and len(rows) == seal['files']
assert sum(row['bytes'] for row in rows) == seal['bytes']
assert {row['path'] for row in rows} == {path.relative_to(V).as_posix() for path in V.rglob('*')
    if path.is_file() and path.name not in {'MANIFEST.json', 'SEAL.json', 'POST-SEAL.json'}}
for row in rows:
    path = V / row['path']
    assert path.stat().st_size == row['bytes'] and sha(path) == row['sha256'], row['path']
result = read(V / 'RESULT.json')
assert result['standards']['openFindings'] == result['spec']['openFindings'] == 0
assert result['independentAuditExitCode'] == 0 and result['manualReviewComplete'] is True
assert result['freezeDriverReviewed'] is True and result['releaseApprovedByReviewer'] is False
assert result['runtimeVerified'] is result['crossAppOemFixed'] is result['fullReflectionAbiVerified'] is False
assert (V / 'ROOT-PINS.json').read_bytes() == (P / 'FINAL-REVIEW-PINS.json').read_bytes()
for relative, digest in read(P / 'FINAL-REVIEW-PINS.json')['files'].items():
    assert sha(R / relative) == digest, relative
assert read(V / 'PRODUCTION-SNAPSHOT.json')['inputs'] == read(P / 'FINAL-RELEASE-INPUTS.json')
assert read(R / 'metadata/release-plan.json')['reviewed'] is False
receipt = dict(status='accepted-final-media-production-and-v223-release-review',
    reviewPins={name: sha(V / name) for name in ('RESULT.json', 'REVIEW.md', 'MANIFEST.json', 'SEAL.json')},
    reviewPayloadFiles=len(rows), reviewPayloadBytes=seal['bytes'],
    rootPinsSha256=sha(P / 'FINAL-REVIEW-PINS.json'), releaseApproved=False,
    productionWritten=False, runtimeVerified=False, crossAppOemFixed=False)
(P / 'PRODUCTION-REVIEW-RECEPTION.json').write_text(json.dumps(receipt, indent=2) + '\n', encoding='utf-8')
print(json.dumps(receipt), flush=True)
