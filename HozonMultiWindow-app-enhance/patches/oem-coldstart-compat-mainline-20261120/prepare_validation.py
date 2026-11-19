"""Bind the reviewed actual SDK/host/API28 validator to formal production output."""
from pathlib import Path
import ast
import hashlib
import json
import sys

P = Path(__file__).resolve().parent
R = P.parent.parent
A = R / 'patches/oem-coldstart-compat-20261119/author-r3'


def read(path):
    return json.loads(path.read_bytes())


def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


assert Path.cwd().resolve() == R and sys.dont_write_bytecode and not sys.flags.optimize
assert Path(sys.executable).resolve() == Path(read(R / 'metadata/local-tools.json')['python']).resolve()
execution = read(P / 'PRODUCTION-GENERATION.json')
assert execution['exitCode'] == 0 and execution['productionGeneratorExecutions'] == 1
gp = R / execution['report']
assert sha(gp) == execution['sha256']
generation = read(gp)
assert generation['status'] == 'passed' and generation['installed'] is True
assert generation['inputsUnchanged'] and not generation['stubInDex']
assert all(sha(R / row['path']) == row['sha256'] for row in generation['sources'])
template = A / 'validate_candidate.py'
source = template.read_text('utf-8')
candidate = read(A / 'VERIFICATION.json')['generation']
assert sha(R / candidate['path']) == candidate['sha256']
bindings = [
    ('P=Path(__file__).resolve().parent;R=P.parents[2];C=R', 'P=Path(__file__).resolve().parent;R=P.parent.parent;C=R'),
    ('gp=R/' + repr(candidate['path']), 'gp=R/' + repr(execution['report'])),
    ('assert sha(gp)==' + repr(candidate['sha256']), 'assert sha(gp)==' + repr(execution['sha256'])),
    ("generation['installed'] is False", "generation['installed'] is True"),
    ('candidateNotInstalled=True', 'candidateNotInstalled=False'),
    ("sourceBinding='C03 isolated post-lyrics-r3 source plus three modified actual host classes; production read-only'",
     "sourceBinding='C03 formal production generated closure and three installed modified host classes; validation read-only'"),
    ("candidateSeal=json.loads((P/'SOURCE-SEAL.json').read_bytes())", "candidateSeal=json.loads((A/'SOURCE-SEAL.json').read_bytes())"),
    ("assert sha(P/'SOURCE-SEAL.json')==", "assert sha(A/'SOURCE-SEAL.json')=="),
    ("path=R/row['path'];assert sha(path)==row['sha256']",
     "path=R/row['path'].split('/candidate/',1)[1];assert sha(path)==row['sha256']"),
]
adapted = source
for before, after in bindings:
    assert adapted.count(before) == 1, before
    adapted = adapted.replace(before, after)
marker = 'P=Path(__file__).resolve().parent;R=P.parent.parent;C=R\n'
assert adapted.count(marker) == 1
adapted = adapted.replace(marker, marker + 'A=R/' + repr(A.relative_to(R).as_posix()) + '\n')


def run_ast(text):
    return next(ast.dump(node, include_attributes=False) for node in ast.walk(ast.parse(text))
        if isinstance(node, ast.FunctionDef) and node.name == 'run')


assert run_ast(source) == run_ast(adapted)
assert sum(isinstance(node, ast.Assert) for node in ast.walk(ast.parse(source))) == sum(
    isinstance(node, ast.Assert) for node in ast.walk(ast.parse(adapted)))
driver = P / 'validate_production.py'
assert not driver.exists() and not (P / 'validation').exists()
driver.write_text(adapted, encoding='utf-8', newline='\n')
receipt = dict(template=dict(path=template.relative_to(R).as_posix(), sha256=sha(template)),
    adapter=dict(path=driver.relative_to(R).as_posix(), sha256=sha(driver)), bindings=bindings,
    runFunctionAstIdentical=True, assertionCountRetained=True, sourceGeneration=dict(path=execution['report'], sha256=execution['sha256'], installed=True),
    modifiedHostInputs='Actual installed production three host classes, hash-equal to the sealed candidate.',
    actualSdkAndHost=True, strictOriginalCanonicalComparison=True, hostLocalsReadbackRetained=True,
    productionWrites=False, unitTestsRun=False, syntheticEvents=False)
with (P / 'VALIDATION-ADAPTER.json').open('x', encoding='utf-8', newline='\n') as stream:
    json.dump(receipt, stream, ensure_ascii=False, indent=2)
    stream.write('\n')
print(json.dumps(dict(driver=driver.relative_to(R).as_posix(), sha256=sha(driver))))
