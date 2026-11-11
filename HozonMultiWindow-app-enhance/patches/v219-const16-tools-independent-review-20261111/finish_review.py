"""One-shot formal tools review receipt and immutable seal; never approve or apply tools."""
from datetime import datetime, timezone
import hashlib
import json
from pathlib import Path
import subprocess
import sys

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[1]
CAND = 'patches/v219-const16-verifier-candidate-20261111'
CAND_SHA = '20a3a4f291338185a386642ebc36bad215466c392d42d69ca8d92fe3784368d2'
BASE = 'patches/sr-routing-release-tools-preparation-r3-20261111/execution/FREEZE.json'
BASE_SHA = 'fb36ce22638eb083b0c74b6d7e447c65dab0c0489924dae42b7a9c6c69b2772e'
FAILED = 'patches/v219-sr-routing-diagnostics-release-20261111'
FAILED_SHA = 'a80ee43af5227f49cc82978b0169385bfd1cb1570145ab16c7d53e536e3c6d19'


def sha(raw):
    return hashlib.sha256(raw).hexdigest()


def load(path):
    return json.loads(path.read_bytes())


def save(name, value):
    with (HERE / name).open('x', encoding='utf-8', newline='\n') as stream:
        json.dump(value, stream, ensure_ascii=False, indent=2)
        stream.write('\n')


def main():
    assert not sys.flags.optimize and not (HERE / 'SHA256.json').exists() and not (HERE / 'REVIEW.json').exists()
    audit = load(HERE / 'AUDIT-RESULT.json')
    assert audit['status'] == 'independent_tools_audit_completed' and audit['findings'] == 0 and audit['candidateManifestSha256'] == CAND_SHA
    contract = load(ROOT / CAND / 'CANDIDATE.json')
    core = {CAND + '/SHA256.json': CAND_SHA, CAND + '/CANDIDATE.json': sha((ROOT / CAND / 'CANDIDATE.json').read_bytes()),
            CAND + '/FROZEN-METHOD-COMPARISON.json': sha((ROOT / CAND / 'FROZEN-METHOD-COMPARISON.json').read_bytes()),
            FAILED + '/FAILED-SHA256.json': FAILED_SHA,
            FAILED + '/FAILED-RELEASE-RECEIPT.json': '0b7267539f856c0eb8cdfb05aed4b15c1189a1c6868862ca873208248e25dd1d',
            BASE: BASE_SHA}
    artifacts = dict(core)
    for name, row in load(ROOT / CAND / 'SHA256.json')['files'].items():
        assert name not in artifacts or artifacts[name] == row['sha256']
        artifacts[name] = row['sha256']
    artifacts[CAND + '/SEAL.json'] = sha((ROOT / CAND / 'SEAL.json').read_bytes())
    for path in sorted(HERE.rglob('*')):
        if path.is_file():
            artifacts[path.relative_to(ROOT).as_posix()] = sha(path.read_bytes())
    inputs = load(HERE / 'VIRTUAL-APPLIED-INPUTS.json')
    assert not inputs.keys() & artifacts.keys()
    axis = {'status': 'passed', 'findingCount': 0, 'findings': []}
    review = {'status': 'passed', 'verificationOnlyReview': True, 'revision': 'V2.0.19', 'finalReleaseReview': False,
              'inputs': inputs, 'inputsState': 'virtual_inventory_after_exact_two_candidate_tool_replacements',
              'baseFreeze': {'path': BASE, 'sha256': BASE_SHA}, 'buildId': contract['buildId'],
              'changes': contract['changes'], 'candidateManifest': {'path': CAND + '/SHA256.json', 'sha256': CAND_SHA},
              'standards': axis, 'spec': dict(axis), 'tools': dict(axis), 'findings': [], 'artifacts': artifacts,
              'createdAtUtc': datetime.now(timezone.utc).isoformat(), 'candidateApplied': False,
              'releaseAccepted': False, 'gateDynamicExecution': False, 'finalVerifierExecuted': False,
              'sameArtifactContinuationExecuted': False, 'runtimeVerified': False, 'srRootCauseProven': False,
              'srRecoveryProven': False, 'realPositiveSamples': 0}
    save('REVIEW.json', review)
    destination = HERE / 'commands/final-preseal'
    destination.mkdir(parents=True, exist_ok=False)
    argv = [sys.executable, '-X', 'utf8', '-B', str(HERE / 'verify_review.py'), '--preseal', '--check-current-unapplied']
    started = datetime.now(timezone.utc).isoformat()
    result = subprocess.run(argv, cwd=ROOT, capture_output=True)
    channels = {}
    for channel, raw in [('stdout', result.stdout), ('stderr', result.stderr)]:
        path = destination / (channel + '.txt')
        with path.open('xb') as stream:
            stream.write(raw)
        channels[channel] = {'path': path.relative_to(HERE).as_posix(), 'bytes': len(raw), 'sha256': sha(raw)}
    record = {'argv': argv, 'cwd': str(ROOT), 'startedAtUtc': started,
              'finishedAtUtc': datetime.now(timezone.utc).isoformat(), 'exitCode': result.returncode, **channels}
    save('commands/final-preseal/COMMAND.json', record)
    print(json.dumps(record), flush=True)
    if result.returncode:
        print(result.stdout.decode('utf-8', errors='replace'))
        print(result.stderr.decode('utf-8', errors='replace'), file=sys.stderr)
        raise SystemExit(result.returncode)
    assert not result.stderr
    check = json.loads(result.stdout)
    assert check['status'] == 'verified_independent_verification_only_review' and check['actualInputsCheckedUnapplied'] is True
    save('PRESEAL-CHECK.json', check)
    rows = {}
    for path in sorted(HERE.rglob('*')):
        if path.is_file():
            raw = path.read_bytes()
            rows[path.relative_to(HERE).as_posix()] = {'bytes': len(raw), 'sha256': sha(raw)}
    save('SHA256.json', {'algorithm': 'SHA-256', 'exclusions': ['SEAL.json', 'SHA256.json'], 'files': rows})
    seal = {'manifestSha256': sha((HERE / 'SHA256.json').read_bytes()), 'reviewSha256': sha((HERE / 'REVIEW.json').read_bytes()),
            'payloadFiles': len(rows), 'payloadBytes': sum(x['bytes'] for x in rows.values()),
            'sealedAtUtc': datetime.now(timezone.utc).isoformat(), 'reviewStatus': 'passed',
            'verificationOnlyReview': True, 'finalReleaseReview': False, 'standardsFindings': 0, 'specFindings': 0,
            'toolsFindings': 0, 'candidateManifestSha256': CAND_SHA, 'candidateApplied': False,
            'releaseAccepted': False, 'runtimeVerified': False, 'srRecoveryProven': False}
    save('SEAL.json', seal)
    print(json.dumps(seal), flush=True)


if __name__ == '__main__':
    main()
