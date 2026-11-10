"""Recheck isolated reader snapshots before the coordinator thaws production."""
from pathlib import Path
import hashlib
import json
import sys

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[1]
sys.path.insert(0, str(ROOT / 'scripts'))
from reverify_release import inventory

def read(path):
    return json.loads(path.read_bytes())

def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()

def verify(base, rows):
    count = 0
    total = 0
    for relative, expected in rows:
        path = base / relative
        assert path.resolve().is_relative_to(base.resolve()), relative
        assert sha(path) == expected, str(path)
        count += 1
        total += path.stat().st_size
    return dict(files=count, bytes=total)

assert not (HERE / 'READINESS.json').exists(), 'Preserve readiness receipt'
before = inventory()
assert before == read(ROOT / 'patches/intro-preview-next-20261109/FREEZE.json')['inputs']
follow = ROOT / 'patches/playback-source-follow-20261109'
follow_ready = read(follow / 'V215-ISOLATION-READY.json')
assert follow_ready['mainlineMayThaw'] and follow_ready['allCopiedFilesReadbackMatched']
manifest = follow / follow_ready['manifest']['path']
assert sha(manifest) == follow_ready['manifest']['sha256']
follow_manifest = read(manifest)
assert follow_manifest['productionInputs'] == before
checked_follow = verify(manifest.parent, ((p, v['sha256']) for p, v in follow_manifest['files'].items()))

strict = ROOT / 'patches/strict-source-continuation-20261109'
strict_ready = read(strict / 'SNAPSHOT-READY.json')
assert strict_ready['status'] == 'ready' and not strict_ready['mutableProductionRequiredForVerification']
manifest = strict / strict_ready['manifest']
assert sha(manifest) == strict_ready['manifestSha256']
checked_strict = verify(strict, ((v['snapshot'], v['sha256']) for v in read(manifest)))

sr = ROOT.parent / 'specs/enhancement-roadmap/parallel-20261107/geometry-lcc/output-ownership-20261109'
sr_ready = read(sr / 'SNAPSHOT-READY.json')
assert sr_ready['status'] == 'READY' and sr_ready['revision'] == 'V2.0.15'
checked_sr = verify(sr, ((v['snapshot'], v['sha256']) for v in sr_ready['fixedInputs'] + sr_ready['priorEvidence']))
assert inventory() == before, 'Production changed during readiness check'
readers = [follow / 'V215-ISOLATION-READY.json', sr / 'SNAPSHOT-READY.json', strict / 'SNAPSHOT-READY.json']
result = dict(status='passed', productionInputCount=len(before), productionUnchanged=True,
    readerReadiness=[dict(path=p.relative_to(ROOT.parent).as_posix() if not p.is_relative_to(ROOT)
                         else p.relative_to(ROOT).as_posix(), sha256=sha(p),
                         relativeTo='repository' if not p.is_relative_to(ROOT) else 'project') for p in readers],
    checkedSnapshots=dict(follow=checked_follow, strict=checked_strict, sr=checked_sr),
    deviceOperations=0, productionWrites=False, unitTestsRun=False)
(HERE / 'READINESS.json').write_text(json.dumps(result, ensure_ascii=False, indent=2) + '\n', encoding='utf-8')
print(json.dumps(result, ensure_ascii=False))
