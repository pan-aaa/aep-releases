"""Prepare the two-source overlay visibility repair without changing production."""
from pathlib import Path
import difflib
import hashlib
import json

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[1]
PACKAGE = Path('com/hozonauto/netahome/dockcard/media')


def once(text, before, after):
    if text.count(before) != 1:
        raise ValueError('Unexpected source boundary: ' + before)
    return text.replace(before, after, 1)


def sha(raw):
    return hashlib.sha256(raw).hexdigest()


items = []
for name in ('SmallLyricView.java', 'LyricDiagnostics.java'):
    source = ROOT / 'target/java' / PACKAGE / name
    raw = source.read_bytes()
    before = raw.decode('utf-8').replace('\r\n', '\n')
    if name == 'SmallLyricView.java':
        after = once(before,
            'if (!isAttachedToWindow() || !isShown() || index < 0 || index >= lines.size()) return;',
            'if (!drawableNow() || index < 0 || index >= lines.size()) return;')
        after = once(after,
            '    private void applyColors() {',
            '    // OverlayViewGroup has no normal parent chain, so isShown() is false here.\n'
            '    // LyricHost checks the real host and its bounds before supplying a frame;\n'
            '    // Android dispatches overlay drawing with that host. Keep local/window gates.\n'
            '    private boolean drawableNow() {\n'
            '        return isAttachedToWindow() && getVisibility() == VISIBLE\n'
            '                && getWindowVisibility() == VISIBLE;\n'
            '    }\n\n'
            '    private void applyColors() {')
        after = once(after,
            '    @Override public void run() { if (isAttachedToWindow() && isShown()) invalidate(); }',
            '    @Override public void run() { if (drawableNow()) invalidate(); }')
        after = once(after,
            '        }\n    }\n\n    // OverlayViewGroup',
            '        }\n        LyricDiagnostics.record(LyricDiagnostics.VIEW_DRAW);\n    }\n\n    // OverlayViewGroup')
    else:
        after = once(before, 'EXTERNAL_ROUTE=14, CACHE_HIT=15, SAMPLE_REJECTED=16;',
                     'EXTERNAL_ROUTE=14, CACHE_HIT=15, SAMPLE_REJECTED=16, VIEW_DRAW=17;')
        after = once(after, '"host_hidden","external_route","cache_hit","sample_rejected"};',
                     '"host_hidden","external_route","cache_hit","sample_rejected","view_draw"};')
    saved = HERE / 'before' / name
    candidate = HERE / 'java' / PACKAGE / name
    if saved.exists() or candidate.exists():
        raise ValueError('Preserve existing candidate: ' + name)
    saved.parent.mkdir(parents=True, exist_ok=True)
    candidate.parent.mkdir(parents=True, exist_ok=True)
    saved.write_bytes(raw)
    candidate.write_bytes(after.encode('utf-8'))
    (HERE / (name + '.diff')).write_text(''.join(difflib.unified_diff(
        before.splitlines(True), after.splitlines(True), fromfile='before/' + name,
        tofile='candidate/' + name)), encoding='utf-8')
    items.append({'source': source.relative_to(ROOT).as_posix(),
                  'before': saved.relative_to(HERE).as_posix(), 'beforeSha256': sha(raw),
                  'candidate': candidate.relative_to(HERE).as_posix(),
                  'candidateSha256': sha(candidate.read_bytes())})

report = {'status': 'candidate_prepared', 'files': items,
          'productionChanged': False, 'unitTestsRun': False, 'runtimeVerified': False,
          'scope': 'Only overlay-local visibility checks and one bounded draw counter.'}
(HERE / 'candidate.json').write_text(json.dumps(report, ensure_ascii=False, indent=2) + '\n', encoding='utf-8')
print(json.dumps(report, ensure_ascii=False))
