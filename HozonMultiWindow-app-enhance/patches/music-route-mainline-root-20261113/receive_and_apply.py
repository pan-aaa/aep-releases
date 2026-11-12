"""Accept original-plus-r2 diagnostics review, then apply exact five-source fusion."""
from pathlib import Path
import hashlib, json, sys
P=Path(__file__).resolve().parent; R=P.parents[1]
V=R/'patches/cross-app-oem-follow-diagnostics-independent-review-20261113'
sha=lambda p:hashlib.sha256(p.read_bytes()).hexdigest()
read=lambda p:json.loads(p.read_bytes())
save=lambda p,v:p.write_text(json.dumps(v,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
pins={'RESULT.json':'7a48ce9ab024f821c9fbcce1bdb6ca3c2d750cf46d4d9408822635641d20ed5b',
      'REVIEW.md':'692eac8b99e48b1a206c89d5314466b1c71ba2da8bc311cce4ecc5e8e325e1ff',
      'MANIFEST.json':'dca613140a8e58a7cef69b7d6d155c4dc0bb5127da9b7a7114acc2a6fd7c0ce3',
      'SEAL.json':'bf73b86079f4bc5cdc3fd9f2ee3458fa5563ef927c0a323d0b8a058aff8eb517'}
for rel,digest in pins.items():assert sha(V/rel)==digest,rel
manifest=read(V/'MANIFEST.json');assert len(manifest)==19
for row in manifest:
    p=V/row['path'];assert p.stat().st_size==row['bytes'] and sha(p)==row['sha256'],row['path']
assert {p.relative_to(V).as_posix() for p in V.rglob('*') if p.is_file() and p.name not in
        {'MANIFEST.json','SEAL.json','POST-SEAL-VERIFICATION.json'}}=={row['path'] for row in manifest}
assert read(V/'POST-SEAL-VERIFICATION.json')['status']=='passed'
review=read(V/'RESULT.json')
assert review['mainMayIntegrate'] and review['requiresOriginalAndFixedR2Together']
assert not review['findings'] and review['standards']['openFindings']==review['spec']['openFindings']==0
assert not review['releaseApproved'] and not review['wholeReleaseApproved'] and not review['runtimeValidated']
prepared=read(P/'PREPARATION.json')
assert prepared['authorSeals']['patches/cross-app-oem-follow-diagnostics-20261113']==review['originalSealSha256']
assert prepared['authorSeals']['patches/cross-app-oem-follow-diagnostics-r2-20261113']==review['r2SealSha256']
for folder,digest in prepared['authorSeals'].items():assert sha(R/folder/'SEAL.json')==digest
for row in prepared['files']:
    source,destination=R/row['source'],R/row['path']
    assert sha(source)==row['afterSha256']
    assert (sha(destination) if destination.exists() else None)==row['beforeSha256'],row['path']
    if row['beforeSha256'] is not None:
        assert sha(P/'before'/row['path'])==row['beforeSha256']
        assert sha(P/row['rootDiff'])==row['rootDiffSha256']
assert sha(R/'scripts/f10_contract.py')==prepared['preservedHelperSha256']==review['requiredF10HelperSha256']
core=R/'patches/car1-package-update-mainline-root-20261113'
assert sha(core/'INTEGRATION-VERIFICATION.json')==prepared['coreIntegrationReceiptSha256']
snapshot=read(core/'PRODUCTION-SNAPSHOT.json')
assert all(sha(R/rel)==row['sha256'] for rel,row in snapshot.items())
assert not read(R/'metadata/release-plan.json')['reviewed']
receipt=dict(status='route-review-received-awaiting-source-application',reviewPins=pins,
             reviewPayloadFiles=19,reviewPayloadBytes=sum(row['bytes'] for row in manifest),
             preparationSha256=sha(P/'PREPARATION.json'),productionWritten=False,
             releaseApproved=False,runtimeVerified=False,crossAppOemFixed=False)
save(P/'REVIEW-PINS.json',pins);save(P/'RECEPTION.json',receipt)
if '--apply' in sys.argv:
    assert not (P/'APPLICATION.json').exists()
    for row in prepared['files']:
        destination=R/row['path'];destination.parent.mkdir(parents=True,exist_ok=True)
        destination.write_bytes((R/row['source']).read_bytes());assert sha(destination)==row['afterSha256']
    allowed={row['path'] for row in prepared['files']}
    assert all(sha(R/rel)==row['sha256'] for rel,row in snapshot.items() if rel not in allowed)
    receipt.update(status='five-reviewed-route-sources-applied-awaiting-unified-generation',
                   productionWritten=True,files=prepared['files'])
    save(P/'APPLICATION.json',receipt)
schema=R/review['finalSchemaSource'];assert sha(schema)=='203564271e4277e3a737522fe5c80ec85fe98bb85356cae97620bd21238c843d'
(P/'MUSIC-ROUTE-SCHEMA.md').write_bytes(schema.read_bytes())
print(json.dumps(dict(status=receipt['status'],files=5,productionWritten=receipt['productionWritten'])),flush=True)
