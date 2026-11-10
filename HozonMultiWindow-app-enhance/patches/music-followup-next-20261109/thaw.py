"""Record the coordinator's six-target production thaw after reader snapshot checks."""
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

assert not (HERE / 'THAW.json').exists(), 'Preserve thaw decision'
ready = read(HERE / 'READINESS.json')
assert ready['status'] == 'passed' and ready['productionUnchanged']
readers = []
for row in ready['readerReadiness']:
    base = ROOT.parent if row['relativeTo'] == 'repository' else ROOT
    path = base / row['path']
    assert sha(path) == row['sha256']
    relative = '../' + row['path'] if base == ROOT.parent else row['path']
    readers.append(dict(path=relative, sha256=row['sha256']))
current = inventory()
assert current == read(ROOT / 'patches/intro-preview-next-20261109/FREEZE.json')['inputs']
decision = dict(approvedByCoordinator=True, fromRevision='V2.0.15', toRevision='V2.0.16',
    scope='search-diagnostics-and-source-bar', readerReadiness=readers, inputs=current,
    candidateReceptionSha256=sha(ROOT / 'patches/music-followup-reception-20261109/RECEPTION.json'),
    snapshotReadinessSha256=sha(HERE / 'READINESS.json'),
    srDecision='Direct SR code/resource changes excluded; runtime queue/FPS concerns remain independently investigated. This thaw does not approve SR rendering or full release.',
    deviceDeploymentAuthorizedByThisDecision=False, strictNativeSupplyComplete=False)
(HERE / 'THAW.json').write_text(json.dumps(decision, ensure_ascii=False, indent=2) + '\n', encoding='utf-8')
print(json.dumps(dict(status='thawed-for-six-target-integration', productionInputs=len(current))))
