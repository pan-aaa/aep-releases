"""Lexical source contract binding only; does not load or execute application code."""
from pathlib import Path
import hashlib
import json
import re

P = Path(__file__).resolve().parent
R = P.parent.parent
C = P / 'candidate/project'
M = 'target/java/com/hozonauto/netahome/dockcard/media/'

def read(root, name): return (root / name).read_text(encoding='utf-8')
def compact(value): return re.sub(r'\s+', '', value)
def body(text, marker):
    start = text.index('{', text.index(marker))
    depth = 1
    for end in range(start + 1, len(text)):
        depth += (text[end] == '{') - (text[end] == '}')
        if not depth: return text[start + 1:end]
    raise ValueError(marker)

e0,e1 = (read(root, M + 'McLyricEngine.java') for root in [R,C])
h0,h1 = (read(root, M + 'HistoricalLyricProvider.java') for root in [R,C])
w0,w1 = (read(root, M + 'OfflineMusicDiagnostics.java') for root in [R,C])
checks = {}
for key,old,new,method,start,end in [
    ('retirement',e0,e1,'private static int pauseRetirementRejection(',
     '            if (sender == null || sender != session || sender.closed', ') {\n                if (confirmedPauseSelection'),
    ('observe',h0,h1,'int sampleRejection(',
     '            if (!live() || sample == null || sample.track != track', ') {\n                LyricDiagnostics.record')]:
    expression = old[old.index(start) + len('            if ('):old.index(end,old.index(start))]
    original = [compact(x) for x in expression.split('||')]
    grouped = re.findall(r'if \((.*?)\) return [1-9][0-9]*;',body(new,method),re.S)
    candidate = [compact(x) for group in grouped for x in group.split('||')]
    assert original == candidate, key
    checks[key] = dict(orderedLeaves=len(original), groups=len(grouped), identical=True)
old_retire = body(e0,'static boolean retireHistoricalPause(')
new_retire = body(e1,'static boolean retireHistoricalPause(')
tail = '                if (confirmedPauseSelection'
assert old_retire[old_retire.index(tail):] == new_retire[new_retire.index(tail):]
checks['old39FilterAndRetirementMutationTailIdentical'] = True
for marker in ['private static boolean sameTrace(', 'private static boolean isFailure(',
               'private static void observeFailure(', 'private static boolean retain(']:
    assert body(w0,marker) == body(w1,marker), marker
checks['oldTraceFailureAndRetentionMethodsIdentical'] = True
marker='private static synchronized void enqueue(final int stage,final int reason,Trace trace,final NeteaseState detail,final SearchState search,final CandidateState candidates,final OwnerState owner,final FrameState frame,final AlbumState album'
original=body(w0,marker + ')')
candidate=body(w1,marker + ',final PauseState pause)')
candidate=candidate.replace('pause!=null?10:','').replace('+(pause==null?"":pause.fields())','')
assert original == candidate
checks['oldWriterBodyIdenticalWhenPauseNull'] = True
checks['oldCountersUnchangedNewStageSharesSourceStageReasonCount'] = True
exporter=read(C,'scripts/pause_boundary_export.py')
assert "row['flow'] == 0" not in exporter and "row['request'] == 0" not in exporter
assert "if row['count'] == 0:" in exporter
assert 'phase*32+cause' in w1 and 'pauseRetirementBoundary(sender == null ? track : sender.track, pauseCause)' in e1
checks['zeroFlowRequestAllowedPositiveCountRequired'] = True
checks['retirementTraceCaptureInsideDiagnosticTry'] = 'try { pauseBoundary(track(captured),3,cause); }' in w1
baseline=json.loads((P/'CANDIDATE-BASELINE.json').read_bytes())
changes=json.loads((P/'CHANGES.json').read_bytes())
assert len(changes)==6
assert all(hashlib.sha256((R/n).read_bytes()).hexdigest()==v['sha256'] for n,v in baseline.items())
for item in changes:
    path=C/item['path']
    assert hashlib.sha256(path.read_bytes()).hexdigest()==item['after']
    assert item['before']==(baseline[item['path']]['sha256'] if item['path'] in baseline else None)
checks['production178InputsUnchanged'] = True
result=dict(status='passed',scope='lexical-source-contract-no-app-execution',
            unitTestsRun=False,simulationRun=False,checks=checks)
(P/'SOURCE-CONTRACT.json').write_text(json.dumps(result,indent=2)+'\n',encoding='utf-8')
print(json.dumps(result))
