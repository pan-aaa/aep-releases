"""Receive the original builder's completed review with exact current-input checks."""
from pathlib import Path
import sys

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[1]
REVIEW = ROOT.parent / 'specs/enhancement-roadmap/parallel-20261107/verification/media-theme-review-20261109'
sys.path.insert(0, str(ROOT / 'scripts'))
from release_contract import read_json, sha, require
from reverify_release import inventory

destination = HERE / 'INDEPENDENT-REVIEW.json'
require(not destination.exists(), 'Preserve existing reception')
source = REVIEW / 'INDEPENDENT-REVIEW.json'
review = read_json(source)
require(review['status'] == 'passed' and review['inputs'] == inventory(), 'Review incomplete or stale')
require(not set(review['artifacts']) & review['inputs'].keys(), 'Mutable production in immutable evidence')
for path, expected in review['artifacts'].items():
    require(sha(ROOT / path) == expected, 'Review evidence changed: ' + path)
require(review['runtimeVerified'] is False and review['unitTestsRun'] is False, 'Unsupported verification claims')
destination.write_bytes(source.read_bytes())
print({'status': 'passed', 'inputs': len(review['inputs']), 'artifacts': len(review['artifacts']), 'reviewSha256': sha(source)})
