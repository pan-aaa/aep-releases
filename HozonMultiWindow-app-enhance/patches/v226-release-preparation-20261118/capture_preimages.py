"""Capture actual release preimages and a description preview; own directory only."""
from pathlib import Path
from datetime import datetime, timezone, timedelta
import hashlib
import json
import sys
import argparse
from _v226_inputs import add_arguments, load, safe, ADJACENT_RECEIPT, ADJACENT_RECEIPT_SHA

P = Path(__file__).resolve().parent
R = P.parents[1]
PY = Path('E:/WorkBuddy/resources/vendor/python/python.exe')
assert Path(sys.executable).resolve() == PY.resolve() and Path.cwd().resolve() == R
assert not sys.flags.optimize and sys.dont_write_bytecode


def sha(data):
    return hashlib.sha256(data).hexdigest()


def write(relative, data):
    path = (P / relative).resolve()
    assert path.is_relative_to(P)
    path.parent.mkdir(parents=True, exist_ok=True)
    with path.open('xb') as stream:
        stream.write(data)


def save(relative, value):
    write(relative, (json.dumps(value, ensure_ascii=False, indent=2) + '\n').encode())


parser = argparse.ArgumentParser(description=__doc__)
add_arguments(parser)
args = parser.parse_args()
configuration = load(args)
parameters, binding = configuration['parameters'], configuration['binding']
names = ['metadata/release-plan.json', 'metadata/aep.json', 'scripts/build_release.py',
         'scripts/release_contract.py', 'scripts/verify_release.py', 'scripts/reverify_release.py',
         'scripts/snapshot_log_methods.py', 'metadata/build-baseline.json',
         'docs/release-comparison-policy.md', 'docs/media-v225-v224-comparison.md', ADJACENT_RECEIPT,
         '.tools/app-enhance/scripts/build_aep.py', '.tools/app-enhance/scripts/aep_runtime.py',
         'scripts/export_oem_package.py', configuration['parameterBinding']['path'],
         parameters['businessBinding']['path'], parameters['descriptionPrefix']['path']]
names += [binding[key]['path'] for key in ('generation', 'validation', 'sourceSnapshot', 'actualHostInputs', 'abi', 'readbackMismatches')]
names += [row['path'] for row in binding['evidence']]
names += [row['path'] for row in parameters['delegateInputs'].values()]
names = list(dict.fromkeys(names))
assert not any((P / name).exists() for name in ('FINAL-PREIMAGES.json', 'final-before', 'preview', 'AEP-PREFIX.txt', 'materialized'))
data = {name: safe(name).read_bytes() for name in names}
assert sha(data['scripts/build_release.py']) == '915a9dc1d2d0b19601e3cb4b3d6bc7a924259a27018e2ffe5a3e4b3265284f49'
assert sha(data['scripts/export_oem_package.py']) == 'e17263b32a2b4ede5547c6ea6e300a245c418134946a8f1aed3c9eba28e6e605'
expected_generation = binding['generation']
assert sha(data[expected_generation['path']]) == expected_generation['sha256']
required_evidence = [row['path'] for row in binding['evidence']]
plan = json.loads(data['metadata/release-plan.json'])
meta = json.loads(data['metadata/aep.json'])
assert plan['reviewed'] is False and plan['enhancementRevision'] == 'V2.0.25'
assert len(plan['allowedChanges']) == parameters['expectedCumulativeWhitelist']
assert plan['previousRecord'] == dict(path='out/multiwindow-05.33.33-20261106-185723972.json',
    sha256='edadec5523b5713ceb852b4bbc212d661ae00ad60600dab8bdbb76868a35e39f',
    buildId='multiwindow-05.33.33-20261106-185723972')
assert sha(data['metadata/release-plan.json']) == parameters['metadataPreimages']['metadata/release-plan.json']
assert sha(data['metadata/aep.json']) == parameters['metadataPreimages']['metadata/aep.json']
receipt_name = ADJACENT_RECEIPT
assert sha(data[receipt_name]) == ADJACENT_RECEIPT_SHA
receipt = json.loads(data[receipt_name])
assert receipt['status'] == 'accepted-new-v225-local-release'
assert receipt['buildId'] == 'multiwindow-05.33.33-20261115-191709351'
history_path = plan['previousRecord']['path']
data[history_path] = (R / history_path).read_bytes()
assert sha(data[history_path]) == plan['previousRecord']['sha256']
v225_record = next(item for item in receipt['artifacts']
    if Path(item['path']).name == receipt['buildId'] + '.json')
v225_relative = Path(v225_record['path']).relative_to(R).as_posix()
data[v225_relative] = (R / v225_relative).read_bytes()
assert len(data[v225_relative]) == v225_record['size'] and sha(data[v225_relative]) == v225_record['sha256']
for name, content in data.items():
    assert (R / name).read_bytes() == content, name
    write('final-before/' + name, content)
description = meta['description']
head, tail = description.split('\n', 2)[:2], description.split('\n', 2)[2]
assert head == ['V1.3.1', '【增强修订】V2.0.25（播放会话恢复、跨源卡片跟随与专辑严格消歧）']
prefix_bytes = data[parameters['descriptionPrefix']['path']]
prefix = prefix_bytes.decode('utf-8')
assert sha(prefix_bytes) == parameters['descriptionPrefix']['sha256']
write('AEP-PREFIX.txt', prefix_bytes)
assert prefix.startswith('V1.3.1\n【增强修订】V2.0.26') and prefix.endswith('\n')
candidate = dict(meta, description=prefix + tail)
assert {key for key in meta if meta[key] != candidate[key]} == {'description'}
save('preview/metadata/aep.json', candidate)
save('FINAL-PREIMAGES.json', dict(at=datetime.now(timezone(timedelta(hours=8))).isoformat(timespec='milliseconds'),
    scope='v226-release-metadata-preparation-only', productionWritten=False,
    inputs={name: dict(sha256=sha(content), bytes=len(content)) for name, content in data.items()},
    previousRecord=plan['previousRecord'], comparisonBaseline=dict(revision='V2.0.25',
       buildId=receipt['buildId'], record=v225_relative, recordSha256=v225_record['sha256'],
       receipt=receipt_name, receiptSha256=sha(data[receipt_name]), artifacts=receipt['artifacts']),
    expectedSources=configuration['sources'], expectedGeneratedClasses=configuration['classes'], expectedGeneration=expected_generation,
    rootParameters=configuration['parameterBinding'],
    requiredSnapshotPaths=[row['path'] for row in parameters['delegateInputs'].values()],
    requiredEvidence=required_evidence,
    finalBusinessInputBindingProvided=True, metadataCandidateMaterialized=False,
    previewDescriptionSha256=sha(candidate['description'].encode()),
    descriptionPrefixSha256=sha((P / 'AEP-PREFIX.txt').read_bytes()),
    legacyDescriptionTailSha256=sha(tail.encode()),
    fullBuildStarted=False, releaseApproved=False, runtimeVerified=False))
print(json.dumps(dict(status='preimages-and-description-preview-captured', inputFiles=len(data),
    previousRecord=plan['previousRecord']['buildId'], comparisonBaseline=receipt['buildId'],
    productionWritten=False, finalGenerationBound=True), ensure_ascii=False))
