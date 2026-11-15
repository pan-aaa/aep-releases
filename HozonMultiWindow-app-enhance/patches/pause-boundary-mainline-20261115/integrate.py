"""Root-only exact application of the reviewed pause diagnostic; never approve/build."""
from pathlib import Path
import argparse
import hashlib
import json
import shutil
import sys

P = Path(__file__).resolve().parent
R = P.parent.parent
A = R / 'patches/v225-pause-closure-chat-20261115'
C = A / 'candidate/project'
PLAN = R / 'metadata/release-plan.json'
FREEZE = R / 'patches/v225-release-freeze-20261115/FREEZE.json'
sys.path.insert(0, str(R / 'scripts'))
from reverify_release import inventory

def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()

def read(path):
    return json.loads(path.read_bytes())

def save(name, value):
    with (P / name).open('x', encoding='utf-8', newline='\n') as stream:
        json.dump(value, stream, ensure_ascii=False, indent=2)
        stream.write('\n')

def pin(path):
    return dict(path=path.relative_to(R).as_posix(), bytes=path.stat().st_size, sha256=sha(path))

args = argparse.ArgumentParser()
args.add_argument('mode', choices=['prepare', 'apply'])
mode = args.parse_args().mode
assert Path.cwd().resolve() == R
assert not sys.flags.optimize and sys.dont_write_bytecode
assert sha(A / 'FROZEN-SEAL.json') == '91d91de35bf62dba0946b3ae8e31410744d0e3e661c8674159952a9dd0f557c7'
assert sha(FREEZE) == '0ea1410164ec62bf09ecc3400f84572fe14ea3efd591c63bf01e0981299cd48f'
frozen = read(FREEZE)['inputs']
assert inventory() == frozen, 'Production differs from the retained V225 freeze'
assert read(PLAN)['reviewed'] is True
rows = [dict(path=row['path'], source=(C / row['path']).relative_to(R).as_posix(),
             before=row['before'], after=row['after']) for row in read(A / 'CHANGES.json')]
rows.append(dict(path='docs/music-pause-boundary-schema.md', source=(A / 'SCHEMA.md').relative_to(R).as_posix(),
                 before=None, after=sha(A / 'SCHEMA.md')))
for row in rows:
    target = R / row['path']
    assert (sha(target) if target.exists() else None) == row['before'], row['path']
    assert sha(R / row['source']) == row['after'], row['path']
if mode == 'prepare':
    assert not (P / 'APPLICATION-CONTRACT.json').exists()
    save('APPLICATION-CONTRACT.json', dict(scope='pause-boundary-diagnostic-only-mainline',
        candidateSeal=pin(A / 'FROZEN-SEAL.json'), rootReception=pin(R / 'patches/v225-static-closure-dispatch-20261115/PAUSE-CANDIDATE-RECEPTION.json'),
        retainedFreeze=pin(FREEZE), beforePlan=pin(PLAN), baselineInputs=len(frozen), files=rows,
        fullApkBuilt=False, runtimeVerified=False,
        note='Root applies seven source/script/schema paths, invalidates reviewed, then runs unchanged production generator. No full APK/AEP, no new revision or release approval.'))
    print(json.dumps(dict(mode='prepared', baselineInputs=len(frozen), files=len(rows))))
    raise SystemExit(0)

contract = read(P / 'APPLICATION-CONTRACT.json')
assert contract['files'] == rows and contract['beforePlan'] == pin(PLAN)
assert contract['rootReception'] == pin(R / 'patches/v225-static-closure-dispatch-20261115/PAUSE-CANDIDATE-RECEPTION.json')
review_receipt = read(P / 'REVIEW-RECEPTION.json')
assert review_receipt['approvedForStaticIntegration'] and review_receipt['openP1P2'] == 0
assert review_receipt['candidateSealSha256'] == sha(A / 'FROZEN-SEAL.json')
for row in review_receipt['reviewFiles']:
    assert pin(R / row['path']) == row, row['path']
assert not (P / 'APPLICATION.json').exists() and not (P / 'before').exists()
backup = P / 'before'
backup.mkdir()
shutil.copyfile(PLAN, backup / 'release-plan.json')
for row in rows:
    if row['before'] is not None:
        dst = backup / row['path']
        dst.parent.mkdir(parents=True, exist_ok=True)
        shutil.copyfile(R / row['path'], dst)
before_plan = PLAN.read_bytes()
assert before_plan.count(b'"reviewed": true') == 1
unreviewed = before_plan.replace(b'"reviewed": true', b'"reviewed": false', 1)
expected = read(PLAN)
expected['reviewed'] = False
assert json.loads(unreviewed) == expected
PLAN.write_bytes(unreviewed)
for row in rows:
    target = R / row['path']
    target.parent.mkdir(parents=True, exist_ok=True)
    shutil.copyfile(R / row['source'], target)
    assert sha(target) == row['after'], row['path']
save('APPLICATION.json', dict(status='applied_awaiting_production_generation',
    contract=pin(P / 'APPLICATION-CONTRACT.json'), reviewReception=pin(P / 'REVIEW-RECEPTION.json'),
    files=len(rows), reviewed=False, planAfterInvalidation=pin(PLAN),
    candidateSealSha256=sha(A / 'FROZEN-SEAL.json'), productionApplied=True,
    businessRootCauseConfirmed=False, runtimeVerified=False, fullApkBuilt=False, deviceOperations=0))
print(json.dumps(dict(mode='applied', files=len(rows), reviewed=False, generationPending=True)))
