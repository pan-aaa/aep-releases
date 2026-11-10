"""Receive an immutable exporter overlay without applying it to production."""
from pathlib import Path
import hashlib
import json
import subprocess
import sys

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[1]
BASE = ROOT / 'patches/lyrics-health-diagnostics-20261110'
REVISION = ROOT / 'patches/lyrics-health-r7-20261110-r1'
sys.path.insert(0, str(ROOT / 'scripts'))
from release_contract import read_json, require, sha

require(not (HERE / 'CANDIDATE-RECEPTION.json').exists(), 'Preserve reception')
checks = []
for directory in (BASE, REVISION):
    result = subprocess.run([sys.executable, '-X', 'utf8', '-B', str(directory / 'verify_seal.py')],
                            cwd=ROOT, capture_output=True)
    require(result.returncode == 0, 'Read-only candidate seal check failed: ' + str(directory))
    checks.append(dict(directory=directory.relative_to(ROOT).as_posix(), exitCode=result.returncode,
                       output=result.stdout.decode('utf-8').strip()))
receipt = read_json(REVISION / 'RECEIPT.json')
require(receipt['status'] == 'completed-isolated-exporter-revision-ready-for-full-composite-review',
        'Revision not complete')
require(receipt['baseCandidate']['sealSha256'] == sha(BASE / 'SHA256.json')
        and receipt['baseCandidate']['receiptSha256'] == sha(BASE / 'RECEIPT.json'), 'Base binding failed')
require(receipt['revisionSealSha256'] == sha(REVISION / 'SHA256.json'), 'Revision seal binding failed')
base_inputs = read_json(BASE / 'FINAL-INPUTS.json')
revised = read_json(REVISION / 'FINAL-INPUTS.json')
expected = dict(base_inputs)
expected['scripts'] = dict(base_inputs['scripts'])
target = 'scripts/export_lyric_health.py'
expected['scripts'][target] = sha(REVISION / target)
expected.pop('inputSetSha256')
input_set = hashlib.sha256(json.dumps(expected, ensure_ascii=False, sort_keys=True,
                                    separators=(',', ':')).encode('utf-8')).hexdigest()
expected['inputSetSha256'] = input_set
require(revised == expected and receipt['finalInputSetSha256'] == input_set, 'Composite manifest differs')
require(sha(REVISION / 'FINAL-INPUTS.json') == receipt['finalInputManifest']['sha256'], 'Manifest binding failed')
changed = receipt['changedTargets']
require(len(changed) == 1 and changed[0]['target'] == target
        and changed[0]['beforeSha256'] == base_inputs['scripts'][target]
        and changed[0]['afterSha256'] == expected['scripts'][target], 'Overlay exceeds the single exporter')
previous = read_json(ROOT / 'patches/lyrics-health-next-20261110/CANDIDATE-RECEPTION.json')
targets = []
for path in sorted((BASE / 'java').rglob('*.java')):
    relative = path.relative_to(BASE / 'java').as_posix()
    require(sha(path) == revised['compiledJava'][relative]['sha256'], 'Java differs from composite manifest')
    production = 'target/java/' + relative
    targets.append(dict(target=production, source=path.relative_to(ROOT).as_posix(),
                        beforeSha256=previous['inputs'].get(production), afterSha256=sha(path)))
require(len(targets) == 9, 'Java target scope differs')
targets.append(dict(target=target, source=(REVISION / target).relative_to(ROOT).as_posix(),
                    beforeSha256=None, afterSha256=sha(REVISION / target)))
result = dict(status='sealed-composite-candidate-received-review-pending',
              candidateInputSetSha256=input_set, candidateBaseSealSha256=sha(BASE / 'SHA256.json'),
              candidateRevisionSealSha256=sha(REVISION / 'SHA256.json'),
              revisionReceiptSha256=sha(REVISION / 'RECEIPT.json'),
              revisionCompletionSha256=sha(REVISION / 'COMPLETION.json'),
              targets=targets, productionBaselineReceipt=dict(
                  path='patches/lyrics-health-next-20261110/CANDIDATE-RECEPTION.json',
                  sha256=sha(ROOT / 'patches/lyrics-health-next-20261110/CANDIDATE-RECEPTION.json')),
              readOnlySealChecks=checks, productionApplied=False, releaseApproved=False)
(HERE / 'CANDIDATE-RECEPTION.json').write_text(json.dumps(result, ensure_ascii=False, indent=2) + '\n', encoding='utf-8')
print(json.dumps(dict(status=result['status'], inputSetSha256=input_set, targets=len(targets))))
