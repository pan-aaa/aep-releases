"""Future separate final-review approval/freeze gate with fixed report bindings."""
import argparse
import hashlib
import json
import subprocess
from common import (HERE, ROOT, RUN, REVISION, PINS, environment, check_candidate, check_sources,
                    require, sha, load, located, relative, inventory, check_changes,
                    check_feature_generation, check_historical_hosts, verify_versions, save_new,
                    reception, check_generation, production_core_artifacts, merge_evidence, bind_evidence)


def final_review(review, receipt, core):
    require(review['status'] == 'passed' and review['finalReleaseReview'] is True
            and review['revision'] == REVISION, 'Not a final V219 production review')
    for axis in ('standards', 'spec', 'tools'):
        result = review[axis]
        require(result['status'] == 'passed' and result['findingCount'] == 0 and result['findings'] == [],
                'Open final ' + axis + ' findings')
    require(review['inputs'] == receipt['inputs'], 'Final review inputs differ from finalized inputs')
    require(review['productionVerificationSha256'] == core[relative(RUN / 'production-verification.json')],
            'Final review binds another production result')
    artifacts = review['artifacts']
    require(isinstance(artifacts, dict) and artifacts, 'Final review artifacts must be nonempty')
    require(set(core) <= set(artifacts), 'Final review omitted mandatory core artifacts')
    require(not set(artifacts) & receipt['inputs'].keys(), 'Mutable production in immutable review artifacts')
    checked = {}
    merge_evidence(checked, core)
    merge_evidence(checked, artifacts)
    bind_evidence(checked)
    return artifacts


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
        require(isinstance(frozen['evidence'], dict) and frozen['evidence'], 'Frozen evidence missing')
        bind_evidence(frozen['evidence'])
    else:
        require(not destination.exists(), 'Preserve the existing freeze')

    # All three modes replay the same finalized report/actual-input chain before returning or writing.
    receipt = load(RUN / 'production-verification.json')
    received = reception(args.candidate_sha256)
    require(receipt['status'] == 'passed' and receipt['revision'] == REVISION
            and receipt['srRoutingDiagnosticsIncluded'] and receipt['srPositionDiagnosticsIncluded']
            and receipt['candidateToolManifestSha256'] == args.candidate_sha256
            and not receipt['reviewedReleaseApproved'] and not receipt['fullBuildStarted']
            and not receipt['runtimeVerified'] and not receipt['srRecoveryProven'], 'Wrong production verification')
    core = production_core_artifacts(receipt)
    generated_path = located(receipt['featureGeneration']['report'])
    check_generation(generated_path, received)
    plan_path = ROOT / 'metadata/release-plan.json'
    plan = load(plan_path)
    require(plan['enhancementRevision'] == REVISION and plan['previousRecord'] == PINS['previousRecord'], 'Wrong plan/history')
    require(plan['featureGeneration'] == receipt['featureGeneration'], 'Plan/finalized generation binding differs')
    history = load(located(plan['previousRecord']['path']))
    require(sha(located(plan['previousRecord']['path'])) == plan['previousRecord']['sha256'], 'Historical record changed')
    check_changes(plan, history)
    check_feature_generation(plan)
    check_historical_hosts(plan)
    verify_versions(plan, load(ROOT / 'metadata/aep.json'))
    if args.approve:
        require(args.review and not approval_path.exists() and not plan['reviewed'], 'Missing final review or already approved')
        review_path = located(args.review)
        review_reference = {'path': args.review, 'sha256': sha(review_path)}
        review = load(review_path)
        final_review(review, receipt, core)
        current = inventory()
        require(current == review['inputs'] == receipt['inputs'], 'Final reviewed production drift')
        bind_evidence(core)
        require(sha(review_path) == review_reference['sha256'], 'Final review changed during validation')
        plan['reviewed'] = True
        ending = '\r\n' if b'\r\n' in plan_path.read_bytes() else '\n'
        require(inventory() == current, 'Production changed during review validation')
        plan_path.write_bytes((json.dumps(plan, ensure_ascii=False, indent=2) + '\n').replace('\n', ending).encode('utf-8'))
        save_new(approval_path, {'status': 'passed', 'inputs': inventory(), 'independentReview': review,
                                'independentReviewReceipt': review_reference,
                                'productionVerificationSha256': core[relative(RUN / 'production-verification.json')],
                                'coreArtifacts': core, 'candidateToolManifestSha256': args.candidate_sha256,
                                'runtimeVerified': False, 'deviceDeploymentApproved': False})
        print(json.dumps({'status': 'approved-final-integration', 'approvalSha256': sha(approval_path)}))
        return

    require(not args.review, 'Freeze/check uses the fixed approved final review')
    approval = load(approval_path)
    require(plan['reviewed'] and approval['status'] == 'passed' and inventory() == approval['inputs'], 'Approved inputs changed')
    require(approval['candidateToolManifestSha256'] == args.candidate_sha256
            and approval['coreArtifacts'] == core
            and approval['productionVerificationSha256'] == core[relative(RUN / 'production-verification.json')],
            'Approved core report bindings changed')
    review_reference = approval['independentReviewReceipt']
    require(sha(located(review_reference['path'])) == review_reference['sha256'], 'Final review changed')
    review = load(located(review_reference['path']))
    require(review == approval['independentReview'], 'Approved embedded review differs from actual fixed review')
    artifacts = final_review(review, receipt, core)
    approved_evidence = {relative(approval_path): sha(approval_path), review_reference['path']: review_reference['sha256']}
    if args.check:
        require(frozen['inputs'] == approval['inputs'] and frozen['coreArtifacts'] == core
                and frozen['independentReviewReceipt'] == review_reference, 'Frozen core/review bindings changed')
        required = {}
        merge_evidence(required, core)
        merge_evidence(required, artifacts)
        merge_evidence(required, approved_evidence)
        require(set(required) <= set(frozen['evidence']), 'Freeze omitted fixed mandatory evidence')
        merge_evidence(required, frozen['evidence'])
        bind_evidence(required)
        require(inventory() == frozen['inputs'], 'Frozen production drift during check')
        print(json.dumps({'status': 'passed', 'freeze': relative(destination), 'sha256': sha(destination)}))
        return

    # Observed current files cannot replace any finalize-, approval- or independent-review-bound digest.
    evidence = {}
    merge_evidence(evidence, core)
    merge_evidence(evidence, artifacts)
    merge_evidence(evidence, approved_evidence)
    merge_evidence(evidence, PINS['readPins'])
    merge_evidence(evidence, PINS['sourceSeals'])
    for path in sorted(HERE.rglob('*')):
        if path.is_file():
            merge_evidence(evidence, {relative(path): sha(path)})
    logging_reference = plan['loggingGeneration']
    merge_evidence(evidence, {logging_reference['directory'] + '/report.json': logging_reference['reportSha256']})
    bind_evidence(evidence)
    current = inventory()
    frozen = {'frozen': True, 'revision': REVISION, 'project': str(ROOT),
              'sourceCommit': subprocess.check_output(['git', 'rev-parse', 'HEAD'], cwd=ROOT, text=True).strip(),
              'inputs': current, 'inputSetSha256': hashlib.sha256(json.dumps(current, sort_keys=True, separators=(',', ':')).encode()).hexdigest(),
              'evidence': evidence, 'coreArtifacts': core, 'independentReviewReceipt': review_reference,
              'candidateToolManifestSha256': args.candidate_sha256,
              'buildOwnerThread': '01a1b52c-b023-7ea1-a393-445e36c96569',
              'sourceFollowIncluded': True, 'pauseRetentionIncluded': True, 'coverOrderingIncluded': True,
              'srDiagnosticsIncluded': True, 'srPositionDiagnosticsIncluded': True, 'srRoutingDiagnosticsIncluded': True,
              'srRepairIncluded': False, 'strictNativeComplete': False, 'runtimeVerified': False,
              'fullBuildStarted': False, 'deviceDeploymentApproved': False,
              'rule': 'Exact independently reviewed release inputs only; no runtime or device acceptance implied.'}
    bind_evidence(evidence)
    require(inventory() == current == approval['inputs'], 'Production drift during freeze')
    save_new(destination, frozen)
    print(json.dumps({'status': 'frozen', 'freeze': relative(destination), 'sha256': sha(destination), 'inputs': len(current)}))


if __name__ == '__main__':
    main()
