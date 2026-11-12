"""Bind the actual production preimages without modifying the author's immutable seal."""
from pathlib import Path
import difflib, hashlib, json
P=Path(__file__).resolve().parent
R=P.parents[1]
A=R/'patches/car2-lyric-gap-implementation-20261112-r2'
V=R/'patches/car2-lyric-gap-independent-review-20261112'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def read(p):return json.loads(p.read_bytes())
assert sha(A/'SEAL.json')=='e319e18ba80182630e04179321e7c54165716408f324dcd1febda53952c5522b'
assert sha(A/'MANIFEST.json')=='a534e2d4d9654e049c4588551902a65c70200b796ba5d6bef0f8228461ff1f7a'
finding=read(V/'F2-CAPTURE-PREIMAGE.json')
assert finding['actualBeforeSha256']=='f160e336a20f5642b3cb163a59244a1871239d7c5da633dd3c860f81b75914cc'
assert sha(V/finding['correctedDiff'])==finding['correctedDiffSha256']
rows=read(A/'CHANGESET.json')
for row in rows:
    dest=R/row['productionPath']; source=A/row['candidate']
    assert sha(source)==row['afterSha256'],row['candidate']
    if row['productionPath']=='scripts/capture_music_monitor.py':
        assert row['beforeSha256'] is None
        row['beforeSha256']=finding['actualBeforeSha256']
        row['preimageCorrection']='F2/P2: existing accepted Owner capture script; not an added file'
    assert (sha(dest) if dest.exists() else None)==row['beforeSha256'],row['productionPath']
    if dest.exists():
        before=P/'before'/row['productionPath']; before.parent.mkdir(parents=True,exist_ok=True); before.write_bytes(dest.read_bytes())
        delta=''.join(difflib.unified_diff(dest.read_text(encoding='utf-8').splitlines(True),source.read_text(encoding='utf-8').splitlines(True),fromfile=row['productionPath'],tofile='accepted-r2/'+row['productionPath']))
        diff=P/'diffs'/(dest.name+'.diff');diff.parent.mkdir(exist_ok=True);diff.write_text(delta,encoding='utf-8',newline='')
        row['rootActualDiff']=diff.relative_to(P).as_posix();row['rootActualDiffSha256']=sha(diff)
    row['source']=source.relative_to(R).as_posix()
    row['path']=row['productionPath']
result=dict(status='preflight-passed-pending-independent-review',files=rows,
    authorSealSha256=sha(A/'SEAL.json'),authorManifestSha256=sha(A/'MANIFEST.json'),
    reviewedF2Sha256=sha(V/'F2-CAPTURE-PREIMAGE.json'),correctedDiffSha256=sha(V/finding['correctedDiff']),
    productionWritten=False,authorSealModified=False,javaChangedForF2=False,releaseApproved=False)
(P/'PREPARATION.json').write_text(json.dumps(result,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
print(json.dumps({'status':result['status'],'files':len(rows),'F2ActualBefore':finding['actualBeforeSha256']}))
