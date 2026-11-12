"""Root-only exact integration of independently accepted diagnostic sources."""
from pathlib import Path
import hashlib
import json

P = Path(__file__).resolve().parent
R = P.parents[1]
C = R / 'patches/search-candidate-diagnostics-r2-20261112'
V = R / 'patches/search-candidate-diagnostics-independent-review-r2-20261112'
sha = lambda p: hashlib.sha256(p.read_bytes()).hexdigest()
read = lambda p: json.loads(p.read_bytes())
assert sha(V / 'RESULT.json') == '6d81e19f27640f14450bfe4d4df2534b6cb90be07ad481addbbfb2919170e9d0'
assert sha(V / 'SEAL.json') == '8d56e6cbde0e4ecfbfe624b2b7e71d0a423e1c2088ed7d5b1a8707d69231ee01'
review = read(V / 'RESULT.json')
assert review['mainMayIntegrate'] and review['findings'] == []
assert review['integrationDecision'] == 'may-integrate-diagnostics-only'
assert sha(C / 'MANIFEST.json') == review['candidatePins']['MANIFEST.json']
for name, expected in read(C / 'MANIFEST.json')['files'].items():
    assert sha(C / name) == expected, name
for name, expected in read(C / 'INPUTS.json')['allJavaInputs'].items():
    assert sha(R / name) == expected, name
freeze = read(R / 'patches/media-candidate-fusion-preflight-20261112-r2/FREEZE.json')
for name, expected in freeze['inputs'].items():
    assert sha(R / name) == expected, name
assert not (P / 'APPLICATION.json').exists()
files = sorted(p for p in (C / 'candidate').rglob('*') if p.is_file())
assert len(files) == 5
rows = []
for src in files:
    rel = src.relative_to(C / 'candidate').as_posix()
    dest = R / rel
    before = dest.read_bytes() if dest.exists() else None
    if (C / 'before' / rel).exists():
        assert before == (C / 'before' / rel).read_bytes(), rel
    elif rel in freeze['inputs']:
        assert sha(dest) == freeze['inputs'][rel], rel
    else:
        assert before is None, rel
    rows.append(dict(path=rel, beforeSha256=sha(dest) if before is not None else None,
                     afterSha256=sha(src)))
for row in rows:
    dest = R / row['path']
    if dest.exists():
        backup = P / 'before' / row['path']
        backup.parent.mkdir(parents=True, exist_ok=True)
        backup.write_bytes(dest.read_bytes())
    dest.parent.mkdir(parents=True, exist_ok=True)
    dest.write_bytes((C / 'candidate' / row['path']).read_bytes())
    assert sha(dest) == row['afterSha256']
for rel in ('metadata/release-plan.json', 'metadata/aep.json'):
    backup = P / 'before' / rel
    backup.parent.mkdir(parents=True, exist_ok=True)
    backup.write_bytes((R / rel).read_bytes())
plan = read(R / 'metadata/release-plan.json')
assert plan['reviewed'] and plan['enhancementRevision'] == 'V2.0.21'
plan['reviewed'] = False
(R / 'metadata/release-plan.json').write_text(json.dumps(plan, ensure_ascii=False, indent=2)+'\n', encoding='utf-8')
receipt = dict(status='sources-applied-awaiting-unified-generation-and-production-review',
               files=rows, previousFrozenInputs=len(freeze['inputs']),
               reviewResultSha256=sha(V / 'RESULT.json'), matchingBehaviorChanged=False,
               runtimeVerified=False, productionReleaseApproved=False)
(P / 'APPLICATION.json').write_text(json.dumps(receipt, ensure_ascii=False, indent=2)+'\n', encoding='utf-8')
print(json.dumps(dict(status=receipt['status'], files=len(rows))))
