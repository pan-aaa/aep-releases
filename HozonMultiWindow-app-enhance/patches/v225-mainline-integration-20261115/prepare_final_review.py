"""Pin the final unapproved production and release tools for independent review."""
from pathlib import Path
import hashlib
import json
import sys

P = Path(__file__).resolve().parent
R = P.parents[1]
F = R / 'patches/v225-release-freeze-20261115'
C = R / 'patches/v225-release-preparation-20261115/materialized'
sha = lambda path: hashlib.sha256(path.read_bytes()).hexdigest()
read = lambda path: json.loads(path.read_bytes())
assert Path.cwd().resolve() == R
assert Path(sys.executable).resolve() == Path('E:/WorkBuddy/resources/vendor/python/python.exe').resolve()
assert not sys.flags.optimize and sys.dont_write_bytecode
assert not (P / 'FINAL-REVIEW-PINS.json').exists()
application = read(P / 'METADATA-APPLICATION.json')
assert application['status'] == 'metadata-applied-release-contract-passed-awaiting-independent-review'
assert not application['reviewed'] and not application['releaseApproved']
assert sha(P / 'FINAL-RELEASE-INPUTS.json') == application['inputsAfterSha256']
assert sha(P / 'FINAL-PRODUCTION-SNAPSHOT.json') == application['productionSnapshotSha256']
for row in application['files']:
    assert sha(R / row['path']) == row['afterSha256']
for relative, row in read(P / 'FINAL-PRODUCTION-SNAPSHOT.json').items():
    path = R / relative
    assert sha(path) == row['sha256'] and path.stat().st_size == row['bytes']
assert not read(R / 'metadata/release-plan.json')['reviewed']
for relative, digest in read(C / 'MANIFEST.json')['files'].items():
    assert sha(C / relative) == digest, relative
assert read(F / 'SEAL.json')['status'] == 'sealed-freeze-driver-candidate-only'
binding = read(P / 'V225-METADATA-BINDING.json')
parameters = read(P / 'ROOT-PARAMETERS.json')
paths = [P / name for name in ['METADATA-APPLICATION.json', 'FINAL-RELEASE-INPUTS.json',
    'FINAL-PRODUCTION-SNAPSHOT.json', 'INTEGRATION-VERIFICATION.json', 'PRODUCTION-SNAPSHOT.json',
    'APPLICATION.json', 'APPLICATION-CONTRACT.json', 'GENERATION.json', 'V225-METADATA-BINDING.json',
    'ROOT-PARAMETERS.json', 'apply_mainline.py', 'validate_production.py', 'finalize_business.py',
    'apply_metadata.py', 'prepare_final_review.py', 'receive_final_review.py',
    'AEP-DESCRIPTION-PREFIX.txt', 'ACCEPTANCE-STATUS.md', 'ROOT-BINDING-ATTEMPTS.md']]
paths += [C / name for name in ['METADATA-CHANGES.json', 'RESULT.json', 'MANIFEST.json']]
paths += [F / name for name in ['freeze_inputs.py', 'MANIFEST.json', 'SEAL.json', '_v225_inputs.py']]
paths += [R / row['path'] for row in application['files']]
paths += [R / row['path'] for row in binding['evidence']]
paths += [R / binding[key]['path'] for key in ['generation', 'validation', 'actualHostInputs', 'abi', 'readbackMismatches']]
paths += [R / 'docs/media-v225-v224-comparison.md']
paths = list(dict.fromkeys(paths))
integration = read(P / 'INTEGRATION-VERIFICATION.json')
pins = dict(fixedProductionReady=True, sourceThreadId=parameters['sourceThreadId'],
    reviewScope=parameters['reviewScope'],
    files={path.relative_to(R).as_posix(): sha(path) for path in paths},
    generationSha256=integration['generationSha256'], assembledDexSha256=integration['assembledDexSha256'],
    reviewedMetadataChanges={row['path']: dict(beforeSha256=row['beforeSha256'], afterSha256=row['afterSha256'])
                            for row in application['files']},
    metadataEvidence=[dict(path=(P / name).relative_to(R).as_posix(), sha256=sha(P / name))
                      for name in ['METADATA-APPLICATION.json', 'FINAL-RELEASE-INPUTS.json', 'FINAL-PRODUCTION-SNAPSHOT.json']],
    freezeCandidateDirectory=F.relative_to(R).as_posix(), sources=integration['javaSources'],
    generatedClasses=integration['generatedClasses'], actualHostDefinitions=integration['actualHostDefinitions'],
    cumulativeWhitelist=application['cumulativeWhitelist'],
    runtimeVerified=False, crossAppOemFixed=False, releaseApproved=False)
with (P / 'FINAL-REVIEW-PINS.json').open('x', encoding='utf-8', newline='\n') as stream:
    json.dump(pins, stream, ensure_ascii=False, indent=2)
    stream.write('\n')
print(json.dumps(dict(path=(P / 'FINAL-REVIEW-PINS.json').relative_to(R).as_posix(),
    sha256=sha(P / 'FINAL-REVIEW-PINS.json'), files=len(pins['files'])), ensure_ascii=False), flush=True)
