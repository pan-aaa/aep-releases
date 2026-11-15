"""Materialize only the bounded compile inputs and six pause-diagnostic deltas."""
from pathlib import Path
import ast
import difflib
import hashlib
import json
import re
import shutil
import sys

P = Path(__file__).resolve().parent
R = P.parent.parent
C = P / 'candidate/project'
M = 'target/java/com/hozonauto/netahome/dockcard/media/'
resume = sys.argv[1:] == ['--resume']
assert not sys.argv[1:] or resume
if resume:
    state = json.loads((P / 'attempts/prepare-1/PARTIAL-STATE.json').read_bytes())
    actual = {x.relative_to(C).as_posix(): hashlib.sha256(x.read_bytes()).hexdigest()
              for x in C.rglob('*') if x.is_file()}
    assert actual == state, 'partial_candidate_drift'
else:
    assert not C.exists()
    C.mkdir(parents=True)

def sha(path): return hashlib.sha256(path.read_bytes()).hexdigest()
def save(path, value): path.write_text(json.dumps(value, indent=2) + '\n', encoding='utf-8')
def put(name, data):
    dest = C / name
    dest.parent.mkdir(parents=True, exist_ok=True)
    dest.write_bytes(data)

cfg = json.loads((R / 'metadata/feature-generation.json').read_bytes())
names = {p.relative_to(R).as_posix() for p in (R / 'target/java').rglob('*.java')}
names.update(p.relative_to(R).as_posix() for p in (R / 'scripts').glob('*.py'))
names.update(['metadata/local-tools.json', 'metadata/feature-generation.json',
              '.tools/apktool/apktool-2.12.1.jar', '.tools/app-enhance/scripts/RuntimeDex.java'])
for item in cfg['compileOnlyStubs']: names.update([item['path'], item['hostPath']])
for item in cfg['preservedHostClasses']: names.add(item['path'])
baseline = {}
for name in sorted(names):
    data = (R / name).read_bytes()
    baseline[name] = {'bytes': len(data), 'sha256': hashlib.sha256(data).hexdigest()}
    if not resume: put(name, data)
if resume:
    assert baseline == json.loads((P / 'CANDIDATE-BASELINE.json').read_bytes()), 'production_input_drift'
else:
    (C / '.work').mkdir()
    save(P / 'CANDIDATE-BASELINE.json', baseline)
changes = []

def change(name, transform):
    before = (R / name).read_bytes()
    text = before.decode('utf-8').replace('\r\n', '\n')
    after = transform(text)
    assert text != after, name
    newline = '\r\n' if b'\r\n' in before else '\n'
    put(name, after.replace('\n', newline).encode('utf-8'))
    changes.append({'path': name, 'before': hashlib.sha256(before).hexdigest(), 'after': sha(C / name)})
    diff = ''.join(difflib.unified_diff(text.splitlines(True), after.splitlines(True), fromfile='before/' + name, tofile='candidate/' + name))
    (P / ('DIFF-' + Path(name).name + '.txt')).write_text(diff, encoding='utf-8')

def replace_once(text, old, new):
    assert text.count(old) == 1, old[:120]
    return text.replace(old, new)

def predicate_helper(expression, sizes, header):
    # Exact ordered leaf inventory: each OR leaf is evaluated once, in original order.
    leaves = [leaf.strip() for leaf in expression.split('||')]
    assert sum(sizes) == len(leaves), (len(leaves), sizes)
    statements = []
    offset = 0
    for cause, size in enumerate(sizes, 1):
        conditions = leaves[offset:offset + size]
        offset += size
        statements.append('        if (' + '\n                || '.join(conditions) + ') return ' + str(cause) + ';')
    return header + '\n' + '\n'.join(statements) + '\n        return 0;\n    }\n'

def engine(text):
    start = text.index('            if (sender == null || sender != session || sender.closed', text.index('static boolean retireHistoricalPause('))
    end = text.index(') {\n                if (confirmedPauseSelection', start)
    expression = text[start + len('            if ('):end]
    helper = predicate_helper(expression, [4, 3, 1, 2, 3, 1, 1, 2, 2, 1, 1, 1, 3, 2, 2, 1, 1],
        '    /** First failed original short-circuit group; never evaluates a later gate for logging. */\n'
        '    private static int pauseRetirementRejection(LyricProtocol.Session sender, HistoricalLyricProvider.Sample sample, long now) {')
    original_if = text[start:end + 3]
    text = replace_once(text, original_if,
        '            int pauseCause = pauseRetirementRejection(sender, sample, now);\n'
        '            OfflineMusicDiagnostics.pauseRetirementBoundary(sender == null ? track : sender.track, pauseCause);\n'
        '            if (pauseCause != 0) {')
    text = replace_once(text, '    /** Read-only duplicate rejection also covers', helper + '\n    /** Read-only duplicate rejection also covers')
    return text

