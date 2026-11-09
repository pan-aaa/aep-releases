"""Independently inspect exact source changes and AST; no parser/fixture execution."""
import ast
import difflib
import json
from recheck_common import *

require_runtime()
prior, _ = prior_payload()
repair_payload()
old_path = CANDIDATE / 'scripts/offline_music_export.py'
new_path = REPAIR / 'scripts/offline_music_export.py'
old_text = old_path.read_text(encoding='utf-8')
new_text = new_path.read_text(encoding='utf-8')

# Exact inverse of the five allowed edits; the result must be the entire original.
allowed = [
    ('search_rows=[]; search_rejected=0; rejected=0;', 'search_rows=[]; rejected=0;'),
    ('if valid_search(row,parts):search_rows.append(row)\n      else:search_rejected+=1',
     'if valid_search(row,parts):search_rows.append(row)\n      else:rejected+=1'),
    ("search_result={'records':len(search_rows),'rejected_or_truncated':search_rejected,'outcomes':",
     "search_result={'records':len(search_rows),'outcomes':"),
    ('rejected_or_truncated counts identifiable v4 validation rejections only; global truncated lines remain in the existing legacy summaries. One bounded local observation per real search attempt,',
     'One bounded local observation per real search attempt,'),
    ("'search_records':len(search_rows),'search_rejected':search_rejected,'rejected':rejected",
     "'search_records':len(search_rows),'rejected':rejected")]
restored = new_text
for newer, older in allowed:
    assert restored.count(newer) == 1, newer
    restored = restored.replace(newer, older, 1)
assert restored == old_text, 'Unreviewed source difference'
diff = ''.join(difflib.unified_diff(old_text.splitlines(True), new_text.splitlines(True),
                                  fromfile=str(old_path), tofile=str(new_path)))
assert diff == (REPAIR / 'offline_music_export.py.diff').read_text(encoding='utf-8')
with (HERE / 'EXACT-DIFF.diff').open('x', encoding='utf-8', newline='\n') as stream:
    stream.write(diff)

old_ast, new_ast = ast.parse(old_text), ast.parse(new_text)
dump = lambda node: ast.dump(node, include_attributes=False)
old_functions = {node.name: node for node in old_ast.body if isinstance(node, ast.FunctionDef)}
new_functions = {node.name: node for node in new_ast.body if isinstance(node, ast.FunctionDef)}
assert old_functions.keys() == new_functions.keys()
assert all(dump(node) == dump(new_functions[name]) for name, node in old_functions.items() if name != 'main')
assert [dump(node) for node in old_ast.body if not isinstance(node, ast.FunctionDef)] == [
       dump(node) for node in new_ast.body if not isinstance(node, ast.FunctionDef)]
main = new_functions['main']
v4 = next(node for node in ast.walk(main) if isinstance(node, ast.If)
          and ast.unparse(node.test) == "row.get('v') == '4'")
assert len(v4.body) == 2 and not v4.orelse and isinstance(v4.body[-1], ast.Continue)
branch = v4.body[0]
assert isinstance(branch, ast.If) and ast.unparse(branch.test) == 'valid_search(row, parts)'
assert ast.unparse(branch.body[0]) == 'search_rows.append(row)' and len(branch.body) == 1
assert ast.unparse(branch.orelse[0]) == 'search_rejected += 1' and len(branch.orelse) == 1
assert not any(isinstance(node, ast.Name) and node.id in {'rejected', 'rows', 'availability_rows'} for node in ast.walk(v4))
initializers = [node for node in ast.walk(main) if isinstance(node, ast.Assign)
                and any(isinstance(target, ast.Name) and target.id == 'search_rejected' for target in node.targets)]
assert len(initializers) == 1 and ast.literal_eval(initializers[0].value) == 0
increments = [node for node in ast.walk(main) if isinstance(node, ast.AugAssign)
              and isinstance(node.target, ast.Name) and node.target.id == 'search_rejected']
