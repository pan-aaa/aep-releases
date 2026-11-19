"""Receive the actual combined generation reviews and bind the root summary exactly."""
from pathlib import Path
import json
import sys

P = Path(__file__).resolve().parent
R = P.parent.parent
I = R / 'patches/coldstart-intent-mainline-20261118'
sys.path.insert(0, str(I))
import common

assert Path.cwd().resolve() == R and sys.dont_write_bytecode and not sys.flags.optimize
assert common.sha(I / 'CONTRACT.json') == '52c80ad389ce7b53d6507703680a83f20357eebe64aa8bf80dbd23352db5ddcf'
value = common.contract()
common.application(value)
execution = common.read(I / 'PRODUCTION-GENERATION-EXECUTION.json')
assert execution['exitCode'] == 0 and execution['productionGeneratorExecutions'] == 1
assert common.sha(R / execution['report']) == execution['sha256']
required = {R / execution['report'], I / 'GENERATED-DELTAS.json'}
required.update(I / 'validation-candidate' / name for name in (
    'REPORT.json', 'SDK-ACTUAL-HOST-ABI.json', 'ACTUAL-HOST-INPUTS.json', 'READBACK-MISMATCHES.json'))
receipts = []
for axis in ('standards', 'spec'):
    path = common.REVIEWS / axis / 'GENERATED-RECEPTION.json'
    review = common.read(path)
    assert review['accepted'] is True and review['generationSha256'] == execution['sha256']
    assert review.get('findings', []) == []
    assert all(review.get(level, 0) == 0 for level in ('P1', 'P2', 'P3'))
    covered = common.pins(review['inputPins'])
    assert {path.resolve() for path in required} <= covered.keys()
    receipts.append(common.pin(path))
summary = dict(status='both_generated_reviews_received', generationSha256=execution['sha256'],
               contractSha256=common.sha(I / 'CONTRACT.json'), reviews=receipts)
common.save(I / 'GENERATED-REVIEW-RECEPTION.json', summary)
assert common.generated_reviews(execution) == summary
common.save(P / 'RECEPTION.json', dict(status='actual_combined_generation_reviews_received',
    rootSummary=common.pin(I / 'GENERATED-REVIEW-RECEPTION.json'), reviews=receipts,
    releaseApproved=False, runtimeVerified=False, fullApkBuilt=False))
print(json.dumps(summary, ensure_ascii=False))
