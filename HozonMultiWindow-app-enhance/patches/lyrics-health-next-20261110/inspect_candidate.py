"""Bind the sealed health candidate to the current production stage, without applying it."""
from pathlib import Path
import hashlib
import json
import sys

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[1]
CANDIDATE = ROOT / 'patches/lyrics-health-diagnostics-20261110'
sys.path.insert(0, str(ROOT / 'scripts'))
from reverify_release import inventory


def read(path):
    return json.loads(path.read_bytes())


def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def require(ok, message):
    if not ok:
        raise ValueError(message)


output = HERE / 'CANDIDATE-RECEPTION.json'
require(not output.exists(), 'Preserve the previous reception')
seal = read(CANDIDATE / 'SHA256.json')['files']
actual = {p.relative_to(CANDIDATE).as_posix() for p in CANDIDATE.rglob('*')
          if p.is_file() and p.name != 'SHA256.json'}
require(actual == set(seal), 'Candidate seal membership changed')
for relative, row in seal.items():
    path = CANDIDATE / relative
    require(path.stat().st_size == row['bytes'] and sha(path) == row['sha256'],
            'Candidate seal mismatch: ' + relative)
receipt = read(CANDIDATE / 'RECEIPT.json')
require(receipt['status'] == 'completed-isolated-candidate-ready-for-independent-review',
        'Candidate is incomplete')
final = read(CANDIDATE / receipt['finalInputManifest']['path'])
require(sha(CANDIDATE / receipt['finalInputManifest']['path']) == receipt['finalInputManifest']['sha256'],
        'Final input manifest changed')
expected = final.pop('inputSetSha256')
encoded = json.dumps(final, ensure_ascii=False, sort_keys=True, separators=(',', ':')).encode('utf-8')
require(hashlib.sha256(encoded).hexdigest() == expected == receipt['finalInputSetSha256'],
        'Candidate input set binding failed')
baseline = read(CANDIDATE / 'INPUTS.json')
overrides = {row['target']: row['candidateSha256'] for row in baseline['reviewedTargets']}
baseline_targets = {}
for relative, row in baseline['baselineFiles'].items():
    if not relative.startswith('baseline/java/'):
        continue
    target = 'target/java/' + relative.removeprefix('baseline/java/')
    expected_sha = row['sha256']
    require(sha(CANDIDATE / relative) == expected_sha, 'Candidate baseline snapshot drift')
    require(sha(ROOT / target) == expected_sha, 'Production Java baseline drift: ' + target)
    baseline_targets[target] = expected_sha
require(len(baseline_targets) == 28, 'Expected the complete 28-source baseline')
for target, expected_sha in overrides.items():
    require(sha(ROOT / target) == expected_sha, 'Six-target baseline drift: ' + target)
    baseline_targets[target] = expected_sha
current = inventory()
stage = ROOT / 'patches/music-followup-next-20261109/production-verification.json'
require(current == read(stage)['inputs'], 'Production differs from the reviewed six-target stage')
targets = []
for path in sorted((CANDIDATE / 'java').rglob('*.java')):
    relative = path.relative_to(CANDIDATE / 'java').as_posix()
    target = 'target/java/' + relative
    require(final['compiledJava'][relative]['sha256'] == sha(path), 'Candidate Java input mismatch')
    targets.append(dict(target=target, source=path.relative_to(ROOT).as_posix(),
                        beforeSha256=current.get(target), afterSha256=sha(path)))
require(len(targets) == 9, 'Expected seven overrides and two new Java sources')
target = 'scripts/export_lyric_health.py'
path = CANDIDATE / target
require(final['scripts'][target] == sha(path) and target not in current and not (ROOT / target).exists(),
        'New exporter conflicts with production')
targets.append(dict(target=target, source=path.relative_to(ROOT).as_posix(),
                    beforeSha256=None, afterSha256=sha(path)))
require(sha(ROOT / 'scripts/offline_music_export.py') == final['scripts']['scripts/offline_music_export.py'],
        'Legacy exporter differs from the fixed candidate baseline')
result = dict(status='sealed-candidate-received-independent-review-pending',
              candidateReceiptSha256=sha(CANDIDATE / 'RECEIPT.json'),
              candidateSealSha256=sha(CANDIDATE / 'SHA256.json'),
              candidateSealedFiles=len(actual), candidateInputSetSha256=expected,
              productionStageReceiptSha256=sha(stage), baselineTargets=baseline_targets,
              targets=targets, inputs=current, productionApplied=False,
              releaseApproved=False, deviceOperations=0)
output.write_text(json.dumps(result, ensure_ascii=False, indent=2) + '\n', encoding='utf-8')
print(json.dumps(dict(status=result['status'], sealedFiles=len(actual),
                      productionInputs=len(current), candidateTargets=len(targets))))
