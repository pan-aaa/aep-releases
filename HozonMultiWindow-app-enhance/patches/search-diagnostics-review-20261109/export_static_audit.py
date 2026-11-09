"""Inspect exporter AST only. Does not execute parser functions or fabricate runtime rows."""
import ast
import json
from capture_inputs import HERE, CANDIDATE, read, sha, write

path = CANDIDATE / 'scripts/offline_music_export.py'
audit = read(HERE / 'INPUT-AUDIT.json')
assert sha(path) == audit['candidateFiles']['scripts/offline_music_export.py']['sha256']
tree = ast.parse(path.read_bytes())
main = next(n for n in tree.body if isinstance(n, ast.FunctionDef) and n.name == 'main')
v4 = next(n for n in ast.walk(main) if isinstance(n, ast.If)
          and ast.unparse(n.test) == "row.get('v') == '4'")
validator_branch = v4.body[0]
assert isinstance(validator_branch, ast.If)
assert ast.unparse(validator_branch.test) == 'valid_search(row, parts)'
reject = validator_branch.orelse[0]
assert isinstance(reject, ast.AugAssign)
assert ast.unparse(reject.target) == 'rejected' and ast.literal_eval(reject.value) == 1
assignments = {n.targets[0].id: n.value for n in ast.walk(main)
               if isinstance(n, ast.Assign) and len(n.targets) == 1 and isinstance(n.targets[0], ast.Name)
               and n.targets[0].id in {'result', 'availability_result', 'search_result'}}
legacy = {}
for name in ['result', 'availability_result']:
    pairs = {ast.literal_eval(k): v for k, v in zip(assignments[name].keys, assignments[name].values)}
    assert ast.unparse(pairs['rejected_or_truncated']) == 'rejected'
    legacy[name] = {'line': assignments[name].lineno, 'rejectedField': 'rejected_or_truncated', 'value': 'rejected'}
search_keys = [ast.literal_eval(k) for k in assignments['search_result'].keys]
assert not any('reject' in key for key in search_keys)
write('EXPORT-STATIC-REVIEW.json', {'status': 'spec-finding', 'findingId': 'SPEC-01',
      'source': str(path), 'sha256': sha(path), 'v4DispatchLine': v4.lineno,
      'invalidV4SharedRejectIncrementLine': reject.lineno, 'legacySummaries': legacy,
      'searchSummaryLine': assignments['search_result'].lineno, 'searchSummaryKeys': search_keys,
      'requirement': '导出器单独search_diagnostics.csv和summary，不污染旧计数',
      'conclusion': 'An invalid v4 row increments the same counter exposed in both legacy summaries; the search summary has no rejected count of its own.',
      'method': 'Static AST control-flow/data-use inspection only. No parser execution, unit test, sample row or runtime log generated.'})
print(json.dumps({'status': 'spec-finding', 'id': 'SPEC-01', 'severity': 'P2', 'incrementLine': reject.lineno}))
