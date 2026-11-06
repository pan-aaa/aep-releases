"""按明确授权复制专用工具，保留原件与摘要，不复制秘密或缓存。"""
import ast
import hashlib
import json
import shutil
import sys
from datetime import datetime
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
SOURCE = Path('C:/Users/W/.workbuddy/skills/app-enhance')
DEST = ROOT / '.tools/app-enhance'

def sha(path):
    with path.open('rb') as stream:
        return hashlib.file_digest(stream, 'sha256').hexdigest()

def put(path, data):
    path.parent.mkdir(parents=True, exist_ok=True)
    if path.exists():
        assert path.is_file() and path.read_bytes() == data, f'保护已有文件：{path}'
    else:
        with path.open('xb') as stream:
            stream.write(data)

assert ROOT.is_dir() and SOURCE.is_dir() and (ROOT / 'scripts').is_dir()
items, skipped = [], []
for folder in ('scripts', 'assets'):
    for source in sorted((SOURCE / folder).rglob('*')):
        assert not source.is_symlink() and not source.is_junction(), f'拒绝链接：{source}'
        relative = source.relative_to(SOURCE)
        if any(p.lower() in {'__pycache__', '.cache', 'cache', '.local', '.git'} for p in relative.parts):
            if source.is_file(): skipped.append(str(relative))
            continue
        if not source.is_file(): continue
        assert not any(s in source.name.lower() for s in ('private', 'secret', 'keystore', '.pyc', 'current-vin', 'license.txt')), f'拒绝秘密或缓存：{source}'
        data = source.read_bytes()
        assert b'-----BEGIN PRIVATE KEY-----' not in data and b'-----BEGIN RSA PRIVATE KEY-----' not in data
        for target in (DEST / relative, DEST / 'upstream' / relative):
            put(target, data)
            assert sha(target) == sha(source)
        items.append({'source': source.as_posix(), 'destination': (DEST / relative).relative_to(ROOT).as_posix(), 'upstream': (DEST / 'upstream' / relative).relative_to(ROOT).as_posix(), 'sha256': sha(source), 'size': source.stat().st_size})
jar = ROOT / '.work/apktool-official-2.12.1.jar'
assert sha(jar) == '66cf4524a4a45a7f56567d08b2c9b6ec237bcdd78cee69fd4a59c8a0243aeafa'
target = ROOT / '.tools/apktool/apktool-2.12.1.jar'
put(target, jar.read_bytes())
items.append({'source': jar.as_posix(), 'destination': target.relative_to(ROOT).as_posix(), 'sha256': sha(jar), 'size': jar.stat().st_size})
old = ROOT / '.work/v203-log-20261106-161000424'
for name, destination in [('build_once.py', 'scripts/build_release.py'), ('verify_final.py', 'scripts/verify_release.py')]:
    source = old / name
    put(DEST / 'upstream/project' / name, source.read_bytes())
    put(ROOT / destination, source.read_bytes())
    items.append({'source': source.as_posix(), 'destination': destination, 'upstream': (DEST / 'upstream/project' / name).relative_to(ROOT).as_posix(), 'sha256': sha(source), 'size': source.stat().st_size})
evidence = ROOT / '.work/multiwindow-05.33.33-20261106-113532507-evidence'
pre = json.loads((evidence / 'preflight.json').read_text(encoding='utf-8'))
inv = json.loads((evidence / 'invocation.json').read_text(encoding='utf-8'))
verifier = evidence / 'verify_final_dex.py'
node = next(n for n in ast.parse(verifier.read_text(encoding='utf-8')).body if isinstance(n, ast.FunctionDef) and n.name == 'normalized')
baseline = {'preflight': pre, 'command': inv['command'], 'normalizedSource': ast.get_source_segment(verifier.read_text(encoding='utf-8'), node), 'sources': [{'path': p.as_posix(), 'sha256': sha(p)} for p in (evidence / 'preflight.json', evidence / 'invocation.json', verifier)]}
# 预检资料只存公开身份摘要和构建环境，不复制凭据正文。
allowed = ('keystoreSha256', 'platformPublicKeySha256', 'platformConfigSha256', 'compatibility', 'enhancementId', 'environment', 'authorKeyFingerprint', 'certificateSha256')
baseline['preflight'] = {k: pre[k] for k in allowed}
put(ROOT / 'metadata/build-baseline.json', (json.dumps(baseline, ensure_ascii=False, indent=2) + '\n').encode('utf-8'))
config = {'schemaVersion': 1, 'python': Path(sys.executable).resolve().as_posix(), 'jdk': 'C:/Program Files/Microsoft/jdk-17.0.18.8-hotspot', 'sdk': 'C:/Users/W/AppData/Local/Android/Sdk', 'buildTools': '36.1.0', 'androidJar': 'C:/Users/W/AppData/Local/Android/Sdk/platforms/android-36.1/android.jar', 'toolRoot': '.tools/app-enhance', 'apktoolJar': '.tools/apktool/apktool-2.12.1.jar', 'apktoolSha256': sha(jar), 'cleanup': 'retained'}
put(ROOT / 'metadata/local-tools.json', (json.dumps(config, ensure_ascii=False, indent=2) + '\n').encode('utf-8'))
report = {'at': datetime.now().astimezone().isoformat(timespec='milliseconds'), 'copyOnly': True, 'externalSourceReadOnly': True, 'items': items, 'skipped': skipped, 'pythonActualVersion': sys.version, 'cleanup': 'retained'}
put(ROOT / 'metadata/toolchain-migration.json', (json.dumps(report, ensure_ascii=False, indent=2) + '\n').encode('utf-8'))
print(json.dumps({'at': report['at'], 'copied': len(items), 'manifest': str(ROOT / 'metadata/toolchain-migration.json'), 'python': config['python'], 'pythonActualVersion': sys.version}, ensure_ascii=False, indent=2))
