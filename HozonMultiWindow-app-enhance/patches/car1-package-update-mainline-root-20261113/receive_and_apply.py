"""Receive the pinned seven-source candidate review and apply exact guarded bytes."""
from pathlib import Path
import hashlib, json, sys
P = Path(__file__).resolve().parent
R = P.parents[1]
V = R / 'patches/car1-package-update-independent-review-20261113'
read = lambda p: json.loads(p.read_bytes())
sha = lambda p: hashlib.sha256(p.read_bytes()).hexdigest()
save = lambda p, v: p.write_text(json.dumps(v, ensure_ascii=False, indent=2) + '\n', encoding='utf-8')
pins = {'RESULT.json':'9ee7be90e435629e3e7c376601f8af1b46f5e5476acb2e9c90defc455512a766',
        'REVIEW.md':'904a92758649329e4422e07f9959e52d2c90112a54280a3a4e226339d95f8486',
        'MANIFEST.json':'ddc6ea17de6162f9b0366891deb4c523455cd5b474eee979ec276dd190949231',
        'SEAL.json':'9d8606b0bb75b0b582e1f262299a76f395802bfc7d351a81171a5af3ff4d31b3'}
for rel, digest in pins.items():
    assert sha(V / rel) == digest, rel
manifest = read(V / 'MANIFEST.json')
assert len(manifest) == 14 and len({row['path'] for row in manifest}) == 14
for row in manifest:
    path = V / row['path']
    assert path.stat().st_size == row['bytes'] and sha(path) == row['sha256'], row['path']
assert {p.relative_to(V).as_posix() for p in V.rglob('*') if p.is_file()
        and p.name not in {'MANIFEST.json', 'SEAL.json', 'POST-SEAL-VERIFICATION.json'}} == {row['path'] for row in manifest}
assert read(V / 'POST-SEAL-VERIFICATION.json')['status'] == 'passed'
review = read(V / 'RESULT.json')
assert review['mainMayIntegrate'] and review['acceptanceRequiresCoreAndExporterR2Together']
assert review['standards']['openFindings'] == review['spec']['openFindings'] == 0 and not review['findings']
assert not review['releaseApproved'] and not review['wholeReleaseApproved'] and not review['runtimeValidated']
prepared = read(P / 'PREPARATION.json')
assert set(review['allowedProductionChanges']) == {row['path'] for row in prepared['files']}
assert prepared['authorSealSha256'] == review['coreSealSha256']
assert prepared['exporterIncrementSealSha256'] == review['exporterIncrementSealSha256']
for folder, digest in [('car1-neta-update-coldstart-followup-20261112', review['coreSealSha256']),
                       ('car1-package-update-exporter-r2-20261113', review['exporterIncrementSealSha256'])]:
    assert sha(R / 'patches' / folder / 'SEAL.json') == digest
for row in prepared['files']:
    source, destination = R / row['source'], R / row['path']
    assert sha(source) == row['afterSha256'], row['path']
    assert (sha(destination) if destination.exists() else None) == row['beforeSha256'], row['path']
    if row['beforeSha256'] is not None:
        assert sha(P / 'before' / row['path']) == row['beforeSha256']
        assert sha(P / row['rootDiff']) == row['rootDiffSha256']
car2 = read(R / 'patches/car2-gap-mainline-root-20261112/PRODUCTION-SNAPSHOT.json')
for rel, row in car2.items():
    assert sha(R / rel) == row['sha256'], rel
assert not read(R / 'metadata/release-plan.json')['reviewed']
receipt = dict(status='review-received-source-application-pending', reviewPins=pins,
               reviewPayloadFiles=len(manifest), reviewPayloadBytes=sum(row['bytes'] for row in manifest),
               preparationSha256=sha(P / 'PREPARATION.json'), productionWritten=False,
               runtimeVerified=False, releaseApproved=False)
save(P / 'REVIEW-PINS.json', pins)
save(P / 'RECEPTION.json', receipt)
if '--apply' in sys.argv:
    assert not (P / 'APPLICATION.json').exists(), 'Do not repeat source application'
    for row in prepared['files']:
        destination = R / row['path']
        destination.parent.mkdir(parents=True, exist_ok=True)
        destination.write_bytes((R / row['source']).read_bytes())
        assert sha(destination) == row['afterSha256']
    unchanged = {rel:digest for rel,digest in car2.items() if rel not in review['allowedProductionChanges']}
    assert all(sha(R / rel) == row['sha256'] for rel, row in unchanged.items())
    receipt.update(status='seven-reviewed-sources-applied-awaiting-unified-generation',
                   productionWritten=True, files=prepared['files'], preservedCar2SnapshotFiles=len(unchanged))
    save(P / 'APPLICATION.json', receipt)
print(json.dumps(dict(status=receipt['status'], files=7, productionWritten=receipt['productionWritten'])), flush=True)
