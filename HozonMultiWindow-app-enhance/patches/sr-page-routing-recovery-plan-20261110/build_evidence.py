"""Generate source-text evidence only, exclusively under this delivery directory."""
from pathlib import Path
import difflib
import hashlib
import json
import re

ROOT = Path(__file__).resolve().parent
APP = ROOT.parents[1]


def sha(raw):
    return hashlib.sha256(raw).hexdigest()


def emit(name, raw):
    path = ROOT / name
    assert path.resolve().is_relative_to(ROOT)
    assert not (ROOT / 'SEAL.json').exists()
    path.parent.mkdir(parents=True, exist_ok=True)
    with path.open('xb') as stream:
        stream.write(raw)


def emit_json(name, value):
    emit(name, (json.dumps(value, ensure_ascii=False, indent=2) + '\n').encode('utf-8'))


def methods(relative):
    lines = (ROOT / relative).read_text(encoding='utf-8').splitlines(keepends=True)
    result = []
    start = None
    for index, line in enumerate(lines):
        if line.startswith('.method '):
            assert start is None
            start = index
        if line.startswith('.end method'):
            assert start is not None
            signature = lines[start].strip().split()[-1]
            result.append(dict(signature=signature, startLine=start + 1, endLine=index + 1,
                               text=''.join(lines[start:index + 1])))
            start = None
    assert start is None
    return result


def strip_diagnostics(lines):
    result, block = [], None
    for line in lines:
        text = line.strip()
        match = re.fullmatch(r'# (sr_display_\d+|sr_position_\d+)_begin', text)
        if match:
            assert block is None
            block = match.group(1)
        elif block is not None:
            if text == '# ' + block + '_end':
                block = None
        else:
            result.append(line)
    assert block is None
    return ''.join(result)


def comparison():
    rows = []
    for name, version in [('CardScrollLayout.smali', 'v217'),
                          ('CardScrollLayout$FlingRunnable.smali', 'v218')]:
        suffix = 'target/decoded/smali_classes2/com/hozonauto/multiwindow/map/nav/view/' + name
        before = 'inputs/patches/' + version + '-mainline-integration-20261110/historical-preimages/' + suffix
        after = 'inputs/' + suffix
        old_methods = {m['signature']: m for m in methods(before)}
        new_methods = {m['signature']: m for m in methods(after)}
        assert old_methods.keys() <= new_methods.keys()
        changed = []
        for sig, old in old_methods.items():
            current = new_methods[sig]
            normalized = strip_diagnostics(current['text'].splitlines(keepends=True))
            assert normalized == old['text'], (name, sig)
            if current['text'] != old['text']:
                changed.append(dict(signature=sig, beforeLines=[old['startLine'], old['endLine']],
                                    currentLines=[current['startLine'], current['endLine']],
                                    exactAfterRemovingMarkedDiagnosticBlocks=True))
        additions = sorted(new_methods.keys() - old_methods.keys())
        assert all(x.startswith(('sSrPage', 'sPosition')) for x in additions)
        diff = ''.join(difflib.unified_diff((ROOT / before).read_text(encoding='utf-8').splitlines(keepends=True),
                                          (ROOT / after).read_text(encoding='utf-8').splitlines(keepends=True),
                                          fromfile=before, tofile=after))
        rows.append(dict(file=name, beforeSnapshot=before, currentSnapshot=after,
                         beforeSha256=sha((ROOT / before).read_bytes()),
                         currentSha256=sha((ROOT / after).read_bytes()),
                         existingMethods=len(old_methods), changedMethods=changed,
                         addedMethods=additions, originalMethodsTextExactAfterDiagnosticBlockRemoval=True,
                         limitation='Text comparison only; no semantic equivalence, installation, execution, or callback proof.'))
        yield name, diff, rows[-1]


