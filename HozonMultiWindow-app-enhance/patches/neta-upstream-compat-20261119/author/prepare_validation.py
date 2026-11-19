from pathlib import Path
import ast, hashlib, json, sys

P=Path(__file__).resolve().parent
R=P.parents[2]
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
gp=(R/sys.argv[1]).resolve()
assert gp.is_relative_to(P)
generation=json.loads(gp.read_bytes())
assert generation['status']=='passed' and generation['installed'] is False
assert generation['inputsUnchanged'] and not generation['stubInDex']
assert all((R/row['path']).is_relative_to(P/'candidate/target/java') and sha(R/row['path'])==row['sha256'] for row in generation['sources'])
original=R/'patches/neta-source-static-20261119/validate_candidate_r2.py'
source=original.read_text(encoding='utf-8')
bindings=[
    ('P=Path(__file__).resolve().parent;R=P.parent.parent;C=R','P=Path(__file__).resolve().parent;R=P.parents[2];C=R'),
    ("W=R/'.work/neta-source-static-20261119/validation-r2'", "W=P/'validation'"),
    ("gp=R/'.work/neta-source-static-20261119/candidate-generation-r2-2e3yexgs/report.json'", 'gp=R/'+repr(gp.relative_to(R).as_posix())),
    ("assert sha(gp)=='d429cf896137ab711a8be88350a274bd44b84a3f27652e7cac5da89d8d71b839'",'assert sha(gp)=='+repr(sha(gp))),
    ("sourceBinding='isolated r2 source closure; production host read-only'", "sourceBinding='fixed upstream compatibility isolated closure; production host read-only'"),
]
adapted=source
for before,after in bindings:
    assert adapted.count(before)==1,before
    adapted=adapted.replace(before,after)
def run_node(text):return next(ast.dump(n,include_attributes=False) for n in ast.walk(ast.parse(text)) if isinstance(n,ast.FunctionDef) and n.name=='run')
assert run_node(source)==run_node(adapted)
assert sum(isinstance(n,ast.Assert) for n in ast.walk(ast.parse(source)))==sum(isinstance(n,ast.Assert) for n in ast.walk(ast.parse(adapted)))
dst=P/'validate_candidate.py'
assert not dst.exists()
dst.write_text(adapted,encoding='utf-8',newline='\n')
manifest=dict(template=dict(path=original.relative_to(R).as_posix(),sha256=sha(original)),
    adapter=dict(path=dst.relative_to(R).as_posix(),sha256=sha(dst)),
    bindings=[dict(before=a,after=b) for a,b in bindings],
    runFunctionAstIdentical=True,guardCountRetained=True,
    sourceGeneration=dict(path=gp.relative_to(R).as_posix(),sha256=sha(gp),installed=False),
    sourcePathsPrechecked=True,productionWrites=False,unitTestsRun=False,syntheticEvents=False,
    actualSdkAndHost=True,api28=True,strictOriginalCanonicalComparison=True)
(P/'VALIDATION-ADAPTER.json').write_text(json.dumps(manifest,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
print(json.dumps(dict(driver=str(dst),sha256=sha(dst))))
