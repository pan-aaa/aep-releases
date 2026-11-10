"""Approve and freeze only the independently reviewed final V216 health integration."""
from pathlib import Path
import argparse
import hashlib
import json
import subprocess
import sys

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[1]
sys.path.insert(0, str(ROOT / 'scripts'))
from reverify_release import inventory
from release_contract import (read_json, sha, require, located, load_plan, check_changes,
                              check_feature_generation, check_historical_hosts, verify_versions)

parser = argparse.ArgumentParser()
mode = parser.add_mutually_exclusive_group(required=True)
mode.add_argument('--approve', action='store_true')
mode.add_argument('--freeze', action='store_true')
mode.add_argument('--check', action='store_true')
parser.add_argument('--review', help='Required for approval: final production review, not candidate review')
args = parser.parse_args()
destination = HERE / 'FREEZE.json'
approval_path = HERE / 'REVIEW-RECEIPT.json'


def bind_artifacts(artifacts):
    for relative, expected in artifacts.items():
        require(sha(located(relative)) == expected, 'Immutable review artifact changed: ' + relative)


if args.check:
    frozen = read_json(destination)
    require(frozen['frozen'] and frozen['revision'] == 'V2.0.16'
            and frozen['healthDiagnosticsIncluded'] and frozen['healthExporterR7Included'], 'Wrong freeze')
    require(inventory() == frozen['inputs'], 'Frozen production changed')
    bind_artifacts(frozen['evidence'])
else:
    require(not destination.exists(), 'Preserve previous freeze')
    receipt = read_json(HERE / 'production-verification.json')
    require(receipt['status'] == 'passed' and not receipt['runtimeVerified'] and not receipt['fullBuildStarted'],
            'Wrong production verification scope')
    generated_path = located(receipt['featureGeneration']['report'])
    generated = read_json(generated_path)
    require(sha(generated_path) == receipt['featureGeneration']['sha256']
            and receipt['featureClasses'] == len(generated['dexClasses']) == len(generated['generated']) == 101,
            'Wrong final health closure')
    plan_path, plan, history = load_plan(ready=False)
    require(plan['enhancementRevision'] == 'V2.0.16', 'Wrong revision')
    check_changes(plan, history)
    check_feature_generation(plan)
    check_historical_hosts(plan)
    verify_versions(plan, read_json(ROOT / 'metadata/aep.json'))
    if args.approve:
        require(args.review is not None and not approval_path.exists() and not plan['reviewed'], 'Already approved or missing review')
        review_path = located(args.review)
        independent = read_json(review_path)
        require(independent['status'] == 'passed' and independent['finalReleaseReview'] is True
                and independent['healthDiagnosticsIncluded'] is True
                and independent['healthExporterR7Included'] is True, 'Not a final health production review')
        for axis in ('standards', 'spec', 'tools'):
            result = independent[axis]
            require(result['status'] == 'passed' and result['findingCount'] == 0 and result['findings'] == [],
                    'Open final ' + axis + ' findings')
        current = inventory()
        require(current == independent['inputs'] == receipt['inputs'], 'Final reviewed inputs changed')
        require(independent['productionVerificationSha256'] == sha(HERE / 'production-verification.json'),
                'Review binds another production verification')
        require(not (set(independent['artifacts']) & current.keys()), 'Production cannot be immutable review evidence')
        bind_artifacts(independent['artifacts'])
        plan['reviewed'] = True
        ending = '\r\n' if b'\r\n' in plan_path.read_bytes() else '\n'
        plan_path.write_bytes((json.dumps(plan, ensure_ascii=False, indent=2)+'\n').replace('\n', ending).encode('utf-8'))
        approval = dict(status='passed', inputs=inventory(), independentReview=independent,
                        independentReviewReceipt=dict(path=args.review, sha256=sha(review_path)),
                        productionVerificationSha256=sha(HERE / 'production-verification.json'),
                        runtimeVerified=False, deviceDeploymentApproved=False)
        approval_path.write_text(json.dumps(approval, ensure_ascii=False, indent=2)+'\n', encoding='utf-8')
        print(json.dumps(dict(status='approved-final-health-integration', approvalSha256=sha(approval_path))))
        sys.exit(0)
    require(not args.review, 'Freeze uses the fixed approved review')
    approval = read_json(approval_path)
    require(plan['reviewed'] and approval['status'] == 'passed' and inventory() == approval['inputs'], 'Approved inputs changed')
    require(sha(HERE / 'production-verification.json') == approval['productionVerificationSha256'], 'Production receipt changed')
    review_binding = approval['independentReviewReceipt']
    require(sha(located(review_binding['path'])) == review_binding['sha256'], 'Final review receipt changed')
    bind_artifacts(approval['independentReview']['artifacts'])
    evidence = {p.relative_to(ROOT).as_posix(): sha(p) for p in sorted(HERE.rglob('*')) if p.is_file()}
    evidence.update(approval['independentReview']['artifacts'])
    evidence[review_binding['path']] = review_binding['sha256']
    for relative in (plan['featureGeneration']['report'], plan['loggingGeneration']['directory']+'/report.json',
                     receipt['combinedVerification']['report']):
        evidence[relative] = sha(located(relative))
    values = inventory()
    frozen = dict(frozen=True, revision='V2.0.16', project=str(ROOT),
                  sourceCommit=subprocess.check_output(['git','rev-parse','HEAD'],cwd=ROOT,text=True).strip(),
                  inputs=values, inputSetSha256=hashlib.sha256(json.dumps(values,sort_keys=True,separators=(',',':')).encode()).hexdigest(),
                  evidence=evidence, buildOwnerThread='01a1b52c-b023-7ea1-a393-445e36c96569',
                  actualSourceDirectoryIncluded=True, healthDiagnosticsIncluded=True, healthExporterR7Included=True,
                  searchDiagnosticsIncluded=True, sourceBarLayoutRepairIncluded=True,
                  sourceFollowIncluded=False, strictNativeComplete=False, srRepairIncluded=False,
                  runtimeVerified=False, fullBuildStarted=False, deviceDeploymentApproved=False,
                  rule='Only this release input/evidence set is frozen. Other isolated development may continue.')
    destination.write_text(json.dumps(frozen,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
print(json.dumps(dict(status='passed' if args.check else 'frozen', freeze=str(destination),
                      freezeSha256=sha(destination), inputCount=len(frozen['inputs']), inputSetSha256=frozen['inputSetSha256'])))
