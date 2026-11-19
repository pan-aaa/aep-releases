"""Seal/check candidate preparation only; this is not the V226 release FREEZE."""
from pathlib import Path
import argparse
import ast
import hashlib
import json
import sys
from _v226_inputs import add_arguments, load

P = Path(__file__).resolve().parent
R = P.parents[1]
PY = Path('E:/WorkBuddy/resources/vendor/python/python.exe')
EXCLUDED = {'MANIFEST.json', 'SEAL.json', 'REVIEW-RECEIPT.json', 'FREEZE.json'}


def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def read(name):
    return json.loads((P / name).read_bytes())


def save(name, value):
    with (P / name).open('x', encoding='utf-8', newline='\n') as stream:
        json.dump(value, stream, ensure_ascii=False, indent=2)
        stream.write('\n')


def payloads():
    rows = {}
    for path in sorted(P.rglob('*')):
        name = path.relative_to(P).as_posix()
        assert not path.is_symlink() and not getattr(path, 'is_junction', lambda: False)()
        if path.is_file() and name not in EXCLUDED:
            rows[name] = dict(bytes=path.stat().st_size, sha256=sha(path))
    return rows


parser = argparse.ArgumentParser(description=__doc__)
add_arguments(parser)
parser.add_argument('--check', action='store_true')
args = parser.parse_args()
configuration = load(args)
assert Path.cwd().resolve() == R and Path(sys.executable).resolve() == PY.resolve()
assert not sys.flags.optimize and sys.dont_write_bytecode
checks = read('PREPARATION-CHECK.json')
assert checks['rootParameters'] == configuration['parameterBinding']
assert checks['status'] == 'passed-candidate-preparation-only' and checks['realHelpExitCode'] == 0
assert checks['approvalExecuted'] is checks['freezeExecuted'] is checks['fullBuildStarted'] is False
for name, digest in checks['syntaxParsedSources'].items():
    assert sha(P / name) == digest, name
    ast.parse((P / name).read_bytes(), filename=name)
for name, key in [('driver-help.stdout.txt', 'helpStdoutSha256'), ('driver-help.stderr.txt', 'helpStderrSha256')]:
    assert sha(P / name) == checks[key]
for name, row in read('ORIGINS.json')['files'].items():
    assert sha(P / 'sources' / name) == sha(R / name) == row['sha256'], name
if not args.check:
    assert not any((P / name).exists() for name in ['RESULT.json', 'MANIFEST.json', 'SEAL.json',
                                                  'REVIEW-RECEIPT.json', 'FREEZE.json'])
    save('RESULT.json', dict(status='prepared-freeze-driver-candidate-awaiting-whole-release-review',
         revision='V2.0.26', buildOwnerThread='01a1b52c-b023-7ea1-a393-445e36c96569',
         sourceRootThread='01a1de30-b0e5-7c60-a4f1-314b6aa48cb0',
         driverSha256=sha(P / 'freeze_inputs.py'), originFiles=checks['originFiles'],
         actualMaterializedWhitelist=checks['actualMaterializedWhitelist'],
         expectedSources=configuration['sources'], expectedGeneratedClasses=configuration['classes'], maxReaders=8,
         rootParameters=configuration['parameterBinding'],
         parallelInventoryExecuted=False, fullInventoryExecuted=False,
         rootFinalMetadataPinsProvided=False, wholeReleaseReviewPassed=False,
         productionWritten=False, gitWritten=False, approvalExecuted=False, freezeExecuted=False,
         checkModeExecuted=False, fullBuildStarted=False, unitTestsRun=False,
         runtimeVerified=False, deviceOperations=0,
         pending='Root metadata application and five actual final pins; once-only whole-release independent review '
                 'must bind this immutable driver/MANIFEST/SEAL and freezeDriverReviewed=true. '
                 'Then root approves/commits/freezes; unique builder needs separate startup authorization '
                 'after all required issue closures under the final root release scope.'))
    rows = payloads()
    save('MANIFEST.json', dict(scope='v226-freeze-driver-candidate-only', files=rows,
                              excludedRootFiles=sorted(EXCLUDED)))
    save('SEAL.json', dict(status='sealed-freeze-driver-candidate-only',
         manifestSha256=sha(P / 'MANIFEST.json'), resultSha256=sha(P / 'RESULT.json'),
         files=len(rows), bytes=sum(row['bytes'] for row in rows.values()),
         productionWritten=False, approvalExecuted=False, freezeExecuted=False, fullBuildStarted=False))
sealed = read('SEAL.json')
assert sha(P / 'MANIFEST.json') == sealed['manifestSha256'] and sha(P / 'RESULT.json') == sealed['resultSha256']
assert payloads() == read('MANIFEST.json')['files']
assert len(payloads()) == sealed['files'] and sum(row['bytes'] for row in payloads().values()) == sealed['bytes']
print(json.dumps(dict(status='verified-freeze-driver-candidate-only', files=sealed['files'], bytes=sealed['bytes'],
     driverSha256=sha(P / 'freeze_inputs.py'), manifestSha256=sha(P / 'MANIFEST.json'),
     sealSha256=sha(P / 'SEAL.json'), resultSha256=sha(P / 'RESULT.json'),
     productionWritten=False, approvalExecuted=False, freezeExecuted=False, fullBuildStarted=False)))
