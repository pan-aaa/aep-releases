"""Use the previously reviewed production ABI/strict roundtrip with the new pinned generation."""
from pathlib import Path
import hashlib,json
P=Path(__file__).resolve().parent;R=P.parents[1]
old=R/'patches/strict-app-owner-mainline-20261112/validate_production.py'
source=old.read_text(encoding='utf-8')
before="    gp=R/'.work/feature-generation-7ou7p3ud/report.json'\n    assert sha(gp)=='5a2e080fb0981c21d522a8dd4616cb8f6dff9ce8270d4d265416274b6afe39fd'"
after="    root_generation=json.loads((P/'GENERATION.json').read_bytes())\n    assert root_generation['status']=='passed' and root_generation['exitCode']==0\n    gp=R/root_generation['report']\n    assert sha(gp)==root_generation['sha256']"
assert source.count(before)==1
adapted=source.replace(before,after)
assert source.count('assert ')==adapted.count('assert ')-1
(P/'VALIDATION-DRIVER.json').write_text(json.dumps(dict(
    template=old.relative_to(R).as_posix(),templateSha256=hashlib.sha256(old.read_bytes()).hexdigest(),
    adaptation='Only fixed generation location/hash replaced by actual successful GENERATION receipt; all SDK/host/assembly/readback assertions unchanged.',
    adaptedSha256=hashlib.sha256(adapted.encode('utf-8')).hexdigest()),indent=2)+'\n',encoding='utf-8')
exec(compile(adapted,str(__file__),'exec'),dict(__file__=str(__file__),__name__='__main__'))
