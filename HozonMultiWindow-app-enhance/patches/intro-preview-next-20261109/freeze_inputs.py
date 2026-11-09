"""Approve, freeze or check the reviewed V215 first lyric preview with timed blank and external routes; never build or access a device."""
from pathlib import Path
import argparse
import hashlib
import json
import subprocess
import sys

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[1]
sys.path.insert(0, str(ROOT / 'scripts'))
from release_contract import (read_json, sha, require, load_plan, check_changes,
    check_feature_generation, check_historical_hosts, verify_versions)
from reverify_release import inventory

parser = argparse.ArgumentParser()
group = parser.add_mutually_exclusive_group(required=True)
group.add_argument('--approve', action='store_true')
group.add_argument('--freeze', action='store_true')
group.add_argument('--check', action='store_true')
args = parser.parse_args()
destination = HERE / 'FREEZE.json'
if args.check:
    frozen = read_json(destination)
    require(frozen['frozen'] and frozen['revision'] == 'V2.0.15' and frozen['actualSourceDirectoryIncluded'], 'Wrong freeze')
    require(inventory() == frozen['inputs'], 'Frozen production changed')
    for path, expected in frozen['evidence'].items():
        require(sha(ROOT / path) == expected, 'Frozen evidence changed: ' + path)
else:
    require(not destination.exists(), 'Preserve existing freeze')
    receipt = read_json(HERE / 'production-verification.json')
    require(receipt['status'] == 'passed' and not receipt['runtimeVerified']
        and not receipt['fullBuildStarted'], 'Wrong verification scope')
    generated = read_json(ROOT / receipt['featureGeneration']['report'])
    require(receipt['featureClasses'] == len(generated['dexClasses']) == 94, 'Unexpected closure')
    plan_path, plan, history = load_plan(ready=False)
    require(plan['enhancementRevision'] == 'V2.0.15', 'Wrong revision')
    check_changes(plan, history)
    check_feature_generation(plan)
    check_historical_hosts(plan)
    verify_versions(plan, read_json(ROOT / 'metadata/aep.json'))
    approval_path = HERE / 'REVIEW-RECEIPT.json'
    if args.approve:
        require(plan['reviewed'] is False and not approval_path.exists(), 'Already approved')
        independent = read_json(ROOT / 'patches/intro-preview-next-review-20261109/REVIEW.json')
        require(independent['status'] == 'passed', 'Independent review missing')
        require(independent['standards']['findingCount'] == 0 and independent['spec']['findingCount'] == 0, 'Open review findings')
        current = inventory()
        require(current == independent['inputs'] == receipt['inputs'], 'Reviewed production changed')
        require(not set(independent['artifacts']) & current.keys(), 'Mutable production duplicated in immutable artifacts')
        for path, expected in independent['artifacts'].items():
            require(sha(ROOT / path) == expected, 'Review evidence changed: ' + path)
        plan['reviewed'] = True
        ending = '\r\n' if b'\r\n' in plan_path.read_bytes() else '\n'
        plan_path.write_bytes((json.dumps(plan, ensure_ascii=False, indent=2) + '\n').replace('\n', ending).encode('utf-8'))
        approval = {'status': 'passed', 'independentReview': independent, 'inputs': inventory(),
            'review': {'path': (HERE / 'REVIEW-FOLLOWUP.md').relative_to(ROOT).as_posix(), 'sha256': sha(HERE / 'REVIEW-FOLLOWUP.md')},
            'productionVerificationSha256': sha(HERE / 'production-verification.json'),
            'independentReviewReceipt': {'path': 'patches/intro-preview-next-review-20261109/REVIEW.json', 'sha256': sha(ROOT / 'patches/intro-preview-next-review-20261109/REVIEW.json')},
            'runtimeVerified': False, 'unitTestsRun': False}
        approval_path.write_text(json.dumps(approval, ensure_ascii=False, indent=2) + '\n', encoding='utf-8')
        print(json.dumps({'status': 'approved', 'planSha256': sha(plan_path), 'approvalSha256': sha(approval_path)}))
        sys.exit(0)
    approval = read_json(approval_path)
    require(plan['reviewed'] is True and approval['status'] == 'passed', 'Not approved')
    require(inventory() == approval['inputs'], 'Approved inputs changed')
    require(sha(ROOT / approval['review']['path']) == approval['review']['sha256'], 'Review changed')
    require(sha(HERE / 'production-verification.json') == approval['productionVerificationSha256'], 'Production verification changed')
    evidence = {p.relative_to(ROOT).as_posix(): sha(p) for p in sorted(HERE.rglob('*')) if p.is_file()}
    for path, expected in approval['independentReview']['artifacts'].items():
        require(sha(ROOT / path) == expected, 'Independent evidence changed: ' + path)
        evidence[path] = expected
    for path in [plan['featureGeneration']['report'], plan['loggingGeneration']['directory'] + '/report.json',
                 receipt['combinedVerification']['report']]:
        evidence[path] = sha(ROOT / path)
    review_binding = approval['independentReviewReceipt']
    require(sha(ROOT / review_binding['path']) == review_binding['sha256'], 'Independent review receipt changed')
    evidence[review_binding['path']] = review_binding['sha256']
    values = inventory()
    frozen = {'frozen': True, 'revision': 'V2.0.15', 'project': str(ROOT),
        'sourceCommit': subprocess.check_output(['git', 'rev-parse', 'HEAD'], cwd=ROOT, text=True).strip(),
        'inputs': values, 'inputSetSha256': hashlib.sha256(json.dumps(values, sort_keys=True, separators=(',', ':')).encode()).hexdigest(),
        'evidence': evidence, 'buildOwnerThread': '01a1b52c-b023-7ea1-a393-445e36c96569',
        'actualSourceDirectoryIncluded': True, 'lyricUiRepairIncluded': True, 'receiverLifecycleIncluded': True,
        'introWaitingStatusIncluded': True, 'detailedFailureReasonsIncluded': True,
        'firstSentencePreviewIncluded': True, 'leadingTimedRestPreviewIncluded': True, 'externalPreviewRouteIncluded': True,
        'strictNativeComplete': False, 'thirdPartyFullLyricsComplete': False,
        'runtimeVerified': False, 'fullBuildStarted': False,
        'rule': 'No production or frozen evidence writes before sole build completes or explicit coordinator thaw.'}
    destination.write_text(json.dumps(frozen, ensure_ascii=False, indent=2) + '\n', encoding='utf-8')
print(json.dumps({'status': 'passed' if args.check else 'frozen', 'freeze': str(destination),
    'freezeSha256': sha(destination), 'inputSetSha256': frozen['inputSetSha256'], 'inputCount': len(frozen['inputs'])}))
