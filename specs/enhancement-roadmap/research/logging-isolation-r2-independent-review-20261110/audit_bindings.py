"""Read only the pinned source, origin and CLI bindings; retain independent review facts."""
from pathlib import Path
import ast
import hashlib
import json

ROOT = Path('E:/muwindown')
HERE = Path(__file__).resolve().parent
CANDIDATE = HERE.parent / 'logging-isolation-evidence-r2-20261110'
OLD = HERE.parent / 'logging-isolation-evidence-next-20261110'
OLD_REVIEW = HERE.parent / 'logging-isolation-independent-review-20261110'


def sha(data):
    return hashlib.sha256(data).hexdigest()


def read(path):
    return json.loads(path.read_bytes())


def write(name, value):
    with (HERE / name).open('x', encoding='utf-8') as stream:
        json.dump(value, stream, ensure_ascii=False, indent=2)
        stream.write('\n')


origins = read(CANDIDATE / 'ORIGIN.json')
origin_bindings = []
for item in origins['files']:
    source, copy = Path(item['source']), CANDIDATE / item['path']
    data = copy.read_bytes()
    assert data == source.read_bytes()
    assert len(data) == item['size_bytes'] and sha(data) == item['sha256']
    origin_bindings.append(item)
assert sha((OLD / 'SHA256.json').read_bytes()) == origins['oldSealSha256']
old_seal = read(OLD / 'SHA256.json')
for item in old_seal['files']:
    data = (OLD / item['path']).read_bytes()
    assert len(data) == item['size_bytes'] and sha(data) == item['sha256']
assert len(old_seal['files']) == old_seal['payload_files'] == 53

definitions = ('CASES.json', 'evidence.schema.json', 'INPUTS.json', 'static-reference.evidence.json')
for name in definitions:
    assert (CANDIDATE / name).read_bytes() == (OLD / name).read_bytes()
source_bindings = []
for item in read(CANDIDATE / 'INPUTS.json')['inputs']:
    data = (CANDIDATE / item['path']).read_bytes()
    assert len(data) == item['size_bytes'] and sha(data) == item['sha256']
    original = Path(item['original'])
    source_bindings.append(dict(item, currentOriginalSha256=sha(original.read_bytes()),
                                currentOriginalByteEqual=original.read_bytes() == data))
cases = read(CANDIDATE / 'CASES.json')
assert len(cases['cases']) == 9
anchors = cases['common_anchors'] + [a for case in cases['cases'] for a in case['anchors']]
assert len(anchors) == 55

author = read(CANDIDATE / 'CLI-ACCEPTANCE.json')
author_cli = []
for command in author['commands']:
    assert command['exit_code'] == command['expected_exit']
    for stream in ('stdout', 'stderr'):
        item = command[stream]
        data = (CANDIDATE / item['path']).read_bytes()
        assert len(data) == item['size_bytes'] and sha(data) == item['sha256']
    author_cli.append({'id': command['id'], 'exitCode': command['exit_code'],
                       'stdoutSha256': command['stdout']['sha256'],
                       'stderrSha256': command['stderr']['sha256']})
assert len(author_cli) == author['commandCount'] == 8
assert author['runtimeRuns'] == author['timingSamples'] == 0
assert not author['B_SPEC_001_runtimeBranchExercised']
fresh = read(HERE / 'CLI-REVIEW.json')
for command in fresh['commands']:
    for stream in ('stdout', 'stderr'):
        item = command[stream]
        data = (HERE / item['path']).read_bytes()
        assert len(data) == item['sizeBytes'] and sha(data) == item['sha256']
        child_receipt = read(HERE / 'cli' / (command['id'] + '.command.json'))
        assert child_receipt == command
assert fresh['commandCount'] == len(fresh['commands']) == 11
assert read(HERE / 'CLI-RUN.json')['exitCode'] == 0

