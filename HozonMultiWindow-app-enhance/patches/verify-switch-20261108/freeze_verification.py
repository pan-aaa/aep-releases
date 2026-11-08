"""Create/check a new verification freeze; never overwrite the original release freeze."""
from pathlib import Path
import argparse
import hashlib
import json
import sys

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[1]
sys.path.insert(0, str(ROOT / 'scripts'))
from release_contract import read_json, require, sha
from reverify_release import ALLOWED, BASE_FREEZE, BASE_FREEZE_SHA, inventory, tree_digest, validate

parser = argparse.ArgumentParser()
parser.add_argument('--check', action='store_true')
args = parser.parse_args()
path = HERE / 'VERIFICATION-FREEZE.json'
audit = ROOT / '.work/release-20261108T154033959'
if not args.check:
    require(not path.exists(), 'Verification freeze exists; do not overwrite')
    old = read_json(ROOT / BASE_FREEZE)
    current = inventory()
    changed = {p for p in old['inputs'].keys() | current.keys() if old['inputs'].get(p) != current.get(p)}
    require(changed == ALLOWED, 'Unexpected production change')
    review = read_json(HERE / 'review.json')
    require(review['status'] == 'passed' and review['productionHashes'] == {p: current[p] for p in sorted(ALLOWED)}, 'Review is stale')
    checks = read_json(ROOT / '.work/verify-switch-20261108/report.json')
    require(checks['status'] == 'passed' and checks['candidateNormalizer'] == sha(HERE / 'normalized.py'), 'Actual check is stale')
    report_paths = ['.work/verify-switch-20261108/report.json', '.work/verify-switch-20261108/inspect.stdout.txt',
                    '.work/verify-switch-20261108/full-extraction-survey.json', '.work/verify-switch-20261108/survey-explanation.json']
    evidence = {p.relative_to(ROOT).as_posix(): sha(p) for p in sorted(HERE.iterdir()) if p.is_file()}
    evidence.update({p: sha(ROOT / p) for p in report_paths})
    record = {'schemaVersion': 1, 'frozen': True, 'scope': 'verification-only', 'revision': 'V2.0.8',
              'baseFreeze': {'path': BASE_FREEZE, 'sha256': BASE_FREEZE_SHA}, 'originalAudit': audit.relative_to(ROOT).as_posix(),
              'originalAuditTree': tree_digest(audit), 'buildId': read_json(audit / 'invocation.json')['buildId'],
              'originalEntryExitCode': 1, 'artifacts': read_json(audit / 'build-result.json')['artifacts'],
              'changes': {p: {'beforeSha256': old['inputs'].get(p), 'afterSha256': current[p]} for p in sorted(ALLOWED)},
              'inputs': current, 'inputSetSha256': hashlib.sha256(json.dumps(current, sort_keys=True, separators=(',', ':')).encode()).hexdigest(),
              'evidence': evidence, 'newBuildStarted': False, 'runtimeVerified': False,
              'rule': 'Original audit/FREEZE/artifacts retained. Only the original release owner resumes full final verification in a fresh audit directory.'}
    with path.open('x', encoding='utf-8') as output:
        json.dump(record, output, ensure_ascii=False, indent=2)
        output.write('\n')
_, receipt, _, _ = validate(audit, path, 'metadata/release-plan.json')
print(json.dumps({'status': 'passed', 'freeze': str(path), 'freezeSha256': sha(path),
                  'inputCount': len(receipt['inputs']), 'inputSetSha256': receipt['inputSetSha256']}, ensure_ascii=False))
