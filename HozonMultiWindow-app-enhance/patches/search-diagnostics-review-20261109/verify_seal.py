"""Verify sealed review and its immutable subject; never assert future production state."""
import json
from capture_inputs import HERE, ROOT, read, sha, tree

seal = read(HERE / 'OUTPUT-SHA256.json')
actual = tree(HERE)
actual.pop('OUTPUT-SHA256.json')
assert actual == seal['files'], 'Review artifact set/hash changed'
assert sha(HERE / 'REVIEW.json') == seal['reviewSha256']
review = read(HERE / 'REVIEW.json')
assert review['status'] == 'changes-requested' and review['reviewComplete']
for rel, expected in review['immutableArtifacts'].items():
    path = (ROOT / rel).resolve()
    assert path.is_relative_to(ROOT.resolve()) and rel.startswith('patches/')
    assert sha(path) == expected['sha256'] and path.stat().st_size == expected['size'], rel
assert review['axes']['standards']['count'] == 0 and review['axes']['spec']['count'] == 1
assert review['axes']['spec']['findings'][0]['id'] == 'SPEC-01'
assert review['productionObservation']['unchangedDuringReview']
print(json.dumps({'status': 'verified-sealed-changes-requested', 'reviewFiles': len(actual),
                  'immutableArtifacts': len(review['immutableArtifacts']),
                  'reviewSha256': sha(HERE / 'REVIEW.json'), 'sealSha256': sha(HERE / 'OUTPUT-SHA256.json'),
                  'standards': 0, 'spec': 1, 'highestSeverity': 'P2', 'currentProductionReasserted': False}))
