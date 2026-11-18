"""Read-only recovery check of the accepted static checkpoint; never build or approve."""
from pathlib import Path
import hashlib
import json
import subprocess
import sys

HERE = Path(__file__).resolve().parent
ROOT = HERE.parent.parent
PREVIOUS = ROOT / 'patches/pause-boundary-mainline-20261115'
sys.path.insert(0, str(ROOT / 'scripts'))
from reverify_release import inventory


def read(path):
    return json.loads(path.read_bytes())


def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


assert Path.cwd().resolve() == ROOT
assert not sys.flags.optimize and sys.dont_write_bytecode
checkpoint = read(PREVIOUS / 'STATIC-CHECKPOINT.json')
head = subprocess.check_output(['git', '-c', 'core.longpaths=true', 'rev-parse', 'HEAD'], cwd=ROOT).decode().strip()
assert head == checkpoint['sourceCommit'], 'Source commit changed; investigate before accepting the checkpoint'
assert subprocess.run(['git', '-c', 'core.longpaths=true', 'diff', '--cached', '--quiet'], cwd=ROOT).returncode == 0
for name, expected in checkpoint['evidence'].items():
    path = PREVIOUS / name
    assert path.stat().st_size == expected['bytes'] and sha(path) == expected['sha256'], name
committed = read(PREVIOUS / 'COMMIT-PATHS.json')
assert committed['count'] == checkpoint['committedPaths'] == 250
for row in committed['files']:
    path = ROOT.parent / row['path']
    assert path.stat().st_size == row['bytes'] and sha(path) == row['sha256'], row['path']
expected_inputs = read(PREVIOUS / 'PRODUCTION-INPUTS-FINAL.json')
actual_inputs = inventory()
assert actual_inputs == expected_inputs, 'Production inputs changed'
input_set_sha = hashlib.sha256(json.dumps(actual_inputs, sort_keys=True, separators=(',', ':')).encode()).hexdigest()
assert len(actual_inputs) == checkpoint['productionInputs'] == 14733
assert input_set_sha == checkpoint['productionInputSetSha256']
preserved = read(PREVIOUS / 'PRESERVATION.json')
for name, expected in preserved['unrelatedFiles'].items():
    path = ROOT / name
    assert path.stat().st_size == expected['bytes'] and sha(path) == expected['sha256'], name
assert read(ROOT / 'metadata/release-plan.json')['reviewed'] is False
receipt = dict(date='2026-11-18', status='accepted_static_checkpoint_unchanged',
    sourceCommit=head, committedPathsChecked=committed['count'], productionInputsChecked=len(actual_inputs),
    productionInputSetSha256=input_set_sha, checkpointSha256=sha(PREVIOUS / 'STATIC-CHECKPOINT.json'),
    referencedEvidenceChecked=len(checkpoint['evidence']), unrelatedFilesPreserved=len(preserved['unrelatedFiles']),
    fullBuildRun=False, generationRun=False, compilationRun=False, deviceOperations=0, runtimeVerified=False,
    note='Fresh content check only. Existing ABI/assembly/readback results remain historical bound evidence; no new execution of those stages.')
with (HERE / 'CHECKPOINT-RECEPTION.json').open('x', encoding='utf-8', newline='\n') as stream:
    json.dump(receipt, stream, ensure_ascii=False, indent=2)
    stream.write('\n')
print(json.dumps(receipt, ensure_ascii=False))
