from concurrent.futures import ThreadPoolExecutor
from pathlib import Path
import hashlib, json, urllib.request

P = Path(__file__).resolve().parent
HEAD = '4b7c9d7aba59d4d3596b95babd1fc4b08e6f1d2f'
tree = json.loads((P / 'upstream-tree-api.json').read_bytes())
assert tree['sha'] == HEAD and tree['truncated'] is False
blobs = {row['path']: row for row in tree['tree'] if row['type'] == 'blob'}
paths = [
    'README.md',
    'app/src/main/java/io/neta/music/playback/SessionLyrics.kt',
    'app/src/main/java/io/neta/music/playback/PlaybackService.kt',
    'app/src/main/java/io/neta/music/playback/SessionMetadataPlayer.kt',
    'app/src/main/java/io/neta/music/data/lyrics/LyricsFallback.kt',
    'app/src/main/java/io/neta/music/data/lyrics/OnlineLyricsSources.kt',
    'app/src/main/java/io/neta/music/data/MusicRepository.kt',
    'app/src/main/java/io/neta/music/data/local/LocalLrc.kt',
    'app/src/main/java/io/neta/music/data/local/LocalMetadata.kt',
    'app/src/main/java/io/neta/music/data/local/LocalMatcher.kt',
    'app/src/main/java/io/neta/music/ui/MusicViewModel.kt',
    'app/src/main/java/io/neta/music/ui/LyricPipeline.kt',
    'app/src/main/java/io/neta/music/ui/settings/LyricsSettingsScreen.kt',
]
def fetch(rel):
    dst = P / 'evidence' / rel
    if dst.exists():
        raw = dst.read_bytes()
    else:
        url = f'https://raw.githubusercontent.com/neta-is-ok/neta-car-music/{HEAD}/{rel}'
        with urllib.request.urlopen(urllib.request.Request(url, headers={'User-Agent':'Codex-Upstream-Contract-Audit'}), timeout=60) as response:
            raw = response.read()
        dst.parent.mkdir(parents=True, exist_ok=True)
        dst.write_bytes(raw)
    git_blob = hashlib.sha1(b'blob ' + str(len(raw)).encode() + b'\0' + raw).hexdigest()
    assert git_blob == blobs[rel]['sha'], (rel, git_blob, blobs[rel]['sha'])
    return dict(path=rel, localPath=dst.relative_to(P).as_posix(), bytes=len(raw), sha256=hashlib.sha256(raw).hexdigest(), gitBlobSha1=git_blob,
                permalink=f'https://github.com/neta-is-ok/neta-car-music/blob/{HEAD}/{rel}')
with ThreadPoolExecutor(max_workers=4) as pool:
    rows = list(pool.map(fetch, paths))
(P / 'FETCHED-EVIDENCE.json').write_text(json.dumps(dict(head=HEAD, files=rows, gitBlobHashesMatchApiTree=True,
    upstreamWrites=False, gitOperations=False, productionWrites=False), ensure_ascii=False, indent=2) + '\n', encoding='utf-8')
print(json.dumps(dict(head=HEAD, files=len(rows), gitBlobHashesMatchApiTree=True)))
