"""Static source and provenance inspection only. Never execute the comparison or fabricate input facts."""
import ast
import builtins
import difflib
import hashlib
import json
import symtable
from pathlib import Path

ROOT = Path('E:/muwindown/HozonMultiWindow-app-enhance').resolve()
HERE = Path(__file__).resolve().parent


def require(ok, message):
    if not ok:
        raise ValueError(message)


def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def read(path):
    return json.loads(path.read_bytes())


def function(module, name):
    selected = [n for n in module.body if isinstance(n, ast.FunctionDef) and n.name == name]
    require(len(selected) == 1, 'Missing/duplicate function: ' + name)
    return selected[0]


require(Path.cwd().resolve() == ROOT, 'Wrong cwd')
contract = read(HERE / 'CONTRACT.json')
source = (HERE / 'compare_signed.py').read_text(encoding='utf-8')
module = ast.parse(source)
require(sha(HERE / 'compare_signed.py') == contract['comparisonScriptSha256'], 'Script differs from prepared contract')
require(sha(HERE / 'before/compare_v218.py') == contract['oldComparatorSha256'], 'Original snapshot differs')
old_path = ROOT / 'patches/v219-sr-routing-diagnostics-release-20261111/compare_v218.py'
require(sha(old_path) == contract['oldComparatorSha256'], 'Original failure comparator changed')
for relative,row in contract['sources'].items():
    path = HERE / row['snapshot']
    require(sha(path) == row['sha256'] and path.stat().st_size == row['sizeBytes'], 'Source snapshot differs: ' + relative)
before = (HERE / 'before/compare_v218.py').read_text(encoding='utf-8').splitlines(keepends=True)
after = source.splitlines(keepends=True)
expected_diff = ''.join(difflib.unified_diff(before,after,fromfile='before/compare_v218.py',tofile='candidate/compare_signed.py'))
require((HERE/'diffs/compare_signed.py.diff').read_text(encoding='utf-8') == expected_diff, 'Diff differs')
for node in module.body:
    require(isinstance(node,(ast.Import,ast.ImportFrom,ast.Assign,ast.FunctionDef,ast.If,ast.Expr)), 'Unexpected top-level statement')
    if isinstance(node,ast.Expr):
        require(isinstance(node.value,ast.Constant) and isinstance(node.value.value,str), 'Top-level executable expression')
    elif isinstance(node,ast.If):
        require(ast.unparse(node.test) == "__name__ == '__main__'" and len(node.body) == 1
                and ast.unparse(node.body[0]) == 'main()', 'Uncontrolled module entry')
    elif isinstance(node,ast.Assign):
        require(not any(isinstance(n,ast.Call) and isinstance(n.func,ast.Name) and n.func.id in {'run','main','exec','compile'}
                        for n in ast.walk(node)), 'Runtime entry in assignment')
require(not any(isinstance(n,ast.Import) and any(a.name.split('.')[0] in {'subprocess','shutil','runpy','importlib'} for a in n.names)
                for n in ast.walk(module)), 'Unexpected runtime/decoder import')
global_symbols = symtable.symtable(source,'compare_signed.py','exec')
known = {s.get_name() for s in global_symbols.get_symbols()} | set(dir(builtins))
unresolved = {}
for child in global_symbols.get_children():
    missing = sorted(s.get_name() for s in child.get_symbols() if s.is_global() and s.is_referenced() and s.get_name() not in known)
    if missing:
        unresolved[child.get_name()] = missing
require(not unresolved, 'Unresolved static globals: ' + str(unresolved))
main_ast = function(module,'main')
names = next(n.iter for n in ast.walk(main_ast) if isinstance(n,ast.For) and isinstance(n.iter,ast.Tuple))
required_parameters = ast.literal_eval(names)
require(set(required_parameters) == {'new-audit','verification-freeze','expected-freeze-sha256','execution-receipt',
    'expected-execution-sha256','candidate-manifest-sha256','output'}, 'Missing explicit runtime binding parameters')
run = function(module,'run')
require(not any(isinstance(n,ast.Continue) for n in ast.walk(run)), 'Potential skipped existing-class loop')
run_calls = [n for n in ast.walk(run) if isinstance(n,ast.Call)]
require(not any(isinstance(n.func,ast.Name) and n.func.id in {'exec','compile','main','run'} for n in run_calls),
        'Comparison entry directly executes an entire module')
