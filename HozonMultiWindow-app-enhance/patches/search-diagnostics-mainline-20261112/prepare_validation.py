"""Reuse accepted ABI/readback verifier with exact production generation binding."""
from pathlib import Path
import hashlib
import json

P = Path(__file__).resolve().parent
R = P.parents[1]
source_path = R / 'patches/search-candidate-diagnostics-r2-20261112/validate_abi.py'
source = source_path.read_text(encoding='utf-8')
edits = [
    ('.work/feature-generation-tziloyle/report.json', '.work/feature-generation-75bf27gz/report.json'),
    ('11d318489cc30e311188a1ed7d30d4d327727b5c520559f494ea9d7191c9bda1',
     'aefe7cc43476b05f893a69fa9b3c0a8e278b8cd323505750b3c83da42b7bab76'),
    ("generation['status']=='passed' and not generation['installed']",
     "generation['status']=='passed' and generation['installed']"),
]
for before, after in edits:
    assert source.count(before) == 1, before
    source = source.replace(before, after, 1)
compile(source, str(P/'validate_production.py'), 'exec')
with (P/'validate_production.py').open('x', encoding='utf-8', newline='\n') as stream:
    stream.write(source)
(P/'VALIDATOR-ORIGIN.json').write_text(json.dumps(dict(
    source=source_path.relative_to(R).as_posix(),
    sha256=hashlib.sha256(source_path.read_bytes()).hexdigest(),
    edits=edits, scope='Same SDK/host/assembly/strict-readback checks; production generation binding only'),
    indent=2)+'\n', encoding='utf-8')
