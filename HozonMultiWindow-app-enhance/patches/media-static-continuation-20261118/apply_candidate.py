"""Apply only the independently reviewed closed-Binding candidate; root is sole writer."""
from pathlib import Path
import hashlib
import json
import shutil
import sys

P = Path(__file__).resolve().parent
R = P.parent.parent
A = R / 'patches/retry-lifecycle-static-20261118'


def read(path):
    return json.loads(path.read_bytes())


def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def pin(path):
    return dict(path=path.relative_to(R).as_posix(), bytes=path.stat().st_size, sha256=sha(path))


assert Path.cwd().resolve() == R and sys.dont_write_bytecode and not sys.flags.optimize
assert not (P / 'APPLICATION.json').exists()
assert read(P / 'CHECKPOINT-RECEPTION.json')['status'] == 'accepted_static_checkpoint_unchanged'
candidate = read(A / 'CANDIDATE.json')
source = R / candidate['source']
after = A / candidate['candidatePath']
assert sha(source) == candidate['beforeSha256'] and sha(after) == candidate['afterSha256']
original = source.read_bytes()
expected = original.replace(b'if (current == null || current.stamp != stamp',
                            b'if (current == null || current.closed || current.stamp != stamp', 1)
assert original.count(b'if (current == null || current.stamp != stamp') == 1
assert after.read_bytes() == expected
review_files = []
for name in ['closed-binding-standards-review-20261118', 'closed-binding-spec-review-20261118']:
    path = R / 'patches' / name / 'RESULT.json'
    review = read(path)
    assert review['acceptedForStaticIntegration'] is True, name
    assert review['candidateSha256'] == candidate['afterSha256'], name
    assert all(review[level] == 0 for level in ['P1', 'P2', 'P3']), name
    review_files.append(pin(path))
plan_path = R / 'metadata/release-plan.json'
plan = read(plan_path)
assert plan['reviewed'] is False
generation = R / plan['featureGeneration']['report']
assert sha(generation) == plan['featureGeneration']['sha256']
before_generation = read(generation)
for row in before_generation['sources'] + before_generation['generated']:
    assert sha(R / row['path']) == row['sha256'], row['path']
backup = P / 'before'
backup.mkdir()
shutil.copyfile(source, backup / 'ExternalLyrics.java')
shutil.copyfile(plan_path, backup / 'release-plan.json')
for row in before_generation['generated']:
    if row['class'].startswith('Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics'):
        destination = backup / row['path']
        destination.parent.mkdir(parents=True, exist_ok=True)
        shutil.copyfile(R / row['path'], destination)
shutil.copyfile(after, source)
assert sha(source) == candidate['afterSha256']
receipt = dict(status='reviewed_source_applied', source=pin(source), candidate=pin(after),
    beforeGeneration=pin(generation), reviews=review_files, reviewed=False,
    fullApkBuilt=False, deviceOperations=0, runtimeVerified=False)
with (P / 'APPLICATION.json').open('x', encoding='utf-8', newline='\n') as stream:
    json.dump(receipt, stream, ensure_ascii=False, indent=2)
    stream.write('\n')
print(json.dumps(receipt, ensure_ascii=False))