assert increments == branch.orelse
assignments = {node.targets[0].id: node.value for node in ast.walk(main)
               if isinstance(node, ast.Assign) and len(node.targets) == 1 and isinstance(node.targets[0], ast.Name)}
destinations = {}
for name, counter in [('result', 'rejected'), ('availability_result', 'rejected'), ('search_result', 'search_rejected')]:
    values = {ast.literal_eval(k): v for k, v in zip(assignments[name].keys, assignments[name].values)}
    assert ast.unparse(values['rejected_or_truncated']) == counter
    destinations[name] = {'counter': counter, 'line': assignments[name].lineno}
for legacy in ['result', 'availability_result']:
    old_assignment = next(node for node in ast.walk(old_functions['main']) if isinstance(node, ast.Assign)
                          and len(node.targets) == 1 and isinstance(node.targets[0], ast.Name) and node.targets[0].id == legacy)
    assert dump(old_assignment.value) == dump(assignments[legacy])
terminal = next(node for node in main.body if isinstance(node, ast.Expr)
                and isinstance(node.value, ast.Call) and isinstance(node.value.func, ast.Name) and node.value.func.id == 'print')
terminal_dict = terminal.value.args[0].args[0]
terminal_values = {ast.literal_eval(k): v for k, v in zip(terminal_dict.keys, terminal_dict.values)}
assert ast.unparse(terminal_values['search_rejected']) == 'search_rejected'
assert ast.unparse(terminal_values['rejected']) == 'rejected'

# Existing truncation guard and non-v4 validation rules are preserved byte-for-byte
# by the exact full-file inverse above; also retain their AST identity explicitly.
old_trunc = next(node for node in ast.walk(old_functions['main']) if isinstance(node, ast.If)
                 and ast.unparse(node.test).startswith('len(line) > 65536'))
new_trunc = next(node for node in ast.walk(main) if isinstance(node, ast.If)
                 and ast.unparse(node.test).startswith('len(line) > 65536'))
assert dump(old_trunc) == dump(new_trunc)
assert any(isinstance(node, ast.AugAssign) and ast.unparse(node.target) == 'rejected' for node in ast.walk(new_trunc))
source_text = new_text.splitlines()
write('STATIC-RECHECK.json', {'status': 'passed-independent-source-and-ast-review',
      'oldExporterSha256': sha(old_path), 'newExporterSha256': sha(new_path),
      'allowedEdits': 5, 'diffHunks': sum(line.startswith('@@') for line in diff.splitlines()),
      'exactWholeFileInverseMatches': True, 'suppliedDiffMatches': True,
      'unchangedValidators': sorted(name for name in old_functions if name != 'main'),
      'v4DispatchLine': v4.lineno, 'v4InvalidCounter': 'search_rejected',
      'v4InvalidCounterIncrementLine': branch.orelse[0].lineno,
      'v4CannotReachLegacyRows': True, 'sharedRejectedAbsentFromV4Subtree': True,
      'searchRejectedInitializations': 1, 'searchRejectedIncrementSites': 1,
      'summaryCounterDestinations': destinations, 'terminalCountersSeparate': True,
      'legacySummaryExpressionsUnchanged': True, 'globalTruncationASTUnchanged': True,
      'findingClosure': {'id': 'SPEC-01', 'status': 'closed-static',
                        'basis': 'Identifiable invalid v4 paths increment only search_rejected; search summary and terminal expose it separately; legacy summaries still read rejected.'},
      'method': 'Full-file exact diff and AST only. No parser function execution, sample rows, fabricated runtime logs or unit tests.',
      'runtimeVerified': False})
print(json.dumps({'status': 'passed-static-recheck', 'exactEdits': 5, 'hunks': 4,
                  'finding': 'SPEC-01', 'closure': 'closed-static', 'standards': 0, 'spec': 0}))
