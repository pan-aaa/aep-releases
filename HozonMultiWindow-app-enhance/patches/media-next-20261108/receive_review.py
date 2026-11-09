"""Receive the sealed existing-builder review without changing its original evidence."""
from pathlib import Path
from datetime import datetime
import json
import sys

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[1]
REVIEW = ROOT.parent / 'specs/enhancement-roadmap/parallel-20261107/verification/media-v212-builder-review-20261109'
sys.path.insert(0, str(ROOT / 'scripts'))
from release_contract import read_json, sha, require

destination = HERE / 'INDEPENDENT-REVIEW.json'
require(not destination.exists(), 'Preserve the existing review reception')
manifest_path = REVIEW / 'MANIFEST.json'
check = read_json(REVIEW / 'DELIVERY-CHECK.json')
require(check['status'] == 'passed' and check['exitCode'] == 0 and not check['errors'], 'Review seal incomplete')
require(sha(manifest_path) == check['manifestSha256'], 'Review manifest changed')
manifest = read_json(manifest_path)
count = 0
for row in [row for row in manifest.values() if isinstance(row, dict) and {'path', 'size', 'sha256'} <= set(row)] + read_json(REVIEW / 'OUTPUTS.json'):
    path = REVIEW / row['path']
    require(path.resolve().is_relative_to(REVIEW.resolve()), 'Review output escapes directory')
    require(path.stat().st_size == row['size'] and sha(path) == row['sha256'], 'Review output changed')
    count += 1
original_path = REVIEW / 'INDEPENDENT-REVIEW.json'
require(sha(original_path) == check['independentReviewSha256'], 'Independent review receipt changed')
original = read_json(original_path)
require(original['status'] == 'passed' and len(original['inputs']) == check['productionInputs'] == 14580, 'Review input set differs')
result = read_json(REVIEW / 'RESULT.json')
require(result['status'] == 'passed' and result['standards']['blockingFindings'] == result['spec']['blockingFindings'] == 0, 'Review has blockers')
for path, expected in original['artifacts'].items():
    require(sha(ROOT / path) == expected, 'Review evidence changed: ' + path)
production_duplicates = {p for p in original['artifacts'] if p in original['inputs']}
require(all(original['artifacts'][p] == original['inputs'][p] for p in production_duplicates), 'Duplicate production hashes conflict')
# Production is validated against inputs before approval, and against the approved
# inventory after approval. Keep it out of immutable evidence: reviewed=false will
# become reviewed=true in the explicitly authorized plan transition.
artifacts = {p: h for p, h in original['artifacts'].items() if p not in production_duplicates}
for path in [original_path, manifest_path, REVIEW / 'DELIVERY-CHECK.json']:
    artifacts['../' + path.relative_to(ROOT.parent).as_posix()] = sha(path)
receipt = {'status': 'passed', 'at': datetime.now().astimezone().isoformat(),
           'reviewType': original['reviewType'], 'productionVerification': original['productionVerification'],
           'inputs': original['inputs'], 'artifacts': artifacts, 'sealedOutputReferencesChecked': count,
           'duplicateProductionArtifactsSeparated': len(production_duplicates),
           'bindingRule': 'Original receipt preserved; all production inputs checked before approval, approved inventory checked after the reviewed flag transition; immutable artifacts remain frozen.',
           'runtimeVerified': False, 'unitTestsRun': False}
destination.write_text(json.dumps(receipt, ensure_ascii=False, indent=2) + '\n', encoding='utf-8')
print(json.dumps({'status': 'passed', 'productionInputs': len(receipt['inputs']),
                  'immutableArtifacts': len(artifacts), 'separatedProductionDuplicates': len(production_duplicates),
                  'sealedOutputReferencesChecked': count}))
