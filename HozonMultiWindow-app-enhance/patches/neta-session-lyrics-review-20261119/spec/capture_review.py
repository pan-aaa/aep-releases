from pathlib import Path
from datetime import datetime, timezone, timedelta
import difflib
import hashlib
import json
import sys

ROOT = Path('E:/muwindown/HozonMultiWindow-app-enhance')
AUTHOR = ROOT / 'patches/neta-source-static-20261119'
REVIEW = ROOT / 'patches/neta-session-lyrics-review-20261119/spec'
label = sys.argv[1]
assert label and all(c.isalnum() or c in '-_' for c in label)
snapshot = REVIEW / label
snapshot.mkdir(parents=True, exist_ok=False)


def pin(path):
    data = path.read_bytes()
    return {'path': path.as_posix(), 'bytes': len(data), 'sha256': hashlib.sha256(data).hexdigest()}


baseline = json.loads((AUTHOR / 'BASELINE.json').read_text(encoding='utf-8-sig'))
targets = {item['relative']: item for item in baseline['targets']}
paths = [AUTHOR / name for name in ('BASELINE.json', 'API-FACTS.md', 'CANDIDATE-DESIGN.md', 'EXTRACTION.json')]
sources = sorted((AUTHOR / 'candidate').rglob('*.java'))
assert sources
all_pins = [pin(path) for path in paths + sources]
diffs = []
for path in paths:
    (snapshot / path.name).write_bytes(path.read_bytes())
for candidate in sources:
    relative = candidate.relative_to(AUTHOR / 'candidate').as_posix()
    destination = snapshot / 'candidate' / relative
    destination.parent.mkdir(parents=True, exist_ok=True)
    data = candidate.read_bytes()
    destination.write_bytes(data)
    if relative in targets:
        item = targets[relative]
        before = Path(item['captured']['path'])
        actual = pin(before)
        assert actual['bytes'] == item['captured']['bytes'] and actual['sha256'] == item['captured']['sha256'], before
        all_pins.append(actual)
        original = before.read_bytes()
        prior = snapshot / 'baseline' / relative
        prior.parent.mkdir(parents=True, exist_ok=True)
        prior.write_bytes(original)
    else:
        assert relative == baseline['newTarget'], relative
        assert baseline['newTargetAbsent'] and not (ROOT / relative).exists(), relative
        original = b''
    diffs.append(''.join(difflib.unified_diff(original.decode('utf-8-sig').splitlines(keepends=True), data.decode('utf-8-sig').splitlines(keepends=True), fromfile='baseline/' + relative, tofile='candidate/' + relative)))

for item in all_pins:
    assert pin(Path(item['path'])) == item, ('source changed while capturing', item['path'])
(snapshot / 'FULL.diff').write_text('\n'.join(diffs), encoding='utf-8')
result = {'capturedAt': datetime.now(timezone(timedelta(hours=8))).isoformat(), 'scope': 'independent_spec_review_frozen_copy_only', 'gitUsed': False, 'productionWritten': False, 'candidateFiles': len(sources), 'pins': all_pins}
(snapshot / 'INPUTS.json').write_text(json.dumps(result, ensure_ascii=False, indent=2) + '\n', encoding='utf-8')
print(json.dumps({'snapshot': snapshot.as_posix(), 'candidateFiles': len(sources), 'pins': all_pins}, ensure_ascii=False))
