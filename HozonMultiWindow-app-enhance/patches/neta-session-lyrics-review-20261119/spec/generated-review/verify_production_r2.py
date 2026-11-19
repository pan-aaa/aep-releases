from pathlib import Path
import hashlib
import json
import sys

HERE = Path(__file__).resolve().parent
R = HERE.parents[3]
P = R / 'patches/neta-session-lyrics-mainline-20261119'


def sha(path):
    with path.open('rb') as stream:
        return hashlib.file_digest(stream, 'sha256').hexdigest()


def read(path):
    return json.loads(path.read_bytes())


def pin(path):
    return dict(path=path.relative_to(R).as_posix(), bytes=path.stat().st_size, sha256=sha(path))


assert len(sys.argv) == 3, 'Require announced production generation and validation report hashes'
execution = read(P / 'PRODUCTION-GENERATION-R2-EXECUTION.json')
assert execution['exitCode'] == 0 and execution['productionGeneratorExecutions'] == 1
assert execution['totalProductionGeneratorAttempts'] == 2 and execution['successfulInstallCount'] == 1 and execution['failedAttemptInstalled'] is False
assert sha(R / execution['previousAttempt']['path']) == execution['previousAttempt']['sha256']
failed = read(R / execution['previousAttempt']['path'])
assert failed['exitCode'] == 2 and failed['productionGeneratorExecutions'] == 1
gp = R / execution['report']
assert sha(gp) == execution['sha256'] == sys.argv[1]
g = read(gp)
candidate_path = R / '.work/neta-source-static-20261119/candidate-generation-r2-2e3yexgs/report.json'
assert sha(candidate_path) == 'd429cf896137ab711a8be88350a274bd44b84a3f27652e7cac5da89d8d71b839'
candidate = read(candidate_path)
assert g['status'] == 'passed' and g['installed'] is True and g['inputsUnchanged'] and not g['stubInDex']
assert len(g['sources']) == 49 and len(g['generated']) == len(g['classInputs']) == 211
assert all(row['exitCode'] == 0 for row in g['commands']) and len(g['commands']) == 9
assert not g['closure']['unresolvedClasses'] and not g['staticChecks']['errors']
candidate_sources = {'target/java/' + row['path'].split('/target/java/', 1)[1]: row['sha256'] for row in candidate['sources']}
assert {row['path']: row['sha256'] for row in g['sources']} == candidate_sources
assert all(sha(R / path) == digest for path, digest in candidate_sources.items())
isolated = {row['class']: row for row in candidate['generated']}
assert {row['class'] for row in g['generated']} == isolated.keys()
for row in g['generated']:
    assert sha(R / row['path']) == sha(R / row['generatedPath']) == row['sha256'] == isolated[row['class']]['sha256']
work = R / g['work']
assert all(sha(work / row['path']) == row['sha256'] for row in g['classInputs'])
assert all(sha(R / row['path']) == row['sha256'] for row in g['dex'])

deltas = read(P / 'GENERATED-DELTAS.json')
assert deltas['status'] == 'every_production_class_matches_fixed_candidate'
assert deltas['productionGeneration']['sha256'] == sha(gp)
old_pin = read(P / 'BASELINE.json')['previousGeneration']
assert sha(R / old_pin['report']) == old_pin['sha256']
old = {row['class']: row for row in read(R / old_pin['report'])['generated']}
actual_changed = {row['class'] for row in g['generated'] if row['class'] not in old or row['sha256'] != old[row['class']]['sha256']}
assert len(actual_changed) == 14 and {row['owner'] for row in deltas['classes']} == actual_changed
assert set(deltas['addedClasses']) == isolated.keys() - old.keys() == {'Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics;', 'Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics$Input;'}
assert not deltas['removedClasses'] and len(isolated.keys() & old.keys()) == 209
for row in deltas['classes']:
    assert row['afterSha256'] == isolated[row['owner']]['sha256']
    assert row['beforeSha256'] == (None if row['new'] else old[row['owner']]['sha256'])

validation = P / 'validation-candidate'
assert sha(validation / 'REPORT.json') == sys.argv[2]
v = read(validation / 'REPORT.json')
assert v['status'] == 'passed' and v['sourceGenerationSha256'] == sha(gp)
assert v['strictDebugOnlyReadbackEqual'] and v['actualTargetUnchangedDuringValidation']
assert v['actualTargetDefinitions'] == 11316 and v['sdkDefinitions'] == 6270
assert v['selectedClasses'] == v['generatedClasses'] == 211
assert len(v['commands']) == 5 and all(row['exitCode'] == 0 for row in v['commands'])
abi = read(validation / 'SDK-ACTUAL-HOST-ABI.json')
assert not abi['errors'] and not abi['unresolvedInheritedMembers']
assert read(validation / 'READBACK-MISMATCHES.json') == []
assert sha(validation / 'candidate-host.dex') == v['assembledDexSha256']
host_inputs = read(validation / 'ACTUAL-HOST-INPUTS.json')
assert len(host_inputs) == 11316
assert all(sha(R / path) == digest for path, digest in host_inputs.items())
for row in read(HERE.parent / 'TOOLS-R2-CHECK.json')['inputPins']:
    assert sha(R / row['path']) == row['sha256']

paths = [gp, P / 'PRODUCTION-GENERATION-R2-EXECUTION.json', P / 'PRODUCTION-GENERATION-EXECUTION.json', P / 'APPLICATION.json',
         P / 'GENERATED-DELTAS.json', P / 'inspect_generated_r2.py', P / 'finalize_production_r2.py',
         P / 'validate_production_r2.py', P / 'PRODUCTION-VALIDATION-DRIVER.json', P / 'regenerate_features_relative_r2.py', P / 'generate_r2.py', P / 'TOOL-REVISION-R2.json', candidate_path,
         R / 'patches/neta-source-static-20261119/CANDIDATE.json',
         R / 'patches/neta-session-lyrics-review-20261119/spec/RESULT.json']
paths += [validation / name for name in ['REPORT.json', 'SDK-ACTUAL-HOST-ABI.json', 'ACTUAL-HOST-INPUTS.json', 'READBACK-MISMATCHES.json', 'candidate-host.dex']]
paths += sorted(path for directory in [work / 'logs', validation / 'logs'] for path in directory.glob('*') if path.is_file())
summary = dict(status='passed', generationSha256=sha(gp), validationSha256=sha(validation / 'REPORT.json'),
               sources=49, classes=211, changedIncludingNew=14, newClasses=2, unchanged=197,
               actualHostInputsFreshlyRehashed=11316, sdkDefinitions=6270, commandsPassed=14,
               strictReadbackEqual=True, assembledDexSha256=v['assembledDexSha256'], totalGenerationAttempts=2, successfulInstalls=1,
               inputPins=[pin(path) for path in paths], productionWrites=False, runtimeVerified=False)
(HERE / 'PRODUCTION-VERIFICATION.json').write_text(json.dumps(summary, indent=2) + '\n', encoding='utf-8')
print(json.dumps({key: value for key, value in summary.items() if key != 'inputPins'}))
