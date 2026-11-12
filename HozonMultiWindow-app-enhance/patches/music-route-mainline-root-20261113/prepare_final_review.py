"""Bind actual completed release inputs and the sealed freeze candidate for review."""
from pathlib import Path
import hashlib
import json

P = Path(__file__).resolve().parent
R = P.parents[1]
F = R / 'patches/v223-release-freeze-20261113'
C = R / 'patches/v223-release-preparation-builder-20261113/materialized'
sha = lambda path: hashlib.sha256(path.read_bytes()).hexdigest()
read = lambda path: json.loads(path.read_bytes())
assert not (P / 'FINAL-REVIEW-PINS.json').exists()
receipt = read(P / 'METADATA-APPLICATION.json')
assert receipt['status'] == 'metadata-applied-release-contract-passed-awaiting-independent-review'
assert receipt['reviewed'] is False and receipt['cumulativeWhitelist'] == 238
assert sha(P / 'FINAL-RELEASE-INPUTS.json') == receipt['inputsAfterSha256']
assert sha(P / 'FINAL-PRODUCTION-SNAPSHOT.json') == receipt['productionSnapshotSha256']
for row in receipt['files']:
    assert sha(R / row['path']) == row['afterSha256']
assert read(R / 'metadata/release-plan.json')['reviewed'] is False
assert read(P / 'INTEGRATION-VERIFICATION.json')['releaseApproved'] is False
assert (F / 'freeze_inputs.py').is_file() and (F / 'MANIFEST.json').is_file() and (F / 'SEAL.json').is_file()
materialized_manifest = read(C / 'MANIFEST.json')
for relative, digest in materialized_manifest['files'].items():
    assert sha(C / relative) == digest
paths = [P / name for name in ('METADATA-APPLICATION.json', 'FINAL-RELEASE-INPUTS.json',
    'FINAL-PRODUCTION-SNAPSHOT.json', 'INTEGRATION-VERIFICATION.json', 'PRODUCTION-SNAPSHOT.json',
    'APPLICATION.json', 'PREPARATION.json', 'DIAGNOSTIC-EXPORTS.json', 'OFFLINE-REPORT.json',
    'V223-METADATA-BINDING.json', 'apply_metadata.py')]
paths += [C / name for name in ('METADATA-CHANGES.json', 'RESULT.json', 'MANIFEST.json')]
paths += [F / name for name in ('freeze_inputs.py', 'MANIFEST.json', 'SEAL.json')]
paths += [R / row['path'] for row in receipt['files']]
integration = read(P / 'INTEGRATION-VERIFICATION.json')
pins = dict(fixedProductionReady=True,
    files={path.relative_to(R).as_posix(): sha(path) for path in paths},
    generationSha256=integration['generationSha256'], assembledDexSha256=integration['assembledDexSha256'],
    reviewedMetadataChanges={row['path']: dict(beforeSha256=row['beforeSha256'], afterSha256=row['afterSha256'])
                            for row in receipt['files']},
    metadataEvidence=[dict(path=path.relative_to(R).as_posix(), sha256=sha(path)) for path in paths[:3]],
    freezeCandidateDirectory=F.relative_to(R).as_posix(),
    runtimeVerified=False, crossAppOemFixed=False, releaseApproved=False)
output = P / 'FINAL-REVIEW-PINS.json'
output.write_text(json.dumps(pins, ensure_ascii=False, indent=2) + '\n', encoding='utf-8')
print(json.dumps(dict(path=output.relative_to(R).as_posix(), sha256=sha(output), files=len(pins['files']))), flush=True)