def main():
    base = json.loads((ROOT / 'SOURCE-PINS.json').read_text(encoding='utf-8'))
    assert len(base['sources']) == 34
    for row in base['sources']:
        raw = (ROOT / row['snapshot']).read_bytes()
        assert len(raw) == row['bytes'] and sha(raw) == row['sha256']
    source = APP / 'target/decoded/res/values/public.xml'
    raw = source.read_bytes()
    snapshot = 'inputs/target/decoded/res/values/public.xml'
    emit(snapshot, raw)
    assert source.read_bytes() == raw
    emit_json('SUPPLEMENTAL-SOURCE-PINS.json', dict(sources=[dict(source=str(source), snapshot=snapshot,
              bytes=len(raw), sha256=sha(raw))], purpose='Resolve only id 0x7f0902d5; no resource/layout decode'))
    resource_lines = raw.decode('utf-8').splitlines()
    matches = [(i + 1, s) for i, s in enumerate(resource_lines) if '0x7f0902d5' in s]
    assert len(matches) == 1 and 'name="split_float_layout"' in matches[0][1]
    emit_json('RESOURCE-ID.json', dict(snapshot=snapshot, sourceSha256=sha(raw), line=matches[0][0],
                                      text=matches[0][1], meaning='Resource id name only; no page-content or runtime-visibility proof.'))
    selected = {
        'MainActivity.smali': ['access$1300', 'updateFaultState', 'initRightFaultView', 'lambda$initRightFaultView$7', 'refreshAdapter', 'refreshCard40'],
        'MainActivity$10.smali': ['lambda$onSrCardSwitch$0', 'onSrCardSwitch'],
        'MainActivity$12.smali': ['lambda$showFaultCard$0', 'lambda$showSmallFaultCard$1', 'showFaultCard', 'showSmallFaultCard'],
        'CardScrollLayout.smali': ['changeToBigCard', 'changeToSmallCard', 'requestLayout', 'setOverridePage', 'onLayout', 'onTouchEvent', 'trackMotionScroll', 'tryOffsetChildrenLeftAndRight', 'sSrPage', 'sPosition'],
        'CardScrollLayout$FlingRunnable.smali': ['run', 'start', 'updateCurrentPage', 'sPositionTerminal'],
        'SrCardSwitcher.smali': ['closeFaultCard'],
        'LeftCardWarnViewHelper.smali': ['onChangeEvent', 'reSendSRLastCan2Unity'],
        'DockCardCarInfoManager.smali': ['create', 'hasFault', 'clickIgnoreBtn', 'setFaultStateCallBack'],
        'DockCardCarInfoController.smali': ['<init>', 'addFaultStateListener', 'addListener', 'requestRefresh'],
        'DockCardCarInfoController$1.smali': ['doInBackground', 'onPostExecute'],
        'DockCardCarInfoController$LeftCardCarInfoListener.smali': ['onChangeEvent', 'onConnectSuccess'],
        'DockCardCarInfoUtil.smali': ['access$', 'checkCarInfo', 'handleDisplayMessage', 'hasFault', 'removeHideMessage', 'removeIgnoreMessage', 'requestRefresh', 'setFaultStateCallBack'],
        'DockCardCarInfoUtil$1.smali': ['handleMessage'],
    }
    index = []
    for row in base['sources']:
        rel = row['snapshot']
        if not rel.endswith('.smali') or not rel.startswith('inputs/target/decoded/'):
            continue
        name = Path(rel).name
        for method in methods(rel):
            sig = method['signature']
            data = dict(snapshot=rel, sourceSha256=row['sha256'], signature=sig,
                        startLine=method['startLine'], endLine=method['endLine'],
                        normalizedNewlineTextSha256=sha(method['text'].encode('utf-8')))
            if any(sig.startswith(prefix) for prefix in selected.get(name, [])):
                output = f'evidence/methods/{name}/{method["startLine"]:05d}.txt'
                header = f'SOURCE {rel}\nSHA256 {row["sha256"]}\nLINES {method["startLine"]}-{method["endLine"]}\n'
                emit(output, (header + method['text']).encode('utf-8'))
                data['excerpt'] = output
            index.append(data)
    emit_json('METHOD-INDEX.json', dict(note='1-based snapshot text lines; no new DEX/APK decoder; text newline normalized for excerpts.', methods=index))
    rows = []
    for name, diff, row in comparison():
        emit('evidence/' + name + '.v215-current.diff', diff.encode('utf-8'))
        rows.append(row)
    emit_json('DIAGNOSTIC-TEXT-COMPARISON.json', dict(files=rows))
    print(json.dumps(dict(status='evidence_generated', pinnedSources=35, indexedMethods=len(index),
                         completeMethodExcerpts=sum('excerpt' in m for m in index),
                         diagnosticComparison='all original methods exact after marked diagnostic block removal'), ensure_ascii=False))


if __name__ == '__main__':
    main()
