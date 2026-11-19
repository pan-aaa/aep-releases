from pathlib import Path
import hashlib
import json
import shutil

P = Path(__file__).resolve().parent
R = P.parents[1]
D = R / '.work/neta-source-static-20261119/decoded'

def pin(path):
    data = path.read_bytes()
    return {'path': str(path.resolve()), 'bytes': len(data), 'sha256': hashlib.sha256(data).hexdigest()}

targets = [
    'target/java/com/hozonauto/netahome/dockcard/media/ExternalLyrics.java',
    'target/java/com/hozonauto/netahome/dockcard/media/sources/BrowserSession.java',
]
baseline = []
for rel in targets:
    src = R / rel
    for name in ('baseline', 'candidate'):
        dst = P / name / rel
        if dst.exists():
            raise RuntimeError(f'Already exists; do not overwrite candidate: {dst}')
        dst.parent.mkdir(parents=True, exist_ok=True)
        shutil.copyfile(src, dst)
    baseline.append({'relative': rel, **pin(src), 'captured': pin(P / 'baseline' / rel)})

sources = [
    'io/neta/music/playback/PlaybackService', 'cd5', 'zc', 'fa5', 'eb2', 'xd5', 'cba',
    'kj8', 'lj8', 'mj8', 'ex5', 'yl1', 'oy0', 'gw6', 'fw6', 'ui1', 'v79', 'as5',
    'y', 'qu', 'co', 'sw5', 'jy4', 'j92', 'wj8', 'vj8', 'ra4', 'uv6', 'ci4',
    'io/neta/music/playback/PlaybackBroadcastReceiver', 'uc5', 'oc5', 'zf9',
]
evidence = []
for name in sources:
    found = [base / (name + '.smali') for base in D.iterdir() if base.name.startswith('smali')]
    found = [path for path in found if path.is_file()]
    if len(found) != 1:
        raise RuntimeError(str(found))
    evidence.append(pin(found[0]))
for rel in [
    'target/java/com/hozonauto/netahome/dockcard/media/LyricProtocol.java',
    'target/java/com/hozonauto/netahome/dockcard/media/LyricDocument.java',
    'target/java/com/hozonauto/netahome/dockcard/media/NativeLyricAdapter.java',
    'target/java/com/hozonauto/netahome/dockcard/media/McLyricEngine.java',
    'target/java/com/hozonauto/netahome/dockcard/media/HistoricalLyricsClient.java',
    'target/java/com/hozonauto/netahome/dockcard/media/sources/SourceCapabilities.java',
    'target/java/com/hozonauto/netahome/dockcard/media/sources/SelectionGuard.java',
    'target/java/com/hozonauto/netahome/dockcard/media/sources/SourceCatalog.java',
]:
    evidence.append(pin(R / rel))
(P / 'BASELINE.json').write_text(json.dumps({
    'rootSpecifiedHead': '9780d5b92b3eeb96e7bdc0069bc6136cf495f75a',
    'gitReadOrWrite': False, 'targets': baseline,
    'newTarget': 'target/java/com/hozonauto/netahome/dockcard/media/NetaSessionLyrics.java',
    'newTargetAbsent': not (R / 'target/java/com/hozonauto/netahome/dockcard/media/NetaSessionLyrics.java').exists(),
    'evidence': evidence,
}, ensure_ascii=False, indent=2) + '\n', encoding='utf-8')
print(json.dumps({'capturedTargets': len(baseline), 'evidencePins': len(evidence)}))
