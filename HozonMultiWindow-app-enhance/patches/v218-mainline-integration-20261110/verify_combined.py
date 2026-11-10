"""Run the established production ABI/assembly verifier on the exact reviewed scope."""
from pathlib import Path
import hashlib
import json

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[1]
source = ROOT / 'patches/media-next-20261108/verify_combined.py'
raw = source.read_bytes()
assert hashlib.sha256(raw).hexdigest() == '31cf21bf29e708bab9207813a77570ccabe6b8b53a32e406ddb15d6b41ee65aa'
received = json.loads((HERE / 'RECEPTION.json').read_bytes())
assert received['candidateAccepted'] is True
scope = received['hostVerificationScope']
assert scope and len({x['class'] for x in scope}) == len(scope)
for item in scope:
    path = ROOT / item['path']
    assert path.resolve().is_relative_to(ROOT.resolve())
    assert hashlib.sha256(path.read_bytes()).hexdigest() == item['sha256']
surface = received['actualFrameworkSurface']
surface_path = ROOT / surface['path']
assert surface_path.resolve().is_relative_to(ROOT.resolve())
assert hashlib.sha256(surface_path.read_bytes()).hexdigest() == surface['sha256']
code = raw.decode('utf-8')
anchor = "read_json(HERE/'NETEASE-INTEGRATION.json')"
assert code.count(anchor) == 1
code = code.replace(anchor, "read_json(ROOT/'patches/media-next-20261108/NETEASE-INTEGRATION.json')")
anchor = 'watched={p:sha(ROOT/p) for p in paths}'
assert code.count(anchor) == 1
extra = '''
for item in received['hostVerificationScope']:
    path = ROOT/item['path']
    owner = definition(path.read_bytes())['owner']
    require(owner == item['class'], 'Reviewed scope owner changed')
    require(sha(path) == item['sha256'], 'Reviewed production ABI scope drift')
    selected[owner] = None if item['methods'] is None else set(item['methods'])
    paths.add(item['path'])
'''
watched_extra = '''
watched.update({p:sha(ROOT/p) for p in [
    'patches/v218-mainline-integration-20261110/verify_combined.py',
    'patches/v218-mainline-integration-20261110/RECEPTION.json',
    received['actualFrameworkSurface']['path'],
]})
'''
code = code.replace(anchor, extra + '\n' + anchor + '\n' + watched_extra)
anchor = "    report['staticChecks']=check(collection,selected)"
assert code.count(anchor) == 1
extra = '''
    actual_surface = definition((ROOT/received['actualFrameworkSurface']['path']).read_bytes())
    require(actual_surface['owner'] == 'Landroid/view/SurfaceView;', 'Wrong actual framework owner')
    require('setCornerRadius(F)V' in actual_surface['methods'], 'Missing actual framework declaration')
    collection[actual_surface['owner']] = actual_surface
    report['frameworkScope'] = 'Pinned actual device SurfaceView declaration only; ART access unverified'
    report['reviewedScopeClasses'] = len(received['hostVerificationScope'])
'''
code = code.replace(anchor, extra + '\n' + anchor)
exec(compile(code, str(__file__), 'exec'))
