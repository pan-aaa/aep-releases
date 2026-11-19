from pathlib import Path
import ast, hashlib, json
P = Path(__file__).resolve().parent
R = P.parents[2]
def sha(p): return hashlib.sha256(p.read_bytes()).hexdigest()
def row(p): return dict(path=p.relative_to(R).as_posix(), sha256=sha(p), bytes=p.stat().st_size)
assert not (P / 'TOOL-SEAL.json').exists() and not (P / 'TOOL-HISTORY.json').exists()
history = P.parent / 'author-r2/history/finalizer-drift-20261120'
assert sha(history / 'RESTORATION.json') == 'f7f5f5ee6ae326e863a1e483da8a87bc0a7e1893ceb733e53f13d90945f82509'
out = dict(reason='Record r2 unexecuted finalizer tool drift without changing any independent review pins. Standards and Spec captured different versions; only the latest Spec version was restored to the r2 path. All three exact versions remain independently available.',
    earlierVersions=[row(history / name) for name in ['standards-pinned.py', 'spec-pinned.py', 'post-review-import-fix.py', 'RESTORATION.json']],
    r2CurrentFinalizer=row(P.parent / 'author-r2/finalize_verification.py'),
    r3Policy='Complete support import, artifact inventory and exact prior union DEX comparison finalized before source review; frozen r3 tools will not be edited after this seal.',
    reviewPinsModified=False, productionWrites=False)
(P / 'TOOL-HISTORY.json').write_text(json.dumps(out, ensure_ascii=False, indent=2) + '\n', encoding='utf-8')
names = ['prepare_revision.py', 'prepare_configuration.py', 'prepare_generation.py', 'prepare_validation.py',
         'seal_candidate.py', 'verify_reflection.py', 'finalize_verification.py', 'seal_tools.py', 'regenerate_candidate.py']
for name in names:
    ast.parse((P / name).read_bytes(), filename=name)
out = dict(sourceSealSha256=sha(P / 'SOURCE-SEAL.json'), tools=[row(P / name) for name in names],
    allPythonSourcesParsed=True, frozenBeforeSourceReview=True, toolsWillNotBeEditedAfterSeal=True,
    generatedValidatorPolicy='Created later at a new path by the frozen prepare_validation.py after the actual generation report exists; reviewed at generated acceptance.',
    toolHistory=row(P / 'TOOL-HISTORY.json'), productionWrites=False)
(P / 'TOOL-SEAL.json').write_text(json.dumps(out, ensure_ascii=False, indent=2) + '\n', encoding='utf-8')
print(json.dumps(dict(toolSealSha256=sha(P / 'TOOL-SEAL.json'), toolHistorySha256=sha(P / 'TOOL-HISTORY.json'), tools=len(names))))