requirements = [n for n in run_calls if isinstance(n.func,ast.Name) and n.func.id == 'require']
messages = {n.args[1].value for n in requirements if len(n.args) > 1 and isinstance(n.args[1],ast.Constant)}
expected_messages = {
    'Expected distinct new reverify audit','Wrong approved verification freeze path','Approved verification freeze digest differs',
    'Wrong repaired-freeze contract','Completed execution receipt differs','Wrong completed execution facts',
    'Incomplete/unsuccessful real continuation driver','Independent tool review differs','Comparison tool not independently approved',
    'New successful audit tree differs','New complete entry did not succeed','Wrong fresh complete-verifier invocation',
    'Incomplete complete-verifier results','Reverification altered application inputs','Original failed audit changed',
    'Original failure overwritten','Original failure status changed','Continuation changed four original artifacts',
    'Historical 26-proof chain missing','Wrong V218 actual signed APK','Wrong V219 actual signed APK',
    'Invalid signed ZIP payload','Duplicate ZIP names','ZIP entries added or removed','Unauthorized non-DEX payload change',
    'Native/Manifest/resources not preserved','Unexpected signed DEX set','Reported DEX set differs',
    'Missing sealed actual DEX extraction','DEX extraction differs from actual signed APK','Actual DEX report/count binding differs',
    'Missing directly sealed smali; no transitive fallback allowed','Duplicate extracted owner','Incomplete or extra actual extraction class set',
    'Duplicate owner across DEX','Deleted or DEX-moved class','Signed class differs from exact authorized frozen sources',
    'Unauthorized changed existing signed class','Unauthorized new signed class','Actual signed owner delta not authorized',
    'Not all existing V218 classes directly compared','APK certificate changed','Historical out file set/size/mtime changed',
    'Post-comparison audit drift','Expected new exclusive comparison output'}
require(expected_messages <= messages, 'Missing statically required gate: ' + str(expected_messages - messages))
helper = function(module,'helpers')
extractions = []
for call in ast.walk(helper):
    if isinstance(call,ast.Call) and isinstance(call.func,ast.Name) and call.func.id == 'extract_definitions':
        extractions.append(dict(functions=sorted(ast.literal_eval(call.args[1])),assignments=sorted(ast.literal_eval(call.args[2]))))
require(any(x == dict(functions=['canonical_class','normalized'],assignments=['_const16_literal','_const4_literal'])
            for x in extractions), 'Missing const4/const16 definition extraction')
support_scopes = {}
for name,functions in {'aep_runtime.py':{'uncomment','canonical_smali'},'snapshot_log_methods.py':{'sha256','parse_methods'},
                       'release_contract.py':{'outside_methods'},'regenerate_logging.py':{'dex_types'},
                       'verify_release.py':{'canonical_class','normalized'}}.items():
    path = HERE/'support'/name
    tree = ast.parse(path.read_bytes())
    for func in functions:
        function(tree,func)
    support_scopes[name] = dict(sha256=sha(path),functions=sorted(functions))
baseline = read(HERE/'support/build-baseline.json')
function(ast.parse(baseline['normalizedSource']),'normalized')
for path in sorted(HERE.glob('*.py')):
    ast.parse(path.read_bytes())
result = dict(status='passed',scope='static-source-and-provenance-inspection-only',comparisonScriptSha256=sha(HERE/'compare_signed.py'),
    originalComparatorSha256=sha(old_path),sourceSnapshots=len(contract['sources']),requiredRuntimeParameters=list(required_parameters),
    inspectedGateMessages=sorted(expected_messages),inspectedGateCount=len(expected_messages),requiredAssertionsInRun=len(requirements),
    helperDefinitionExtractions=extractions,supportAstFunctions=support_scopes,unresolvedGlobals=unresolved,
    topLevelComparisonExecutionAbsent=True,verifierTopLevelExecutionAbsent=True,allExistingClassLoopHasNoContinue=True,
    completeOldCacheCoverageRequired=True,noTransitiveFallbackAllowed=True,
    comparisonRun=False,fullFinalVerifierRun=False,syntheticSuccessInputsCreated=False,unitTestsAddedOrRun=False,
    largeAuditTreesReplayed=False,productionWrites=False,releaseAccepted=False,
    boundary='Actual source/AST/provenance checks only. Neither real nor fabricated new success inputs have been passed to the comparison. Future schema/control-flow must be independently reviewed before real execution.')
with (HERE/'SOURCE-INSPECTION.json').open('x',encoding='utf-8') as output:
    json.dump(result,output,ensure_ascii=False,indent=2)
    output.write('\n')
print(json.dumps({k:result[k] for k in ('status','comparisonScriptSha256','sourceSnapshots','inspectedGateCount',
    'unresolvedGlobals','comparisonRun','largeAuditTreesReplayed','releaseAccepted')},ensure_ascii=False,indent=2),flush=True)
