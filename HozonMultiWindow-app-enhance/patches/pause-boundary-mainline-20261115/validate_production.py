"""Run the unchanged real host/SDK/strict API28 gate with this generation pin."""
from pathlib import Path
import hashlib
import json

P = Path(__file__).resolve().parent
R = P.parent.parent
T = R / 'patches/strict-app-owner-mainline-20261112/validate_production.py'
A = R / 'patches/v225-pause-closure-chat-20261115'

def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()

execution = json.loads((P / 'PRODUCTION-GENERATION-EXECUTION.json').read_bytes())
assert execution['exitCode'] == 0 and execution['productionGeneratorExecutions'] == 1
gp = R / execution['report']
assert sha(gp) == execution['sha256']
g = json.loads(gp.read_bytes())
candidate = json.loads((A / 'candidate/project/.work/feature-generation-beot8xrt/report.json').read_bytes())
assert g['status'] == 'passed' and g['installed'] and g['inputsUnchanged'] and not g['stubInDex']
assert {r['path']: r['sha256'] for r in g['sources']} == {r['path']: r['sha256'] for r in candidate['sources']}
assert {r['class']: r['sha256'] for r in g['generated']} == {r['class']: r['sha256'] for r in candidate['generated']}
assert sha(T) == 'b122ca2c551d30a6da35022bed962beff722b4d1c1fe938b5d9288ba35257c60'
source = T.read_text('utf-8')
before = "    gp=R/'.work/feature-generation-7ou7p3ud/report.json'\n    assert sha(gp)=='5a2e080fb0981c21d522a8dd4616cb8f6dff9ce8270d4d265416274b6afe39fd'"
after = '    gp=R/' + repr(gp.relative_to(R).as_posix()) + '\n    assert sha(gp)==' + repr(sha(gp))
assert source.count(before) == 1
source = source.replace(before, after)
assert source.count('assert ') == T.read_text('utf-8').count('assert ')
(P / 'PRODUCTION-VALIDATION-DRIVER.json').write_text(json.dumps(dict(template=str(T), templateSha256=sha(T),
    generation=gp.relative_to(R).as_posix(), generationSha256=sha(gp),
    adaptedSha256=hashlib.sha256(source.encode()).hexdigest(),
    adaptations=['actual installed production generation path/hash only'],
    sourcesAndGeneratedByteEqualToReviewedCandidate=True, assertionsUnchanged=True), indent=2) + '\n', encoding='utf-8')
exec(compile(source, str(__file__), 'exec'), dict(__file__=str(__file__), __name__='__main__'))
