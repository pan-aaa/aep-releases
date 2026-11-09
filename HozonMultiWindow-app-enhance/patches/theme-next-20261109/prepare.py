"""Receive the user's exact lyric color fix and supersede approval without altering old evidence."""
from pathlib import Path
import json
import sys
from datetime import datetime

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[1]
OLD = ROOT / 'patches/media-next-20261108'
sys.path.insert(0, str(ROOT / 'scripts'))
from release_contract import read_json, sha, require
from reverify_release import inventory

require(not (HERE / 'RECEPTION.json').exists(), 'Already received; preserve evidence')
approval = read_json(OLD / 'REVIEW-RECEIPT.json')
require(approval['status'] == 'passed' and inventory() == approval['inputs'], 'Old approved state drifted')
require(not (OLD / 'FREEZE.json').exists(), 'Do not mutate a frozen release')
paths = ['target/java/com/hozonauto/netahome/dockcard/media/SmallLyricView.java',
         'target/java/com/hozonauto/netahome/dockcard/media/LyricHost.java',
         'metadata/release-plan.json', 'metadata/aep.json']
before = inventory()
original = {}
for relative in paths:
    source = ROOT / relative
    original[relative] = source.read_bytes()
    snapshot = HERE / 'before' / relative
    snapshot.parent.mkdir(parents=True, exist_ok=True)
    snapshot.write_bytes(original[relative])

relative = paths[0]
text = original[relative].decode('utf-8').replace('\r\n', '\n')
text = text.replace('import android.content.res.Configuration;\n', '')
require(text.count('        applyColors();') == 1, 'Constructor color anchor differs')
text = text.replace('        applyColors();\n', '')
start, end = text.index('    private void applyColors() {'), text.index('    @Override protected void onDetachedFromWindow()')
text = text[:start] + '''    // Use the same resolved theme/state colors as the visible OEM metadata.
    void setTextColors(int currentColor, int normalColor) {
        if (current.getColor() == currentColor && normal.getColor() == normalColor) return;
        current.setColor(currentColor);
        normal.setColor(normalColor);
        invalidate();
    }
    @Override protected void onAttachedToWindow() { super.onAttachedToWindow(); invalidate(); }
''' + text[end:]
(ROOT / relative).write_bytes(text.replace('\n', '\r\n').encode('utf-8'))
relative = paths[1]
text = original[relative].decode('utf-8').replace('\r\n', '\n')
anchor = '        view = new SmallLyricView(root.getContext());\n'
require(text.count(anchor) == 1, 'Creation anchor differs')
text = text.replace(anchor, anchor + '        view.setTextColors(title.getCurrentTextColor(), subtitle.getCurrentTextColor());\n')
anchor = '    @Override public boolean onPreDraw() { McLyricEngine.render(); return true; }'
require(text.count(anchor) == 1, 'Pre-draw anchor differs')
text = text.replace(anchor, '''    @Override public boolean onPreDraw() {
        // OEM skin updates invalidate these TextViews even while playback is paused.
        view.setTextColors(title.getCurrentTextColor(), subtitle.getCurrentTextColor());
        McLyricEngine.render();
        return true;
    }''')
(ROOT / relative).write_bytes(text.replace('\n', '\r\n').encode('utf-8'))
plan = read_json(ROOT / paths[2])
require(plan['reviewed'] is True and plan['enhancementRevision'] == 'V2.0.12', 'Unexpected plan')
plan['reviewed'] = False
meta = read_json(ROOT / paths[3])
lines = meta['description'].splitlines()
lines[1] = '【增强修订】V2.0.12（歌词主题色跟随、外部小卡修复与网易可用性诊断）'
lines.insert(2, '【歌词主题色】当前高亮句使用原厂歌名当前文字颜色，其余歌词使用歌手当前文字颜色；初始化与绘制前同步，颜色相同时不重复刷新。沿用原厂主题更新，暂停播放也可随主题刷新；实车切换效果待验收。')
meta['description'] = '\n'.join(lines)
for relative, value in [(paths[2], plan), (paths[3], meta)]:
    (ROOT / relative).write_bytes((json.dumps(value, ensure_ascii=False, indent=2) + '\n').replace('\n', '\r\n').encode('utf-8'))
after = inventory()
changed = {p for p in before.keys() | after.keys() if before.get(p) != after.get(p)}
require(changed == set(paths), 'Unexpected reception delta')
receipt = {'status': 'received_generation_pending', 'at': datetime.now().astimezone().isoformat(),
    'supersedesApproval': {'path': (OLD / 'REVIEW-RECEIPT.json').relative_to(ROOT).as_posix(), 'sha256': sha(OLD / 'REVIEW-RECEIPT.json')},
    'inputsBefore': before, 'writes': {p: {'beforeSha256': before[p], 'afterSha256': after[p]} for p in paths},
    'rule': 'Highlighted line follows title; all other lines follow subtitle; no extra alpha or resource fallback.',
    'runtimeVerified': False, 'unitTestsRun': False}
(HERE / 'RECEPTION.json').write_text(json.dumps(receipt, ensure_ascii=False, indent=2) + '\n', encoding='utf-8')
print(json.dumps({'status': receipt['status'], 'writes': len(paths)}))
