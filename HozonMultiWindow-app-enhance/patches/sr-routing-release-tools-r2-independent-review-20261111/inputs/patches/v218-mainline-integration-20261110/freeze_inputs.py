"""Approve/freeze the exact independently reviewed V218 production inputs."""
from pathlib import Path
import argparse
import hashlib
import json
import subprocess
import sys

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[1]
sys.dont_write_bytecode = True
sys.path.insert(0, str(ROOT / 'scripts'))
from reverify_release import inventory
from release_contract import (read_json, sha, require, located, load_plan, check_changes,
                              check_feature_generation, check_historical_hosts, verify_versions)

parser = argparse.ArgumentParser()
mode = parser.add_mutually_exclusive_group(required=True)
mode.add_argument('--approve', action='store_true')
mode.add_argument('--freeze', action='store_true')
mode.add_argument('--check', action='store_true')
parser.add_argument('--review')
args = parser.parse_args()
require(Path.cwd().resolve() == ROOT.resolve(), 'Run from actual mainline app root')
destination = HERE / 'FREEZE.json'
approval_path = HERE / 'REVIEW-RECEIPT.json'


def bind(artifacts):
    for relative, expected in artifacts.items():
        require(sha(located(relative)) == expected, 'Immutable evidence changed: ' + relative)


if args.check:
    require(not args.review, 'Check uses fixed review')
    frozen = read_json(destination)
    require(frozen['frozen'] and frozen['revision'] == 'V2.0.18'
            and frozen['sourceFollowIncluded'] and frozen['pauseRetentionIncluded']
            and frozen['srPositionDiagnosticsIncluded']
            and not frozen['srRepairIncluded'], 'Wrong freeze/scope')
    require(inventory() == frozen['inputs'], 'Frozen production changed')
    bind(frozen['evidence'])
else:
    require(not destination.exists(), 'Preserve existing freeze')
    receipt = read_json(HERE / 'production-verification.json')
    received = read_json(HERE / 'RECEPTION.json')
    require(receipt['status'] == 'passed' and receipt['revision'] == 'V2.0.18'
            and not receipt['runtimeVerified'] and not receipt['fullBuildStarted']
            and receipt['sourceFollowIncluded'] and receipt['pauseRetentionIncluded']
            and receipt['srPositionDiagnosticsIncluded']
            and not receipt['srRecoveryProven'], 'Wrong production verification')
    require(sha(HERE / 'RECEPTION.json') == receipt['receptionSha256'], 'Reception changed')
    generated_path = located(receipt['featureGeneration']['report'])
    generated = read_json(generated_path)
    expected = received['expectedGeneration']
    require(sha(generated_path) == receipt['featureGeneration']['sha256']
            and receipt['featureClasses'] == expected['classes'], 'Wrong final generation')
    require({x['path']: x['sha256'] for x in generated['sources']} == expected['sourceSha256']
            and {x['path']: x['sha256'] for x in generated['generated']} == expected['generatedSha256'],
            'Generation differs from reviewed exact closure')
    plan_path, plan, history = load_plan(ready=False)
    require(plan['enhancementRevision'] == 'V2.0.18', 'Wrong release revision')
    check_changes(plan, history)
    check_feature_generation(plan)
    check_historical_hosts(plan)
    verify_versions(plan, read_json(ROOT / 'metadata/aep.json'))
    if args.approve:
        require(args.review and not approval_path.exists() and not plan['reviewed'],
                'Already approved or missing final production review')
        review_path = located(args.review)
        independent = read_json(review_path)
        require(independent['status'] == 'passed' and independent['finalReleaseReview'] is True
                and independent['revision'] == 'V2.0.18', 'Not final V218 production review')
        for axis in ('standards', 'spec', 'tools'):
            result = independent[axis]
            require(result['status'] == 'passed' and result['findingCount'] == 0
                    and result['findings'] == [], 'Open final ' + axis + ' findings')
        current = inventory()
        require(current == independent['inputs'] == receipt['inputs'], 'Reviewed production drift')
        require(independent['productionVerificationSha256'] == sha(HERE / 'production-verification.json'),
                'Review binds another production result')
        require(not (set(independent['artifacts']) & current.keys()), 'Mutable production in review evidence')
        bind(independent['artifacts'])
        plan['reviewed'] = True
        ending = '\r\n' if b'\r\n' in plan_path.read_bytes() else '\n'
        plan_path.write_bytes((json.dumps(plan, ensure_ascii=False, indent=2) + '\n')
                              .replace('\n', ending).encode('utf-8'))
        approval = {'status': 'passed', 'inputs': inventory(), 'independentReview': independent,
                    'independentReviewReceipt': {'path': args.review, 'sha256': sha(review_path)},
                    'productionVerificationSha256': sha(HERE / 'production-verification.json'),
                    'runtimeVerified': False, 'deviceDeploymentApproved': False}
        approval_path.write_text(json.dumps(approval, ensure_ascii=False, indent=2) + '\n', encoding='utf-8')
        print(json.dumps({'status': 'approved-final-integration', 'approvalSha256': sha(approval_path)}))
        sys.exit(0)
    require(not args.review, 'Freeze uses fixed approved review')
    approval = read_json(approval_path)
    require(plan['reviewed'] and approval['status'] == 'passed'
            and inventory() == approval['inputs'], 'Approved inputs changed')
    require(sha(HERE / 'production-verification.json') == approval['productionVerificationSha256'],
            'Production verification changed')
    review = approval['independentReviewReceipt']
    require(sha(located(review['path'])) == review['sha256'], 'Final review changed')
    bind(approval['independentReview']['artifacts'])
    evidence = {p.relative_to(ROOT).as_posix(): sha(p) for p in sorted(HERE.rglob('*')) if p.is_file()}
    evidence.update(approval['independentReview']['artifacts'])
    evidence[review['path']] = review['sha256']
    for relative in (plan['featureGeneration']['report'], plan['loggingGeneration']['directory'] + '/report.json',
                     receipt['combinedVerification']['report']):
        evidence[relative] = sha(located(relative))
    values = inventory()
    frozen = {'frozen': True, 'revision': 'V2.0.18', 'project': str(ROOT),
              'sourceCommit': subprocess.check_output(['git', 'rev-parse', 'HEAD'], cwd=ROOT, text=True).strip(),
              'inputs': values,
              'inputSetSha256': hashlib.sha256(json.dumps(values, sort_keys=True, separators=(',', ':')).encode()).hexdigest(),
              'evidence': evidence, 'buildOwnerThread': '01a1b52c-b023-7ea1-a393-445e36c96569',
              'sourceFollowIncluded': True, 'pauseRetentionIncluded': True, 'coverOrderingIncluded': True,
              'srDiagnosticsIncluded': True, 'srPositionDiagnosticsIncluded': True,
              'srRepairIncluded': False, 'strictNativeComplete': False,
              'runtimeVerified': False, 'fullBuildStarted': False, 'deviceDeploymentApproved': False,
              'rule': 'Only this exact release input/evidence set is frozen; isolated development may continue.'}
    destination.write_text(json.dumps(frozen, ensure_ascii=False, indent=2) + '\n', encoding='utf-8')
print(json.dumps({'status': 'passed' if args.check else 'frozen', 'freeze': str(destination),
                  'freezeSha256': sha(destination), 'inputCount': len(frozen['inputs']),
                  'inputSetSha256': frozen['inputSetSha256']}))
