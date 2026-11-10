"""Pin the author candidate and copy its exact tool without editing the candidate."""
from pathlib import Path
import hashlib
import json
import shutil
import sys

sys.dont_write_bytecode = True
R = Path(__file__).resolve().parent
C = R.parent / 'nav-quality-cli-20261110'
SEAL = '749860cdcd18de16699863a6920f2f0276af7661e7630845caf1ffbf170790a6'
TOOL = 'e870773b13536a0093585e78a09096ed4111315fd5c9c1be30d084b63b5d0ecd'
def sha(p):
    h = hashlib.sha256()
    with p.open('rb') as stream:
        for chunk in iter(lambda: stream.read(1048576), b''):
            h.update(chunk)
    return h.hexdigest()
def read(p): return json.loads(p.read_bytes())
def save(name, data):
    with (R / name).open('x', encoding='utf-8') as stream:
        json.dump(data, stream, ensure_ascii=False, indent=2)
        stream.write('\n')
assert not sys.flags.optimize
assert sha(C / 'SHA256.json') == SEAL and sha(C / 'nav_quality_report.py') == TOOL
seal = read(C / 'SHA256.json')
actual = {}
for path in sorted(C.rglob('*')):
    assert not path.is_symlink() and path.resolve().is_relative_to(C.resolve())
    if path.is_file() and path.relative_to(C).as_posix() not in {'SHA256.json', 'SEAL-RECEIPT.json'}:
        actual[path.relative_to(C).as_posix()] = {'bytes': path.stat().st_size, 'sha256': sha(path)}
assert actual == seal['files'] and len(actual) == 145
sources = read(C / 'SOURCES.json')
assert len(sources['files']) == 41
for item in sources['files']:
    for path in (Path(item['originalPath']), C / item['snapshotPath']):
        assert path.stat().st_size == item['bytes'] and sha(path) == item['sha256'], str(path)
copies = []
for name in ('nav_quality_report.py', 'CONTRACT.md', 'README.md', 'RESULT.md', 'SOURCES.json', 'SHA256.json', 'SEAL-RECEIPT.json', 'seal.py', 'validate_real_cli.py', 'cli-validation-final/VERIFICATION.json'):
    destination = R / name if name == 'nav_quality_report.py' else R / 'evidence/author' / name
    destination.parent.mkdir(parents=True, exist_ok=True)
    assert not destination.exists()
    shutil.copyfile(C / name, destination)
    assert sha(destination) == sha(C / name)
    copies.append({'original': (C / name).as_posix(), 'snapshot': destination.relative_to(R).as_posix(), 'sha256': sha(destination)})
for name in ('NavSnapshot.java', 'NavCollector.java', 'NavLogStore.java'):
    source = C / 'inputs/source' / name
    destination = R / 'evidence/source' / name
    destination.parent.mkdir(parents=True, exist_ok=True)
    assert not destination.exists()
    shutil.copyfile(source, destination)
    copies.append({'original': source.as_posix(), 'snapshot': destination.relative_to(R).as_posix(), 'sha256': sha(destination)})
destination = R / 'evidence/CHECKPOINT-QUEUED.md'
assert not destination.exists()
shutil.copyfile(R / 'CHECKPOINT.md', destination)
spec = R.parents[1] / 'spec.md'
assert spec.is_file()
destination = R / 'evidence/spec.md'
shutil.copyfile(spec, destination)
copies.append({'original': spec.as_posix(), 'snapshot': destination.relative_to(R).as_posix(), 'sha256': sha(destination)})
save('SOURCE-BINDINGS.json', {'candidate': C.as_posix(), 'candidateSealSha256': SEAL, 'candidateToolSha256': TOOL, 'candidateFiles': actual, 'sources': sources['files'], 'copies': copies, 'candidatePayloadCount': len(actual), 'originalSourceCount': len(sources['files']), 'toolCopiedWithoutChanges': True})
print(json.dumps({'status': 'fixed-and-copied', 'candidatePayloadCount': len(actual), 'sourceCount': len(sources['files']), 'toolSha256': sha(R / 'nav_quality_report.py'), 'productionWrites': False}))
