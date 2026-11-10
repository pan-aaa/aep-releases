"""Record read-only CLI review of sealed definitions and existing static/control files."""
from pathlib import Path
from datetime import datetime, timezone
import ast
import difflib
import hashlib
import json
import subprocess
import sys

ROOT = Path('E:/muwindown')
HERE = Path(__file__).resolve().parent
CANDIDATE = HERE.parent / 'logging-isolation-evidence-r2-20261110'
OLD_REVIEW = HERE.parent / 'logging-isolation-independent-review-20261110'
PYTHON = Path('E:/WorkBuddy/resources/vendor/python/python.exe')
EXPECTED_SEAL = '7886526900da7da66f5725f1aae759fb2f961aed5d5d8acea45202c4b598e712'
EXPECTED_TOOL = '53e76ea16b1dcbfa43806a9b1082cca1d221393e373baf0e8fc89e681f55b7b6'
EXPECTED_OLD_REVIEW = '0362f90bb73134bc8af411226efaee3ba5a5b706f6cf30be62470a5b7d6f62d9'
assert Path.cwd() == ROOT and Path(sys.executable).resolve() == PYTHON.resolve()
assert not sys.flags.optimize


def now():
    return datetime.now(timezone.utc).isoformat()


def sha(data):
    return hashlib.sha256(data).hexdigest()


def read(path):
    return json.loads(path.read_bytes())


def write(name, value):
    path = HERE / name
    with path.open('x', encoding='utf-8') as stream:
        json.dump(value, stream, ensure_ascii=False, indent=2)
        stream.write('\n')


def verify_payload():
    manifest = CANDIDATE / 'SHA256.json'
    assert sha(manifest.read_bytes()) == EXPECTED_SEAL
    seal = read(manifest)
    assert seal['payload_files'] == 42 and seal['payload_bytes'] == 279655
    bindings = []
    for item in seal['files']:
        path = CANDIDATE / item['path']
        assert path.resolve().is_relative_to(CANDIDATE.resolve())
        data = path.read_bytes()
        assert len(data) == item['size_bytes'] and sha(data) == item['sha256'], item['path']
        bindings.append(item)
    assert len(bindings) == 42 and sum(i['size_bytes'] for i in bindings) == 279655
    assert sha((CANDIDATE / 'verify_logging_evidence.py').read_bytes()) == EXPECTED_TOOL
    assert sha((OLD_REVIEW / 'REVIEW.json').read_bytes()) == EXPECTED_OLD_REVIEW
    return {'sealSha256': EXPECTED_SEAL, 'payloadFiles': len(bindings),
            'payloadBytes': sum(i['size_bytes'] for i in bindings), 'bindings': bindings,
            'toolSha256': EXPECTED_TOOL, 'oldReviewSha256': EXPECTED_OLD_REVIEW}


pre = verify_payload()
write('CANDIDATE-BEFORE.json', pre)
old_path = CANDIDATE / 'before/verify_logging_evidence.py'
new_path = CANDIDATE / 'verify_logging_evidence.py'
old_text, new_text = old_path.read_text(encoding='utf-8'), new_path.read_text(encoding='utf-8')
actual_diff = ''.join(difflib.unified_diff(old_text.splitlines(True), new_text.splitlines(True),
                                         fromfile='sealed-before/verify_logging_evidence.py',
                                         tofile='r2/verify_logging_evidence.py'))
assert actual_diff == (CANDIDATE / 'verify_logging_evidence.py.diff').read_text(encoding='utf-8')
with (HERE / 'EXACT-DIFF.patch').open('x', encoding='utf-8') as stream:
    stream.write(actual_diff)

old_tree, new_tree = ast.parse(old_text), ast.parse(new_text)
for path in (new_path, CANDIDATE / 'record_cli.py', CANDIDATE / 'capture.py',
             CANDIDATE / 'verify_seal.py', Path(__file__)):
    compile(ast.parse(path.read_bytes(), filename=str(path)), str(path), 'exec')


def methods(tree):
    bundle = next(n for n in tree.body if isinstance(n, ast.ClassDef) and n.name == 'Bundle')
    return {n.name: n for n in bundle.body if isinstance(n, ast.FunctionDef)}


old, new = methods(old_tree), methods(new_tree)
assert old.keys() == new.keys()
changed = [name for name in old if ast.dump(old[name]) != ast.dump(new[name])]
assert changed == ['__init__', 'inventory', 'analyze_inventories']
old_select = next(n for n in old['analyze_inventories'].body if isinstance(n, ast.If)
                  and ast.unparse(n.test) == "obs['record_bytes'] is not None")
new_select = next(n for n in new['analyze_inventories'].body if isinstance(n, ast.If)
                  and ast.unparse(n.test) == "obs['record_bytes'] is not None and selection_ready")
assert ast.dump(ast.Module(body=old_select.body, type_ignores=[])) == ast.dump(
    ast.Module(body=new_select.body, type_ignores=[]))
