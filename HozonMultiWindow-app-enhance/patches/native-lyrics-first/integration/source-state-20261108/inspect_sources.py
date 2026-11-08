"""Extract only missing source seams from the previously recovered NetEase APK.

Read-only with respect to APKs, existing candidates, production and device state.
This is evidence extraction, not application execution or a unit test.
"""
from pathlib import Path
from datetime import datetime
import hashlib
import json
import os
import subprocess
import sys
import tempfile
import zipfile

ROOT = Path(__file__).resolve().parent
PROJECT = ROOT.parents[3]
INPUT = PROJECT / '.work/lyrics-device-20261107T141239'
PLAYER = INPUT / 'com.netease.cloudmusic.iot'
EXPECTED_APK = 'c8c533e19f4e3f0481bb19feaf1ce71f2f86a08ce715a49213955d3d9f394121'


def digest(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def require(ok, message):
    if not ok:
        raise ValueError(message)


def main():
    require(Path(sys.executable).resolve() == Path('E:/WorkBuddy/resources/vendor/python/python.exe').resolve(), 'Pinned Python')
    receipt = ROOT / 'extraction-report.json'
    require(not receipt.exists(), 'Preserve previous extraction receipt')
    compiler = PROJECT.parent / 'specs/enhancement-roadmap/parallel-20261107/lyrics/compile-1pln8pf3/report.json'
    require(digest(compiler) == '02de7685204c64c5ebe0da68fa799468f84623467c6885b5299a3e8d7ed9612f', 'Compiler record')
    old = json.loads(compiler.read_text(encoding='utf-8'))
    tools = {k: Path(v['path']) for k, v in old['tools'].items()}
    for key, path in tools.items():
        require(digest(path) == old['tools'][key]['sha256'], 'Pinned tool: ' + key)
    require(digest(PLAYER / 'base.apk') == EXPECTED_APK, 'NetEase APK identity')
    with zipfile.ZipFile(PLAYER / 'base.apk') as apk:
        require(hashlib.sha256(apk.read('classes2.dex')).hexdigest() == digest(PLAYER / 'classes2.dex'), 'DEX matches APK')
    work = Path(tempfile.mkdtemp(prefix='netease-source-boundary-', dir=PROJECT / '.work'))
    for name in ['driver', 'smali', 'logs', 'tmp', 'user-home']:
        (work / name).mkdir()
    env = os.environ.copy()
    for key in ['JAVA_TOOL_OPTIONS', '_JAVA_OPTIONS', 'JDK_JAVA_OPTIONS', 'CLASSPATH']:
        env.pop(key, None)
    env.update({'TMP': str(work / 'tmp'), 'TEMP': str(work / 'tmp'),
                'JAVA_TOOL_OPTIONS': '-Dfile.encoding=UTF-8 -XX:-UsePerfData -Duser.home=' + str(work / 'user-home')})
    report = {'status': 'failed', 'observedAt': datetime.now().astimezone().isoformat(), 'work': str(work),
              'apkSha256': EXPECTED_APK, 'tools': old['tools'], 'commands': [],
              'applicationExecuted': False, 'unitTestsRun': False, 'deviceAccess': False,
              'inputs': {str(p): digest(p) for p in [Path(__file__), compiler, INPUT / 'InspectExactDex.java', PLAYER / 'classes2.dex']}}

    def run(label, args):
        argv = list(map(str, args))
        result = subprocess.run(argv, cwd=work, env=env, capture_output=True)
        for suffix, data in [('stdout', result.stdout), ('stderr', result.stderr)]:
            (work / 'logs' / (label + '.' + suffix + '.txt')).write_bytes(data)
        report['commands'].append({'label': label, 'argv': argv, 'exitCode': result.returncode})
        require(result.returncode == 0, label + ' failed; see ' + str(work / 'logs'))

    try:
        run('compile-inspector', [tools['javac'], '-encoding', 'UTF-8', '-cp', tools['apktool'], '-d', work / 'driver', INPUT / 'InspectExactDex.java'])
        run('extract-selected-classes', [tools['java'], '-cp', os.pathsep.join(map(str, [tools['apktool'], work / 'driver'])),
            'InspectExactDex', PLAYER / 'classes2.dex', work / 'smali', r'^L(af/d|hf/.*|wi/(s|l0.*));$'])
        report['outputs'] = {str(p): digest(p) for p in sorted((work / 'smali').rglob('*')) if p.is_file()}
        require(all(digest(Path(p)) == h for p, h in report['inputs'].items()), 'Input changed')
        report['status'] = 'passed'
    except Exception as error:
        report['error'] = str(error)
        raise
    finally:
        receipt.write_text(json.dumps(report, ensure_ascii=False, indent=2) + '\n', encoding='utf-8')
        print(json.dumps({'status': report['status'], 'report': str(receipt), 'work': str(work), 'outputs': len(report.get('outputs', {}))}))


if __name__ == '__main__':
    main()
