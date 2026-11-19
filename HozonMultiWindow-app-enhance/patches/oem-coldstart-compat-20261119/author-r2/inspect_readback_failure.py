from pathlib import Path
import ast, difflib, hashlib, json, re, sys
P = Path(__file__).resolve().parent
R = P.parents[2]
sys.dont_write_bytecode = True
sys.path[:0] = [str(R / 'scripts'), str(R / 'patches/selected-observation-lifecycle-candidate-20261112-r2/support')]
from snapshot_log_methods import parse_methods
from release_contract import outside_methods
from aep_runtime import canonical_smali
def sha(p): return hashlib.sha256(p.read_bytes()).hexdigest()
source = R / 'scripts/verify_release.py'
nodes = [n for n in ast.parse(source.read_bytes()).body if isinstance(n, ast.FunctionDef) and n.name in ['canonical_class', 'normalized']
         or isinstance(n, ast.Assign) and any(isinstance(t, ast.Name) and t.id in ['_const4_literal', '_const16_literal'] for t in n.targets)]
assert len(nodes) == 4
namespace = dict(re=re, parse_methods=parse_methods, outside_methods=outside_methods,
                 _historical_normalized=lambda text, sig: (canonical_smali(text), None))
exec(compile(ast.Module(body=nodes, type_ignores=[]), str(source), 'exec'), namespace)
base = 'com/hozonauto/netahome/dockcard/media/MediaStatusManager.smali'
before = P / 'candidate/target/decoded/smali_classes3' / base
after = P / 'validation/readback-locals' / base
a, b = [namespace['canonical_class'](x.read_bytes(), namespace['normalized'], canonical_smali) for x in [before, after]]
methods = []
diff = []
for key in sorted(set(a[2]) | set(b[2])):
    if a[2].get(key) != b[2].get(key):
        methods.append(key)
        diff.extend(difflib.unified_diff(a[2].get(key, '').splitlines(True), b[2].get(key, '').splitlines(True),
                    fromfile='candidate/' + key, tofile='readback/' + key))
out = dict(candidate=dict(path=before.relative_to(R).as_posix(), sha256=sha(before)),
    readback=dict(path=after.relative_to(R).as_posix(), sha256=sha(after)),
    classOwnerEqual=a[0] == b[0], outsideMethodsAndFieldsEqual=a[1] == b[1], changedMethods=methods,
    comparatorSource=dict(path=source.relative_to(R).as_posix(), sha256=sha(source)),
    applicationExecuted=False, comparatorChanged=False)
assert not (P / 'READBACK-FAILURE.json').exists() and not (P / 'READBACK-FAILURE.diff').exists()
(P / 'READBACK-FAILURE.diff').write_text(''.join(diff), encoding='utf-8', newline='\n')
(P / 'READBACK-FAILURE.json').write_text(json.dumps(out, ensure_ascii=False, indent=2) + '\n', encoding='utf-8')
print(json.dumps(out))
print(''.join(diff))
