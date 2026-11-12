"""Exact preimages and minimal line hunks; root-only serial candidate integration."""
from pathlib import Path
import argparse, difflib, hashlib, json

P = Path(__file__).resolve().parent
R = P.parent.parent
O = R / 'patches/selected-observation-lifecycle-candidate-20261112-r2'
REVIEW = R / 'patches/selected-observation-lifecycle-implementation-review-20261112-r2'
sha = lambda data: hashlib.sha256(data).hexdigest()
parser = argparse.ArgumentParser(description=__doc__)
parser.add_argument('--apply', action='store_true')
args = parser.parse_args()
assert sha((REVIEW / 'RESULT.json').read_bytes()) == '22e31bc67c98c109b4adad791418d2d688afde03129f64dfa14dfc6843a1dca0'
assert json.loads((REVIEW / 'RESULT.json').read_bytes())['independentImplementationReviewPassed']
assert sha((R / 'patches/neta-mode-favorite-builder-review-20261112/RESULT.json').read_bytes()) == 'fcfc962a45dbf06368ecc589a0c1c27ff2b5dbee99d17ff173367ee46cf05deb'
assert sha((O / 'SEAL.json').read_bytes()) == '2333f1bccc19f973d3344e753a780d5bbbdeb16266ef87bb2011fe497040a8c7'
changes = json.loads((O / 'CHANGES.json').read_bytes())['files']
fusion = json.loads((P / 'FUSION-PREPARATION.json').read_bytes())
targets = {}
for item in changes:
    rel = item['path']
    before = (R / rel).read_bytes() if (R / rel).exists() else None
    assert (sha(before) if before is not None else None) == item['beforeSha256'], rel
    after = (O / 'candidate/project' / rel).read_bytes()
    assert sha(after) == item['afterSha256'], rel
    targets[rel] = (before, after)
for item in fusion['files']:
    rel = item['path']
    before, current = targets.get(rel, (None, None))
    if rel not in targets:
        before = (R / rel).read_bytes() if (R / rel).exists() else None
        current = before
    assert (sha(current) if current is not None else None) == item['beforeSha256'], rel
    after = (P / 'fusion-overlay' / rel).read_bytes()
    assert sha(after) == item['afterSha256'], rel
    targets[rel] = (before, after)

stale = json.loads((O / 'GENERATED-FAMILIES.json').read_bytes())['staleRemovalInputs']
assert len(stale) == 1
for item in stale:
    assert sha((R / item['path']).read_bytes()) == item['beforeSha256']

receipt = {'status': 'preflight-passed', 'productionWrites': False, 'files': [],
           'staleRemovalInputs': stale, 'generationPerformed': False,
           'combinedClosureVerified': False, 'independentFusionReviewPassed': False}
assert not (P / 'PRODUCTION-APPLICATION.json').exists()
for rel, (before, after) in targets.items():
    hunks = []
    if before is not None:
        a = before.splitlines(keepends=True)
        b = after.splitlines(keepends=True)
        result = a[:]
        operations = difflib.SequenceMatcher(a=a, b=b, autojunk=False).get_opcodes()
        for tag, i, j, k, end in reversed(operations):
            if tag == 'equal':
                continue
            assert result[i:j] == a[i:j]
            result[i:j] = b[k:end]
            hunks.append({'operation': tag, 'beforeLine': i + 1, 'beforeLines': j - i, 'afterLines': end - k})
        assert b''.join(result) == after
    receipt['files'].append({'path': rel, 'beforeSha256': sha(before) if before is not None else None,
                             'afterSha256': sha(after), 'hunks': list(reversed(hunks))})

if args.apply:
    # Every preimage and resulting hunk was checked before the first mutation.
    for rel, (before, after) in targets.items():
        if before is not None:
            backup = P / 'production-before' / rel
            backup.parent.mkdir(parents=True, exist_ok=True)
            backup.write_bytes(before)
        dest = R / rel
        dest.parent.mkdir(parents=True, exist_ok=True)
        dest.write_bytes(after)
        assert sha(dest.read_bytes()) == sha(after)
    for item in stale:
        src = R / item['path']
        backup = P / 'production-before' / item['path']
        backup.parent.mkdir(parents=True, exist_ok=True)
        backup.write_bytes(src.read_bytes())
        assert sha(src.read_bytes()) == item['beforeSha256']
        src.unlink()
    receipt.update(status='applied-awaiting-generation-and-combined-review', productionWrites=True)
    (P / 'PRODUCTION-APPLICATION.json').write_text(json.dumps(receipt, ensure_ascii=False, indent=2) + '\n', encoding='utf-8')
else:
    (P / 'PRODUCTION-PREFLIGHT.json').write_text(json.dumps(receipt, ensure_ascii=False, indent=2) + '\n', encoding='utf-8')
print(json.dumps({'status': receipt['status'], 'files': len(targets), 'removedStaleClasses': len(stale) if args.apply else 0,
                  'productionWrites': args.apply}))
