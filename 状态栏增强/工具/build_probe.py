"""Build the disposable display-only test app in the single ASCII scratch."""
from pathlib import Path
import shutil
import subprocess
import sys
import zipfile

root = Path(__file__).resolve().parent.parent
scratch = Path('E:/muwindown/.work/systemui-build')
sdk = Path('C:/Users/W/AppData/Local/Android/Sdk')
tools = sdk / 'build-tools/36.1.0'
android = sdk / 'platforms/android-36.1/android.jar'
classes = scratch / 'probe-classes'
classes.mkdir(exist_ok=True)
output = scratch / 'display-probe.apk'
if output.exists():
    raise SystemExit('probe output already exists; inspect it rather than overwriting')

def run(*args):
    command = [str(x) for x in args]
    paths = [scratch, sdk, *(x for x in args if isinstance(x, Path))]
    executable = shutil.which(command[0])
    if executable:
        paths.append(Path(executable))
    if any(not str(x.resolve()).isascii() for x in paths) or any(not x.isascii() for x in command):
        raise RuntimeError('native tool paths and arguments must stay ASCII')
    subprocess.run(command, cwd=scratch, check=True)

sources = scratch / 'probe-sources'
sources.mkdir(exist_ok=True)
shutil.copyfile(root / '工具/ProbeActivity.java', sources / 'ProbeActivity.java')
run('javac', '-encoding', 'UTF-8', '-source', '8', '-target', '8', '-classpath', android,
    '-d', classes, sources / 'ProbeActivity.java')
run(tools / 'd8.bat', '--min-api', '28', '--lib', android, '--output', scratch / 'probe-dex.zip',
    *sorted(classes.rglob('*.class')))
manifest = scratch / 'probe-manifest.xml'
shutil.copyfile(root / '工具/probe-manifest.xml', manifest)
unsigned = scratch / 'probe-unsigned.apk'
run(tools / 'aapt2.exe', 'link', '-I', android, '--manifest', manifest, '-o', unsigned)
with zipfile.ZipFile(scratch / 'probe-dex.zip') as dex, zipfile.ZipFile(unsigned, 'a') as apk:
    apk.writestr('classes.dex', dex.read('classes.dex'))
run(sys.executable, 'C:/Users/W/.agents/skills/app-enhance/scripts/sign_apk.py',
    '--input', unsigned, '--output', output,
    '--keystore', scratch / '.local/probe-signing.keystore',
    '--zipalign', tools / 'zipalign.exe', '--apksigner', tools / 'apksigner.bat',
    '--work-dir', scratch / 'work')
