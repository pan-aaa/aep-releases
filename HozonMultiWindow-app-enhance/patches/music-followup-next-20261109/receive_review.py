"""Receive the six-target review as a stage only; never approve its release gate."""
from pathlib import Path
import hashlib
import json
import sys

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[1]
sys.path.insert(0, str(ROOT / 'scripts'))
from reverify_release import inventory

def read(path):
    return json.loads(path.read_bytes())

def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()

assert not (HERE / 'STAGE-REVIEW-RECEIPT.json').exists(), 'Preserve reception'
review_root = ROOT / 'patches/music-followup-integration-review-20261109'
review_path = review_root / 'REVIEW.json'
review = read(review_path)
assert review['status'] == 'passed' and review['scope'] == 'V216-six-target-stage-only'
assert not review['releaseGateEligible'] and not review['finalReleaseReview']
assert review['subsequentDiagnosticReviewAndNewFreezeRequired']
assert review['standards']['findingCount'] == review['spec']['findingCount'] == 0
current = inventory()
assert current == review['inputs'] == read(HERE / 'production-verification.json')['inputs']
assert not read(ROOT / 'metadata/release-plan.json')['reviewed']
assert not set(review['artifacts']) & current.keys()
for relative, expected in review['artifacts'].items():
    assert sha(ROOT / relative) == expected, relative
seal_path = review_root / 'SHA256.json'
rows = read(seal_path)['files']
actual = {p.relative_to(review_root).as_posix() for p in review_root.rglob('*') if p.is_file()}
assert actual == set(rows) | {'SHA256.json'}, 'Review file set changed'
for relative, row in rows.items():
    path = review_root / relative
    assert path.stat().st_size == row['size'] and sha(path) == row['sha256'], relative
assert inventory() == current, 'Production changed during reception'
receipt = dict(status='received-six-target-stage-only', reviewSha256=sha(review_path),
    reviewSealSha256=sha(seal_path), reviewFiles=len(rows), artifactsRehashed=len(review['artifacts']),
    inputCount=len(current), standardsFindings=0, specFindings=0,
    releaseApproved=False, finalHealthDiagnosticReviewRequired=True,
    fullBuildStarted=False, deviceOperations=0)
(HERE / 'STAGE-REVIEW-RECEIPT.json').write_bytes((json.dumps(receipt, ensure_ascii=False, indent=2) + '\n').encode('utf-8'))
print(json.dumps(receipt))
