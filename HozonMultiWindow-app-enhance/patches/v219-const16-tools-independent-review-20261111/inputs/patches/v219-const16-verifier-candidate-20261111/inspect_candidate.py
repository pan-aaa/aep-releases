"""Structural equivalence and actual signed16 corpus inspection, without executing verifier entries."""
import ast
import builtins
import copy
import hashlib
import json
import re
import symtable
import sys
from pathlib import Path

ROOT = Path('E:/muwindown/HozonMultiWindow-app-enhance').resolve()
HERE = Path(__file__).resolve().parent
sys.path[:0] = [str(ROOT / 'scripts'), str(ROOT / '.tools/app-enhance/scripts')]
from aep_runtime import canonical_smali
from release_contract import outside_methods, load_normalizer
from snapshot_log_methods import parse_methods


def tree(path):
    return ast.parse(path.read_bytes())


def dump(node):
    return ast.dump(node, include_attributes=False)


def function(module, name):
    return next(n for n in module.body if isinstance(n, ast.FunctionDef) and n.name == name)


def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


assert Path.cwd().resolve() == ROOT
contract = json.loads((HERE / 'CANDIDATE.json').read_bytes())
old_v, new_v = [tree(HERE / p / 'scripts/verify_release.py') for p in ('before', 'candidate')]
old_r, new_r = [tree(HERE / p / 'scripts/reverify_release.py') for p in ('before', 'candidate')]
trimmed_v = copy.deepcopy(new_v)
assignments = [n for n in trimmed_v.body if isinstance(n, ast.Assign)
               and any(isinstance(t, ast.Name) and t.id == '_const16_literal' for t in n.targets)]
assert len(assignments) == 1
trimmed_v.body.remove(assignments[0])
original_normalized = function(old_v, 'normalized')
new_normalized = function(new_v, 'normalized')
old_loop = next(n for n in original_normalized.body if isinstance(n, ast.For))
new_loop = next(n for n in new_normalized.body if isinstance(n, ast.For))
old_const4 = next(n for n in old_loop.body if isinstance(n, ast.If))
new_const4 = next(n for n in new_loop.body if isinstance(n, ast.If))
assert dump(old_const4.test) == dump(new_const4.test) and dump(ast.Module(body=old_const4.body, type_ignores=[])) == dump(ast.Module(body=new_const4.body, type_ignores=[]))
assert not old_const4.orelse and len(new_const4.orelse) == 1
const16 = new_const4.orelse[0]
assert isinstance(const16, ast.If)
guard = ast.parse("line == 'const/16' or line.startswith('const/16 ')", mode='eval').body
assert dump(const16.test) == dump(guard)
expected_body = ast.parse("""
matched = _const16_literal.fullmatch(line)
if not matched:
    raise ValueError('Invalid const/16 literal form: ' + signature)
literal = matched[2]
value = int(literal, 16 if '0x' in literal else 10)
if not -32768 <= value <= 32767:
    raise ValueError('const/16 literal outside signed 16-bit range: ' + signature)
line = matched[1] + str(value)
""").body
assert dump(ast.Module(body=const16.body, type_ignores=[])) == dump(ast.Module(body=expected_body, type_ignores=[]))
trimmed_loop = next(n for n in function(trimmed_v, 'normalized').body if isinstance(n, ast.For))
next(n for n in trimmed_loop.body if isinstance(n, ast.If)).orelse = []
assert dump(trimmed_v) == dump(old_v), 'Other verifier logic or assertions changed'

trimmed_r = copy.deepcopy(new_r)
added = function(trimmed_r, 'validate_v219')
assert dump(added) == dump(function(tree(HERE / 'validate_v219.fragment.py'), 'validate_v219'))
trimmed_r.body.remove(added)
validate = function(trimmed_r, 'validate')
branch = next(n for n in validate.body if isinstance(n, ast.If) and isinstance(n.test, ast.Compare)
              and 'verify-const16-v219-20261111' in ast.unparse(n.test))
