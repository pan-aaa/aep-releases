"""Read-only integrity verification of this sealed changes-required review; no source execution."""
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
    need(not sys.flags.optimize, 'Do not use optimization')
    manifest = HERE / 'SHA256.json'
    need(sha(manifest.read_bytes()) == args.manifest_sha256, 'Wrong fixed review digest')
    rows = read(manifest)
    need(rows['exclusions'] == ['SHA256.json', 'SEAL.json'], 'Unexpected exclusion')
    actual = {p.relative_to(HERE).as_posix() for p in HERE.rglob('*') if p.is_file()
              and p.relative_to(HERE).as_posix() not in {'SHA256.json', 'SEAL.json'}}
    need(actual == set(rows['files']), 'Review file set changed')
    for name, row in rows['files'].items():
        need(not Path(name).is_absolute() and not set(name.split('/')) & {'', '.', '..'}, 'Unsafe review path')
        path = HERE / name
        need(path.resolve().is_relative_to(HERE.resolve()), 'Review path escaped')
        raw = path.read_bytes()
        need(len(raw) == row['bytes'] and sha(raw) == row['sha256'], 'Review bytes changed: ' + name)
    for filename in ['SOURCE-PINS.json', 'SUPPLEMENT-SOURCE-PINS.json', 'CHAIN-SOURCE-PINS.json']:
        for row in read(HERE / filename):
            raw = (HERE / row['snapshot']).read_bytes()
            need(len(raw) == row['bytes'] and sha(raw) == row['sha256'], 'Snapshot changed')
    review = read(HERE / 'REVIEW.json')
    need(review['status'] == 'changes_required' and len(review['findings']) == 1, 'Wrong review decision')
    need(review['findings'][0]['id'] == 'SR-TOOLS-002' and review['findings'][0]['priority'] == 'P2', 'Wrong finding identity')
    need(review['candidateManifestSha256'] == '516f9f2047c62adc1c7d54db5cebf8b92d8e2203cb31cf82a5bd0ead4b8d612a', 'Wrong candidate')
    candidate = HERE / 'inputs/patches/sr-routing-release-tools-preparation-r2-20261111'
    need(sha((candidate / 'SHA256.json').read_bytes()) == review['candidateManifestSha256'], 'Candidate snapshot anchor changed')
    for name, row in read(candidate / 'SHA256.json')['files'].items():
        raw = (candidate / name).read_bytes()
        need(len(raw) == row['bytes'] and sha(raw) == row['sha256'], 'Candidate snapshot payload changed')
    proof = read(HERE / 'LOCAL-SCOPE-PROOF.json')
    need(proof['callLines'] == [24] and proof['localStoreLines'] == [53]
         and proof['isLocal'] and proof['isAssigned'] and not proof['isGlobal'], 'Scope proof differs')
    need(sha((candidate / 'finalize_production.py').read_bytes()) == proof['sha256'], 'Finding source changed')
    need(review['priorFindings']['SR-TOOLS-001']['closed'] is False, 'Prior finding acceptance changed')
    revision = read(HERE / 'REVISION-RESULT.json')
    need(revision['blockingFinding'] == 'SR-TOOLS-002' and not revision['prior001Closed']
         and not revision['newCandidateAccepted'], 'Revision decision changed')
    audit = read(HERE / 'AUDIT-RESULT.json')
    need(audit['status'] == 'completed_read_only_audit_changes_required' and audit['blockingFindings'] == 1, 'Wrong audit outcome')
    command = read(HERE / 'commands/independent-tools-audit/COMMAND.json')
    need(command['exitCode'] == 0, 'Independent audit did not complete')
    for name in ['stdout', 'stderr']:
        row = command[name]
        raw = (HERE / row['path']).read_bytes()
        need(len(raw) == row['bytes'] and sha(raw) == row['sha256'], 'Recorded command output changed')
    need(len(read(HERE / 'BASELINE-INPUTS.json')) == 14634 and len(read(HERE / 'SCANNED-SMALI-PINS.json')) == 11241, 'Wrong baseline scope')
    need(not any(review['decision'][name] for name in ['toolCandidateAccepted', 'productionApplicationApproved', 'releaseApproved', 'revisionPreapproved']), 'Acceptance boundary changed')
    need(not any(review['limitations'][name] for name in ['candidateEntryExecuted', 'producerImported', 'productionApplied', 'generationPerformed', 'compilationPerformed', 'assemblyPerformed', 'unitTestsRun', 'v219BinaryDexVerified', 'finalAPKAccepted', 'aepAccepted', 'gitExecuted', 'deviceOperations', 'newAgents']), 'Execution boundary changed')
    seal = read(HERE / 'SEAL.json')
    need(seal['manifestSha256'] == args.manifest_sha256 and seal['reviewStatus'] == 'changes_required'
         and seal['reviewSha256'] == sha((HERE / 'REVIEW.json').read_bytes()), 'Seal metadata differs')
    print(json.dumps({'status': 'PASS-read-only-changes-required-review-seal',
                      'manifestSha256': args.manifest_sha256, 'reviewSha256': sha((HERE / 'REVIEW.json').read_bytes()),
                      'reviewStatus': review['status'], 'payloadFiles': len(actual),
                      'payloadBytes': sum(x['bytes'] for x in rows['files'].values()),
                      'findings': 1, 'highestPriority': 'P2', 'candidateAccepted': False,
                      'productionApplied': False, 'runtimeVerified': False, 'srRecoveryProven': False,
                      'writes': False}))


if __name__ == '__main__':
    main()
