"""Check captured real inputs and candidate preparation without materializing it."""
from pathlib import Path
import ast
import hashlib
import json
import subprocess
import sys
import argparse
from _v225_inputs import add_arguments, load

P = Path(__file__).resolve().parent
R = P.parents[1]
PY = Path('E:/WorkBuddy/resources/vendor/python/python.exe')
assert Path(sys.executable).resolve() == PY.resolve() and Path.cwd().resolve() == R
assert not sys.flags.optimize and sys.dont_write_bytecode
sha = lambda path: hashlib.sha256(path.read_bytes()).hexdigest()
read = lambda path: json.loads(path.read_bytes())
parser = argparse.ArgumentParser(description=__doc__)
add_arguments(parser)
args = parser.parse_args()
configuration = load(args)
inputs = read(P / 'INPUTS.json')
assert inputs['rootParameters'] == configuration['parameterBinding']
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
assert plan['reviewed'] is False and plan['enhancementRevision'] == 'V2.0.24'
assert plan['previousRecord'] == inputs['previousRecord']
assert len(plan['allowedChanges']) == 246
assert inputs['expectedSources'] == configuration['sources'] and inputs['expectedGeneratedClasses'] == configuration['classes']
assert inputs['expectedGeneration'] == configuration['binding']['generation']
assert sha(R / inputs['expectedGeneration']['path']) == inputs['expectedGeneration']['sha256']
assert plan['previousRecord']['buildId'] == 'multiwindow-05.33.33-20261106-185723972'
assert inputs['comparisonBaseline']['buildId'] == 'multiwindow-05.33.33-20261114-190655486'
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
assert b'--root-parameters' in result.stdout and b'--expected-root-parameters-sha256' in result.stdout
with (P / 'driver-help.stdout.txt').open('xb') as stream:
    stream.write(result.stdout)
with (P / 'driver-help.stderr.txt').open('xb') as stream:
    stream.write(result.stderr)
report = dict(status='passed-preparation-only', actualCapturedInputs=len(inputs['inputs']),
    capturedMetadataFiles=2, priorCumulativeOverlays=246, syntaxParsedSources=sources,
    rootParameters=configuration['parameterBinding'], sources=configuration['sources'], generatedClasses=configuration['classes'],
    realHelpCommand=command, realHelpExitCode=result.returncode,
    helpStdoutSha256=sha(P / 'driver-help.stdout.txt'), helpStderrSha256=sha(P / 'driver-help.stderr.txt'),
    descriptionOnlyChange=True, legacyDescriptionTailPreserved=True,
    finalBusinessBindingProvided=True, metadataCandidateMaterialized=False,
    productionWritten=False, releaseApproved=False, wholeReleaseReviewPassed=False,
    fullBuildStarted=False, unitTestsRun=False, syntheticInputs=0, deviceOperations=0, gitCommands=0,
    boundary='Actual metadata/preimage/dependency rehash, AST syntax and --help only; final-input/materialize gates not executed.')
with (P / 'PREPARATION-CHECK.json').open('x', encoding='utf-8', newline='\n') as stream:
    json.dump(report, stream, ensure_ascii=False, indent=2)
    stream.write('\n')
print(json.dumps({k: report[k] for k in ['status', 'actualCapturedInputs', 'capturedMetadataFiles',
    'realHelpExitCode', 'metadataCandidateMaterialized', 'productionWritten', 'fullBuildStarted']}, ensure_ascii=False))
