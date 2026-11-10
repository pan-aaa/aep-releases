"""Future separate final-review approval/freeze gate; never builds or deploys."""
import argparse
import hashlib
import json
import subprocess
from common import (HERE, ROOT, RUN, REVISION, PINS, environment, check_candidate, check_sources,
                    require, sha, load, located, relative, inventory, check_changes,
                    check_feature_generation, check_historical_hosts, verify_versions, save_new,
                    reception, check_generation)


def bind(rows):
    for name, value in rows.items():
        require(sha(located(name)) == value, 'Immutable evidence changed: ' + name)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    modes = parser.add_mutually_exclusive_group(required=True)
    modes.add_argument('--approve', action='store_true')
    modes.add_argument('--freeze', action='store_true')
    modes.add_argument('--check', action='store_true')
    parser.add_argument('--review')
    parser.add_argument('--candidate-sha256', required=True)
    args = parser.parse_args()
    environment()
    check_candidate(args.candidate_sha256)
    check_sources()
    destination, approval_path = RUN / 'FREEZE.json', RUN / 'REVIEW-RECEIPT.json'
    if args.check:
        require(not args.review, 'Check uses the fixed final review')
        frozen = load(destination)
        require(frozen['frozen'] and frozen['revision'] == REVISION and frozen['srRoutingDiagnosticsIncluded']
                and frozen['srPositionDiagnosticsIncluded'] and not frozen['srRepairIncluded'], 'Wrong freeze scope')
        require(frozen['candidateToolManifestSha256'] == args.candidate_sha256, 'Freeze binds another tool candidate')
        require(inventory() == frozen['inputs'], 'Frozen production changed')
        bind(frozen['evidence'])
        print(json.dumps({'status': 'passed', 'freeze': relative(destination), 'sha256': sha(destination)}))
        return
    require(not destination.exists(), 'Preserve the existing freeze')
    receipt = load(RUN / 'production-verification.json')
    received = reception(args.candidate_sha256)
    require(receipt['status'] == 'passed' and receipt['revision'] == REVISION
            and receipt['srRoutingDiagnosticsIncluded'] and receipt['srPositionDiagnosticsIncluded']
            and not receipt['reviewedReleaseApproved'] and not receipt['fullBuildStarted']
            and not receipt['runtimeVerified'] and not receipt['srRecoveryProven'], 'Wrong production verification')
    require(sha(RUN / 'RECEPTION.json') == receipt['receptionSha256'], 'Applied reception changed')
    generated_path = located(receipt['featureGeneration']['report'])
    require(sha(generated_path) == receipt['featureGeneration']['sha256'], 'Final generation changed')
    check_generation(generated_path, received)
    plan_path = ROOT / 'metadata/release-plan.json'
    plan = load(plan_path)
    require(plan['enhancementRevision'] == REVISION and plan['previousRecord'] == PINS['previousRecord'], 'Wrong plan/history')
    history = load(located(plan['previousRecord']['path']))
    require(sha(located(plan['previousRecord']['path'])) == plan['previousRecord']['sha256'], 'Historical record changed')
    check_changes(plan, history)
    check_feature_generation(plan)
    check_historical_hosts(plan)
    verify_versions(plan, load(ROOT / 'metadata/aep.json'))
    if args.approve:
        require(args.review and not approval_path.exists() and not plan['reviewed'], 'Missing final review or already approved')
        review_path = located(args.review)
        review = load(review_path)
        require(review['status'] == 'passed' and review['finalReleaseReview'] is True
                and review['revision'] == REVISION, 'Not a final V219 production review')
        for axis in ('standards', 'spec', 'tools'):
            result = review[axis]
            require(result['status'] == 'passed' and result['findingCount'] == 0 and result['findings'] == [],
                    'Open final ' + axis + ' findings')
        current = inventory()
        require(current == review['inputs'] == receipt['inputs'], 'Final reviewed production drift')
        require(review['productionVerificationSha256'] == sha(RUN / 'production-verification.json'),
                'Final review binds another production result')
        require(not set(review['artifacts']) & current.keys(), 'Mutable production in immutable review artifacts')
        bind(review['artifacts'])
        plan['reviewed'] = True
        ending = '\r\n' if b'\r\n' in plan_path.read_bytes() else '\n'
        require(inventory() == current, 'Production changed during review validation')
        plan_path.write_bytes((json.dumps(plan, ensure_ascii=False, indent=2) + '\n').replace('\n', ending).encode('utf-8'))
        save_new(approval_path, {'status': 'passed', 'inputs': inventory(), 'independentReview': review,
                                'independentReviewReceipt': {'path': args.review, 'sha256': sha(review_path)},
                                'productionVerificationSha256': sha(RUN / 'production-verification.json'),
                                'runtimeVerified': False, 'deviceDeploymentApproved': False})
        print(json.dumps({'status': 'approved-final-integration', 'approvalSha256': sha(approval_path)}))
        return
    require(not args.review, 'Freeze uses the fixed approved final review')
    approval = load(approval_path)
    require(plan['reviewed'] and approval['status'] == 'passed' and inventory() == approval['inputs'], 'Approved inputs changed')
    require(sha(RUN / 'production-verification.json') == approval['productionVerificationSha256'], 'Production result changed')
    review = approval['independentReviewReceipt']
    require(sha(located(review['path'])) == review['sha256'], 'Final review changed')
    bind(approval['independentReview']['artifacts'])
    evidence = {relative(p): sha(p) for p in sorted(HERE.rglob('*')) if p.is_file()}
    evidence.update(PINS['readPins'])
    evidence.update(PINS['sourceSeals'])
    evidence.update(approval['independentReview']['artifacts'])
    evidence[review['path']] = review['sha256']
    for name in (plan['featureGeneration']['report'], plan['loggingGeneration']['directory'] + '/report.json',
                 receipt['combinedVerification']['report']):
        evidence[name] = sha(located(name))
    current = inventory()
    frozen = {'frozen': True, 'revision': REVISION, 'project': str(ROOT),
              'sourceCommit': subprocess.check_output(['git', 'rev-parse', 'HEAD'], cwd=ROOT, text=True).strip(),
              'inputs': current, 'inputSetSha256': hashlib.sha256(json.dumps(current, sort_keys=True, separators=(',', ':')).encode()).hexdigest(),
              'evidence': evidence, 'candidateToolManifestSha256': args.candidate_sha256,
              'buildOwnerThread': '01a1b52c-b023-7ea1-a393-445e36c96569',
              'sourceFollowIncluded': True, 'pauseRetentionIncluded': True, 'coverOrderingIncluded': True,
              'srDiagnosticsIncluded': True, 'srPositionDiagnosticsIncluded': True, 'srRoutingDiagnosticsIncluded': True,
              'srRepairIncluded': False, 'strictNativeComplete': False, 'runtimeVerified': False,
              'fullBuildStarted': False, 'deviceDeploymentApproved': False,
              'rule': 'Exact independently reviewed release inputs only; no runtime or device acceptance implied.'}
    require(inventory() == current, 'Production drift during freeze')
    save_new(destination, frozen)
    print(json.dumps({'status': 'frozen', 'freeze': relative(destination), 'sha256': sha(destination), 'inputs': len(current)}))


if __name__ == '__main__':
    main()
