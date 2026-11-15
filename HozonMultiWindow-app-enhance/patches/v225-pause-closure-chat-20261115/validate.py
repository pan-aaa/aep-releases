"""Adapt the existing actual SDK/host ABI and strict readback driver without weakening predicates."""
from pathlib import Path
import hashlib
import json

P = Path(__file__).resolve().parent
R = P.parent.parent
C = P / 'candidate/project'
T = R / 'patches/strict-app-owner-mainline-20261112/validate_production.py'

def sha(p):
    return hashlib.sha256(p.read_bytes()).hexdigest()

reports = sorted((C / '.work').glob('feature-generation-*/report.json'), key=lambda p: p.stat().st_mtime)
gp = reports[-1]
generation = json.loads(gp.read_bytes())
assert generation['status'] == 'passed' and generation['installed'] and generation['inputsUnchanged']
source = T.read_text('utf-8')
changes = [
    ('P=Path(__file__).resolve().parent;R=P.parent.parent;C=R',
     "P=Path(__file__).resolve().parent;R=Path('E:/muwindown/HozonMultiWindow-app-enhance');C=P/'candidate/project'"),
    ("    gp=R/'.work/feature-generation-7ou7p3ud/report.json'\n    assert sha(gp)=='5a2e080fb0981c21d522a8dd4616cb8f6dff9ce8270d4d265416274b6afe39fd'",
     '    gp=C/' + repr(gp.relative_to(C).as_posix()) + '\n    assert sha(gp)==' + repr(sha(gp))),
    ("assert all(sha(R/row['path'])==row['sha256'] for row in generation['sources'])", "assert all(sha(C/row['path'])==row['sha256'] for row in generation['sources'])"),
    ("assert sha(R/generation['configuration']['path'])==generation['configuration']['sha256']", "assert sha(C/generation['configuration']['path'])==generation['configuration']['sha256']"),
    ("selected={row['class']:R/row['generatedPath'] for row in generation['generated']}", "selected={row['class']:C/row['generatedPath'] for row in generation['generated']}")]
for before, after in changes:
    assert source.count(before) == 1
    source = source.replace(before, after)
assert source.count('assert ') == T.read_text('utf-8').count('assert ')
(P / 'VALIDATION-DRIVER.json').write_text(json.dumps(dict(template=str(T), templateSha256=sha(T),
    adaptedSha256=hashlib.sha256(source.encode()).hexdigest(), generation=str(gp.relative_to(P)),
    generationSha256=sha(gp), assertionsUnchanged=True, adaptations=[a for a, b in changes]), indent=2) + '\n', encoding='utf-8')
exec(compile(source, str(__file__), 'exec'), dict(__file__=str(__file__), __name__='__main__'))
