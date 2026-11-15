"""Seal preparation evidence only; future materialized/ is a separately inventoried output."""
from pathlib import Path
import argparse
import ast
import hashlib
import json
import sys
from _v225_inputs import add_arguments, load

P = Path(__file__).resolve().parent
R = P.parents[1]
PY = Path('E:/WorkBuddy/resources/vendor/python/python.exe')
EXCLUDED = {'MANIFEST.json', 'SEAL.json'}


def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def read(path):
    return json.loads(path.read_bytes())


def save(name, value):
    with (P / name).open('x', encoding='utf-8', newline='\n') as stream:
        json.dump(value, stream, ensure_ascii=False, indent=2)
        stream.write('\n')


def payloads():
    values = {}
    for path in sorted(P.rglob('*')):
        relative = path.relative_to(P).as_posix()
        assert not path.is_symlink() and not path.is_junction(), relative
        if path.is_file() and relative not in EXCLUDED and not relative.startswith('materialized/'):
            values[relative] = dict(bytes=path.stat().st_size, sha256=sha(path))
    return values


def verify_inputs():
    inputs = read(P / 'INPUTS.json')
    assert inputs['rootParameters'] == configuration['parameterBinding']
    for relative, row in inputs['inputs'].items():
        before, live = P / 'before' / relative, R / relative
        assert before.stat().st_size == live.stat().st_size == row['bytes']
        assert sha(before) == sha(live) == row['sha256'], relative
    checks = read(P / 'PREPARATION-CHECK.json')
    assert checks['status'] == 'passed-preparation-only' and checks['realHelpExitCode'] == 0
    for name, digest in checks['syntaxParsedSources'].items():
        assert sha(P / name) == digest, name
    for path in P.glob('*.py'):
        ast.parse(path.read_bytes(), filename=str(path))
    assert sha(P / 'driver-help.stdout.txt') == checks['helpStdoutSha256']
    assert sha(P / 'driver-help.stderr.txt') == checks['helpStderrSha256']
    assert sha(P / 'AEP-PREFIX.txt') == inputs['descriptionPrefixSha256']
    old = read(P / 'before/metadata/aep.json')
    new = read(P / 'preview/metadata/aep.json')
    assert new == dict(old, description=(P / 'AEP-PREFIX.txt').read_text(encoding='utf-8')
                      + old['description'].split('\n', 2)[2])


parser = argparse.ArgumentParser(description=__doc__)
add_arguments(parser)
parser.add_argument('--check', action='store_true')
options = parser.parse_args()
configuration = load(options)
assert Path(sys.executable).resolve() == PY.resolve() and not sys.flags.optimize and sys.dont_write_bytecode
verify_inputs()
if not options.check:
    assert not (P / 'materialized').exists()
    save('RESULT.json', dict(status='prepared-only-with-pinned-final-business-inputs', revision='V2.0.25',
         expectedGeneration=read(P / 'INPUTS.json')['expectedGeneration'],
         rootParameters=configuration['parameterBinding'],
         inputMetadataSha256={rel: sha(R / rel) for rel in ['metadata/release-plan.json', 'metadata/aep.json']},
         cumulativeGateBaseline='multiwindow-05.33.33-20261106-185723972',
         userComparisonBaseline='multiwindow-05.33.33-20261114-190655486',
         existingWhitelist=246, expectedFinalSources=configuration['sources'], expectedFinalGeneratedClasses=configuration['classes'],
         finalBusinessBindingProvided=True, metadataCandidateMaterialized=False,
         wholeReleaseReviewRequiredBeforeMaterialize=False, reviewed=False,
         productionWritten=False, releaseApproved=False, freezeCreated=False,
         fullBuildStarted=False, unitTestsRun=False, syntheticEvents=0, gitCommands=0,
         deviceOperations=0, remoteOperations=0, runtimeVerified=False,
         evidence={name: sha(P / name) for name in ['INPUTS.json', 'PREPARATION-CHECK.json', 'REPORT.md',
                   'PLAN.md', 'ROOT-BINDING-CONTRACT.md', 'UPDATE-NOTES-DRAFT.md',
                   'COMMANDS.md', 'prepare_metadata_candidate.py', 'preview/metadata/aep.json']},
         pending='Final business inputs are pinned. Await root authorization to materialize locally; then root reviews/applies metadata, runs actual contracts and whole-release review, approves/freezes, and separately authorizes the unique build after all required issue closures.'))
    values = payloads()
    save('MANIFEST.json', dict(scope='v225-release-preparation-builder', files=values,
         excludedRootFiles=sorted(EXCLUDED), excludedOutputSubtrees=['materialized/']))
    save('SEAL.json', dict(scope='v225-release-preparation-builder', status='sealed-preparation-only',
         manifestSha256=sha(P / 'MANIFEST.json'), resultSha256=sha(P / 'RESULT.json'),
         files=len(values), bytes=sum(row['bytes'] for row in values.values()),
         productionWritten=False, metadataCandidateMaterialized=False, fullBuildStarted=False))
seal = read(P / 'SEAL.json')
assert sha(P / 'MANIFEST.json') == seal['manifestSha256'] and sha(P / 'RESULT.json') == seal['resultSha256']
values = payloads()
assert values == read(P / 'MANIFEST.json')['files'] and len(values) == seal['files']
assert sum(row['bytes'] for row in values.values()) == seal['bytes']
print(json.dumps(dict(status='verified-preparation-only', files=seal['files'], bytes=seal['bytes'],
     manifestSha256=sha(P / 'MANIFEST.json'), sealSha256=sha(P / 'SEAL.json'), resultSha256=sha(P / 'RESULT.json'),
     productionWritten=False, finalBusinessBindingProvided=True, fullBuildStarted=False)))
