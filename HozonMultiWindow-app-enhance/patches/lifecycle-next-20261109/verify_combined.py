"""Run the existing combined checker with the exact lifecycle host methods added."""
from pathlib import Path
import hashlib

HERE = Path(__file__).resolve().parent
source = HERE.parent / 'media-next-20261108/verify_combined.py'
data = source.read_bytes()
if hashlib.sha256(data).hexdigest() != '31cf21bf29e708bab9207813a77570ccabe6b8b53a32e406ddb15d6b41ee65aa':
    raise ValueError('The established combined checker changed')
code = data.decode('utf-8')
old = "read_json(HERE/'NETEASE-INTEGRATION.json')"
if code.count(old) != 1:
    raise ValueError('Unexpected receipt lookup')
code = code.replace(old, "read_json(HERE.parent/'media-next-20261108/NETEASE-INTEGRATION.json')")
anchor = 'watched={p:sha(ROOT/p) for p in paths}'
if code.count(anchor) != 1:
    raise ValueError('Unexpected combined selection boundary')
extra = '''
received = read_json(HERE/'RECEPTION.json')
require(received['status'] == 'integrated_full_verification_pending', 'Lifecycle integration missing')
candidate = ROOT.parent/'specs/enhancement-roadmap/parallel-20261107/broadcast-ui/receiver-lifecycle-20261109'
decision = received['review']
require(sha(candidate/'SHA256.json') == decision['candidateManifestSha256'], 'Candidate seal changed')
require(sha(candidate/'REVIEW.md') == decision['reviewSha256'], 'Candidate review changed')
for host in read_json(candidate/'CHECK.json')['hosts']:
    relative = 'target/decoded/' + host['path']
    path = ROOT/relative
    require(sha(path) == host['candidateSha256'], 'Integrated host differs from reviewed candidate')
    owner = definition(path.read_bytes())['owner']
    selected.setdefault(owner, set()).update(host['changedMethods'])
    paths.add(relative)
'''
code = code.replace(anchor, extra + '\n' + anchor)
exec(compile(code, str(__file__), 'exec'))
