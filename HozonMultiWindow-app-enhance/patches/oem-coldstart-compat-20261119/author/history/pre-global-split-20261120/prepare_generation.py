from pathlib import Path
import ast, hashlib, json

P = Path(__file__).resolve().parent
R = P.parents[2]
S = P / 'candidate/target/java'
def sha(p): return hashlib.sha256(p.read_bytes()).hexdigest()
def save(p,v): p.write_text(json.dumps(v,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
seal = json.loads((P/'SOURCE-SEAL.json').read_bytes())
assert all(sha(R/row['path'])==row['sha256'] for row in seal['sourceClosure'])
original = R/'scripts/regenerate_features.py'
source = original.read_text(encoding='utf-8')
bindings = [
    ('sys.dont_write_bytecode = True', 'sys.dont_write_bytecode = True\nsys.path.insert(0, '+repr(str(R/'scripts'))+')', 1),
    ('src_root = ROOT / "target/java"', 'src_root = Path('+repr(str(S))+')', 1),
    ('tempfile.mkdtemp(prefix="feature-generation-", dir=ROOT / ".work")', 'tempfile.mkdtemp(prefix="candidate-generation-", dir=Path('+repr(str(P))+'))', 1),
    ('*class_files])', '*[p.relative_to(work) for p in class_files]])', 2),
]
adapted = source
for before,after,count in bindings:
    assert adapted.count(before)==count,before
    adapted=adapted.replace(before,after)
def guards(text):
    return [ast.dump(n,include_attributes=False) for n in ast.walk(ast.parse(text)) if isinstance(n,ast.Assert) or isinstance(n,ast.Call) and isinstance(n.func,ast.Name) and n.func.id=='require']
assert guards(source)==guards(adapted)
assert len(guards(source))==31
def run_node(text):
    return next(ast.dump(n,include_attributes=False) for n in ast.walk(ast.parse(text)) if isinstance(n,ast.FunctionDef) and n.name=='run')
assert run_node(source)==run_node(adapted)
dst=P/'regenerate_candidate.py'
assert not dst.exists()
dst.write_text(adapted,encoding='utf-8',newline='\n')
save(P/'GENERATION-ADAPTER.json',dict(template=dict(path=original.relative_to(R).as_posix(),sha256=sha(original)),
    adapter=dict(path=dst.relative_to(R).as_posix(),sha256=sha(dst)),
    bindings=[dict(before=a,after=b,occurrences=c) for a,b,c in bindings],
    guardCount=31,guardsAstIdentical=True,runFunctionAstIdentical=True,installArgumentUsed=False,
    sourceSealSha256=sha(P/'SOURCE-SEAL.json'),productionWrites=False,expectedInstalled=False))
print(json.dumps(dict(driver=str(dst),sha256=sha(dst),guardCount=31,runFunctionAstIdentical=True)))
