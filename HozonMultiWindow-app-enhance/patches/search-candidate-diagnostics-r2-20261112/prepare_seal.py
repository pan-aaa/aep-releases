"""Prepare exact r2 reception invariants and retain validation-tool failure history."""
from pathlib import Path
import json
P=Path(__file__).resolve().parent
R=P.parent.parent
source=(R/'patches/search-candidate-diagnostics-20261112/seal_candidate.py').read_text(encoding='utf-8')
edits=[
    ("('        } finally { SearchCandidateDiagnostics.record(trace, songs, track, observation[18]); }\\n',''),",
     "('        } finally {\\n            try { SearchCandidateDiagnostics.record(trace, songs, track, observation[18]); }\\n            catch (Throwable diagnosticUnavailable) { /* Preserve the original return or failure, including first class load. */ }\\n        }\\n',''),"),
    ('.work/feature-generation-l0hand4q/report.json','.work/feature-generation-tziloyle/report.json'),
    ("offline=read(P/'offline-validation/REPORT.json')","offline=read(P/'offline-validation-after-f2/REPORT.json')"),
    ("status='candidate-static-passed-awaiting-independent-review',","status='candidate-r2-static-passed-awaiting-independent-review',fixedFindings=['F1','F2'],"),
]
for before,after in edits:
    assert source.count(before)==1,before
    source=source.replace(before,after,1)
anchor="    save(P/'RESULT.json',dict("
assert source.count(anchor)==1
source=source.replace(anchor,"""    exception=read(P/'EXCEPTION-BOUNDARIES.json')
    assert exception['status']=='passed-static-try-range-coverage' and len(exception['calls'])==3
    exporter=(P/'candidate/scripts/offline_music_export.py').read_text(encoding='utf-8')
    assert exporter.count("     if candidate_identifiable(line):\\n      while line and not line.endswith('\\\\n'):line=stream.readline(65537)\\n      continue")==1
    assert "while line and (len(line)>65536" not in exporter
"""+anchor,1)
compile(source,str(P/'seal_candidate.py'),'exec')
with (P/'seal_candidate.py').open('x',encoding='utf-8',newline='\n') as stream:stream.write(source)
failures=[
    dict(command='validate_r2.py first invocation',exitCode=1,reason='Checker mapped repeated method-local smali labels as global; failed before SDK/roundtrip. No candidate source change.'),
    dict(command='validate_r2.py second invocation',exitCode=1,reason='Checker recognized typed Throwable but not D8 equivalent catchall. Generated code was protected. Accepted both exact all-Throwable encodings; no candidate source change.'),
    dict(command='PowerShell inline Python prepare export replay',exitCode=1,reason='Shell quoting produced SyntaxError before execution; used literal patch to choose new replay output directory.'),
]
with (P/'VALIDATION-TOOL-FAILURES.json').open('x',encoding='utf-8',newline='\n') as stream:json.dump(failures,stream,indent=2);stream.write('\n')
print('Prepared r2 seal with explicit F1/F2 invariants and tool-failure history.')
