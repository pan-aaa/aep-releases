"""Record the bounded thaw and replace only normalizedSource after real-artifact checks."""
from pathlib import Path
import json
import sys

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[1]
sys.path.insert(0, str(ROOT / 'scripts'))
from release_contract import read_json, sha, require

base = ROOT / 'metadata/build-baseline.json'
old_freeze = ROOT / 'patches/mainline-lyrics-20261108/FREEZE.json'
require(sha(old_freeze) == 'ddf129fd33ddf1939b5dd58f2825bd4281c82de9e8b2d7ed2b06ff5a4253a143', 'Old freeze changed')
frozen = read_json(old_freeze)
require(sha(base) == frozen['inputs']['metadata/build-baseline.json'], 'Baseline already changed')
report = ROOT / '.work/verify-switch-20261108/report.json'
checked = read_json(report)
require(checked['status'] == 'passed' and checked['originalNormalizerReproducedFailure'], 'Actual check did not pass')
require(checked['candidateNormalizer'] == sha(HERE / 'normalized.py'), 'Candidate changed after check')
old = base.read_bytes()
(HERE / 'build-baseline.before.json').write_bytes(old)
baseline = json.loads(old)
source = (HERE / 'normalized.py').read_text(encoding='utf-8')
old_token = json.dumps(baseline['normalizedSource'], ensure_ascii=False).encode('utf-8')
new_token = json.dumps(source, ensure_ascii=False).encode('utf-8')
require(old.count(old_token) == 1, 'Ambiguous normalizer source')
new = old.replace(old_token, new_token)
require(dict(json.loads(new), normalizedSource=baseline['normalizedSource']) == baseline, 'Other baseline field changed')
base.write_bytes(new)
receipt = {'scope': 'verification-only', 'authorization': 'Coordinator explicitly authorized the bounded scripts/metadata thaw; target/version/resources remain frozen.',
           'coordinatorThread': '01a1b3c4-239e-7ee1-9341-14ede327f2ed',
           'baseFreeze': {'path': old_freeze.relative_to(ROOT).as_posix(), 'sha256': sha(old_freeze)},
           'baselineChange': {'beforeSha256': frozen['inputs']['metadata/build-baseline.json'], 'afterSha256': sha(base)},
           'actualCheck': {'path': report.relative_to(ROOT).as_posix(), 'sha256': sha(report)},
           'artifact': checked['apk'], 'targetChanged': False, 'originalFailureOverwritten': False}
(HERE / 'THAW.json').write_text(json.dumps(receipt, ensure_ascii=False, indent=2) + '\n', encoding='utf-8')
print(json.dumps(receipt, ensure_ascii=False))
