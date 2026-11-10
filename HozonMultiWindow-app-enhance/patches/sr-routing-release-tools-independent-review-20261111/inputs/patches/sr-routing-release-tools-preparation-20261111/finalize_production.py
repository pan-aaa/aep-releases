"""Future finalize gate; requires real full generation and combined verification."""
import argparse
import json
from common import (HERE, ROOT, RUN, PINS, REVISION, METADATA, sha, digest, load, located,
                    environment, reception, check_generation, check_descriptors, inventory,
                    require, file_map, method_delta, outside_methods, check_changes,
                    check_feature_generation, check_historical_hosts, verify_versions, save_new)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--generation', required=True)
    parser.add_argument('--combined', required=True)
    parser.add_argument('--candidate-sha256', required=True)
    args = parser.parse_args()
    environment()
    require(not (RUN / 'production-verification.json').exists(), 'Preserve finalized production receipt')
    received = reception(args.candidate_sha256)
    generation_path, combined_path = located(args.generation), located(args.combined)
    generation = check_generation(generation_path, received)
    combined = load(combined_path)
    pointer = load(RUN / 'verification.json')
    require(pointer['status'] == 'passed' and pointer['report'] == args.combined
            and pointer['sha256'] == sha(combined_path), 'Wrong actual combined report pointer')
    require(combined['status'] == 'passed' and combined['featureReport'] == args.generation
            and combined['featureReportSha256'] == sha(generation_path), 'Combined generation binding failed')
    require(not combined['staticChecks']['errors'] and not combined['staticChecks']['unresolvedInheritedMembers'],
            'Production platform/ABI checks failed')
    require(combined['commands'] and all(x['exitCode'] == 0 for x in combined['commands']), 'Combined command failed')
    require(all(sha(located(path)) == value for path, value in combined['inputs'].items()), 'Combined input drift')
    descriptors = check_descriptors(after=True)
    before = load(RUN / 'INPUTS-BEFORE.json')
    current = inventory()
    targets = {x['target'] for x in received['targets']}
    generated = {x['path'] for x in generation['generated']}
    allowed = targets | generated | METADATA
    delta = {p for p in before.keys() | current.keys() if before.get(p) != current.get(p)}
    require(delta <= allowed and not before.keys() - current.keys(), 'Unaccepted production mutation/deletion')
    for name, value in received['metadataAfterApply'].items():
        require(sha(located(name)) == value, 'Metadata changed after application')
    plan_path = ROOT / 'metadata/release-plan.json'
    plan = load(plan_path)
    baseline_plan = load(HERE / 'baseline/release-plan.json')
    require(not plan['reviewed'] and plan['enhancementRevision'] == REVISION
            and plan['previousRecord'] == baseline_plan['previousRecord'] == PINS['previousRecord'],
            'Release candidate approved early or historical record advanced')
    plan['featureGeneration'] = {'report': args.generation, 'sha256': sha(generation_path)}
    history_path = located(plan['previousRecord']['path'])
    require(sha(history_path) == plan['previousRecord']['sha256'], 'Actual historical release changed')
    history = load(history_path)
    old = file_map(history)
    listed = {x['path']: x for x in plan['allowedChanges']}
    require(len(listed) == len(plan['allowedChanges']), 'Duplicate historical allowlist')
    snapshots = received['productionPreimages']
    for path in sorted(delta):
        if not path.startswith('target/decoded/'):
            continue
        relative = path.removeprefix('target/decoded/')
        if relative in listed:
            continue
        require(path in targets | generated, 'Unaccepted new release change')
        item = {'path': relative, 'beforeSha256': old.get(relative), 'afterSha256': current[path]}
        if item['beforeSha256'] is not None and path.endswith('.smali'):
            require(path in snapshots and sha(located(snapshots[path])) == old[relative],
                    'Existing host requires actual historical preimage')
            item['beforeFile'] = snapshots[path]
        plan['allowedChanges'].append(item)
        listed[relative] = item
    for item in plan['allowedChanges']:
        path = located('target/decoded/' + item['path'])
        item['afterSha256'] = sha(path)
        if item['beforeSha256'] is not None and path.suffix == '.smali':
            left, right = located(item['beforeFile']).read_bytes(), path.read_bytes()
            require(digest(left) == item['beforeSha256'] == old[item['path']], 'Never refresh historical preimages')
            item['methods'] = method_delta(left, right)
            item['outsideMethodsBeforeSha256'] = digest(outside_methods(left).encode())
            item['outsideMethodsAfterSha256'] = digest(outside_methods(right).encode())
    for item in baseline_plan['allowedChanges']:
        actual = listed[item['path']]
        require(actual['beforeSha256'] == item['beforeSha256'] and actual.get('beforeFile') == item.get('beforeFile'),
                'Existing trusted historical binding changed')
    check_changes(plan, history)
    check_feature_generation(plan)
    check_historical_hosts(plan)
    meta = load(ROOT / 'metadata/aep.json')
    require(meta['description'] == received['approvedDescription'], 'Description differs from accepted scope')
    verify_versions(plan, meta)
    require(inventory() == current, 'Production changed during finalize checks')
    plan_path.write_text(json.dumps(plan, ensure_ascii=False, indent=2) + '\n', encoding='utf-8')
    current = inventory()
    delta = {p for p in before.keys() | current.keys() if before.get(p) != current.get(p)}
    require(delta <= allowed and not before.keys() - current.keys(), 'Unexpected finalized production delta')
    result = {'status': 'passed', 'revision': REVISION, 'featureGeneration': plan['featureGeneration'],
              'combinedVerification': {'report': args.combined, 'sha256': sha(combined_path)},
              'featureClasses': len(generation['generated']), 'inputs': current,
              'changedProductionFiles': {p: {'beforeSha256': before.get(p), 'afterSha256': current[p]} for p in sorted(delta)},
              'preservedInputs': len(current) - len(delta), 'independentReviews': received['independentReviews'],
              'receptionSha256': sha(RUN / 'RECEPTION.json'), 'previousRecord': PINS['previousRecord'],
              'candidateToolManifestSha256': args.candidate_sha256, 'descriptorScan': descriptors,
              'reviewedReleaseApproved': False, 'fullBuildStarted': False, 'runtimeVerified': False,
              'unitTestsRun': False, 'sourceFollowIncluded': True, 'pauseRetentionIncluded': True,
              'srPositionDiagnosticsIncluded': True, 'srRoutingDiagnosticsIncluded': True,
              'srRecoveryProven': False, 'strictNativeSupplyComplete': False}
    save_new(RUN / 'production-verification.json', result)
    print(json.dumps({'status': 'passed', 'changedInputs': len(delta), 'featureClasses': len(generation['generated']),
                      'revision': REVISION, 'releaseApproved': False}))


if __name__ == '__main__':
    main()
