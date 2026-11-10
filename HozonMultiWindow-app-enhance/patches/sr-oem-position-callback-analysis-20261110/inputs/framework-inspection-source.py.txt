"""Inspect actual car1 framework definitions without executing Android code."""
from pathlib import Path
import hashlib
import json
import subprocess
import zipfile

APP = Path(__file__).resolve().parents[2]
OUT = APP / '.work/car1-sr-framework-20261110T122639'
FRAMEWORK = OUT / 'framework-retry.jar'
EXPECTED = '30a861610bd63e3a38335a5be7e04d0ae12e0169059b31af68a19a7c5078516b'
assert hashlib.sha256(FRAMEWORK.read_bytes()).hexdigest() == EXPECTED
OLD = APP / 'patches/strict-source-next-20261109'
JAR = OLD / 'input/prior/input/v215/tools/apktool-2.12.1.jar'
JDK = Path('C:/Program Files/Microsoft/jdk-17.0.18.8-hotspot/bin')
DRIVER = OUT / 'driver'
DRIVER.mkdir()
source = (OLD / 'StaticDexSeams.java').read_text('utf-8')
anchor = 'E:/muwindown/HozonMultiWindow-app-enhance/patches/strict-source-next-20261109'
assert source.count(anchor) == 1
(DRIVER / 'StaticDexSeams.java').write_text(source.replace(anchor, OUT.as_posix()), encoding='utf-8')
commands = []


def run(label, args):
    p = subprocess.run(list(map(str, args)), cwd=OUT, capture_output=True)
    (OUT / (label + '.stdout.txt')).write_bytes(p.stdout)
    (OUT / (label + '.stderr.txt')).write_bytes(p.stderr)
    commands.append(dict(label=label, argv=list(map(str, args)), exitCode=p.returncode))
    (OUT / 'INSPECTION-COMMANDS.json').write_text(json.dumps(commands, indent=2) + '\n', encoding='utf-8')
    assert p.returncode == 0, label


run('compile-framework-reader', [JDK / 'javac.exe', '-encoding', 'UTF-8', '-cp', JAR,
    '-d', DRIVER, DRIVER / 'StaticDexSeams.java'])
with zipfile.ZipFile(FRAMEWORK) as archive:
    for name in archive.namelist():
        if name.endswith('.dex'):
            data = archive.read(name)
            # Only extract a DEX containing the actual class type string.
            if b'Landroid/view/SurfaceView;\x00' not in data:
                continue
            dex = OUT / name
            dex.write_bytes(data)
            run('inspect-' + name, [JDK / 'java.exe', '-cp', str(JAR) + ';' + str(DRIVER),
                'StaticDexSeams', dex, OUT / (name + '-scan'),
                r'^Landroid/view/SurfaceView;$', r'Landroid/view/SurfaceView;->setCornerRadius'])
found = []
for path in OUT.glob('*.dex-scan/smali/android/view/SurfaceView.smali'):
    text = path.read_text('utf-8')
    methods = [line for line in text.splitlines() if line.startswith('.method ') and 'setCornerRadius(F)V' in line]
    found.append(dict(path=path.relative_to(OUT).as_posix(),
        sha256=hashlib.sha256(path.read_bytes()).hexdigest(), declarations=methods))
result = dict(status='actual-framework-definition-inspected', frameworkSha256=EXPECTED,
    frameworkBytes=FRAMEWORK.stat().st_size, surfaceViewDefinitions=found,
    setCornerRadiusPresent=any(row['declarations'] for row in found),
    androidCodeExecuted=False, deviceModified=False, renderSuccessProven=False)
(OUT / 'FRAMEWORK-INSPECTION.json').write_text(json.dumps(result, indent=2) + '\n', encoding='utf-8')
print(json.dumps(result))
