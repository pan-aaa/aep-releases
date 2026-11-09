"""Create an isolated exporter repair and inspect its AST and real historical export.

No generated log rows, unit tests, network or device actions.
"""
import ast
import difflib
import hashlib
import json
from pathlib import Path
import subprocess
import sys

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[1]
OLD = ROOT / 'patches/search-diagnostics-20261109/scripts/offline_music_export.py'
NEW = HERE / 'scripts/offline_music_export.py'
EXPECTED = 'f96d935df4e57cceffc544d28da33d563f3bd795645d41bcb2ffd9209057a4c0'

def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()

def write(name, value):
    (HERE / name).write_text(json.dumps(value, ensure_ascii=False, indent=2) + '\n', encoding='utf-8')

assert sha(OLD) == EXPECTED
assert not NEW.exists(), 'single-run candidate; retain previous evidence'
before = OLD.read_text(encoding='utf-8')
after = before
for old, new in [
    ('search_rows=[]; rejected=0;', 'search_rows=[]; search_rejected=0; rejected=0;'),
    ('if valid_search(row,parts):search_rows.append(row)\n      else:rejected+=1',
     'if valid_search(row,parts):search_rows.append(row)\n      else:search_rejected+=1'),
    ("search_result={'records':len(search_rows),'outcomes':", "search_result={'records':len(search_rows),'rejected_or_truncated':search_rejected,'outcomes':"),
    ('One bounded local observation per real search attempt,',
     'rejected_or_truncated counts identifiable v4 validation rejections only; global truncated lines remain in the existing legacy summaries. One bounded local observation per real search attempt,'),
    ("'search_records':len(search_rows),'rejected':rejected", "'search_records':len(search_rows),'search_rejected':search_rejected,'rejected':rejected"),
]:
    assert after.count(old) == 1, old
    after = after.replace(old, new, 1)
NEW.parent.mkdir()
NEW.write_text(after, encoding='utf-8', newline='\n')
(HERE / 'offline_music_export.py.diff').write_text(''.join(difflib.unified_diff(before.splitlines(True), after.splitlines(True), fromfile=str(OLD), tofile=str(NEW))), encoding='utf-8')
old_ast, new_ast = ast.parse(before), ast.parse(after)
old_functions = {n.name: ast.dump(n, include_attributes=False) for n in old_ast.body if isinstance(n, ast.FunctionDef)}
new_functions = {n.name: ast.dump(n, include_attributes=False) for n in new_ast.body if isinstance(n, ast.FunctionDef)}
assert old_functions.keys() == new_functions.keys()
assert all(old_functions[k] == new_functions[k] for k in old_functions if k != 'main')
main = next(n for n in new_ast.body if isinstance(n, ast.FunctionDef) and n.name == 'main')
v4 = next(n for n in ast.walk(main) if isinstance(n, ast.If) and ast.unparse(n.test) == "row.get('v') == '4'")
assert ast.unparse(v4.body[0].orelse[0]) == 'search_rejected += 1'
assert isinstance(v4.body[-1], ast.Continue)
assert not any(isinstance(n, ast.Name) and n.id == 'rejected' for n in ast.walk(v4))
increments = [n for n in ast.walk(main) if isinstance(n, ast.AugAssign) and ast.unparse(n.target) == 'search_rejected']
assert len(increments) == 1 and increments[0] is v4.body[0].orelse[0]
assignments = {n.targets[0].id: n.value for n in ast.walk(main) if isinstance(n, ast.Assign) and len(n.targets) == 1 and isinstance(n.targets[0], ast.Name)}
for name, counter in [('result','rejected'), ('availability_result','rejected'), ('search_result','search_rejected')]:
    fields = {ast.literal_eval(k): v for k,v in zip(assignments[name].keys, assignments[name].values)}
    assert ast.unparse(fields['rejected_or_truncated']) == counter
write('STATIC.json', {'status':'passed-ast-data-flow', 'v4InvalidCounter':'search_rejected', 'legacyCounter':'rejected', 'separateSearchSummary':True, 'v4ContinueBeforeLegacyRows':True, 'allValidatorsUnchanged':True, 'runtimeReproduction':False})
replay = json.loads((ROOT / 'patches/search-diagnostics-20261109/EXPORT-REPLAY.json').read_text(encoding='utf-8'))
logs = []
for relative, expected in replay['inputHashes'].items():
    path = ROOT / relative
    assert sha(path) == expected
    logs.append(path)
out = HERE / 'historical-export'
command = [sys.executable, '-X', 'utf8', '-B', str(NEW), *map(str,logs), '--out', str(out)]
run = subprocess.run(command, capture_output=True, text=True, encoding='utf-8')
(HERE / 'replay.stdout.txt').write_text(run.stdout, encoding='utf-8')
(HERE / 'replay.stderr.txt').write_text(run.stderr, encoding='utf-8')
assert run.returncode == 0, run.stderr
legacy = ['timeline.csv','summary.json','netease_availability.csv','netease_availability_summary.json']
comparisons = {name: {'before':sha(ROOT / 'patches/search-diagnostics-20261109/candidate-export' / name), 'after':sha(out / name)} for name in legacy}
assert all(v['before'] == v['after'] for v in comparisons.values())
summary = json.loads((out / 'search_diagnostics_summary.json').read_text(encoding='utf-8'))
assert summary['rejected_or_truncated'] == 0 and summary['records'] == 0
write('VERIFICATION.json', {'status':'passed-static-and-real-historical-replay','command':command,'exitCode':run.returncode,'inputHashes':replay['inputHashes'],'legacyOutputHashes':comparisons,'records':json.loads(run.stdout)['records'],'searchRecords':summary['records'],'realV4RuntimeVerified':False,'productionChanged':False,'boundary':'Static AST proves separated counter destinations. Historical inputs have no v4; no runtime malformed-v4 claim. No unit tests, fabricated device rows, network or ADB.'})
write('INPUT.json', {'candidateExporter':{'path':str(OLD.relative_to(ROOT)), 'sha256':EXPECTED}, 'productionExporter':{'path':'scripts/offline_music_export.py','sha256':sha(ROOT / 'scripts/offline_music_export.py')}, 'unchangedJavaCandidate':'patches/search-diagnostics-20261109','supersedesExporterOnly':True,'finding':'SPEC-01'})
write('OUTPUT-SHA256.json', {str(p.relative_to(HERE)):sha(p) for p in sorted(HERE.rglob('*')) if p.is_file() and p.name != 'OUTPUT-SHA256.json'})
print(json.dumps({'status':'passed','candidateSha256':sha(NEW),'records':json.loads(run.stdout)['records'],'oldOutputsIdentical':True}))