expected_branch = ast.parse("""
if freeze_path == ROOT / 'patches/verify-const16-v219-20261111/FREEZE.json':
    return validate_v219(old_audit, freeze_path, plan_path, config, receipt)
""").body[0]
assert dump(branch) == dump(expected_branch)
validate.body.remove(branch)
assert dump(trimmed_r) == dump(old_r), 'Historical routes or common continuation changed'
assert dump(function(old_r, 'run')) == dump(function(new_r, 'run'))
module_symbols = symtable.symtable((HERE / 'candidate/scripts/reverify_release.py').read_text(encoding='utf-8'), 'candidate-reverify', 'exec')
known = {s.get_name() for s in module_symbols.get_symbols()} | set(dir(builtins))
scope = next(t for t in module_symbols.get_children() if t.get_name() == 'validate_v219')
global_reads = sorted(s.get_name() for s in scope.get_symbols() if s.is_global() and s.is_referenced())
assert set(global_reads) <= known

base = json.loads((HERE / 'before/metadata/build-baseline.json').read_bytes())
namespace = dict(re=re, parse_methods=parse_methods, outside_methods=outside_methods,
                 _historical_normalized=load_normalizer(base, canonical_smali))
nodes = [n for n in old_v.body if isinstance(n, ast.FunctionDef) and n.name in ('canonical_class', 'normalized')
         or isinstance(n, ast.Assign) and any(isinstance(t, ast.Name) and t.id == '_const4_literal' for t in n.targets)]
exec(compile(ast.Module(body=nodes, type_ignores=[]), 'frozen-original-functions', 'exec'), namespace)
fullmatch = re.compile(r'^(const/16 [vp][0-9]+, )(-?(?:0x[0-9a-fA-F]+|0|[1-9][0-9]*))$').fullmatch
rows = []
for path in sorted((HERE / 'frozen-inputs').rglob('*.smali')):
    owner, methods = parse_methods(path.read_bytes())
    for signature, method in methods.items():
        output, _ = namespace['normalized'](method['text'], signature)
        for number, line in enumerate(output.splitlines()):
            if line == 'const/16' or line.startswith('const/16 '):
                matched = fullmatch(line)
                assert matched, ('Malformed real const16 line', path, signature, line)
                value = int(matched[2], 16 if '0x' in matched[2] else 10)
                assert -32768 <= value <= 32767, ('Out-of-range real const16', path, signature, line)
                rows.append(dict(input=path.relative_to(ROOT).as_posix(), owner=owner, signature=signature,
                                 row=number, instruction=line, signed16Value=value))
assert rows
result = dict(status='passed', verifierOnlyConst16AssignmentAndBranchChanged=True, const4AstUnchanged=True,
    otherVerifierAstUnchanged=True, verifierAssertionsBefore=sum(isinstance(n, ast.Assert) for n in ast.walk(old_v)),
    verifierAssertionsAfter=sum(isinstance(n, ast.Assert) for n in ast.walk(new_v)),
    historicalContinuationFunctionsUnchanged=True, commonRunAstUnchanged=True, v219GateHasOnlyResolvedGlobalReads=global_reads,
    strictSyntaxFullmatchBeforeNumericUse=True, bareConst16Rejected=True, signed16Check=dict(minimum=-32768, maximum=32767),
    numericWrapOrMaskAbsent=True, realConst16Rows=len(rows), realSigned16Min=min(r['signed16Value'] for r in rows),
    realSigned16Max=max(r['signed16Value'] for r in rows), malformedRealRows=0, outOfRangeRealRows=0,
    corpusRows=rows, candidateHashes={p:sha(HERE / 'candidate' / p) for p in contract['changes']},
    historicalBaselineSha256=sha(HERE / 'before/metadata/build-baseline.json'),
    noSyntheticOrUnitCasesRun=True, approvedFreezeValidationNotExecuted=True,
    scope='AST equality of unchanged code and exact new branch inspection plus real signed source/final corpus only. Future V219 approval route is statically inspected; no fabricated approval/freeze or final verifier execution.')
assert result['verifierAssertionsBefore'] == result['verifierAssertionsAfter']
with (HERE / 'STRUCTURAL-AND-RANGE-AUDIT.json').open('x', encoding='utf-8') as output:
    json.dump(result, output, ensure_ascii=False, indent=2)
    output.write('\n')
print(json.dumps({k: result[k] for k in ('status', 'const4AstUnchanged', 'otherVerifierAstUnchanged', 'commonRunAstUnchanged',
    'verifierAssertionsBefore', 'verifierAssertionsAfter', 'realConst16Rows', 'realSigned16Min', 'realSigned16Max', 'bareConst16Rejected')},
    ensure_ascii=False, indent=2), flush=True)
