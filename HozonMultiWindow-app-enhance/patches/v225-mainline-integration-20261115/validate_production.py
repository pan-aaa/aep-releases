"""Pin the actual installed production generation into the unchanged SDK/host/readback gate."""
from pathlib import Path
import hashlib
import json

P = Path(__file__).resolve().parent
R = P.parent.parent
T = R / 'patches/strict-app-owner-mainline-20261112/validate_production.py'

def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()

application = json.loads((P / 'APPLICATION.json').read_bytes())
assert application['productionApplied'] and application['reviewed'] is False
assert json.loads((R / 'metadata/release-plan.json').read_bytes())['reviewed'] is False
reports = sorted((R / '.work').glob('feature-generation-*/report.json'), key=lambda p: p.stat().st_mtime)
gp = reports[-1]
g = json.loads(gp.read_bytes())
assert g['status'] == 'passed' and g['installed'] and g['inputsUnchanged'] and not g['stubInDex']
candidate_path = R / 'patches/v225-album-tie-resolution-20261115/candidate/project/.work/feature-generation-mztb34hh/report.json'
candidate = json.loads(candidate_path.read_bytes())
assert {row['path']: row['sha256'] for row in g['sources']} == {row['path']: row['sha256'] for row in candidate['sources']}
assert {row['class']: row['sha256'] for row in g['generated']} == {row['class']: row['sha256'] for row in candidate['generated']}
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
