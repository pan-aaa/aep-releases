"""Read-only verification of the sealed r3 static tool review; no live producer execution."""
import argparse
import hashlib
import json
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent


def need(ok, message):
    if not ok:
        raise ValueError(message)


def sha(raw):
    return hashlib.sha256(raw).hexdigest()


def read(path):
    return json.loads(path.read_bytes())


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--manifest-sha256', required=True)
    args = parser.parse_args()
    need(not sys.flags.optimize, 'Do not disable checks')
    manifest = HERE / 'SHA256.json'
    need(sha(manifest.read_bytes()) == args.manifest_sha256, 'Wrong fixed review digest')
    rows = read(manifest)
    need(rows['exclusions'] == ['SHA256.json', 'SEAL.json'], 'Unexpected exclusions')
    actual = {p.relative_to(HERE).as_posix() for p in HERE.rglob('*') if p.is_file()
              and p.relative_to(HERE).as_posix() not in {'SHA256.json', 'SEAL.json'}}
    need(actual == set(rows['files']), 'Review file-set changed')
    for name, row in rows['files'].items():
        need(not Path(name).is_absolute() and not set(name.split('/')) & {'', '.', '..'}, 'Unsafe review path')
        path = HERE / name
        need(path.resolve().is_relative_to(HERE.resolve()), 'Review path escaped')
        raw = path.read_bytes()
        need(len(raw) == row['bytes'] and sha(raw) == row['sha256'], 'Review bytes changed: ' + name)
    snapshots = 0
    for filename in ['SOURCE-PINS.json', 'SUPPLEMENT-SOURCE-PINS.json', 'REVISION-SOURCE-PINS.json']:
        for row in read(HERE / filename):
            raw = (HERE / row['snapshot']).read_bytes()
            need(len(raw) == row['bytes'] and sha(raw) == row['sha256'], 'Snapshot changed')
            snapshots += 1
    review = read(HERE / 'REVIEW.json')
    need(review['status'] == 'pass_tool_candidate_only' and not review['findings'], 'Wrong review decision')
    need(all(x['findingCount'] == 0 and x['findings'] == [] for x in review['axes'].values()), 'Open axis findings')
    need(all(x['closed'] is True for x in review['priorFindings'].values()), 'Wrong prior finding disposition')
    need('finalReleaseReview' not in review and not review['decision']['releaseApproved'], 'Tool/production boundary changed')
    need(review['candidateManifestSha256'] == '719d0431c268c32579210371339fd9fc1adc0f98c2cf871000fbdea498f988ab', 'Wrong candidate')
    candidate = HERE / 'inputs/patches/sr-routing-release-tools-preparation-r3-20261111'
    need(sha((candidate / 'SHA256.json').read_bytes()) == review['candidateManifestSha256'], 'Candidate snapshot anchor changed')
    for name, row in read(candidate / 'SHA256.json')['files'].items():
        raw = (candidate / name).read_bytes()
        need(len(raw) == row['bytes'] and sha(raw) == row['sha256'], 'Candidate snapshot payload changed')
    proof = read(HERE / 'LOCAL-SCOPE-PROOF.json')
    need(proof['callLines'] == [24] and not proof['localStoreLines'] and proof['isGlobal']
         and not proof['isLocal'] and proof['exactReverseRenameRestoresR2'], 'Scope proof changed')
    need(sha((candidate / 'finalize_production.py').read_bytes()) == proof['sha256'], 'Scope source changed')
    audit, revision = read(HERE / 'AUDIT-RESULT.json'), read(HERE / 'REVISION-RESULT.json')
    need(audit['blockingFindings'] == revision['blockingFindings'] == 0, 'Review audit outcome changed')
    need(revision['scopeCount'] == 89 and revision['actualProviderSources'] == 17
         and revision['importLocalCollisions'] == revision['unresolvedGlobals'] == revision['knownProviderMissing'] == 0,
         'Name-resolution evidence changed')
    command = read(HERE / 'commands/independent-tools-audit/COMMAND.json')
    need(command['exitCode'] == 0, 'Independent audit did not complete')
    for label in ['stdout', 'stderr']:
        row = command[label]
        raw = (HERE / row['path']).read_bytes()
        need(len(raw) == row['bytes'] and sha(raw) == row['sha256'], 'Command output changed')
    need(len(read(HERE / 'BASELINE-INPUTS.json')) == 14634 and len(read(HERE / 'SCANNED-SMALI-PINS.json')) == 11241, 'Wrong baseline scope')
    need(read(HERE / 'FINAL-CHECK-2.json')['sourceSnapshotsRechecked'] == snapshots, 'Final snapshot count differs')
    for key in ['candidateEntryExecuted', 'producerImported', 'productionApplied', 'generationPerformed',
                'compilationPerformed', 'assemblyPerformed', 'approvalOrFreezeExecuted', 'unitTestsRun',
                'v219BinaryDexVerified', 'finalAPKAccepted', 'aepAccepted', 'gitExecuted', 'deviceOperations', 'newAgents']:
        need(review['limitations'][key] is False, 'Execution boundary changed: ' + key)
    seal = read(HERE / 'SEAL.json')
    need(seal['manifestSha256'] == args.manifest_sha256 and seal['reviewStatus'] == review['status']
         and seal['reviewSha256'] == sha((HERE / 'REVIEW.json').read_bytes()), 'Seal metadata differs')
    print(json.dumps({'status': 'PASS-read-only-static-tool-review-seal', 'manifestSha256': args.manifest_sha256,
                      'reviewSha256': sha((HERE / 'REVIEW.json').read_bytes()), 'reviewStatus': review['status'],
                      'payloadFiles': len(actual), 'payloadBytes': sum(x['bytes'] for x in rows['files'].values()),
                      'findings': 0, 'toolCandidateAccepted': True, 'finalActualProductionReviewRequired': True,
                      'releaseApproved': False, 'productionApplied': False, 'runtimeVerified': False,
                      'srRecoveryProven': False, 'writes': False}))


if __name__ == '__main__':
    main()