def provider(text):
    start = text.index('            if (!live() || sample == null || sample.track != track', text.index('        boolean observe()'))
    end = text.index(') {\n                LyricDiagnostics.record', start)
    expression = text[start + len('            if ('):end]
    helper = predicate_helper(expression, [1, 2, 2, 2, 2, 2, 1, 1],
        '        /** Same original observe predicate, grouped only to expose the first rejection. */\n'
        '        int sampleRejection(Sample sample, long now) {')
    # Indent the generated helper body for its Run nesting.
    helper = helper.replace('\n        if (', '\n            if (').replace('\n                || ', '\n                    || ').replace('\n        return 0;', '\n            return 0;').replace('\n    }\n', '\n        }\n')
    text = text[:start] + ('            int pauseCause = sampleRejection(sample, now);\n'
        '            if (pauseCause != 0) {\n'
        '                OfflineMusicDiagnostics.pauseBoundary(diagnosticRequest, 1, pauseCause);') + text[end + 3:]
    text = replace_once(text, '        boolean observe() {\n            if (!live()) return false;',
        '        boolean observe() {\n            if (!live()) { OfflineMusicDiagnostics.pauseBoundary(diagnosticRequest, 1, 1); return false; }')
    text = replace_once(text,
        '                if (sample == last && documentSent && sample.state == LyricProtocol.PAUSED\n'
        '                        && McLyricEngine.retireHistoricalPause(session, sample)) {',
        '                if (sample != last) OfflineMusicDiagnostics.pauseBoundary(diagnosticRequest, 2, 1);\n'
        '                else if (!documentSent) OfflineMusicDiagnostics.pauseBoundary(diagnosticRequest, 2, 2);\n'
        '                else if (sample.state != LyricProtocol.PAUSED) OfflineMusicDiagnostics.pauseBoundary(diagnosticRequest, 2, 3);\n'
        '                else if (McLyricEngine.retireHistoricalPause(session, sample)) {')
    return replace_once(text, '        boolean send(int kind, String lrc) {', helper + '\n        boolean send(int kind, String lrc) {')

def writer(text):
    text = replace_once(text, 'LYRIC_FRAME_SUBMIT=55, LYRIC_FRAME_DRAW=56, ALBUM_TIE=57;', 'LYRIC_FRAME_SUBMIT=55, LYRIC_FRAME_DRAW=56, ALBUM_TIE=57, PAUSE_BOUNDARY=58;')
    text = replace_once(text, '"lyric_frame_submit","lyric_frame_draw","album_tie"};', '"lyric_frame_submit","lyric_frame_draw","album_tie","pause_boundary"};')
    addition = '''    /** Fixed numeric failure boundary; no extra source reads and no change to lyric admission. */
    static void pauseRetirementBoundary(LyricProtocol.Track captured,int cause) {
        try { pauseBoundary(track(captured),3,cause); }
        catch(Throwable ignored) { LyricDiagnosticStore.increment(DROPPED); }
    }
    static void pauseBoundary(Trace trace,int phase,int cause) {
        try {
            if(trace==null || !PauseBoundaryDiagnostics.valid(phase,cause)) return;
            // Only the internal suppression key changes; public identity fields remain the original trace.
            Trace captured=new Trace(trace.slot,trace.selection,trace.connection,trace.flow,trace.request,
                    trace.desktop,trace.card,trace.observation,trace.observedTrack,phase*32+cause);
            enqueue(PAUSE_BOUNDARY,OBSERVED,captured,null,null,null,null,null,null,new PauseState(phase,cause));
        } catch(Throwable ignored) { LyricDiagnosticStore.increment(DROPPED); }
    }
    private static final class PauseState {
        final int phase,cause;
        PauseState(int phase,int cause) { this.phase=phase;this.cause=cause; }
        String fields() { return PauseBoundaryDiagnostics.fields(phase,cause); }
    }
'''
    text = replace_once(text, '    private static final class OwnerState {', addition + '    private static final class OwnerState {')
    longest = '    private static synchronized void enqueue(final int stage,final int reason,Trace trace,final NeteaseState detail,final SearchState search,final CandidateState candidates,final OwnerState owner,final FrameState frame,final AlbumState album) {'
    text = replace_once(text, longest, longest + '\n        enqueue(stage,reason,trace,detail,search,candidates,owner,frame,album,null);\n    }\n'
        '    private static synchronized void enqueue(final int stage,final int reason,Trace trace,final NeteaseState detail,final SearchState search,final CandidateState candidates,final OwnerState owner,final FrameState frame,final AlbumState album,final PauseState pause) {')
    text = replace_once(text, 'String row="v="+(album!=null?9:', 'String row="v="+(pause!=null?10:album!=null?9:')
    return replace_once(text, '+(album==null?"":album.fields())', '+(album==null?"":album.fields())+(pause==null?"":pause.fields())')

