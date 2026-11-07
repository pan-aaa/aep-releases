"""Prepare only two extra method edits on the already reviewed fourteen-method candidate."""
from pathlib import Path
import difflib, hashlib, json, sys
ROOT = Path(__file__).resolve().parent
PROJECT = ROOT.parents[2]
sys.path.insert(0, str(PROJECT / 'scripts'))
from smali_overlay import parse
from release_contract import method_delta, outside_methods

def sha(raw): return hashlib.sha256(raw).hexdigest()

parent = ROOT.parent
manifest = json.loads((parent / 'preparation.json').read_text(encoding='utf-8'))
host = next(h for h in manifest['hosts'] if h['path'].endswith('MediaStatusManager$5.smali'))
original = (PROJECT / host['candidateFile']).read_bytes()
assert sha(original) == host['afterSha256']
parts, methods, owner = parse(original)
changes = [
    ('onMediaInfoChanged(Lof/mediaserver/hz/HzMediaInfo;)V',
     '    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->onNativeIngress()V',
     '    invoke-static/range {p1 .. p1}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->onNativeMetadataIngress(Ljava/lang/Object;)V'),
    ('onMediaSourceChanged(I)V',
     '    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->onNativeIngress()V',
     '    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->onNativeSourceIngress(I)V'),
]
candidate = original
records = []
for index, (signature, needle, replacement) in enumerate(changes):
    before = methods[signature].encode('utf-8')
    assert before.count(needle.encode()) == 1
    after = before.replace(needle.encode(), replacement.encode())
    folder = ROOT / 'host-patches' / str(index)
    folder.mkdir(parents=True, exist_ok=True)
    (folder / 'before.smali').write_bytes(before)
    (folder / 'after.smali').write_bytes(after)
    diff = ''.join(difflib.unified_diff(before.decode().splitlines(True), after.decode().splitlines(True),
                                      fromfile='fourteen-method-candidate', tofile='strict-integration'))
    (folder / 'method.diff').write_text(diff, encoding='utf-8', newline='\n')
    assert candidate.count(before) == 1
    candidate = candidate.replace(before, after)
    records.append({'method': signature, 'path': host['path'], 'beforeSha256': sha(before),
                    'afterSha256': sha(after), 'before': f'host-patches/{index}/before.smali',
                    'after': f'host-patches/{index}/after.smali'})
assert outside_methods(original) == outside_methods(candidate)
assert len(method_delta(original, candidate)) == 2
out = {'baseline': host['afterSha256'], 'candidateSha256': sha(candidate), 'methods': records,
       'productionModified': False, 'localsChanged': False}
(ROOT / 'host-patches/manifest.json').write_text(json.dumps(out, ensure_ascii=False, indent=2)+'\n', encoding='utf-8')
print(json.dumps(out, ensure_ascii=False))
