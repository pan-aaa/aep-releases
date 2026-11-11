"""Read-only exact integration inventory for the accepted missing-state candidate."""
import hashlib
import json
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
HERE = Path(__file__).resolve().parent
CANDIDATE = ROOT / 'patches/music-follow-missing-state-diagnostics-20261111'
REVIEW = ROOT / 'patches/music-follow-missing-state-independent-review-20261111'


def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def main():
    assert Path.cwd() == ROOT
    assert sha(CANDIDATE / 'SEAL.json') == 'b3304e86c35cc319a1fc4ad981c884906075549cbe0df28a2b27ba17a25606ba'
    assert sha(REVIEW / 'SHA256.json') == 'ecde2e86c14584f23d83cd70e6f8a0cb79f06174d29c7510302226e69d9b4c9b'
    review = json.loads((REVIEW / 'REVIEW.json').read_bytes())
    assert review['status'] == 'passed'
    for axis in ('standards', 'spec', 'tools'):
        assert review[axis] == {'status': 'passed', 'findingCount': 0, 'findings': []}
    baseline = CANDIDATE / 'baseline/project/target/java'
    candidate = CANDIDATE / 'candidate/project/target/java'
    previous = {p.relative_to(baseline).as_posix(): sha(p) for p in baseline.rglob('*.java')}
    proposed = {p.relative_to(candidate).as_posix(): sha(p) for p in candidate.rglob('*.java')}
    assert len(previous) == 38 and len(proposed) == 39
    assert not previous.keys() - proposed.keys()
    changed = {p for p in previous if previous[p] != proposed[p]}
    added = proposed.keys() - previous.keys()
    expected = 'com/hozonauto/netahome/dockcard/media/sources/'
    assert changed == {expected + 'FollowDiagnostics.java', expected + 'PlaybackSourceFollower.java'}
    assert added == {expected + 'MissingStateDiagnostics.java'}
    rows = {}
    for relative, before in previous.items():
        path = ROOT / 'target/java' / relative
        assert path.is_file() and sha(path) == before, 'Current Java baseline drift: ' + relative
    for relative in sorted(changed | added):
        path = ROOT / 'target/java' / relative
        if relative in added:
            assert not path.exists(), 'Added target already exists'
        rows['target/java/' + relative] = {
            'beforeSha256': previous.get(relative), 'afterSha256': proposed[relative],
            'candidatePath': (candidate / relative).relative_to(ROOT).as_posix()}
    export = ROOT / 'scripts/offline_missing_state_export.py'
    assert not export.exists()
    rows[export.relative_to(ROOT).as_posix()] = {
        'beforeSha256': None, 'afterSha256': sha(CANDIDATE / export.name),
        'candidatePath': (CANDIDATE / export.name).relative_to(ROOT).as_posix()}
    result = json.loads((CANDIDATE / 'RESULT.json').read_bytes())
    for owner in result['addedClasses']:
        path = ROOT / 'target/decoded/smali_classes3' / (owner[1:-1] + '.smali')
        assert not path.exists(), 'New generated owner collision: ' + owner
    report = {
        'status': 'exact-static-integration-preflight-passed',
        'currentBaselineJavaChecked': len(previous), 'directTargets': rows,
        'reviewManifestSha256': sha(REVIEW / 'SHA256.json'),
        'candidateSealSha256': sha(CANDIDATE / 'SEAL.json'),
        'changedGeneratedClasses': result['changedExistingClasses'],
        'addedGeneratedClasses': result['addedClasses'],
        'baselineFeatureClasses': 144, 'missingStateFeatureClasses': 148,
        'productionApplied': False,
        'next': 'Receive and independently review the combined lifecycle candidate before choosing the next package input set. Preserve V219 verification freeze; regenerate all authoritative Java through the existing generator after integration, then run host ABI/assembly and final package checks.',
        'boundary': 'This preflight proves exact source applicability and absent target collisions only. It is not generation, combined-candidate acceptance, final release approval or runtime recovery.'}
    with (HERE / 'PREFLIGHT.json').open('x', encoding='utf-8', newline='\n') as stream:
        stream.write(json.dumps(report, ensure_ascii=False, indent=2) + '\n')
    print(json.dumps({'status': report['status'], 'currentBaselineJavaChecked': len(previous),
                      'directTargets': len(rows), 'generatedChanged': 4, 'generatedAdded': 4,
                      'productionApplied': False}), flush=True)


if __name__ == '__main__':
    main()
