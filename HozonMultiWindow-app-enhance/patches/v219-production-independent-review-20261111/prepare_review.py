"""Create only this review's final receipt from the real completed independent audit."""
from datetime import datetime, timezone
import hashlib
import json
from pathlib import Path

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[1]


def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def load(path):
    return json.loads(path.read_bytes())


def main():
    assert not (HERE / 'SHA256.json').exists() and not (HERE / 'REVIEW.json').exists()
    result = load(HERE / 'AUDIT-RESULT.json')
    assert result['status'] == 'completed_read_only_final_production_audit' and result['findings'] == 0
    inputs = load(HERE / 'ACTUAL-INPUTS.json')
    core = load(HERE / 'CORE-ARTIFACTS.json')
    artifacts = dict(core)
    for path in sorted(HERE.rglob('*')):
        if path.is_file():
            name = path.relative_to(ROOT).as_posix()
            value = sha(path)
            assert name not in artifacts or artifacts[name] == value
            artifacts[name] = value
    assert not inputs.keys() & artifacts.keys()
    axis = {'status': 'passed', 'findingCount': 0, 'findings': []}
    review = {'status': 'passed', 'finalReleaseReview': True, 'revision': 'V2.0.19',
              'standards': axis, 'spec': dict(axis), 'tools': dict(axis), 'findings': [],
              'productionVerificationSha256': result['productionVerificationSha256'],
              'inputs': inputs, 'artifacts': artifacts, 'createdAtUtc': datetime.now(timezone.utc).isoformat(),
              'reviewScope': 'Actual V219 production, complete central generation and combined ABI/assembly outputs before approval',
              'independentAuditResult': (HERE / 'AUDIT-RESULT.json').relative_to(ROOT).as_posix(),
              'releaseApproved': False, 'finalAPKAccepted': False, 'aepAccepted': False,
              'runtimeVerified': False, 'srRootCauseProven': False, 'srRecoveryProven': False, 'realPositiveSamples': 0}
    with (HERE / 'REVIEW.json').open('x', encoding='utf-8', newline='\n') as stream:
        json.dump(review, stream, ensure_ascii=False, indent=2)
        stream.write('\n')
    print(json.dumps({'status': 'real_final_production_review_created', 'reviewSha256': sha(HERE / 'REVIEW.json'),
                      'inputs': len(inputs), 'artifacts': len(artifacts), 'mandatoryCoreArtifacts': len(core)}))


if __name__ == '__main__':
    main()
