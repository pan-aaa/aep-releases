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
         'docs/release-comparison-policy.md', 'docs/media-v222-v221-comparison.md',
         'patches/v222-same-artifact-root-reception-20261112/FINAL-RECEPTION.json']
data = {name: (R / name).read_bytes() for name in names}
plan = json.loads(data['metadata/release-plan.json'])
meta = json.loads(data['metadata/aep.json'])
assert plan['reviewed'] is False and plan['enhancementRevision'] == 'V2.0.22'
assert len(plan['allowedChanges']) == 212
assert plan['previousRecord'] == dict(path='out/multiwindow-05.33.33-20261106-185723972.json',
    sha256='edadec5523b5713ceb852b4bbc212d661ae00ad60600dab8bdbb76868a35e39f',
    buildId='multiwindow-05.33.33-20261106-185723972')
assert sha(data['metadata/release-plan.json']) == 'c7a87f3acdf6f0bb7688189a1706bf295717fc637b56c5a897f7d2296d7373b9'
assert sha(data['metadata/aep.json']) == '089a17695ff828035e9849951b056cf29df9ae927320d57958d7336d68434c21'
receipt_name = names[-1]
assert sha(data[receipt_name]) == 'f8526078e5e588472408d1073a0f313d46f5e963586b474e5e3aa3cee35729d4'
receipt = json.loads(data[receipt_name])
assert receipt['status'] == 'accepted-local-same-artifact-recovery'
assert receipt['buildId'] == 'multiwindow-05.33.33-20261112-184419814'
history_path = plan['previousRecord']['path']
data[history_path] = (R / history_path).read_bytes()
assert sha(data[history_path]) == plan['previousRecord']['sha256']
v222_record = next(item for item in receipt['artifacts']
    if Path(item['path']).name == receipt['buildId'] + '.json')
v222_relative = Path(v222_record['path']).relative_to(R).as_posix()
data[v222_relative] = (R / v222_relative).read_bytes()
assert len(data[v222_relative]) == v222_record['size'] and sha(data[v222_relative]) == v222_record['sha256']
for name, content in data.items():
    assert (R / name).read_bytes() == content, name
    write('before/' + name, content)
description = meta['description']
head, tail = description.split('\n', 2)[:2], description.split('\n', 2)[2]
assert head == ['V1.3.1', '【增强修订】V2.0.22（搜词候选歧义诊断）']
prefix = (P / 'AEP-PREFIX.txt').read_text(encoding='utf-8')
assert prefix.startswith('V1.3.1\n【增强修订】V2.0.23') and prefix.endswith('\n')
candidate = dict(meta, description=prefix + tail)
assert {key for key in meta if meta[key] != candidate[key]} == {'description'}
save('preview/metadata/aep.json', candidate)
save('INPUTS.json', dict(at=datetime.now(timezone(timedelta(hours=8))).isoformat(timespec='milliseconds'),
    scope='v223-release-metadata-preparation-only', productionWritten=False,
    inputs={name: dict(sha256=sha(content), bytes=len(content)) for name, content in data.items()},
    previousRecord=plan['previousRecord'], comparisonBaseline=dict(revision='V2.0.22',
       buildId=receipt['buildId'], record=v222_relative, recordSha256=v222_record['sha256'],
       receipt=receipt_name, receiptSha256=sha(data[receipt_name]), artifacts=receipt['artifacts']),
    expectedSources=45, expectedGeneratedClasses=197,
    finalBusinessInputBindingProvided=False, metadataCandidateMaterialized=False,
    previewDescriptionSha256=sha(candidate['description'].encode()),
    descriptionPrefixSha256=sha((P / 'AEP-PREFIX.txt').read_bytes()),
    legacyDescriptionTailSha256=sha(tail.encode()),
    fullBuildStarted=False, releaseApproved=False, runtimeVerified=False))
print(json.dumps(dict(status='preimages-and-description-preview-captured', inputFiles=len(data),
    previousRecord=plan['previousRecord']['buildId'], comparisonBaseline=receipt['buildId'],
    productionWritten=False, finalGenerationBound=False), ensure_ascii=False))
