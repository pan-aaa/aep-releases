"""Bind existing production validator to this actual unified generation, retaining all checks."""
from pathlib import Path
import hashlib,json
P=Path(__file__).resolve().parent;R=P.parents[1]
origin=R/'patches/search-diagnostics-mainline-20261112/validate_production.py'
source=origin.read_text(encoding='utf-8')
edits=[('.work/feature-generation-75bf27gz/report.json','.work/feature-generation-7ou7p3ud/report.json'),
('aefe7cc43476b05f893a69fa9b3c0a8e278b8cd323505750b3c83da42b7bab76','5a2e080fb0981c21d522a8dd4616cb8f6dff9ce8270d4d265416274b6afe39fd')]
for old,new in edits:
    assert source.count(old)==1,old
    source=source.replace(old,new)
compile(source,str(P/'validate_production.py'),'exec')
with (P/'validate_production.py').open('x',encoding='utf-8',newline='\n') as out: out.write(source)
(P/'VALIDATOR-ORIGIN.json').write_text(json.dumps(dict(source=origin.relative_to(R).as_posix(),sha256=hashlib.sha256(origin.read_bytes()).hexdigest(),edits=edits),indent=2)+'\n',encoding='utf-8')
