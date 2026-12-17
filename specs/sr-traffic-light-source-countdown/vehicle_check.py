import hashlib
import json
import os
from pathlib import Path
import shutil
import subprocess
import sys
import tempfile

root = Path(__file__).resolve().parents[2]
spec = Path(__file__).resolve().parent
area = root / '.work/srl' / sys.argv[1]
area.mkdir()
env = dict(os.environ, TEMP=str(area), TMP=str(area), TMPDIR=str(area))
with tempfile.TemporaryFile(dir=area) as probe:
    probe.write(b'tmp')
jdk = Path('C:/Program Files/Microsoft/jdk-17.0.18.8-hotspot/bin')
java, javac = jdk / 'java.exe', jdk / 'javac.exe'
lib = Path('C:/Users/W/.gradle/caches/modules-2/files-2.1/org.json/json/20240303/ebb88e8fb5122b7506d5cf1d69f1ccdb790d22a/json-20240303.jar')
road = root / 'HozonMultiWindow-app-enhance/src/sr/java/com/hozonauto/multiwindow/roadtest'
fixtures = root / '.work/srl/ui'

def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()

assert sha(lib) == '3cf6cd6892e32e2b4c1c39e0f52f5248a2f5b37646fdfbb79a66b46b618414ed'
inputs = [road / 'TrafficSignals.java', road / 'TrafficPanel.java', spec / 'VehiclePropertyReplay.java',
          fixtures / 'RoadTestLog.java', fixtures / 'roadtest/System.java',
          *sorted((fixtures / 'android').rglob('*.java')), *sorted((spec / 'vehicle-fixtures').rglob('*.java'))]
for source in inputs[:2]:
    shutil.copyfile(source, area / source.name)

def call(label, argv, sources):
    command = list(map(str, argv))
    recipe = dict(argv=command, inputs={str(path): sha(path) for path in sources},
                  tools={str(path): sha(path) for path in (java, javac, Path(sys.executable))},
                  environment={key: env[key] for key in ('TEMP', 'TMP', 'TMPDIR')},
                  workDir=str(root), output=str(area), production=False, lock='none: isolated replay only')
    (area / (label + '.json')).write_text(json.dumps(recipe, ensure_ascii=False, indent=2), encoding='utf-8')
    echo = subprocess.run([sys.executable, '-c', 'import json,sys;print(json.dumps(sys.argv[1:]))', *command],
                          env=env, capture_output=True, check=True)
    assert json.loads(echo.stdout) == command
    result = subprocess.run(command, cwd=root, env=env, capture_output=True)
    (area / (label + '.stdout.log')).write_bytes(result.stdout)
    (area / (label + '.stderr.log')).write_bytes(result.stderr)
    (area / (label + '.exit.json')).write_text(json.dumps(dict(childExit=result.returncode, probeExit=echo.returncode)), encoding='utf-8')
    print(label, result.returncode, (result.stdout + result.stderr).decode('utf-8', 'replace')[:2400])
    return result.returncode

exit_code = call('compile', [javac, '--release', '8', '-encoding', 'UTF-8', '-proc:none', '-cp', lib, '-d', area, *inputs], inputs + [lib])
if exit_code == 0:
    for scenario in sys.argv[2:] or ['policy', 'lifecycle', 'race', 'unavailable', 'incident', 'regression', 'android']:
        if scenario == 'regression':
            replay_inputs = [road / 'TrafficSignals.java', spec / 'SignalReplay.java',
                             root / 's-hunter-fresh-20261207/src/java/com/hozonauto/multiwindow/fresh/Junction.java']
            child = call('regression-compile', [javac, '--release', '8', '-encoding', 'UTF-8', '-proc:none',
                         '-cp', lib, '-d', area, *replay_inputs], replay_inputs + [lib])
            if child == 0:
                child = call('regression', [java, '-cp', str(area) + ';' + str(lib), 'SignalReplay'],
                             [lib, *sorted(area.rglob('*.class'))])
        elif scenario == 'android':
            sdk = Path('C:/Users/W/AppData/Local/Android/Sdk/platforms/android-36.1/android.jar')
            assert sha(sdk) == '2981111371989ae7141868d6162070c89f0f1d505f66ac9dc7fdfd4d8c744264'
            classes = root / '.work/build/l-adapt/joint15/generation/classes'
            logger = classes / 'com/hozonauto/multiwindow/roadtest/RoadTestLog.class'
            output = area / 'android-compile'
            output.mkdir()
            empty = area / 'empty'
            empty.mkdir()
            child = call('android', [javac, '--release', '8', '-encoding', 'UTF-8', '-proc:none',
                         '-sourcepath', empty, '-cp', str(sdk) + ';' + str(classes), '-d', output, *inputs[:2]],
                         [*inputs[:2], sdk, logger])
        else:
            extra = [root / '日志/桌面/261216-右转灯/桌面诊断-161120-161140.jsonl'] if scenario == 'incident' else []
            child = call(scenario, [java, '-cp', str(area) + ';' + str(lib),
                         'com.hozonauto.multiwindow.roadtest.VehiclePropertyReplay', scenario, *extra],
                         [lib, *sorted(area.rglob('*.class')), *extra])
        exit_code = child or exit_code
sys.exit(exit_code)
