"""Apply the independently reviewed two-file verifier repair and freeze it."""
from pathlib import Path
import hashlib
import json
import sys
from datetime import datetime

ROOT = Path(__file__).resolve().parents[2]
HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(ROOT / 'scripts'))
from reverify_release import inventory


def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def load(path):
    return json.loads(path.read_text(encoding='utf-8'))


def write(path, value):
    with path.open('x', encoding='utf-8', newline='\n') as stream:
        stream.write(json.dumps(value, ensure_ascii=False, indent=2) + '\n')


def main():
    assert Path.cwd() == ROOT and not sys.flags.optimize
    candidate = ROOT / 'patches/v219-const16-verifier-candidate-20261111'
    review_dir = ROOT / 'patches/v219-const16-tools-independent-review-20261111'
    base_path = ROOT / 'patches/sr-routing-release-tools-preparation-r3-20261111/execution/FREEZE.json'
    assert sha(candidate / 'SHA256.json') == '20a3a4f291338185a386642ebc36bad215466c392d42d69ca8d92fe3784368d2'
    assert sha(review_dir / 'SHA256.json') == 'ab386c236d774cde50eb089abb8c27ed0f1780ab2ec0dd16188362e9d21bf0f1'
    assert sha(review_dir / 'REVIEW.json') == '737819a6761465b667e22318cf91a6d38a851da7c69bc805297d87627916cbae'
    assert sha(base_path) == 'fb36ce22638eb083b0c74b6d7e447c65dab0c0489924dae42b7a9c6c69b2772e'
    assert not (HERE / 'FREEZE.json').exists()
    assert not (HERE / 'APPLICATION.json').exists()
    base = load(base_path)
    contract = load(candidate / 'CANDIDATE.json')
    review = load(review_dir / 'REVIEW.json')
    before = inventory()
    assert before == base['inputs'] and len(before) == 14645
    assert review['status'] == 'passed' and review['verificationOnlyReview'] is True
    assert review['changes'] == contract['changes']
    for axis in ('standards', 'spec', 'tools'):
        assert review[axis] == {'status': 'passed', 'findingCount': 0, 'findings': []}
    allowed = {'scripts/verify_release.py', 'scripts/reverify_release.py'}
    assert set(contract['changes']) == allowed
    virtual = dict(before)
    replacements = {}
    for relative, delta in contract['changes'].items():
        assert before[relative] == delta['beforeSha256']
        proposed = candidate / 'candidate' / relative
        assert sha(proposed) == delta['afterSha256']
        replacements[relative] = proposed.read_bytes()
        virtual[relative] = delta['afterSha256']
    assert virtual == review['inputs']
    write(HERE / 'REVIEW-ACCEPTANCE.json', {
        'status': 'verified-independent-tool-review',
        'manifestSha256': sha(review_dir / 'SHA256.json'),
        'reviewSha256': sha(review_dir / 'REVIEW.json'),
        'rootVerification': {'session': 89649, 'chunk': '4452ae', 'exitCode': 0,
                             'checkCurrentUnapplied': True, 'payloadFiles': 448,
                             'payloadBytes': 54396213},
        'candidateAppliedAtReview': False, 'releaseAccepted': False})
    for relative, raw in replacements.items():
        (ROOT / relative).write_bytes(raw)
    after = inventory()
    assert after == virtual
    changed = {name for name in before.keys() | after.keys() if before.get(name) != after.get(name)}
    assert changed == allowed
    application = {
        'at': datetime.now().astimezone().isoformat(),
        'status': 'reviewed-two-verifier-files-applied',
        'changes': contract['changes'], 'inputs': len(after),
        'businessInputsChanged': False, 'fullFinalVerificationRun': False,
        'releaseAccepted': False}
    write(HERE / 'APPLICATION.json', application)
    evidence = dict(review['artifacts'])
    for relative, row in load(review_dir / 'SHA256.json')['files'].items():
        path = review_dir / relative
        assert sha(path) == row['sha256'] and path.stat().st_size == row['bytes']
        key = path.relative_to(ROOT).as_posix()
        assert key not in evidence or evidence[key] == row['sha256']
        evidence[key] = row['sha256']
    for path in [review_dir / 'SHA256.json', review_dir / 'SEAL.json',
                 HERE / 'REVIEW-ACCEPTANCE.json', HERE / 'APPLICATION.json', Path(__file__).resolve()]:
        key = path.relative_to(ROOT).as_posix()
        assert key not in evidence or evidence[key] == sha(path)
        evidence[key] = sha(path)
    assert not evidence.keys() & after.keys()
    freeze = {
        'schemaVersion': 1, 'frozen': True, 'scope': 'verification-only', 'revision': 'V2.0.19',
        'baseFreeze': {'path': base_path.relative_to(ROOT).as_posix(), 'sha256': sha(base_path)},
        'buildId': contract['buildId'], 'originalAudit': '.work/release-20261111T022726137',
        'originalAuditTree': {'sha256': 'eb16f67140149e48b0c93e5103e9d730adec0132a5426191a4ab87dc524141a5', 'files': 22517},
        'inputs': after,
        'inputSetSha256': hashlib.sha256(json.dumps(after, sort_keys=True, separators=(',', ':')).encode()).hexdigest(),
        'changes': contract['changes'],
        'artifacts': load(ROOT / '.work/release-20261111T022726137/build-result.json')['artifacts'],
        'candidateManifest': review['candidateManifest'],
        'independentReview': {'path': (review_dir / 'REVIEW.json').relative_to(ROOT).as_posix(), 'sha256': sha(review_dir / 'REVIEW.json')},
        'evidence': evidence}
    write(HERE / 'FREEZE.json', freeze)
    print(json.dumps({'status': 'applied-and-frozen', 'changed': sorted(changed),
                      'inputs': len(after), 'freezeSha256': sha(HERE / 'FREEZE.json'),
                      'inputSetSha256': freeze['inputSetSha256'],
                      'releaseAccepted': False}, ensure_ascii=False), flush=True)


if __name__ == '__main__':
    main()
