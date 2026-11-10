"""Apply exact health sources only after the sealed candidate's independent review passes."""
from pathlib import Path
import argparse
import hashlib
import json
import shutil
import sys

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[1]
sys.path.insert(0, str(ROOT / 'scripts'))
from reverify_release import inventory
from release_contract import read_json, require, sha, located

parser = argparse.ArgumentParser()
parser.add_argument('--review', required=True, help='Project-relative immutable final candidate review')
args = parser.parse_args()
require(not (HERE / 'RECEPTION.json').exists(), 'Preserve previous application receipt')
received = read_json(HERE / 'CANDIDATE-RECEPTION.json')
review_path = located(args.review)
review = read_json(review_path)
require(review['status'] == 'passed', 'Independent review has not passed')
for axis in ('standards', 'spec'):
    result = review[axis]
    require(result['status'] == 'passed' and result['findingCount'] == 0 and result['findings'] == [],
            'Independent review has open ' + axis + ' findings')
require(review['candidateInputSetSha256'] == received['candidateInputSetSha256']
        and review['candidateSealSha256'] == received['candidateSealSha256'], 'Review binds another candidate')
candidate = ROOT / 'patches/lyrics-health-diagnostics-20261110'
require(sha(candidate / 'RECEIPT.json') == received['candidateReceiptSha256']
        and sha(candidate / 'SHA256.json') == received['candidateSealSha256'], 'Candidate binding changed')
seal = read_json(candidate / 'SHA256.json')['files']
actual = {p.relative_to(candidate).as_posix() for p in candidate.rglob('*')
          if p.is_file() and p.name != 'SHA256.json'}
require(actual == set(seal), 'Candidate seal membership changed')
for relative, row in seal.items():
    path = candidate / relative
    require(sha(path) == row['sha256'] and path.stat().st_size == row['bytes'], 'Candidate changed: ' + relative)
final = read_json(candidate / 'FINAL-INPUTS.json')
derived = []
for path in sorted((candidate / 'java').rglob('*.java')):
    relative = path.relative_to(candidate / 'java').as_posix()
    require(sha(path) == final['compiledJava'][relative]['sha256'], 'Sealed Java differs from final inputs')
    target = 'target/java/' + relative
    derived.append(dict(target=target, source=path.relative_to(ROOT).as_posix(),
                        beforeSha256=received['inputs'].get(target), afterSha256=sha(path)))
require(len(derived) == 9, 'Expected exactly nine candidate Java sources')
target = 'scripts/export_lyric_health.py'
path = candidate / target
require(sha(path) == final['scripts'][target], 'Sealed exporter differs from final inputs')
derived.append(dict(target=target, source=path.relative_to(ROOT).as_posix(),
                    beforeSha256=None, afterSha256=sha(path)))
require(received['targets'] == derived, 'Reception target list differs from the sealed candidate')
current = inventory()
require(current == received['inputs'], 'Production changed since candidate reception')
plan = read_json(ROOT / 'metadata/release-plan.json')
require(not plan['reviewed'] and plan['enhancementRevision'] == 'V2.0.16', 'Wrong release preparation state')
for row in received['targets']:
    require(sha(located(row['source'])) == row['afterSha256'], 'Candidate target changed')
    require(current.get(row['target']) == row['beforeSha256'], 'Target preimage changed')
    require(row['beforeSha256'] is not None or not (ROOT / row['target']).exists(), 'New target already exists')
# All validation precedes writes. Preserve exact preimages before applying a target.
for relative in [*[row['target'] for row in received['targets'] if row['beforeSha256'] is not None],
                 'metadata/release-plan.json', 'metadata/aep.json']:
    destination = HERE / 'before' / relative
    require(not destination.exists(), 'Preimage already exists: ' + relative)
    destination.parent.mkdir(parents=True, exist_ok=True)
    shutil.copyfile(ROOT / relative, destination)
(HERE / 'INPUTS-BEFORE.json').write_text(json.dumps(current, indent=2) + '\n', encoding='utf-8')
for row in received['targets']:
    destination = ROOT / row['target']
    destination.parent.mkdir(parents=True, exist_ok=True)
    shutil.copyfile(ROOT / row['source'], destination)
    require(sha(destination) == row['afterSha256'], 'Source copy failed')
result = dict(status='sources-applied-generation-pending', targets=received['targets'],
              candidateReceptionSha256=sha(HERE / 'CANDIDATE-RECEPTION.json'),
              independentReview=dict(path=args.review, sha256=sha(review_path)),
              reviewApprovedRelease=False, deviceOperations=0)
(HERE / 'RECEPTION.json').write_text(json.dumps(result, ensure_ascii=False, indent=2) + '\n', encoding='utf-8')
print(json.dumps(dict(status=result['status'], appliedTargets=len(result['targets']))))
