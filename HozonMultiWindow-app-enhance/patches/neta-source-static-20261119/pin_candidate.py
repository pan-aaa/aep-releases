from pathlib import Path
import difflib, hashlib, json

P = Path(__file__).resolve().parent
R = P.parents[1]
def pin(path):
    raw = path.read_bytes()
    return dict(path=path.relative_to(R).as_posix(), bytes=len(raw), sha256=hashlib.sha256(raw).hexdigest())
baseline = json.loads((P / 'BASELINE.json').read_bytes())
targets = {row['relative']: row for row in baseline['targets']}
rels = [*targets, baseline['newTarget']]
assert baseline['newTargetAbsent'] and not (R / baseline['newTarget']).exists()
diff = []
rows = []
for rel in rels:
    old = P / 'baseline' / rel
    candidate = P / 'candidate' / rel
    if rel in targets:
        expected = targets[rel]['sha256']
        assert pin(R / rel)['sha256'] == pin(old)['sha256'] == expected
    else:
        assert not old.exists()
    before = old.read_text(encoding='utf-8').splitlines(keepends=True) if old.exists() else []
    after = candidate.read_text(encoding='utf-8').splitlines(keepends=True)
    diff.extend(difflib.unified_diff(before, after, fromfile='a/' + rel, tofile='b/' + rel))
    rows.append(dict(relative=rel, new=not old.exists(), candidate=pin(candidate), baseline=pin(old) if old.exists() else None))
(P / 'CANDIDATE.diff').write_text(''.join(diff), encoding='utf-8', newline='\n')
report = dict(schema='neta-session-lyrics-candidate-v1', revision='r2', rootSpecifiedHead=baseline['rootSpecifiedHead'],
              productionUnchanged=True, newProductionHelperAbsent=True, candidateFiles=rows,
              baseline=pin(P / 'BASELINE.json'), design=pin(P / 'CANDIDATE-DESIGN.md'),
              apiFacts=pin(P / 'API-FACTS.md'), diff=pin(P / 'CANDIDATE.diff'),
              gitOperations=False, productionWrites=False, deviceOperations=0, networkOperations=0,
              unitTestsRun=False, fullApkBuilt=False, runtimeVerified=False)
(P / 'CANDIDATE.json').write_text(json.dumps(report, ensure_ascii=False, indent=2) + '\n', encoding='utf-8')
print(json.dumps(dict(candidate=pin(P / 'CANDIDATE.json'), design=report['design'], diff=report['diff'], files=rows)))