change(M + 'McLyricEngine.java', engine)
change(M + 'HistoricalLyricProvider.java', provider)
change(M + 'OfflineMusicDiagnostics.java', writer)
new_java = '''package com.hozonauto.netahome.dockcard.media;

/** Two bounded integers only. Causes are the first failed original predicate group. */
final class PauseBoundaryDiagnostics {
    private PauseBoundaryDiagnostics() { }
    static boolean valid(int phase,int cause) {
        return phase==1 && cause>=1 && cause<=8
                || phase==2 && cause>=1 && cause<=3
                || phase==3 && cause>=0 && cause<=17;
    }
    static String fields(int phase,int cause) {
        return " pause_phase="+phase+" pause_cause="+cause;
    }
}
'''
put(M + 'PauseBoundaryDiagnostics.java', new_java.encode())
changes.append({'path': M + 'PauseBoundaryDiagnostics.java', 'before': None, 'after': sha(C / (M + 'PauseBoundaryDiagnostics.java'))})

template = (R / 'scripts/album_tie_export.py').read_text(encoding='utf-8')
exporter = template.replace('v9 numeric album-tie decisions', 'v10 numeric pause boundaries')
exporter = replace_once(exporter, "DETAIL = 'tie_ids source_album tie_albums_complete exact_album_ids decision'.split()", "DETAIL = 'pause_phase pause_cause'.split()")
exporter = exporter.replace('v=9(?:', 'v=10(?:').replace("row['v'] != '9' or row['stage'] != 'album_tie'", "row['v'] != '10' or row['stage'] != 'pause_boundary'")
begin = exporter.index("    if row['flow'] == 0 or row['request'] == 0 or row['count'] == 0:")
end = exporter.index("    row['timestamp']", begin)
exporter = exporter[:begin] + '''    if row['count'] == 0:
        raise ValueError('missing_count')
    phase, cause = (row[key] for key in DETAIL)
    if not (phase == 1 and 1 <= cause <= 8 or phase == 2 and 1 <= cause <= 3
            or phase == 3 and 0 <= cause <= 17):
        raise ValueError('pause_phase_cause')
''' + exporter[end:]
exporter = exporter.replace("'music-album-tie-v1'", "'music-pause-boundary-v1'")
begin = exporter.index("    result['boundary'] = (")
end = exporter.index('    return serialize(result)', begin)
exporter = exporter[:begin] + '''    result['boundary'] = ('Phase 1: first failed observe predicate group; phase 2: stale sample did not enter retirement; '
                          'phase 3: first failed retirement gate, cause 0 means retirement admitted. '
                          'SCHEMA.md defines exact fixed causes. flow/request may be zero; count is cumulative per source/stage/reason, not per cause. '
                          'No source getter, metadata, lyric text, ID or token. '
                          'This is a boundary observation, not proof of pixels, the incident root cause or continuous pause. '
                          'Missing rows can reflect rate suppression, queue/I/O budgets, process death or partial input. '
                          'Original file/directory expansion and all shared reader budgets remain unchanged.')
''' + exporter[end:]
exporter = exporter.replace("'album_tie.json'", "'pause_boundary.json'")
ast.parse(exporter)
put('scripts/pause_boundary_export.py', exporter.encode('utf-8'))
changes.append({'path': 'scripts/pause_boundary_export.py', 'before': None, 'after': sha(C / 'scripts/pause_boundary_export.py')})

def aggregate(text):
    text = replace_once(text, 'from album_tie_export import export as export_album_tie, identifiable as album_identifiable',
        'from album_tie_export import export as export_album_tie, identifiable as album_identifiable\nfrom pause_boundary_export import export as export_pause_boundary, identifiable as pause_identifiable')
    # Identify v10 before the legacy general parser so it is not counted as a rejected old record.
    text = replace_once(text, 'or album_identifiable(line):', 'or album_identifiable(line) or pause_identifiable(line):')
    return replace_once(text, ' export_album_tie(a.logs,a.out)', ' export_album_tie(a.logs,a.out)\n export_pause_boundary(a.logs,a.out)')

change('scripts/offline_music_export.py', aggregate)
for path in (C / 'scripts').glob('*.py'): ast.parse(path.read_bytes(), filename=str(path))
save(P / 'CHANGES.json', changes)
assert all(sha(R / name) == item['sha256'] for name, item in baseline.items()), 'production_input_drift'
print(json.dumps({'copied_files': len(baseline), 'copied_bytes': sum(i['bytes'] for i in baseline.values()), 'candidate_deltas': len(changes), 'production_unchanged': True}))
