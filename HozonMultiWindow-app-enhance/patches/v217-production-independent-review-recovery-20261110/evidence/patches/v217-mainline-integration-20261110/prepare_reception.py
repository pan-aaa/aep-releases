"""Read-only production/candidate comparison; never grants production acceptance."""
from pathlib import Path
import hashlib
import json
import sys

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[1]
CANDIDATE = ROOT / 'patches/v216-health-follow-cover-sr-retain-r3-isolated-20261110'
PROJECT = CANDIDATE / 'candidate/project'
sys.dont_write_bytecode = True
sys.path.insert(0, str(ROOT / 'scripts'))
from release_contract import method_delta, outside_methods


def sha(path):
    h = hashlib.sha256()
    with path.open('rb') as stream:
        for block in iter(lambda: stream.read(1048576), b''):
            h.update(block)
    return h.hexdigest()


assert Path.cwd().resolve() == ROOT.resolve()
destination = HERE / 'APPLICATION-PREFLIGHT.json'
assert not destination.exists(), 'Preserve prior observation'
assert sha(CANDIDATE / 'SHA256.json') == '2d59cf0bd8f0156790cb0431d137c0fdc9fec4d991a30005d621b42b35f19d47'
seal = json.loads((CANDIDATE / 'SHA256.json').read_bytes())
manifest = json.loads((CANDIDATE / 'APPLICATION-MANIFEST.json').read_bytes())
generated = {x['path'] for x in manifest['generatedClasses']}
rows = []
for path, entry in seal['files'].items():
    if not path.startswith('candidate/project/'):
        continue
    relative = path.removeprefix('candidate/project/')
    if not relative.startswith(('metadata/', 'scripts/', 'target/')):
        continue
    actual = ROOT / relative
    before = sha(actual) if actual.is_file() else None
    if before == entry['sha256']:
        continue
    source = PROJECT / relative
    assert sha(source) == entry['sha256']
    row = {'target': relative, 'beforeSha256': before, 'afterSha256': entry['sha256'],
           'candidatePath': source.relative_to(ROOT).as_posix()}
    if relative == 'metadata/local-tools.json':
        row['action'] = 'exclude-isolated-tool-relocation'
    elif relative in generated:
        row['action'] = 'regenerate-from-reviewed-java'
    else:
        row['action'] = 'await-independent-review-and-exact-application'
    if relative.endswith('.smali') and relative not in generated and before is not None:
        left, right = actual.read_bytes(), source.read_bytes()
        row['methods'] = method_delta(left, right)
        row['outsideMethodsBeforeSha256'] = hashlib.sha256(outside_methods(left).encode()).hexdigest()
        row['outsideMethodsAfterSha256'] = hashlib.sha256(outside_methods(right).encode()).hexdigest()
    rows.append(row)
result = {'status': 'read-only-application-preflight', 'candidateSealSha256': sha(CANDIDATE / 'SHA256.json'),
          'productionWrites': False, 'candidateAccepted': False, 'rows': rows,
          'generatedFilesMustNotBeCopied': True, 'wholeHostReplacementApproved': False,
          'next': 'Receive final independent review before preparing precise production reception.'}
with destination.open('x', encoding='utf-8') as stream:
    json.dump(result, stream, ensure_ascii=False, indent=2)
    stream.write('\n')
print(json.dumps({'status': result['status'], 'differences': len(rows),
                  'hostFiles': sum('methods' in row for row in rows),
                  'receiptSha256': sha(destination)}), flush=True)
