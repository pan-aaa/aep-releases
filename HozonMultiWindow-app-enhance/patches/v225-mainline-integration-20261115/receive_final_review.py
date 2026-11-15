"""Receive fixed independent static review; never approve, freeze or build."""
from pathlib import Path
import hashlib
import json
import sys

P = Path(__file__).resolve().parent
R = P.parents[1]
sha = lambda path: hashlib.sha256(path.read_bytes()).hexdigest()
read = lambda path: json.loads(path.read_bytes())
assert Path.cwd().resolve() == R
assert Path(sys.executable).resolve() == Path('E:/WorkBuddy/resources/vendor/python/python.exe').resolve()
assert not sys.flags.optimize and sys.dont_write_bytecode
assert not (P / 'FINAL-REVIEW-RECEPTION.json').exists()
parameters = read(P / 'ROOT-PARAMETERS.json')
V = R / parameters['reviewDirectory']
seal = read(V / 'SEAL.json')
assert seal['scope'] == parameters['reviewScope']
for name, key in [('MANIFEST.json', 'manifestSha256'), ('RESULT.json', 'resultSha256'),
                  ('REVIEW.md', 'reviewSha256'), ('PRODUCTION-SNAPSHOT.json', 'productionSnapshotSha256'),
                  ('ROOT-PINS.json', 'rootPinsSha256')]:
    assert sha(V / name) == seal[key], name
rows = read(V / 'MANIFEST.json')
assert isinstance(rows, list) and rows
actual = {path.relative_to(V).as_posix() for path in V.rglob('*')
          if path.is_file() and path.name not in {'MANIFEST.json', 'SEAL.json', 'POST-SEAL.json'}}
assert {row['path'] for row in rows} == actual
assert len(actual) == len(rows) == seal['files']
assert sum(row['bytes'] for row in rows) == seal['bytes']
for row in rows:
    path = V / row['path']
    assert path.resolve().is_relative_to(V.resolve())
    assert path.stat().st_size == row['bytes'] and sha(path) == row['sha256'], row['path']
assert (V / 'ROOT-PINS.json').read_bytes() == (P / 'FINAL-REVIEW-PINS.json').read_bytes()
pins = read(V / 'ROOT-PINS.json')
for relative, digest in pins['files'].items():
    assert sha(R / relative) == digest, relative
result = read(V / 'RESULT.json')
assert result['standards']['openFindings'] == result['spec']['openFindings'] == 0
assert result['independentAuditExitCode'] == 0 and result['manualReviewComplete'] is True
assert result['freezeDriverReviewed'] is True
for key in ('runtimeVerified', 'crossAppOemFixed', 'fullReflectionAbiVerified',
            'newApkBuiltByReviewer', 'releaseApprovedByReviewer'):
    assert result[key] is False, key
sys.path.insert(0, str(R / 'scripts'))
from reverify_release import inventory
before = inventory()
assert read(V / 'PRODUCTION-SNAPSHOT.json')['inputs'] == before
assert read(P / 'FINAL-RELEASE-INPUTS.json') == before
assert read(R / 'metadata/release-plan.json')['reviewed'] is False
assert inventory() == before
receipt = dict(status='received-independent-v225-static-review',
    reviewDirectory=parameters['reviewDirectory'], reviewScope=parameters['reviewScope'],
    reviewResultSha256=sha(V / 'RESULT.json'), reviewSealSha256=sha(V / 'SEAL.json'),
    manifestSha256=sha(V / 'MANIFEST.json'), payloadFiles=len(rows), payloadBytes=seal['bytes'],
    productionInputs=len(before), rootPinsSha256=sha(P / 'FINAL-REVIEW-PINS.json'),
    productionUnchanged=True, reviewed=False, releaseApproved=False,
    fullBuildStarted=False, runtimeVerified=False, unitTestsRun=False, deviceOperations=0)
with (P / 'FINAL-REVIEW-RECEPTION.json').open('x', encoding='utf-8', newline='\n') as stream:
    json.dump(receipt, stream, ensure_ascii=False, indent=2)
    stream.write('\n')
print(json.dumps(receipt, ensure_ascii=False), flush=True)
