"""Bind reviewed Owner r3 to exact V222 production preimages; no writes to production."""
from pathlib import Path
import hashlib,json,difflib
P=Path(__file__).resolve().parent
R=P.parents[1]
A=R/'patches/strict-app-owner-followup-r2-20261112'
B=R/'patches/strict-app-owner-followup-r3-20261112'
V=R/'patches/strict-app-owner-independent-review-r3-20261112'
def sha(p): return hashlib.sha256(p.read_bytes()).hexdigest()
def read(p): return json.loads(p.read_bytes())
assert sha(V/'RESULT.json')=='57c820946e64e448140fa0a98f41a6fbbad9686ae3b73f382da2662faebe5f4c'
assert read(V/'RESULT.json')['mainMayIntegrate']
for folder,pin in [(A,'ae0ac624172b82f69fbed8edfbf3a571f119b71359f31189f979fc4303599715'),(B,'6276e42f2d39b614a083f17dc284101e2a25c87a21f4654ca6f624f8d5ac1f46')]:
    assert sha(folder/'MANIFEST.json')==pin
    files=read(folder/'MANIFEST.json')['files']
    if isinstance(files,dict): files=[dict(path=k,sha256=v) for k,v in files.items()]
    for item in files: assert sha(folder/item['path'])==item['sha256'],item['path']
freeze=read(R/'patches/search-diagnostics-release-freeze-20261112/FREEZE.json')
for rel,pin in freeze['inputs'].items(): assert sha(R/rel)==pin,rel
rows=[]
for src in sorted((A/'java').rglob('*.java')):
    rel='target/'+src.relative_to(A).as_posix()
    if src.name=='StrictAppSelectionOwner.java': src=B/src.relative_to(A)
    rows.append((src,rel))
for name in ['QqSelectionGuard.java','QqServiceBinding.java']:
    rows.append((A/'inputs/qq-r2'/name,'target/java/com/hozonauto/netahome/dockcard/media/'+name))
for name in ['capture_music_monitor.py','offline_music_export.py','strict_owner_export.py']:
    rows.append((A/'scripts'/name,'scripts/'+name))
result=[]
for src,rel in rows:
    dst=R/rel
    before=dst.read_bytes() if dst.exists() else b''
    after=src.read_bytes()
    diff=''.join(difflib.unified_diff(before.decode('utf-8').splitlines(True),after.decode('utf-8').splitlines(True),fromfile=rel,tofile=src.relative_to(R).as_posix()))
    out=P/'diffs'/(dst.name+'.diff');out.parent.mkdir(parents=True,exist_ok=True);out.write_text(diff,encoding='utf-8')
    result.append(dict(path=rel,source=src.relative_to(R).as_posix(),beforeSha256=sha(dst) if dst.exists() else None,afterSha256=sha(src),diff=out.relative_to(P).as_posix()))
receipt=dict(status='preflight-passed-awaiting-root-diff-inspection',v222InputsVerified=len(freeze['inputs']),reviewResultSha256=sha(V/'RESULT.json'),files=result)
(P/'PREPARATION.json').write_text(json.dumps(receipt,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
print(json.dumps(dict(status=receipt['status'],files=len(result),inputs=len(freeze['inputs']))))
