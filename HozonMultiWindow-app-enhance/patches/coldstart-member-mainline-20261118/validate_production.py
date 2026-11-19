"""Execute the existing actual-host/SDK/API28 gate with only the fresh report pin."""
from pathlib import Path
import hashlib
import json
import sys

P = Path(__file__).resolve().parent
R = P.parent.parent
T = R / 'patches/strict-app-owner-mainline-20261112/validate_production.py'
assert sys.dont_write_bytecode and not sys.flags.optimize
execution = json.loads((P / 'PRODUCTION-GENERATION-EXECUTION.json').read_bytes())
assert execution['exitCode'] == 0 and execution['productionGeneratorExecutions'] == 1
gp = R / execution['report']
assert hashlib.sha256(gp.read_bytes()).hexdigest() == execution['sha256']
assert hashlib.sha256(T.read_bytes()).hexdigest() == 'b122ca2c551d30a6da35022bed962beff722b4d1c1fe938b5d9288ba35257c60'
source = T.read_text('utf-8')
before = "    gp=R/'.work/feature-generation-7ou7p3ud/report.json'\n    assert sha(gp)=='5a2e080fb0981c21d522a8dd4616cb8f6dff9ce8270d4d265416274b6afe39fd'"
after = '    gp=R/' + repr(execution['report']) + '\n    assert sha(gp)==' + repr(execution['sha256'])
assert source.count(before) == 1
adapted = source.replace(before, after)
assert adapted.count('assert ') == source.count('assert ')
receipt = dict(template=T.relative_to(R).as_posix(), templateSha256=hashlib.sha256(T.read_bytes()).hexdigest(),
    generation=execution['report'], generationSha256=execution['sha256'], assertionsUnchanged=True,
    adaptedSha256=hashlib.sha256(adapted.encode()).hexdigest(), adaptations=['generation report path and SHA only'])
with (P / 'PRODUCTION-VALIDATION-DRIVER.json').open('x', encoding='utf-8', newline='\n') as stream:
    json.dump(receipt, stream, ensure_ascii=False, indent=2)
    stream.write('\n')
exec(compile(adapted, str(__file__), 'exec'), dict(__file__=str(__file__), __name__='__main__'))
