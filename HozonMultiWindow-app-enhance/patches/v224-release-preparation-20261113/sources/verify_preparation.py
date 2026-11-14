"""Check captured real inputs and candidate preparation without materializing it."""
from pathlib import Path
import ast
import hashlib
import json
import subprocess
import sys

P = Path(__file__).resolve().parent
R = P.parents[1]
PY = Path('E:/WorkBuddy/resources/vendor/python/python.exe')
assert Path(sys.executable).resolve() == PY.resolve() and Path.cwd().resolve() == R
assert not sys.flags.optimize and sys.dont_write_bytecode
sha = lambda path: hashlib.sha256(path.read_bytes()).hexdigest()
read = lambda path: json.loads(path.read_bytes())
inputs = read(P / 'INPUTS.json')
for relative, row in inputs['inputs'].items():
    captured, live = P / 'before' / relative, R / relative
    assert captured.stat().st_size == live.stat().st_size == row['bytes']
    assert sha(captured) == sha(live) == row['sha256'], relative
plan = read(P / 'before/metadata/release-plan.json')
meta = read(P / 'before/metadata/aep.json')
preview = read(P / 'preview/metadata/aep.json')
prefix = (P / 'AEP-PREFIX.txt').read_text(encoding='utf-8')
tail = meta['description'].split('\n', 2)[2]
assert preview == dict(meta, description=prefix + tail)
assert inputs['descriptionPrefixSha256'] == sha(P / 'AEP-PREFIX.txt')
assert hashlib.sha256(tail.encode()).hexdigest() == inputs['legacyDescriptionTailSha256']
assert hashlib.sha256(preview['description'].encode()).hexdigest() == inputs['previewDescriptionSha256']
assert plan['reviewed'] is False and plan['enhancementRevision'] == 'V2.0.22'
assert plan['previousRecord'] == inputs['previousRecord']
assert plan['previousRecord']['buildId'] == 'multiwindow-05.33.33-20261106-185723972'
assert inputs['comparisonBaseline']['buildId'] == 'multiwindow-05.33.33-20261112-184419814'
assert preview['package'] == preview['enhancementId'] == 'com.hozonauto.multiwindow'
assert preview['activationMode'] == 'vin'
assert not (P / 'materialized').exists()
assert not (P / 'preview/metadata/release-plan.json').exists()
sources = {}
for path in sorted(P.glob('*.py')):
    ast.parse(path.read_bytes(), filename=str(path))
    sources[path.name] = sha(path)
command = [str(PY), '-X', 'utf8', '-B', str(P / 'prepare_metadata_candidate.py'), '--help']
result = subprocess.run(command, cwd=R, capture_output=True, creationflags=subprocess.CREATE_NO_WINDOW)
assert result.returncode == 0 and b'--binding' in result.stdout and b'--expected-binding-sha256' in result.stdout
with (P / 'driver-help.stdout.txt').open('xb') as stream:
    stream.write(result.stdout)
with (P / 'driver-help.stderr.txt').open('xb') as stream:
    stream.write(result.stderr)
report = dict(status='passed-preparation-only', actualCapturedInputs=len(inputs['inputs']),
    capturedMetadataFiles=2, priorCumulativeOverlays=212, syntaxParsedSources=sources,
    realHelpCommand=command, realHelpExitCode=result.returncode,
    helpStdoutSha256=sha(P / 'driver-help.stdout.txt'), helpStderrSha256=sha(P / 'driver-help.stderr.txt'),
    descriptionOnlyChange=True, legacyDescriptionTailPreserved=True,
    finalBusinessBindingProvided=False, metadataCandidateMaterialized=False,
    productionWritten=False, releaseApproved=False, wholeReleaseReviewPassed=False,
    fullBuildStarted=False, unitTestsRun=False, syntheticInputs=0, deviceOperations=0, gitCommands=0,
    boundary='Actual metadata/preimage/dependency rehash, AST syntax and --help only; final-input/materialize gates not executed.')
with (P / 'PREPARATION-CHECK.json').open('x', encoding='utf-8', newline='\n') as stream:
    json.dump(report, stream, ensure_ascii=False, indent=2)
    stream.write('\n')
print(json.dumps({k: report[k] for k in ['status', 'actualCapturedInputs', 'capturedMetadataFiles',
    'realHelpExitCode', 'metadataCandidateMaterialized', 'productionWritten', 'fullBuildStarted']}, ensure_ascii=False))
