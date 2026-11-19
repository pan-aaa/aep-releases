"""Use the unchanged actual-host/SDK/API28 driver, replacing only the generation report pin."""
from common import *

value = contract()
application(value)
T = R / 'patches/strict-app-owner-mainline-20261112/validate_production.py'
execution = read(P / 'PRODUCTION-GENERATION-EXECUTION.json')
assert execution['exitCode'] == 0 and execution['productionGeneratorExecutions'] == 1
assert sha(R / execution['report']) == execution['sha256']
assert sha(T) == 'b122ca2c551d30a6da35022bed962beff722b4d1c1fe938b5d9288ba35257c60'
assert not (P / 'validation-candidate').exists(), 'Keep one unambiguous reviewed validation directory'
source = T.read_text('utf-8')
before = "    gp=R/'.work/feature-generation-7ou7p3ud/report.json'\n    assert sha(gp)=='5a2e080fb0981c21d522a8dd4616cb8f6dff9ce8270d4d265416274b6afe39fd'"
after = '    gp=R/' + repr(execution['report']) + '\n    assert sha(gp)==' + repr(execution['sha256'])
assert source.count(before) == 1
adapted = source.replace(before, after)
assert adapted.count('assert ') == source.count('assert ')
receipt = dict(template=T.relative_to(R).as_posix(), templateSha256=sha(T),
    generation=execution['report'], generationSha256=execution['sha256'], assertionsUnchanged=True,
    adaptedSha256=hashlib.sha256(adapted.encode()).hexdigest(), adaptations=['generation report path and SHA only'])
save(P / 'PRODUCTION-VALIDATION-DRIVER.json', receipt)
exec(compile(adapted, str(__file__), 'exec'), dict(__file__=str(__file__), __name__='__main__'))
