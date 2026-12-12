"""Continue the skill's documented split workflow for an already signed APK."""
from pathlib import Path
from datetime import datetime, timezone, timedelta
import hashlib
import json
import shutil
import subprocess
import sys

root = Path(__file__).resolve().parent.parent
scratch = Path('E:/muwindown/.work/systemui-build')
skill = Path('C:/Users/W/.agents/skills/app-enhance/scripts')
sdk = Path('C:/Users/W/AppData/Local/Android/Sdk/build-tools/36.1.0')


def collect_complete(record_path):
    """Collect the four already checked outputs; never rebuild/re-sign/recreate AEP."""
    out = scratch / 'out'
    record_path = Path(record_path).resolve()
    if record_path.parent != out.resolve():
        raise SystemExit('complete record must be in the existing ASCII output slot')
    data = json.loads(record_path.read_text(encoding='utf-8'))
    if record_path.name != data['id'] + '.json':
        raise SystemExit('complete record identity mismatch')
    apk = out / (data['id'] + '.apk')
    result = out / (data['id'] + '.aep.json')
    aep_result = json.loads(result.read_text(encoding='utf-8'))
    aep_name = Path(aep_result['file']).name
    if aep_name != aep_result['file']:
        raise SystemExit('AEP file must be a leaf output name')
    aep = out / aep_name
    report = data['runtime']
    if not all(report.get(k) for k in ('runtimeClassVerified', 'entriesVerified', 'allDexScanned')):
        raise SystemExit('official final-APK check has not completed')
    if report.get('runtimeDex') != 'classes3.dex':
        raise SystemExit('runtime allocation changed')
    if not all(c in data.get('checks', []) for c in ('aepCreateSelfCheck', 'aepStructure')):
        raise SystemExit('official AEP checks have not completed')
    if not aep_result.get('payloadVerified') or not aep_result.get('apkSignatureVerified'):
        raise SystemExit('AEP self-check has not completed')
    def sha(path):
        with path.open('rb') as stream:
            return hashlib.file_digest(stream, 'sha256').hexdigest()
    apk_sha, aep_sha = sha(apk), sha(aep)
    if not (apk_sha == data['sha256'] == report['apkSha256'] == aep_result['apkSha256']):
        raise SystemExit('final APK binding mismatch')
    if not (apk.stat().st_size == data['filesize'] == aep_result['apkSize']):
        raise SystemExit('final APK size mismatch')
    if aep_sha != aep_result['sha256'] or aep.stat().st_size != aep_result['filesize']:
        raise SystemExit('AEP identity mismatch')
    if any(data.get(k) for k in ('installed', 'published', 'vehicleTested')):
        raise SystemExit('offline candidate flags changed')
    dest = root / '成品/1.2.1'
    dest.mkdir(parents=True, exist_ok=True)
    check_dest = root / '记录' / (data['id'] + '-最终APK静态检查.json')
    files = [apk, record_path, aep, result]
    if check_dest.exists() or any((dest / p.name).exists() for p in files):
        raise SystemExit('maintained candidate collision; no overwrite')
    report['apk'] = str(dest / apk.name)
    data['aep']['file'] = aep.name
    record_path.write_text(json.dumps(data, ensure_ascii=False, indent=2)+'\n', encoding='utf-8')
    with check_dest.open('x', encoding='utf-8') as stream:
        json.dump(report, stream, ensure_ascii=False, indent=2)
        stream.write('\n')
    for p in files:
        shutil.move(str(p), str(dest / p.name))
    print('OFFLINE CANDIDATE COLLECTED: '+str(dest)+'; current not promoted', flush=True)


if len(sys.argv) == 3 and sys.argv[1] == '--collect-complete':
    collect_complete(sys.argv[2])
    raise SystemExit(0)

apk = Path(sys.argv[1]).resolve()
check_path = scratch / 'current-apk-check.json'
report = json.loads(check_path.read_text(encoding='utf-8'))
with apk.open('rb') as stream:
    sha = hashlib.file_digest(stream, 'sha256').hexdigest()
