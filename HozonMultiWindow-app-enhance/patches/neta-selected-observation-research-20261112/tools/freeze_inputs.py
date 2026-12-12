"""Freeze existing primary evidence; never touches files outside this research output."""
from pathlib import Path
import hashlib, json, shutil, zipfile

ROOT = Path(__file__).resolve().parents[1]
PROJECT = ROOT.parents[1]
OLD = PROJECT / 'patches/paused-lyrics-zhayou-research-20261110'
ACCEPTED = PROJECT / 'patches/music-follow-selected-recovery-20261112'
CAT = ROOT / 'INPUTS.json'
data = json.loads(CAT.read_text(encoding='utf-8-sig'))

def sha(path):
    h = hashlib.sha256()
    with path.open('rb') as stream:
        for chunk in iter(lambda: stream.read(1024*1024), b''): h.update(chunk)
    return h.hexdigest()

def pin(path, dest=None, role='primary'):
    path = Path(path)
    record = {'source': str(path), 'sha256': sha(path), 'bytes': path.stat().st_size, 'role': role}
    if dest:
        target = ROOT / dest
        target.parent.mkdir(parents=True, exist_ok=True)
        if target.exists() and sha(target) != record['sha256']:
            raise RuntimeError(f'Existing snapshot differs: {target}')
        if not target.exists(): shutil.copyfile(path, target)
        record['snapshot'] = str(target.relative_to(ROOT)).replace('\\', '/')
    existing = next((x for x in data['items'] if x['source'] == str(path)), None)
    if existing:
        if existing['sha256'] != record['sha256']: raise RuntimeError(f'Source changed: {path}')
        existing.update(record)
    else: data['items'].append(record)
    return record

for name in ('io.neta.music.apk', 'io.neta.music-manifest.txt', 'io.neta.music-badging.txt', 'media-session.txt'):
    pin(OLD / '.local' / name, None if name.endswith('.apk') else 'inputs/zhayou/' + name)
pin(OLD / 'DEX-COMMANDS.json', 'inputs/zhayou/DEX-COMMANDS.json', 'provenance')
for name in ('zhayou-classes-all-dexdump.txt','zhayou-classes2-all-dexdump.txt','zhayou-classes3-all-dexdump.txt'):
    pin(OLD / '.local' / name)
for path in sorted((ACCEPTED / 'candidate/project/target/java').rglob('*.java')):
    rel = path.relative_to(ACCEPTED / 'candidate/project/target/java')
    pin(path, 'inputs/accepted-java/' + rel.as_posix(), 'accepted-candidate')
for name in ('HistoricalLyricsClient.java','ExternalLyrics.java','LyricBridge.java','LrcParser.java','LyricDocument.java','LyricSyncController.java','LyricStripView.java'):
    paths = list((PROJECT / 'target/java').rglob(name))
    for path in paths:
        pin(path, 'inputs/current-java/' + path.relative_to(PROJECT/'target/java').as_posix(), 'current-snapshot-not-mounted-proof')
logs = ACCEPTED / 'evidence/car1-three-bug-current-20261112T073124'
for path in sorted(logs.iterdir()):
    if path.is_file(): pin(path, 'inputs/car1-0731/' + path.name, 'retained-device-evidence')
pin(PROJECT/'patches/music-follow-integration-preflight-20261111/CURRENT-CAR1-OBSERVATION-20261112.json', 'inputs/CURRENT-CAR1-OBSERVATION-20261112.json')
pin(PROJECT/'.tools/app-enhance/scripts/RuntimeDex.java', 'inputs/tools/RuntimeDex.java', 'tool-source')
pin(PROJECT/'patches/music-follow-minimal-null-diagnostic-20261112/validation-candidate-r2/driver/RuntimeDex.class', 'inputs/tools/RuntimeDex.class', 'existing-read-only-tool')
pin(PROJECT/'.tools/apktool/apktool-2.12.1.jar', role='tool')
pin(Path('C:/Program Files/Microsoft/jdk-17.0.18.8-hotspot/bin/java.exe'), role='tool')
pin(Path('E:/WorkBuddy/resources/vendor/python/python.exe'), role='tool')

dex_receipts = []
for kind, apk in [('oem', PROJECT/'input/original.apk'), ('zhayou', OLD/'.local/io.neta.music.apk')]:
    pin(apk)
    with zipfile.ZipFile(apk) as archive:
        for name in sorted(archive.namelist()):
            if '/' not in name and name.startswith('classes') and name.endswith('.dex'):
                content = archive.read(name)
                target = ROOT / f'inputs/{kind}-dex/{name}'
                target.parent.mkdir(parents=True, exist_ok=True)
                if target.exists() and target.read_bytes() != content: raise RuntimeError(str(target))
                if not target.exists(): target.write_bytes(content)
                retained = PROJECT.parent/'.tmp_ep40'/name if kind == 'oem' else OLD/'.local/zhayou'/name
                dex_receipts.append({'apk':str(apk), 'entry':name, 'snapshot':target.relative_to(ROOT).as_posix(),
                    'sha256':hashlib.sha256(content).hexdigest(), 'bytes':len(content),
                    'retained':str(retained), 'retained_equal':retained.is_file() and retained.read_bytes()==content})
(ROOT/'evidence/DEX-ORIGINS.json').write_text(json.dumps(dex_receipts,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
CAT.write_text(json.dumps(data,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
print(json.dumps({'pinned_inputs':len(data['items']),'dex_entries':dex_receipts},ensure_ascii=False))
