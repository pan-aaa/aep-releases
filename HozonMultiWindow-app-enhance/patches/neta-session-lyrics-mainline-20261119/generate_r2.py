"""Run reviewed argv spelling adapter after retained original failure; one install."""
from pathlib import Path
import hashlib
import json
import os
import subprocess
import sys

P = Path(__file__).resolve().parent
R = P.parent.parent


def read(path):
    return json.loads(path.read_bytes())


def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


assert Path.cwd().resolve() == R and sys.dont_write_bytecode and not sys.flags.optimize
assert Path(sys.executable).resolve() == Path(read(R / 'metadata/local-tools.json')['python']).resolve()
application = read(P / 'APPLICATION.json')
assert application['status'] == 'reviewed_session_lyrics_source_deltas_applied'
assert all(sha(R / path) == digest for path, digest in application['sources'].items())
assert all(sha(R / row['path']) == row['sha256'] for row in application['reviews'])
assert sha(R / application['candidateManifest']['path']) == application['candidateManifest']['sha256']
sys.path.insert(0, str(R / 'scripts'))
from release_contract import current_inputs
expected_inputs = read(P / 'PRODUCTION-INPUTS-BEFORE.json')
expected_inputs.update(application['sources'])
actual_inputs = {'target/decoded/' + path: value for path, value in current_inputs().items()}
for root, pattern in [('target/java', '*.java'), ('scripts', '*.py'), ('metadata', '*.json')]:
    for path in (R / root).rglob(pattern):
        actual_inputs[path.relative_to(R).as_posix()] = sha(path)
assert actual_inputs == expected_inputs and len(actual_inputs) == 14735
for path, row in read(R / 'patches/pause-boundary-mainline-20261115/PRESERVATION.json')['unrelatedFiles'].items():
    assert sha(R / path) == row['sha256'] and (R / path).stat().st_size == row['bytes'], path
baseline = read(P / 'BASELINE.json')
assert sha(R / 'metadata/release-plan.json') == baseline['releasePlanSha256']
old = read(R / baseline['previousGeneration']['report'])
assert sha(R / baseline['previousGeneration']['report']) == baseline['previousGeneration']['sha256']
generator = R / 'scripts/regenerate_features.py'
assert sha(generator) == old['generatorScripts']['scripts/regenerate_features.py']
failed = read(P / 'PRODUCTION-GENERATION-EXECUTION.json')
assert failed['exitCode'] == 2 and failed['productionGeneratorExecutions'] == 1
failed_report = R / '.work/feature-generation-j12mij_7/report.json'
assert sha(failed_report) == '75ad325ab7ae5da1a30ad29c5ec015fcf2b6dc03371d1c6151814c37c9a172cb'
assert read(failed_report)['installed'] is False and read(failed_report)['status'] == 'failed'
adapter = P / 'regenerate_features_relative_r2.py'
assert sha(adapter) == 'ab108a2081cbc4f39d3b4181d447b71e74d66f17fdf2df3a505db93e09e6c907'
assert not (P / 'PRODUCTION-GENERATION-R2-EXECUTION.json').exists()
for name in ['production-generation-r2.stdout.txt', 'production-generation-r2.stderr.txt']:
    assert not (P / name).exists(), 'Keep failed generator evidence; do not rerun this entry'
command = [sys.executable, '-X', 'utf8', '-B', str(adapter), '--install']
env = os.environ.copy()
env['PYTHONDONTWRITEBYTECODE'] = '1'
result = subprocess.run(command, cwd=R, env=env, capture_output=True,
                        creationflags=subprocess.CREATE_NO_WINDOW)
(P / 'production-generation-r2.stdout.txt').write_bytes(result.stdout)
(P / 'production-generation-r2.stderr.txt').write_bytes(result.stderr)
receipt = dict(command=command, exitCode=result.returncode, productionGeneratorExecutions=1,
               generatorSha256=sha(generator), adapterSha256=sha(adapter), totalProductionGeneratorAttempts=2,
               previousAttempt=dict(path='patches/neta-session-lyrics-mainline-20261119/PRODUCTION-GENERATION-EXECUTION.json',
                                    sha256=sha(P / 'PRODUCTION-GENERATION-EXECUTION.json')),
               failedAttemptInstalled=False, successfulInstallCount=1 if result.returncode == 0 else 0,
               applicationSha256=sha(P / 'APPLICATION.json'),
               stdoutSha256=sha(P / 'production-generation-r2.stdout.txt'),
               stderrSha256=sha(P / 'production-generation-r2.stderr.txt'))
if result.returncode == 0:
    last = json.loads(result.stdout.decode('utf-8').splitlines()[-1])
    assert last['status'] == 'passed' and last['installed'] is True
    assert sha(R / last['report']) == last['sha256']
    receipt.update(report=last['report'], sha256=last['sha256'])
with (P / 'PRODUCTION-GENERATION-R2-EXECUTION.json').open('x', encoding='utf-8', newline='\n') as stream:
    json.dump(receipt, stream, ensure_ascii=False, indent=2)
    stream.write('\n')
assert result.returncode == 0, 'Inspect retained production-generation logs'
print(json.dumps(receipt, ensure_ascii=False))
