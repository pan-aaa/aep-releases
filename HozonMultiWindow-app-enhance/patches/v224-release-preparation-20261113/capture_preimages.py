"""Capture actual release preimages and a description preview; own directory only."""
from pathlib import Path
from datetime import datetime, timezone, timedelta
import hashlib
import json
import sys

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


names = ['metadata/release-plan.json', 'metadata/aep.json', 'scripts/build_release.py',
         'scripts/release_contract.py', 'scripts/verify_release.py', 'scripts/reverify_release.py',
         'scripts/snapshot_log_methods.py', 'metadata/build-baseline.json',
         'docs/release-comparison-policy.md', 'docs/media-v223-v222-comparison.md',
         'patches/v223-protection-union-recovery-root-20261113/FINAL-RECEPTION.json']
names += ['.tools/app-enhance/scripts/build_aep.py', '.tools/app-enhance/scripts/aep_runtime.py',
          'scripts/export_oem_package.py', '.work/feature-generation-_ir66ndk/report.json',
          'patches/oem-package-diagnostics-mainline-20261113/APPLICATION.json',
          'patches/oem-package-diagnostics-mainline-20261113/GENERATION.json',
          'patches/cross-app-oem-package-diagnostics-r3-review-20261113/RESULT.json',
          'patches/cross-app-oem-package-diagnostics-r3-review-20261113/SEAL.json',
          'patches/v224-resource-environment-mainline-20261113/INTEGRATION.json',
          'patches/v224-resource-environment-review-20261113/RESULT.json',
          'patches/v224-resource-environment-review-20261113/SEAL.json',
          'patches/neta-mode-favorite-v223-fusion-20261113/RESULT.json']
data = {name: (R / name).read_bytes() for name in names}
assert sha(data['scripts/build_release.py']) == '915a9dc1d2d0b19601e3cb4b3d6bc7a924259a27018e2ffe5a3e4b3265284f49'
assert sha(data['scripts/export_oem_package.py']) == 'e17263b32a2b4ede5547c6ea6e300a245c418134946a8f1aed3c9eba28e6e605'
expected_generation = dict(path='.work/feature-generation-_ir66ndk/report.json',
    sha256='c68fa6c80b7d3622080d4a805d9145f2f0c2c8fd341504bec09811b646e4ceb6')
assert sha(data[expected_generation['path']]) == expected_generation['sha256']
required_evidence = [name for name in names if name.startswith('patches/') and not name.endswith('FINAL-RECEPTION.json')]
plan = json.loads(data['metadata/release-plan.json'])
meta = json.loads(data['metadata/aep.json'])
assert plan['reviewed'] is False and plan['enhancementRevision'] == 'V2.0.23'
assert len(plan['allowedChanges']) == 238
assert plan['previousRecord'] == dict(path='out/multiwindow-05.33.33-20261106-185723972.json',
    sha256='edadec5523b5713ceb852b4bbc212d661ae00ad60600dab8bdbb76868a35e39f',
    buildId='multiwindow-05.33.33-20261106-185723972')
assert sha(data['metadata/release-plan.json']) == '66fc54efe90cc138d01ed88c456a32cbbcdc78629745a3314198cbdfece1fa6c'
assert sha(data['metadata/aep.json']) == '306a51a504b7e6fe10f2f16495b67e3ec0efeca1625dd8dc324892e6747389b1'
receipt_name = 'patches/v223-protection-union-recovery-root-20261113/FINAL-RECEPTION.json'
assert sha(data[receipt_name]) == 'b958ff209b404402eec45f82b28baaea70594a77c60b6d2e3c62775d960c1243'
receipt = json.loads(data[receipt_name])
assert receipt['status'] == 'accepted-local-same-artifact-recovery'
assert receipt['buildId'] == 'multiwindow-05.33.33-20261113-034027526'
history_path = plan['previousRecord']['path']
data[history_path] = (R / history_path).read_bytes()
assert sha(data[history_path]) == plan['previousRecord']['sha256']
v223_record = next(item for item in receipt['artifacts']
    if Path(item['path']).name == receipt['buildId'] + '.json')
v223_relative = Path(v223_record['path']).relative_to(R).as_posix()
data[v223_relative] = (R / v223_relative).read_bytes()
assert len(data[v223_relative]) == v223_record['size'] and sha(data[v223_relative]) == v223_record['sha256']
for name, content in data.items():
    assert (R / name).read_bytes() == content, name
    write('before/' + name, content)
description = meta['description']
head, tail = description.split('\n', 2)[:2], description.split('\n', 2)[2]
assert head == ['V1.3.1', '【增强修订】V2.0.23（歌词空行过渡与合法更新恢复）']
prefix = (P / 'AEP-PREFIX.txt').read_text(encoding='utf-8')
assert prefix.startswith('V1.3.1\n【增强修订】V2.0.24') and prefix.endswith('\n')
candidate = dict(meta, description=prefix + tail)
assert {key for key in meta if meta[key] != candidate[key]} == {'description'}
save('preview/metadata/aep.json', candidate)
save('INPUTS.json', dict(at=datetime.now(timezone(timedelta(hours=8))).isoformat(timespec='milliseconds'),
    scope='v224-release-metadata-preparation-only', productionWritten=False,
    inputs={name: dict(sha256=sha(content), bytes=len(content)) for name, content in data.items()},
    previousRecord=plan['previousRecord'], comparisonBaseline=dict(revision='V2.0.23',
       buildId=receipt['buildId'], record=v223_relative, recordSha256=v223_record['sha256'],
       receipt=receipt_name, receiptSha256=sha(data[receipt_name]), artifacts=receipt['artifacts']),
    expectedSources=46, expectedGeneratedClasses=205, expectedGeneration=expected_generation,
    requiredEvidence=required_evidence,
    finalBusinessInputBindingProvided=False, metadataCandidateMaterialized=False,
    previewDescriptionSha256=sha(candidate['description'].encode()),
    descriptionPrefixSha256=sha((P / 'AEP-PREFIX.txt').read_bytes()),
    legacyDescriptionTailSha256=sha(tail.encode()),
    fullBuildStarted=False, releaseApproved=False, runtimeVerified=False))
print(json.dumps(dict(status='preimages-and-description-preview-captured', inputFiles=len(data),
    previousRecord=plan['previousRecord']['buildId'], comparisonBaseline=receipt['buildId'],
    productionWritten=False, finalGenerationBound=False), ensure_ascii=False))
