"""Use the original production generator with only bounded class-path argv spelling.

All production sources, installed-output checks and generator assertions remain intact.
"""
from pathlib import Path
import ast
import hashlib
import json
import sys

P = Path(__file__).resolve().parent
R = P.parent.parent
original = R / 'scripts/regenerate_features.py'
source = original.read_text('utf-8')
assert hashlib.sha256(original.read_bytes()).hexdigest() == '0e342581d339d355054b6d896626c75c0d16b9f590218dd24303fdfd603ae260'
assert Path.cwd().resolve() == R and sys.dont_write_bytecode and not sys.flags.optimize
replacements = [
    ('run("javap-features", [toolpaths["javap"], "-p", "-s", *class_files])',
     'run("javap-features", [toolpaths["javap"], "-p", "-s", *(p.relative_to(work) for p in class_files)])'),
    ('"--output", work / "dex", *class_files])',
     '"--output", work / "dex", *(p.relative_to(work) for p in class_files)])'),
]
for before, after in replacements:
    assert source.count(before) == 1
    source = source.replace(before, after)
marker = '    def run(label, command):\n'
assert source.count(marker) == 1
adapter = dict(path=Path(__file__).relative_to(R).as_posix(),
               sha256=hashlib.sha256(Path(__file__).read_bytes()).hexdigest(),
               originalPath=original.relative_to(R).as_posix(),
               originalSha256=hashlib.sha256(original.read_bytes()).hexdigest(),
               adaptations=['javap and D8 class argv relative to unchanged work cwd'],
               successfulInstallAttempt=1, totalGenerationAttempt=2)
source = source.replace(marker, '    report["executionAdapter"] = ' + repr(adapter) + '\n' + marker)
before_tree = ast.parse(original.read_bytes())
after_tree = ast.parse(source)
assert sum(isinstance(node, ast.Assert) for node in ast.walk(before_tree)) == sum(
    isinstance(node, ast.Assert) for node in ast.walk(after_tree))
assert sum(isinstance(node, ast.Call) and isinstance(node.func, ast.Name) and node.func.id == 'require'
           for node in ast.walk(before_tree)) == sum(
    isinstance(node, ast.Call) and isinstance(node.func, ast.Name) and node.func.id == 'require'
    for node in ast.walk(after_tree))
sys.path.insert(0, str(R / 'scripts'))
exec(compile(source, str(original), 'exec'), dict(__file__=str(original), __name__='__main__'))
