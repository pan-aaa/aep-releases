"""Receive exact approved music candidates without changing production or historical seals."""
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

assert not (HERE / 'RECEPTION.json').exists(), 'Preserve receipt'
review_path = ROOT / 'patches/search-diagnostics-export-recheck-20261109/REVIEW.json'
assert sha(review_path) == 'ee6ecd4b22757d2928cbe67fbaa031a0e35c6604be3f2a44eca3d4bdf7de4519'
review = read(review_path)
assert review['status'] == 'approved-static-combined-candidate' and review['reviewComplete']
assert all(review['axes'][axis]['count'] == 0 for axis in ['standards', 'spec'])
bound = {}
for relative, item in review['immutableArtifacts'].items():
    path = (ROOT / relative).resolve()
    assert path.is_relative_to(ROOT) and relative.startswith('patches/')
    assert sha(path) == item['sha256'] and path.stat().st_size == item['size'], relative
    bound[relative] = item['sha256']
search_sources = review['reviewedCombination']
assert len(search_sources) == 5
current = inventory()
assert current == read(ROOT / 'patches/intro-preview-next-20261109/FREEZE.json')['inputs']
source_inputs = read(ROOT / 'patches/search-diagnostics-20261109/INPUT.json')['inputs']
for row in source_inputs:
    assert sha(ROOT / row['path']) == row['sha256']
for target, item in search_sources.items():
    assert sha(ROOT / item['path']) == item['sha256']
bar_path = ROOT / 'patches/source-bar-mainline-review-20261109/REVIEW.json'
bar = read(bar_path)
assert bar['status'] == 'passed-static-candidate-review'
assert bar['standards']['findingCount'] == bar['spec']['findingCount'] == 0
for relative, expected in bar['inputsAndArtifacts'].items():
    assert sha(ROOT / relative) == expected, relative
    bound[relative] = expected
stage = read(ROOT / 'patches/music-followup-staging-20261109/STAGING.json')
rows = []
for row in stage['rows']:
    assert sha(ROOT / row['target']) == row['baseSha256']
    updated = dict(row)
    if row['target'] in search_sources:
        item = search_sources[row['target']]
        updated.update(candidateSource=item['path'], candidateSha256=item['sha256'], approval='independent combination review passed')
    else:
        assert row['target'].endswith('/SourceBar.java')
        assert sha(ROOT / row['candidateSource']) == row['candidateSha256']
        updated['approval'] = 'independent source-bar candidate review passed'
    updated.pop('staged', None)
    rows.append(updated)
verification_path = ROOT / 'patches/music-followup-staging-20261109/VERIFICATION.json'
verification = read(verification_path)
assert verification['status'] == 'passed-isolated-combination'
result = dict(status='received-approved-candidates-integration-pending', revision='V2.0.15-baseline',
    productionInputCount=len(current), productionUnchanged=True, inputSetSha256=hashlib.sha256(json.dumps(current, sort_keys=True, separators=(',', ':')).encode()).hexdigest(),
    searchReview=dict(path=str(review_path.relative_to(ROOT)),sha256=sha(review_path)),
    sourceBarReview=dict(path=str(bar_path.relative_to(ROOT)),sha256=sha(bar_path)),
    immutableArtifactsRehashed=len(review['immutableArtifacts']), allBoundHashes=bound, targets=rows,
    bytecodeCombination=dict(path=str(verification_path.relative_to(ROOT)),sha256=sha(verification_path),scope='Existing 95-class combination; exporter-only repair does not alter Java/DEX. Original staged exporter is superseded by reviewed repaired exporter.'),
    pending=['Playback source follow final candidate and review', 'Controlled production integration and unified generation', 'Independent integration review, new freeze and full APK/AEP release'],
    runtimeVerified=False, strictNativeSupplyComplete=False, fullReleaseStarted=False)
(HERE / 'RECEPTION.json').write_text(json.dumps(result,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
print(json.dumps(dict(status=result['status'],productionInputs=len(current),targets=len(rows),reviewArtifactsRehashed=result['immutableArtifactsRehashed'])))
