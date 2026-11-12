"""Root serial integration of independently accepted Owner r3. Full release remains unapproved."""
from pathlib import Path
import hashlib,json
P=Path(__file__).resolve().parent
R=P.parents[1]
def sha(p): return hashlib.sha256(p.read_bytes()).hexdigest()
def read(p): return json.loads(p.read_bytes())
prepared=read(P/'PREPARATION.json')
assert prepared['status']=='preflight-passed-awaiting-root-diff-inspection'
assert not (P/'APPLICATION.json').exists()
for row in prepared['files']:
    src=R/row['source'];dst=R/row['path']
    assert sha(src)==row['afterSha256'],row['source']
    assert (sha(dst) if dst.exists() else None)==row['beforeSha256'],row['path']
plan=read(R/'metadata/release-plan.json')
assert plan['reviewed'] and plan['enhancementRevision']=='V2.0.22'
for rel in ['metadata/release-plan.json','metadata/aep.json']+[row['path'] for row in prepared['files']]:
    src=R/rel
    if src.exists():
        backup=P/'before'/rel;backup.parent.mkdir(parents=True,exist_ok=True);backup.write_bytes(src.read_bytes())
plan['reviewed']=False
(R/'metadata/release-plan.json').write_text(json.dumps(plan,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
for row in prepared['files']:
    dst=R/row['path'];dst.parent.mkdir(parents=True,exist_ok=True)
    dst.write_bytes((R/row['source']).read_bytes());assert sha(dst)==row['afterSha256']
receipt=dict(status='applied-awaiting-unified-generation-and-production-review',files=prepared['files'],
    acceptedReviewSha256=prepared['reviewResultSha256'],previousV222FrozenInputs=prepared['v222InputsVerified'],
    providerRegistered=False,strictLyricsCompleted=False,runtimeVerified=False,releaseApproved=False,
    rootDiffInspection='Production preimages inspected; accepted r2 lifecycle, r3 diagnostic correction and unchanged QQ contract dependencies only.')
(P/'APPLICATION.json').write_text(json.dumps(receipt,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
print(json.dumps(dict(status=receipt['status'],files=len(receipt['files']))))
