"""Apply the exact composite only after its full independent review passes."""
from pathlib import Path
import argparse
import json
import shutil
import subprocess
import sys

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[1]
BASE = ROOT / 'patches/lyrics-health-diagnostics-20261110'
REVISION = ROOT / 'patches/lyrics-health-r7-20261110-r1'
sys.path.insert(0, str(ROOT / 'scripts'))
from release_contract import read_json, require, sha, located
from reverify_release import inventory

parser = argparse.ArgumentParser()
parser.add_argument('--review', required=True)
args = parser.parse_args()
require(not (HERE / 'RECEPTION.json').exists(), 'Preserve previous application receipt')
received = read_json(HERE / 'CANDIDATE-RECEPTION.json')
review_path = located(args.review)
review = read_json(review_path)
require(review['status'] == 'passed', 'Composite independent review not passed')
for axis in ('standards', 'spec'):
    result = review['review'][axis]
    require(result['status'] == 'passed' and result['findingCount'] == 0 and result['findings'] == [],
            'Open composite ' + axis + ' findings')
for key in ('candidateInputSetSha256', 'candidateBaseSealSha256', 'candidateRevisionSealSha256'):
    require(review[key] == received[key], 'Composite review binding differs: ' + key)
for directory in (BASE, REVISION):
    result = subprocess.run([sys.executable, '-X', 'utf8', '-B', str(directory / 'verify_seal.py')],
                            cwd=ROOT, capture_output=True)
    require(result.returncode == 0, 'Candidate seal failed: ' + str(directory))
require(sha(BASE / 'SHA256.json') == received['candidateBaseSealSha256']
        and sha(REVISION / 'SHA256.json') == received['candidateRevisionSealSha256']
        and sha(REVISION / 'RECEIPT.json') == received['revisionReceiptSha256']
        and sha(REVISION / 'COMPLETION.json') == received['revisionCompletionSha256'], 'Candidate binding drift')
baseline_row = received['productionBaselineReceipt']
require(sha(located(baseline_row['path'])) == baseline_row['sha256'], 'Baseline receipt changed')
baseline = read_json(located(baseline_row['path']))
final = read_json(REVISION / 'FINAL-INPUTS.json')
require(final['inputSetSha256'] == received['candidateInputSetSha256'], 'Composite manifest changed')
derived = []
for path in sorted((BASE / 'java').rglob('*.java')):
    relative = path.relative_to(BASE / 'java').as_posix()
    require(sha(path) == final['compiledJava'][relative]['sha256'], 'Java differs from composite')
    target = 'target/java/' + relative
    derived.append(dict(target=target, source=path.relative_to(ROOT).as_posix(),
                        beforeSha256=baseline['inputs'].get(target), afterSha256=sha(path)))
require(len(derived) == 9, 'Wrong Java target set')
target = 'scripts/export_lyric_health.py'
require(sha(REVISION / target) == final['scripts'][target], 'Exporter differs from composite')
derived.append(dict(target=target, source=(REVISION / target).relative_to(ROOT).as_posix(),
                    beforeSha256=None, afterSha256=sha(REVISION / target)))
require(derived == received['targets'], 'Reception is not the exact sealed ten targets')
current = inventory()
require(current == baseline['inputs'], 'Production changed since the reviewed stage')
plan = read_json(ROOT / 'metadata/release-plan.json')
require(not plan['reviewed'] and plan['enhancementRevision'] == 'V2.0.16', 'Wrong preparation state')
for row in derived:
    require(current.get(row['target']) == row['beforeSha256'], 'Production preimage differs')
    require(row['beforeSha256'] is not None or not (ROOT / row['target']).exists(), 'New target exists')
for relative in [*[row['target'] for row in derived if row['beforeSha256'] is not None],
                 'metadata/release-plan.json', 'metadata/aep.json']:
    require(not (HERE / 'before' / relative).exists(), 'Preimage already exists')
# Every guard precedes the first production write; preserve exact preimages.
for relative in [*[row['target'] for row in derived if row['beforeSha256'] is not None],
                 'metadata/release-plan.json', 'metadata/aep.json']:
    destination = HERE / 'before' / relative
    destination.parent.mkdir(parents=True, exist_ok=True)
    shutil.copyfile(ROOT / relative, destination)
(HERE / 'INPUTS-BEFORE.json').write_text(json.dumps(current, indent=2) + '\n', encoding='utf-8')
for row in derived:
    destination = ROOT / row['target']
    destination.parent.mkdir(parents=True, exist_ok=True)
    shutil.copyfile(located(row['source']), destination)
    require(sha(destination) == row['afterSha256'], 'Applied source differs')
result = dict(status='sources-applied-generation-pending', targets=derived,
              candidateReceptionSha256=sha(HERE / 'CANDIDATE-RECEPTION.json'),
              independentReview=dict(path=args.review, sha256=sha(review_path)),
              reviewApprovedRelease=False, deviceOperations=0)
(HERE / 'RECEPTION.json').write_text(json.dumps(result, ensure_ascii=False, indent=2) + '\n', encoding='utf-8')
print(json.dumps(dict(status=result['status'], appliedTargets=len(derived))))
