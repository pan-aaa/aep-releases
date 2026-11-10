"""Freeze explicit routing-source text only; no build, Git, decoder, or device work."""
from pathlib import Path
import datetime
import hashlib
import json

ROOT = Path(__file__).resolve().parent
APP = ROOT.parents[1]


def sha(raw):
    return hashlib.sha256(raw).hexdigest()


def emit(name, raw):
    path = ROOT / name
    assert path.resolve().is_relative_to(ROOT)
    path.parent.mkdir(parents=True, exist_ok=True)
    with path.open('xb') as stream:
        stream.write(raw)


def main():
    assert not (ROOT / 'SOURCE-PINS.json').exists()
    sources = []
    def pin(relative, output=None):
        source = APP / relative
        raw = source.read_bytes()
        output = output or 'inputs/' + relative
        snapshot = ROOT / output
        if snapshot.exists():
            assert snapshot.read_bytes() == raw, ('partial capture drift', relative)
        else:
            emit(output, raw)
        sources.append(dict(source=str(source), snapshot=output, bytes=len(raw), sha256=sha(raw)))
        return raw
    v215 = json.loads(pin('out/multiwindow-05.33.33-20261109-165052822.json', 'inputs/V215-build-receipt.json'))
    v218 = json.loads(pin('patches/v218-mainline-integration-20261110/production-verification.json', 'inputs/V218-production-receipt.json'))
    assert v215['sha256'] == '7ca72d5284ca66f575f191f2b86cc6e1281ce9f02575fe4f0adc758fcf46df65'
    smali = [
        'smali_classes2/com/hozonauto/multiwindow/App.smali',
        'smali_classes2/com/hozonauto/multiwindow/MainActivity.smali',
        'smali_classes2/com/hozonauto/multiwindow/MainActivity$10.smali',
        'smali_classes2/com/hozonauto/multiwindow/MainActivity$12.smali',
        'smali_classes2/com/hozonauto/multiwindow/-$$Lambda$MainActivity$12$-egD0yZlgzNKaeKt9xDpwzx9i20.smali',
        'smali_classes2/com/hozonauto/multiwindow/map/nav/view/CardScrollLayout.smali',
        'smali_classes2/com/hozonauto/multiwindow/map/nav/view/CardScrollLayout$FlingRunnable.smali',
        'smali_classes2/com/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout.smali',
        'smali_classes3/com/hozonauto/sr/util/SrCardSwitcher.smali',
        'smali_classes3/com/hozonauto/sr/view/LeftCardWarnViewHelper.smali',
    ]
    for name in ['DockCardCarInfoManager', 'DockCardCarInfoController', 'DockCardCarInfoController$1',
                 'DockCardCarInfoController$LeftCardCarInfoListener', 'DockCardCarInfoManager$1',
                 'DockCardCarInfoUtil', 'DockCardCarInfoUtil$1', 'DockCardCarInfoUtil$FaultStateCallBack']:
        smali.append('smali_classes2/com/hozonauto/multiwindow/map/nav/fault/' + name + '.smali')
    comparisons = []
    for relative in smali:
        raw = pin('target/decoded/' + relative)
        current_hash = sha(raw)
        assert v218['inputs']['target/decoded/' + relative] == current_hash
        v215_hash = v215['inputFilesSha256'][relative.replace('/', '\\')]
        comparisons.append(dict(path=relative, currentSha256=current_hash, v215SourceSha256=v215_hash,
                                exactV215InputText=current_hash == v215_hash, currentMatchesV218Receipt=True,
                                v215Binding='prior V215 build input receipt; no new APK/DEX decode'))
    for name in ['TurnDiagnostics.java', 'SrLogStore.java']:
        relative = 'target/java/com/hozonauto/multiwindow/roadtest/' + name
        raw = pin(relative)
        assert v218['inputs'][relative] == sha(raw)
    relative = 'target/java/com/hozonauto/sr/util/SrSurfacePositionDiagnostics.java'
    raw = pin(relative)
    assert v218['inputs'][relative] == sha(raw)
    for relative in [
        'docs/turn-diagnostics-reading.md',
        'patches/turn-diagnostics-20261108/SCHEMA.md',
        'patches/sr-position-recovery-analysis-20261110/REPORT.md',
        'patches/sr-position-recovery-analysis-20261110/SOURCE-PINS.json',
        'patches/sr-position-fresh-comparison-20261110/REPORT.md',
        'patches/sr-position-fresh-comparison-20261110/SEAL.json',
        'patches/sr-position-fresh-comparison-20261110/SHA256.json',
        'patches/sr-position-fresh-comparison-20261110/COMPARISON.json',
        'patches/sr-desktop-clip-analysis-20261110/analysis/v215-page-byte-refs.json',
        'patches/v217-mainline-integration-20261110/historical-preimages/target/decoded/smali_classes2/com/hozonauto/multiwindow/map/nav/view/CardScrollLayout.smali',
        'patches/v218-mainline-integration-20261110/historical-preimages/target/decoded/smali_classes2/com/hozonauto/multiwindow/map/nav/view/CardScrollLayout$FlingRunnable.smali',
    ]:
        pin(relative)
    for row in sources:
        raw = Path(row['source']).read_bytes()
        assert sha(raw) == row['sha256'] and len(raw) == row['bytes'], row['source']
    payload = dict(sources=sources, capturedAtAsiaShanghai=datetime.datetime.now(datetime.timezone(datetime.timedelta(hours=8))).isoformat(),
                   stableSourcesRehashedAfterCapture=True, writesOnlyThisDirectory=True,
                   deviceCommandsRun=0, gitCommandsRun=0, buildsRun=0, callbacksDecoded=0)
    emit('SOURCE-PINS.json', (json.dumps(payload, ensure_ascii=False, indent=2) + '\n').encode('utf-8'))
    emit('V215-CURRENT-BINDING.json', (json.dumps(dict(files=comparisons), ensure_ascii=False, indent=2) + '\n').encode('utf-8'))
    print(json.dumps(dict(status='sources_frozen', sources=len(sources), v215SameInputText=sum(r['exactV215InputText'] for r in comparisons),
                          smaliFiles=len(comparisons)), ensure_ascii=False))


if __name__ == '__main__':
    main()
