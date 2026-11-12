"""Accept a pinned independent review and apply only its fixed ten-file preparation."""
from pathlib import Path
import hashlib,json,sys
P=Path(__file__).resolve().parent;R=P.parents[1]
A=R/'patches/car2-lyric-gap-implementation-20261112-r2'
V=R/'patches/car2-lyric-gap-independent-review-20261112'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def read(p):return json.loads(p.read_bytes())
pins=read(P/'REVIEW-PINS.json')
for rel,value in pins.items():assert sha(V/rel)==value,rel
manifest=read(V/'MANIFEST.json')['files']
entries=manifest if isinstance(manifest,list) else [dict(path=k,**v) for k,v in manifest.items()]
for row in entries:
    path=V/row['path'];assert sha(path)==row['sha256'] and path.stat().st_size==row['bytes'],row['path']
review=read(V/'RESULT.json')
assert review['mainMayIntegrate'] and review['mainMayProceedToUnifiedGeneration'] and review['findings']==[]
assert not review['releaseApproved'] and not review['finalWholeReleaseApproved']
assert review['closedFindings']==['F1/P2','F2/P2']
assert sha(P/'PREPARATION.json')==review['rootCorrectedPreparationSha256']
prepared=read(P/'PREPARATION.json')
assert sha(A/'SEAL.json')==prepared['authorSealSha256']
assert sha(A/'MANIFEST.json')==prepared['authorManifestSha256']
author=read(A/'MANIFEST.json')['files']
for rel,row in author.items():assert sha(A/rel)==row['sha256'] and (A/rel).stat().st_size==row['bytes'],rel
for row in prepared['files']:
    source=R/row['source'];dest=R/row['path']
    assert sha(source)==row['afterSha256']
    assert (sha(dest) if dest.exists() else None)==row['beforeSha256'],row['path']
    if dest.exists():assert sha(P/'before'/row['path'])==row['beforeSha256']
plan=read(R/'metadata/release-plan.json');assert not plan['reviewed']
receipt=dict(status='accepted-for-serial-source-integration',reviewPins=pins,
    authorPayloadFilesVerified=len(author),reviewPayloadFilesVerified=len(entries),
    correctedPreparationSha256=sha(P/'PREPARATION.json'),releaseApproved=False,runtimeVerified=False,
    productionWritten=False,authorSealModified=False)
(P/'RECEPTION.json').write_text(json.dumps(receipt,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
if '--apply' in sys.argv:
    assert not (P/'APPLICATION.json').exists()
    for row in prepared['files']:
        destination=R/row['path'];destination.parent.mkdir(parents=True,exist_ok=True)
        destination.write_bytes((R/row['source']).read_bytes());assert sha(destination)==row['afterSha256']
    receipt.update(status='sources-applied-awaiting-unified-generation',productionWritten=True,files=prepared['files'])
    (P/'APPLICATION.json').write_text(json.dumps(receipt,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
print(json.dumps({'status':receipt['status'],'authorPayloadFiles':len(author),'productionFiles':len(prepared['files'])}),flush=True)