if report['apkSha256'] != sha or not all(report.get(k) for k in (
        'runtimeClassVerified', 'entriesVerified', 'allDexScanned')):
    raise SystemExit('matching official final-APK check is required')
if report.get('runtimeDex') != 'classes3.dex':
    raise SystemExit('runtime DEX differs from reviewed allocation')

out = scratch / 'out'
out.mkdir(exist_ok=True)
dest = root / '成品/1.2.1'
dest.mkdir(parents=True, exist_ok=True)
record = apk.with_suffix('.json')
result = out / (apk.stem + '.aep.json')

def run(label, *args):
    with (scratch / (label + '.log')).open('w', encoding='utf-8') as log:
        subprocess.run([str(x) for x in args], cwd=scratch,
                       stdout=log, stderr=subprocess.STDOUT, check=True)
    print(label + ': completed', flush=True)

run('resume-record', sys.executable, skill / 'new_aep_record.py', '--apk', apk,
    '--id', apk.stem, '--target', 'systemui-ep32-v121', '--build-time',
    datetime.now(timezone(timedelta(hours=8))).strftime('%Y-%m-%d %H:%M:%S'), '--output', record)
run('resume-layout', 'java', '-cp', str(scratch / 'work/classes') + ';'
    + 'E:/muwindown/HozonMultiWindow-app-enhance/.tools/apktool/apktool-2.12.1.jar',
    'VerifyLayout', scratch / 'work/layout-check.dex', apk, '--compare-final')
run('resume-owned-resources', sys.executable, root / '工具/prepare.py', '--build-id', apk.stem,
    '--verify-final-resources', apk)
data = json.loads(record.read_text(encoding='utf-8'))
data.update(runtime=report, installed=False, published=False, vehicleTested=False,
            originalApkSha256='e9ef9f651804c05c1a3d2e24575c15e6eed2f8ce18abe719f0e9eade7b0208a7',
            checks=['apktool', 'signature', 'zipalign16K', 'finalApkRuntime'],
            continuation='Official split workflow after javac UTF-8 environment correction; same signed APK')
record.write_text(json.dumps(data, ensure_ascii=False, indent=2)+'\n', encoding='utf-8')
run('resume-create', sys.executable, skill / 'aep.py', 'create', '--apk', apk,
    '--record', record, '--metadata', root / '配置/1.2.1/aep.json',
    '--output-dir', out, '--work-dir', scratch / 'work', '--result', result,
    '--activation-mode', 'none', '--enhancement-id', 'neta-ep32-systemui-adas-v121',
    '--author-key', 'E:/muwindown/HozonMultiWindow-app-enhance/.local/aep/author-private.pem',
    '--author-profile', 'E:/muwindown/HozonMultiWindow-app-enhance/.local/aep/author-profile.json',
    '--aapt', sdk / 'aapt2.exe', '--apksigner', sdk / 'apksigner.bat')
aep_result = json.loads(result.read_text(encoding='utf-8'))
if not aep_result.get('payloadVerified') or not aep_result.get('apkSignatureVerified'):
    raise SystemExit('AEP generation self-check failed')
aep = out / Path(aep_result['file']).name
run('resume-structure', sys.executable, skill / 'aep.py', 'verify', aep, '--mode', 'structure')
data['checks'] += ['aepCreateSelfCheck', 'aepStructure']
data['aep'] = aep_result
data['aep']['file'] = aep.name
data['runtime']['apk'] = str(dest / apk.name)
record.write_text(json.dumps(data, ensure_ascii=False, indent=2)+'\n', encoding='utf-8')
files = [apk, record, aep, result]
if any((dest / p.name).exists() for p in files):
    raise SystemExit('maintained output collision; no overwrite')
for p in files:
    shutil.move(str(p), str(dest / p.name))
shutil.copyfile(check_path, root / '记录/最终APK静态检查.json')
print('STATIC COMPLETE: '+str(dest)+'; vehicle effects remain unverified', flush=True)
