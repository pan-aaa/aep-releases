"""Read fixed player DEXes into an exclusive control-contract evidence directory."""
from pathlib import Path
import hashlib
import json
import subprocess
import sys

ROOT = Path(__file__).resolve().parent
APP = ROOT.parents[1]
OLD = APP / 'patches/strict-source-next-20261109'
JAVA = Path('C:/Program Files/Microsoft/jdk-17.0.18.8-hotspot/bin/java.exe')
JAVAC = JAVA.with_name('javac.exe')
JAR = OLD / 'input/prior/input/v215/tools/apktool-2.12.1.jar'


def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


assert not (ROOT / 'INPUTS.json').exists(), 'One-time capture; never overwrite evidence'
source = OLD / 'StaticDexSeams.java'
raw = source.read_text('utf-8')
old_root = 'E:/muwindown/HozonMultiWindow-app-enhance/patches/strict-source-next-20261109'
assert raw.count(old_root) == 1
driver = ROOT / 'driver'
driver.mkdir()
adapted = driver / 'StaticDexSeams.java'
adapted.write_text(raw.replace(old_root, ROOT.as_posix()), encoding='utf-8')
tasks = [
    ('luna', OLD / 'luna-scan-next-02/dex-input/classes3.dex',
     r'^Lcom/luna/(player/(api/remotecontrol/RemoteControlListener|impl/remotecontrol/(CoreRemoteControl|CompositeRemoteControlListener))|music/car/adaption/common/CustomMediaSessionCallback)',
     r'onSetRating|onSetRepeatMode|onSetShuffleMode|onCustomAction|setRepeatMode|setShuffleMode|setRating|USER_RATING|HEART|favorite|collect'),
    ('fhl', APP / 'patches/strict-source-continuation-20261109/input/apks/fhl/classes2.dex',
     r'^L(com/fenghuolun/audio/player/service/MusicMediaService|N3/a;)',
     r'onSetRating|onSetRepeatMode|onSetShuffleMode|onCustomAction|setRepeatMode|setShuffleMode|setRating|USER_RATING|favorite|collect|remote-set-rating')]
paths = [source, JAVA, JAVAC, JAR] + [task[1] for task in tasks]
inputs = [dict(path=str(path), bytes=path.stat().st_size, sha256=sha(path)) for path in paths]
commands = []


def run(label, args):
    process = subprocess.run(list(map(str, args)), cwd=ROOT, capture_output=True)
    (ROOT / (label + '.stdout.txt')).write_bytes(process.stdout)
    (ROOT / (label + '.stderr.txt')).write_bytes(process.stderr)
    commands.append(dict(label=label, argv=list(map(str, args)), exitCode=process.returncode))
    (ROOT / 'COMMANDS.json').write_text(json.dumps(commands, indent=2) + '\n', encoding='utf-8')
    assert process.returncode == 0, label


(ROOT / 'INPUTS.json').write_text(json.dumps(dict(files=inputs,
    adaptation='Only the exclusive-output-root literal in StaticDexSeams.java changed.',
    driverSha256=sha(adapted)), indent=2) + '\n', encoding='utf-8')
run('compile', [JAVAC, '-encoding', 'UTF-8', '-cp', JAR, '-d', driver, adapted])
for label, dex, selector, references in tasks:
    run(label, [JAVA, '-cp', str(JAR) + ';' + str(driver), 'StaticDexSeams',
                dex, ROOT / label, selector, references])
assert all(sha(Path(row['path'])) == row['sha256'] for row in inputs)
(ROOT / 'SCAN.json').write_text(json.dumps(dict(status='passed',
    sourcesUnchanged=True, targetApplicationExecuted=False, deviceRun=False,
    productionModified=False, next='Read concrete handlers and state publication; method names alone do not establish capabilities.'), indent=2) + '\n', encoding='utf-8')
print('Read-only control-contract extraction passed')
