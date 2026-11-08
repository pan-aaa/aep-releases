"""Approve the independently reviewed V2.0.9 repair and freeze its sole build inputs."""
from pathlib import Path
import argparse
import hashlib
import json
import sys

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[1]
sys.path.insert(0, str(ROOT / 'scripts'))
from release_contract import require, sha, read_json, load_plan, check_changes, check_feature_generation, check_historical_hosts, verify_versions
from reverify_release import inventory

parser = argparse.ArgumentParser()
parser.add_argument('--check', action='store_true')
args = parser.parse_args()
destination = HERE / 'FREEZE.json'

if args.check:
    frozen = read_json(destination)
    require(frozen['frozen'] and frozen['revision'] == 'V2.0.9', 'Unexpected freeze')
    require(inventory() == frozen['inputs'], 'Frozen inputs changed')
    for path, expected in frozen['evidence'].items():
        require(sha(ROOT / path) == expected, 'Frozen evidence changed: ' + path)
    for path, expected in frozen['externalEvidence'].items():
        require(sha(Path(path)) == expected, 'Independent evidence changed')
else:
    require(not destination.exists(), 'Preserve existing freeze')
    review = ROOT.parent / 'specs/enhancement-roadmap/parallel-20261107/verification/car1-imported-parked-20261108/visible-candidate-review/CHECKPOINT.md'
    text = review.read_text(encoding='utf-8')
    require('指定范围静态审查通过，未发现已确认的发行阻塞' in text, 'Independent review not passed')
    candidate = read_json(HERE / 'candidate.json')
    for item in candidate['files']:
        require(item['candidateSha256'] in text and sha(ROOT / item['source']) == item['candidateSha256'], 'Independent reviewed source drift')
    receipt = read_json(HERE / 'production-verification.json')
    require(receipt['status'] == 'passed' and receipt['classCount'] == 62, 'Production generation not passed')
    current = inventory()
    previous = read_json(HERE / 'THAW.json')['inputsBefore']
    expected = receipt['changedProductionFiles']
    actual = {p for p in previous.keys() | current.keys() if previous.get(p) != current.get(p)}
    require(actual == set(expected) and all(current[p] == info['afterSha256'] for p, info in expected.items()), 'Integration receipt is stale')
    plan_path, plan, baseline = load_plan(ready=False)
    require(plan['reviewed'] is False and plan['enhancementRevision'] == 'V2.0.9', 'Unexpected approval state')
    check_changes(plan, baseline)
    check_feature_generation(plan)
    check_historical_hosts(plan)
    verify_versions(plan, read_json(ROOT / 'metadata/aep.json'))
    approval = {'status': 'passed', 'scope': 'Two-source overlay visibility repair',
        'independentReview': {'path': str(review), 'sha256': sha(review)},
        'sourceHashes': {i['source']: i['candidateSha256'] for i in candidate['files']},
        'generation': plan['featureGeneration'], 'runtimeVerified': False}
    (HERE / 'REVIEW-RECEIPT.json').write_text(json.dumps(approval, ensure_ascii=False, indent=2) + '\n', encoding='utf-8')
    plan['reviewed'] = True
    plan_path.write_text(json.dumps(plan, ensure_ascii=False, indent=2) + '\n', encoding='utf-8')
    values = inventory()
    evidence = {p.relative_to(ROOT).as_posix(): sha(p) for p in HERE.rglob('*')
                if p.is_file() and not any(x.startswith('compile-') for x in p.relative_to(HERE).parts)}
    evidence[plan['featureGeneration']['report']] = plan['featureGeneration']['sha256']
    frozen = {'frozen': True, 'revision': 'V2.0.9', 'profile': 'historical', 'project': str(ROOT),
        'inputs': values, 'inputSetSha256': hashlib.sha256(json.dumps(values, sort_keys=True, separators=(',', ':')).encode()).hexdigest(),
        'evidence': evidence, 'externalEvidence': {str(review): sha(review)},
        'buildOwnerThread': '01a1b52c-b023-7ea1-a393-445e36c96569', 'fullBuildStarted': False,
        'sourcePickerIncluded': False, 'strictNativeComplete': False, 'runtime': 'unverified',
        'rule': 'No production or frozen evidence writes until sole build finishes or coordinator explicitly thaws. Preserve 1540 artifacts and both audit terminals.'}
    with destination.open('x', encoding='utf-8') as output:
        json.dump(frozen, output, ensure_ascii=False, indent=2)
        output.write('\n')
print(json.dumps({'status': 'passed' if args.check else 'frozen', 'freeze': str(destination),
    'freezeSha256': sha(destination), 'inputSetSha256': frozen['inputSetSha256'], 'inputCount': len(frozen['inputs'])}))