remaining = [ast.dump(n) for n in new['analyze_inventories'].body if n is not new_select]
cursor = 0
for node in old['analyze_inventories'].body:
    if node is not old_select:
        cursor = remaining.index(ast.dump(node), cursor) + 1
old_top = [ast.dump(n) for n in old_tree.body if not isinstance(n, ast.ClassDef) or n.name != 'Bundle']
new_top = [ast.dump(n) for n in new_tree.body if not isinstance(n, ast.ClassDef) or n.name != 'Bundle']
assert old_top == new_top
write('EXACT-SCOPE.json', {'status': 'passed', 'changedMethods': changed,
                         'exactDiffMatchesSealedPatch': True,
                         'selectionBodyAstUnchanged': True,
                         'otherAnalyzeStatementsUnchangedInOrder': True,
                         'allNonBundleTopLevelAstUnchanged': True,
                         'allOtherBundleMethodsUnchanged': True,
                         'runtimeBranchExecuted': False})

commands = []


def run(name, arguments, expected):
    argv = [str(PYTHON), '-X', 'utf8', '-B', *map(str, arguments)]
    started = now()
    result = subprocess.run(argv, cwd=ROOT, capture_output=True)
    streams = {}
    for stream_name, data in (('stdout', result.stdout), ('stderr', result.stderr)):
        path = HERE / 'cli' / (name + '.' + stream_name + '.txt')
        with path.open('xb') as output:
            output.write(data)
        streams[stream_name] = {'path': path.relative_to(HERE).as_posix(),
                                'sizeBytes': len(data), 'sha256': sha(data)}
    command = {'id': name, 'argv': argv, 'cwd': str(ROOT), 'startedUtc': started,
               'endedUtc': now(), 'exitCode': result.returncode, 'expectedExitCode': expected,
               **streams}
    commands.append(command)
    write('cli/' + name + '.command.json', command)
    if result.returncode != expected:
        write('CLI-FAILURE.json', {'command': command, 'priorCommands': commands,
                                 'candidateModified': False, 'runtimeRuns': 0})
        raise RuntimeError('Unexpected CLI exit; raw output retained: ' + name)
    return None if name == 'help' else json.loads(result.stdout)


tool = CANDIDATE / 'verify_logging_evidence.py'
run('seal_before', [CANDIDATE / 'verify_seal.py', '--expected-seal-sha256', EXPECTED_SEAL], 0)
run('help', [tool, '--help'], 0)
definition = run('definition', [tool, '--check-definition'], 0)
assert definition['case_count'] == 9 and definition['fixed_sources'] == 6
assert definition['historical_runtime_scenarios'] == 0
static = read(CANDIDATE / 'static-reference.evidence.json')
assert static['kind'] == 'static_reference'
assert all(c['state'] == 'not_run' and c['runs'] == [] for c in static['cases'])
structure = run('static_structure', [tool, '--root', CANDIDATE, '--manifest',
                                   'static-reference.evidence.json', '--structure-only'], 0)
evidence = run('static_evidence', [tool, '--root', CANDIDATE, '--manifest',
                                 'static-reference.evidence.json'], 3)
for result in (structure, evidence):
    assert result['structure'] == result['integrity'] == 'valid'
    assert result['behavior'] == result['performance'] == 'unverified'
    assert result['performance_threshold'] == 'unknown'
    assert result['run_count'] == 0 and result['case_count'] == 9
    assert all(case['behavior'] == 'unverified' and case['runs'] == [] for case in result['cases'])
run('raw_receipt_control', [tool, '--root', CANDIDATE, '--manifest', 'inputs/static_receipt.json'], 2)
run('parent_path_control', [tool, '--root', CANDIDATE, '--manifest', '../static-reference.evidence.json'], 2)
run('missing_manifest_control', [tool, '--root', CANDIDATE, '--manifest', 'nonexistent.evidence.json'], 2)
run('definition_conflict_control', [tool, '--check-definition', '--root', CANDIDATE], 2)
run('missing_argument_control', [tool], 2)
run('seal_after', [CANDIDATE / 'verify_seal.py', '--expected-seal-sha256', EXPECTED_SEAL], 0)
post = verify_payload()
assert pre == post
write('CANDIDATE-AFTER.json', post)
write('CLI-REVIEW.json', {'status': 'passed', 'commandCount': len(commands),
                          'commands': commands, 'definition': definition,
                          'candidateBeforeAfterEqual': True, 'runtimeRuns': 0,
                          'timingSamples': 0, 'runtimeBranchExecuted': False,
                          'unitTestsRun': False, 'fabricatedEvidence': False,
                          'behavior': 'unverified', 'performance': 'unverified',
                          'performanceThreshold': 'unknown',
                          'scope': 'Fresh real CLI against sealed static definitions, existing not_run bundle and invalid control metadata only.'})
print(json.dumps({'status': 'passed', 'commandCount': len(commands),
                  'definitionExit': 0, 'structureExit': 0, 'staticEvidenceExit': 3,
                  'invalidControlsExit': 2, 'candidateBeforeAfterEqual': True,
                  'runtimeRuns': 0, 'timingSamples': 0, 'runtimeBranchExecuted': False}))
