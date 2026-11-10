"""Final independent read-only consistency check before sealing this r3 tool review."""
import ast
import json
import re
from pathlib import Path
from audit_tools import HERE, ROOT, CANDIDATE, FIXED, inventory, read, sha, need, verify_payload, save

need(not (HERE / 'SHA256.json').exists(), 'Preserve sealed review')
json_files = sorted(HERE.rglob('*.json'))
for path in json_files:
    read(path)
scripts = sorted(HERE.glob('*.py'))
for path in scripts:
    ast.parse(path.read_text('utf-8'), filename=str(path))
baseline = read(HERE / 'BASELINE-INPUTS.json')
need(inventory() == baseline, 'Production drift before seal')
need(not (CANDIDATE / 'execution').exists(), 'Candidate was applied during tool review')
verify_payload(CANDIDATE, FIXED, exact=True)
source_seals = read(CANDIDATE / 'PINS.json')['sourceSeals']
for name, value in source_seals.items():
    verify_payload((ROOT / name).parent, value)
snapshots = 0
for filename in ['SOURCE-PINS.json', 'SUPPLEMENT-SOURCE-PINS.json', 'REVISION-SOURCE-PINS.json']:
    for row in read(HERE / filename):
        path = ROOT / row['path'] if not Path(row['path']).is_absolute() else Path(row['path'])
        raw = path.read_bytes()
        need(len(raw) == row['bytes'] and sha(raw) == row['sha256'], 'Source drift before seal: ' + str(path))
        need((HERE / row['snapshot']).read_bytes() == raw, 'Snapshot mismatch')
        snapshots += 1
review = read(HERE / 'REVIEW.json')
need(review['status'] == 'pass_tool_candidate_only' and not review['findings'], 'Wrong review decision')
need(all(x['findingCount'] == 0 and not x['findings'] for x in review['axes'].values()), 'Open review findings')
need(all(x['closed'] is True for x in review['priorFindings'].values()), 'Prior finding unresolved')
need('finalReleaseReview' not in review, 'Tool review must not impersonate final production review')
need(not review['decision']['releaseApproved'] and review['decision']['finalActualProductionReviewRequired'], 'Wrong acceptance scope')
report = (HERE / 'REPORT.md').read_text('utf-8')
need('pass_tool_candidate_only' in report and 'SR-TOOLS-001' in report and 'SR-TOOLS-002' in report, 'Wrong report identity')
schema = read(HERE / 'FINAL-PRODUCTION-REVIEW.schema.json')
need(set(schema['required']) == {'status', 'finalReleaseReview', 'revision', 'standards', 'spec', 'tools', 'inputs', 'productionVerificationSha256', 'artifacts'}, 'Final production schema fields differ')
for definition in schema['$defs'].values():
    if 'pattern' in definition:
        re.compile(definition['pattern'])
re.compile(schema['$defs']['hashMap']['propertyNames']['pattern'])
result = {'status': 'PASS-final-read-only-review-consistency', 'sourceSnapshotsRechecked': snapshots,
          'sourceSealsRechecked': len(source_seals), 'productionInputsRechecked': len(baseline),
          'candidateManifestSha256': FIXED, 'reviewStatus': review['status'], 'blockingFindings': 0,
          'pythonReviewASTs': len(scripts), 'reviewJsonsParsed': len(json_files),
          'candidateEntryExecuted': False, 'productionApplied': False,
          'runtimeVerified': False, 'srRecoveryProven': False}
save('FINAL-CHECK-2.json', result)
print(json.dumps(result))
