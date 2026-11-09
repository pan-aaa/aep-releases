"""Apply six approved targets only after explicit coordinator thaw and isolated-reader readiness."""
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

def save(path, value):
    path.write_text(json.dumps(value,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')

assert not (HERE / 'RECEPTION.json').exists(), 'Preserve exact-apply receipt'
thaw = read(HERE / 'THAW.json')
assert thaw['approvedByCoordinator'] and thaw['fromRevision'] == 'V2.0.15'
assert thaw['toRevision'] == 'V2.0.16' and thaw['scope'] == 'search-diagnostics-and-source-bar'
assert len(thaw['readerReadiness']) == 3
for item in thaw['readerReadiness']:
    assert sha(ROOT / item['path']) == item['sha256'], 'Reader readiness changed'
before = inventory()
assert before == thaw['inputs'] == read(ROOT / 'patches/intro-preview-next-20261109/FREEZE.json')['inputs']
receipt_path = ROOT / 'patches/music-followup-reception-20261109/RECEPTION.json'
assert sha(receipt_path) == thaw['candidateReceptionSha256']
receipt = read(receipt_path)
assert receipt['status'] == 'received-approved-candidates-integration-pending'
for relative, expected in receipt['allBoundHashes'].items():
    assert sha(ROOT / relative) == expected, relative
for item in [receipt['searchReview'], receipt['sourceBarReview']]:
    assert sha(ROOT / item['path']) == item['sha256']
rows = receipt['targets']
assert len(rows) == 6 and len({row['target'] for row in rows}) == 6
writes = {}
for row in rows:
    target, source = ROOT / row['target'], ROOT / row['candidateSource']
    assert sha(target) == row['baseSha256'] and sha(source) == row['candidateSha256']
    writes[target] = source.read_bytes()
plan_path = ROOT / 'metadata/release-plan.json'
plan = read(plan_path)
assert plan['reviewed'] is True and plan['enhancementRevision'] == 'V2.0.15'
plan['reviewed'] = False
plan['enhancementRevision'] = 'V2.0.16'
writes[plan_path] = (json.dumps(plan,ensure_ascii=False,indent=2)+'\n').encode('utf-8')
save(HERE / 'INPUTS-BEFORE.json', before)
backups = {path:path.read_bytes() for path in writes}
for path, data in backups.items():
    backup = HERE / 'before' / path.relative_to(ROOT)
    backup.parent.mkdir(parents=True,exist_ok=True)
    backup.write_bytes(data)
try:
    for path, data in writes.items():
        path.write_bytes(data)
    current = inventory()
    delta = {p for p in before.keys() | current.keys() if before.get(p) != current.get(p)}
    assert delta == {path.relative_to(ROOT).as_posix() for path in writes}, 'Unexpected exact apply scope'
except BaseException:
    for path, data in backups.items():
        path.write_bytes(data)
    assert inventory() == before, 'Exact apply rollback failed'
    raise
save(HERE / 'RECEPTION.json', dict(status='sources-applied-generation-pending',revision='V2.0.16',
    targets=rows, candidateReceptionSha256=sha(receipt_path),thawSha256=sha(HERE/'THAW.json'),
    changedInputs=sorted(delta), fullBuildStarted=False,runtimeVerified=False, sourceFollowIncluded=False,
    strictNativeSupplyComplete=False))
print(json.dumps(dict(status='sources-applied-generation-pending',changedInputs=len(delta))))