tool = CANDIDATE / 'verify_logging_evidence.py'
tree = ast.parse(tool.read_bytes())
bundle = next(n for n in tree.body if isinstance(n, ast.ClassDef) and n.name == 'Bundle')
methods = {n.name: n for n in bundle.body if isinstance(n, ast.FunctionDef)}
anchors = {
    'artifact_initial_actual_bytes_hash': [242, 247, 257],
    'artifact_role_check_and_missing': [259, 271],
    'inventory_success_stdout_stderr_basis': [284, 298],
    'inventory_each_regular_capture_hash_size': [299, 316],
    'managed_name_kind_canonical': [318, 321],
    'before_only_selection_gate': [372, 378],
    'original_selection_model_and_comparison': [379, 392],
    'final_artifact_and_manifest_rehash': [612, 616],
    'no_behavior_or_performance_pass_exit_mapping': [617, 635],
    'whole_after_artifact_still_required_by_existing_run_dispatch': [530, 553],
}
checks = [
    {'condition': 'before inventory declares complete=false', 'staticResult': 'selection_ready false; written record with length adds missing and emits no preexisting_volume_choice'},
    {'condition': 'capture command missing or exit != 0', 'staticResult': 'capture_valid false; before basis cannot enable choice'},
    {'condition': 'successful capture lacks either stdout/stderr reference', 'staticResult': 'need returns false; before basis remains false'},
    {'condition': 'stdout/stderr role wrong, declared entity absent or digest differs', 'staticResult': 'Invalid rejection by role/path/actual-byte checks, not speculative choice violation'},
    {'condition': 'any managed regular file lacks full capture/hash', 'staticResult': 'name absent from captured_regular; all(managed_before captured) false'},
    {'condition': 'only unrelated non-managed full file bytes missing', 'staticResult': 'original missing remains; complete managed candidate basis can still enable comparison'},
    {'condition': 'after.complete false but sufficient before captured', 'staticResult': 'after completeness does not enter selection_ready; original expected-vs-selected remains reachable'},
    {'condition': 'after inventory entire artifact absent', 'staticResult': 'existing run dispatch requires before and after objects; no analyze invocation. Existing limitation outside exact B-SPEC-001 patch, not dynamic proof'},
    {'condition': 'other independent violation with selection basis missing', 'staticResult': 'original independent check and any(violated) exit4 aggregation remain unchanged'},
]
write('SOURCE-BINDINGS.json', {'status': 'passed', 'originBindings': origin_bindings,
                              'oldPayloadRehashed': 53, 'oldSealSha256': origins['oldSealSha256'],
                              'fixedDefinitionsByteEqual': list(definitions),
                              'fixedSourceSnapshots': source_bindings, 'caseCount': 9,
                              'anchorCount': 55, 'authorCliBindings': author_cli,
                              'freshCliBindingsRecalculated': 11,
                              'candidateModified': False, 'oldFailurePreserved': True})
write('TOOLS.json', {'status': 'passed', 'findingCount': 0, 'findings': [],
                    'candidateToolSha256': sha(tool.read_bytes()),
                    'exactScopeReceipt': 'EXACT-SCOPE.json',
                    'sourceBindingReceipt': 'SOURCE-BINDINGS.json',
                    'cliReceipt': 'CLI-REVIEW.json', 'lineAnchors': anchors,
                    'staticDataFlowChecks': checks,
                    'actualCliCalls': 11, 'authorExistingCliRecordsRehashed': 8,
                    'actualIsolationRuns': 0, 'actualTimingSamples': 0,
                    'runtimeBranchExercised': False, 'unitTestsRun': False,
                    'behavior': 'unverified', 'performance': 'unverified',
                    'performanceThreshold': 'unknown',
                    'knownLimits': [
                        'Digest integrity does not establish capture truth, complete listing or writer attribution.',
                        'No real isolation_run evidence: new selection branches and dynamic violation exits were not executed.',
                        'After.complete does not gate choice; missing entire after artifact still skips existing analyze dispatch.',
                        'TOCTOU, power loss, lock contention, synchronous I/O, lifecycle and all nine runtime scenarios remain unverified.',
                        'Accepted static-only repair does not close ticket04 or approve production application/release.']})
print(json.dumps({'status': 'passed', 'originBindings': len(origin_bindings),
                  'oldPayloadRehashed': 53, 'fixedSourceSnapshots': 6,
                  'caseCount': 9, 'sourceAnchors': 55, 'authorCliRecords': 8,
                  'freshCliRecords': 11, 'runtimeBranchExercised': False}))
