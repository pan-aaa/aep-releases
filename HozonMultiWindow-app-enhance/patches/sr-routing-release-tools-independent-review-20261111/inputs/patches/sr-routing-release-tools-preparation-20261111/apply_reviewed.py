"""Future explicit application of reviewed prepared bytes; never approve a release."""
import argparse
import json
from common import (HERE, ROOT, RUN, PREP, PINS, REVISION, METADATA, require, sha, load, located,
                    relative, save_new, snapshot, inventory, preflight, proposals, historical_preimages,
                    metadata_projection, expected_generation, check_candidate, check_changes,
                    check_feature_generation, check_historical_hosts)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--apply', action='store_true', required=True)
    parser.add_argument('--candidate-sha256', required=True)
    args = parser.parse_args()
    check_candidate(args.candidate_sha256)
    require(not RUN.exists(), 'Preserve previous/partial execution; do not rerun application')
    checked = preflight()
    before = inventory()
    original = load(HERE / 'baseline/release-plan.json')
    # Keep the existing release-contract gates unmodified.
    check_changes(original, load(located(original['previousRecord']['path'])))
    check_feature_generation(original)
    check_historical_hosts(original)
    rows = proposals()
    source_bytes = {x['target']: (PREP / 'proposed' / x['target']).read_bytes() for x in rows}
    snapshots, new = historical_preimages()
    plan, metadata = metadata_projection()
    generation = expected_generation()
    previous_reception = load(located(PINS['v218Reception']))
    scope = {x['class']: dict(x) for x in previous_reception['hostVerificationScope']}
    from common import descriptor
    for row in rows:
        if row['methods'] is None:
            continue
        owner = descriptor(source_bytes[row['target']])
        existing = scope.get(owner)
        methods = None if existing is not None and existing['methods'] is None else sorted(
            set(existing['methods'] if existing else []) | {x['signature'] for x in row['methods']})
        scope[owner] = {'class': owner, 'path': row['target'], 'sha256': row['afterSha256'], 'methods': methods}
    # Old generated entries in the cumulative scope must use the complete new closure.
    for row in scope.values():
        if row['path'] in generation['generatedSha256']:
            row['sha256'] = generation['generatedSha256'][row['path']]
        elif row['path'] not in source_bytes:
            require(sha(located(row['path'])) == row['sha256'], 'Inherited ABI scope drift')
    save_new(RUN / 'APPLICATION-READY.json', checked)
    save_new(RUN / 'INPUTS-BEFORE.json', before)
    for target in sorted({x['target'] for x in rows} | METADATA):
        if located(target).exists():
            snapshot(located(target), RUN / 'before-production' / target)
    for target, destination in new.items():
        snapshot(located(target), located(destination))
    snapshots.update(new)
    require(inventory() == before, 'Production drift before first write')
    for row in rows:
        target = located(row['target'])
        target.parent.mkdir(parents=True, exist_ok=True)
        target.write_bytes(source_bytes[row['target']])
        require(sha(target) == row['afterSha256'], 'Applied bytes differ')
    for name, value in [('metadata/release-plan.json', plan), ('metadata/aep.json', metadata)]:
        located(name).write_text(json.dumps(value, ensure_ascii=False, indent=2) + '\n', encoding='utf-8')
    current = inventory()
    changed = {p for p in before.keys() | current.keys() if before.get(p) != current.get(p)}
    require(changed == set(source_bytes) | METADATA and not before.keys() - current.keys(), 'Application scope drift')
    reviews = [{'path': name, 'sha256': value} for name, value in PINS['sourceSeals'].items()]
    save_new(RUN / 'RECEPTION.json', {
        'status': 'reviewed-sources-applied-generation-pending', 'candidateAccepted': True,
        'revision': REVISION, 'candidateToolManifestSha256': args.candidate_sha256,
        'targets': rows, 'productionPreimages': snapshots, 'newHistoricalPreimages': new,
        'previousRecord': PINS['previousRecord'], 'expectedGeneration': generation,
        'hostVerificationScope': sorted(scope.values(), key=lambda x: x['class']),
        'actualFrameworkSurface': previous_reception['actualFrameworkSurface'],
        'independentReviews': reviews, 'approvedDescription': metadata['description'],
        'metadataAfterApply': {name: sha(located(name)) for name in METADATA},
        'srRoutingDiagnosticsIncluded': True, 'srPositionDiagnosticsIncluded': True,
        'runtimeVerified': False, 'srRecoveryProven': False, 'releaseApproved': False, 'fullBuildStarted': False})
    print(json.dumps({'status': 'applied-generation-pending', 'directTargets': len(rows),
                      'expectedClasses': generation['classes'], 'revision': REVISION, 'releaseApproved': False}))


if __name__ == '__main__':
    main()
