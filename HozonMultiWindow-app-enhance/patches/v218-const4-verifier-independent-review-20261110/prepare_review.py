"""Snapshot explicit preparation inputs. Never import or execute reviewed code."""
from pathlib import Path
import datetime
import difflib
import hashlib
import json

ROOT = Path(__file__).resolve().parent
APP = ROOT.parents[1]
CANDIDATE = APP / 'patches/v218-final-method-mismatch-independent-20261110'


def sha(raw):
    return hashlib.sha256(raw).hexdigest()


def emit(relative, raw):
    path = ROOT / relative
    assert path.resolve().is_relative_to(ROOT)
    path.parent.mkdir(parents=True, exist_ok=True)
    with path.open('xb') as stream:
        stream.write(raw)


def main():
    assert not (ROOT / 'PREPARATION-PINS.json').exists()
    requests = [(CANDIDATE / name, 'preparation-inputs/candidate-work/' + name) for name in [
        'PLAN.md', 'CANDIDATE.json', 'RESULT.json', 'DEX-METHODS.json', 'SOURCE-PINS.json',
        'original_normalized.py', 'candidate/scripts/verify_release.py', 'candidate/scripts/reverify_release.py',
        'sources/scripts/verify_release.py', 'sources/scripts/reverify_release.py',
        'sources/scripts/release_contract.py', 'sources/metadata/build-baseline.json',
        'sources/patches/v218-mainline-integration-20261110/FREEZE.json',
        'sources/.work/release-20261110T204757016/entry-result.json',
        'sources/.work/release-20261110T204757016/build-result.json',
        'sources/.work/release-20261110T204757016/verify-console.log',
    ]]
    requests += [(APP / name, 'preparation-inputs/project/' + name) for name in [
        'docs/agent-operating-memory.md', 'docs/release-tools-implementation.md']]
    requests += [(Path('C:/Users/W/.agents/skills/app-enhance') / name,
                  'preparation-inputs/rules/app-enhance/' + name) for name in ['SKILL.md', 'references/sop.md']]
    pins = []
    for source, snapshot in requests:
        raw = source.read_bytes()
        emit(snapshot, raw)
        pins.append(dict(source=str(source), snapshot=snapshot, bytes=len(raw), sha256=sha(raw)))
    for row in pins:
        assert sha(Path(row['source']).read_bytes()) == row['sha256'], ('preparation input changed during read', row['source'])
    diffs = []
    for name in ['verify_release.py', 'reverify_release.py']:
        pre = 'preparation-inputs/candidate-work/sources/scripts/' + name
        post = 'preparation-inputs/candidate-work/candidate/scripts/' + name
        before = (ROOT / pre).read_text(encoding='utf-8').splitlines(keepends=True)
        after = (ROOT / post).read_text(encoding='utf-8').splitlines(keepends=True)
        output = 'preparation-diffs/' + name + '.diff'
        diff = ''.join(difflib.unified_diff(before, after, fromfile=pre, tofile=post))
        emit(output, diff.encode('utf-8'))
        diffs.append(dict(target='scripts/' + name, beforeSnapshot=pre, candidateSnapshot=post,
                          beforeSha256=sha((ROOT / pre).read_bytes()),
                          candidateSha256=sha((ROOT / post).read_bytes()), diff=output))
    entry = json.loads((ROOT / 'preparation-inputs/candidate-work/sources/.work/release-20261110T204757016/entry-result.json').read_text(encoding='utf-8'))
    result = dict(status='prepared-awaiting-mainline-seal', authoritativeForApproval=False,
                  capturedAtAsiaShanghai=datetime.datetime.now(datetime.timezone(datetime.timedelta(hours=8))).isoformat(),
                  sourcesStableOnlyDuringThisRead=True, sources=pins, candidateDiffs=diffs,
                  originalFailureEntry=entry,
                  reviewAxes=dict(standards='pending-final-seal', spec='pending-final-seal', tools='pending-final-seal'),
                  candidateExecuted=False, candidateImported=False, resumed=False, unitTestsRun=0,
                  buildsRun=0, compilationsRun=0, deviceCommandsRun=0, gitCommandsRun=0,
                  newAgents=0, writesOnlyThisDirectory=True)
    emit('PREPARATION-PINS.json', (json.dumps(result, ensure_ascii=False, indent=2) + '\n').encode('utf-8'))
    print(json.dumps(dict(status=result['status'], snapshotCount=len(pins), diffFiles=len(diffs),
                          authoritativeForApproval=False, candidateExecuted=False, originalFailureEntry=entry), ensure_ascii=False))


if __name__ == '__main__':
    main()
