"""Last independent read-only source/baseline/AST recheck before one-shot review seal."""
import ast
import json
from pathlib import Path
from audit_tools import HERE, ROOT, CANDIDATE, FIXED, inventory, read, sha, need, verify_payload, save

need(not (HERE / 'SHA256.json').exists(), 'Preserve sealed review')
for path in sorted(HERE.rglob('*.json')):
    read(path)
scripts = sorted(HERE.glob('*.py'))
for path in scripts:
    ast.parse(path.read_text('utf-8'), filename=str(path))
baseline = read(HERE / 'BASELINE-INPUTS.json')
need(inventory() == baseline, 'Production drift before seal')
need(not (CANDIDATE / 'execution').exists(), 'No longer an unapplied tool preparation')
verify_payload(CANDIDATE, FIXED, exact=True)
for name, value in read(CANDIDATE / 'PINS.json')['sourceSeals'].items():
    verify_payload((ROOT / name).parent, value)
snapshots = 0
for filename in ['SOURCE-PINS.json', 'SUPPLEMENT-SOURCE-PINS.json', 'CHAIN-SOURCE-PINS.json']:
    for row in read(HERE / filename):
        path = ROOT / row['path'] if not Path(row['path']).is_absolute() else Path(row['path'])
        raw = path.read_bytes()
        need(len(raw) == row['bytes'] and sha(raw) == row['sha256'], 'Source drift before seal: ' + str(path))
        need((HERE / row['snapshot']).read_bytes() == raw, 'Snapshot mismatch')
        snapshots += 1
review = read(HERE / 'REVIEW.json')
need(review['status'] == 'changes_required' and len(review['findings']) == 1, 'Wrong decision')
report = (HERE / 'REPORT.md').read_text('utf-8')
need('SR-TOOLS-002' in report and 'changes_required' in report, 'Wrong report identity')
result = {'status': 'PASS-final-read-only-review-consistency', 'sourceSnapshotsRechecked': snapshots,
          'productionInputsRechecked': len(baseline), 'candidateManifestSha256': FIXED,
          'reviewStatus': review['status'], 'blockingFindings': 1,
          'pythonReviewASTs': len(scripts), 'candidateEntryExecuted': False,
          'productionApplied': False, 'runtimeVerified': False, 'srRecoveryProven': False}
save('FINAL-CHECK.json', result)
print(json.dumps(result))
