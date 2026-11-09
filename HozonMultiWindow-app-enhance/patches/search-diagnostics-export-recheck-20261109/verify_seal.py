"""Verify current and original immutable review payloads without future production checks."""
import json
from recheck_common import *

require_runtime()
prior_payload()
repair_payload()
seal = read(HERE / 'OUTPUT-SHA256.json')
actual = tree(HERE)
actual.pop('OUTPUT-SHA256.json')
assert actual == seal['files'], 'Recheck artifact set changed'
assert sha(HERE / 'REVIEW.json') == seal['reviewSha256']
review = read(HERE / 'REVIEW.json')
assert review['status'] == 'approved-static-combined-candidate' and review['reviewComplete']
for relative, row in review['immutableArtifacts'].items():
    path = (ROOT / relative).resolve()
    assert path.is_relative_to(ROOT.resolve()) and relative.startswith('patches/')
    assert sha(path) == row['sha256'] and path.stat().st_size == row['size'], relative
for row in review['reviewedCombination'].values():
    assert sha(ROOT / row['path']) == row['sha256']
assert review['axes']['standards']['count'] == review['axes']['spec']['count'] == 0
assert review['closedFindings'][0]['id'] == 'SPEC-01'
assert review['productionObservation']['unchangedDuringRecheck']
print(json.dumps({'status': 'verified-approved-static-combined-candidate', 'reviewFiles': len(actual),
                  'immutableArtifacts': len(review['immutableArtifacts']),
                  'reviewSha256': sha(HERE / 'REVIEW.json'), 'sealSha256': sha(HERE / 'OUTPUT-SHA256.json'),
                  'standards': 0, 'specOpen': 0, 'closedFinding': 'SPEC-01',
                  'priorExactSealVerified': True, 'futureProductionAsserted': False}))
