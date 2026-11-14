"""Bind completed V224 production and the new freeze candidate for independent review."""
import hashlib
import json
from pathlib import Path

P = Path(__file__).resolve().parent
R = P.parents[1]
F = R / 'patches/v224-release-freeze-20261113'
C = R / 'patches/v224-release-preparation-20261113/materialized'
sha = lambda path: hashlib.sha256(path.read_bytes()).hexdigest()
read = lambda path: json.loads(path.read_bytes())
assert not (P / 'FINAL-REVIEW-PINS.json').exists()
application = read(P / 'METADATA-APPLICATION.json')
assert application['status'] == 'metadata-applied-release-contract-passed-awaiting-independent-review'
assert not application['reviewed'] and application['cumulativeWhitelist'] == 246
assert sha(P / 'FINAL-RELEASE-INPUTS.json') == application['inputsAfterSha256']
assert sha(P / 'FINAL-PRODUCTION-SNAPSHOT.json') == application['productionSnapshotSha256']
for item in application['files']:
    assert sha(R / item['path']) == item['afterSha256']
for relative, item in read(P / 'FINAL-PRODUCTION-SNAPSHOT.json').items():
    assert sha(R / relative) == item['sha256'] and (R / relative).stat().st_size == item['bytes']
assert not read(R / 'metadata/release-plan.json')['reviewed']
for relative, digest in read(C / 'MANIFEST.json')['files'].items():
    assert sha(C / relative) == digest
assert read(F / 'SEAL.json')['status'] == 'sealed-freeze-driver-candidate-only'
binding = read(P / 'V224-METADATA-BINDING.json')
paths = [P / relative for relative in ['METADATA-APPLICATION.json', 'FINAL-RELEASE-INPUTS.json',
    'FINAL-PRODUCTION-SNAPSHOT.json', 'INTEGRATION-VERIFICATION.json', 'PRODUCTION-SNAPSHOT.json',
    'APPLICATION.json', 'GENERATION.json', 'REAL-OLD-LOG-EXPORT.json', 'V224-METADATA-BINDING.json',
    'apply_reviewed.py', 'validate_production.py', 'finalize_business.py', 'apply_metadata.py',
    'METADATA-DRIVER-ADAPTATION.json', 'prepare_final_review.py']]
paths += [C / relative for relative in ['METADATA-CHANGES.json', 'RESULT.json', 'MANIFEST.json']]
paths += [F / relative for relative in ['freeze_inputs.py', 'MANIFEST.json', 'SEAL.json']]
paths += [R / item['path'] for item in application['files']]
paths += [R / item['path'] for item in binding['evidence']]
paths += [R / binding[key]['path'] for key in ['generation', 'validation', 'actualHostInputs', 'abi', 'readbackMismatches']]
integration = read(P / 'INTEGRATION-VERIFICATION.json')
pins = dict(fixedProductionReady=True, files={path.relative_to(R).as_posix(): sha(path) for path in paths},
    generationSha256=integration['generationSha256'], assembledDexSha256=integration['assembledDexSha256'],
    reviewedMetadataChanges={item['path']: dict(beforeSha256=item['beforeSha256'], afterSha256=item['afterSha256'])
                            for item in application['files']},
    metadataEvidence=[dict(path=path.relative_to(R).as_posix(), sha256=sha(path)) for path in paths[:3]],
    freezeCandidateDirectory=F.relative_to(R).as_posix(),
    runtimeVerified=False, crossAppOemFixed=False, releaseApproved=False)
destination = P / 'FINAL-REVIEW-PINS.json'
destination.write_text(json.dumps(pins, ensure_ascii=False, indent=2) + '\n', encoding='utf-8')
print(json.dumps(dict(path=destination.relative_to(R).as_posix(), sha256=sha(destination), files=len(pins['files']))), flush=True)
