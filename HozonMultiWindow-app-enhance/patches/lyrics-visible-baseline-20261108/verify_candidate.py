"""Compile the real two-source candidate, audit ABI and assemble its smali; no tests or APK build."""
from pathlib import Path
import json
import os
import subprocess
import sys
import tempfile
import zipfile

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[1]
SUPPORT = ROOT.parent / 'specs/enhancement-roadmap/parallel-20261107/third-party-lyrics/implementation-20261108'
sys.path[:0] = [str(ROOT / 'scripts'), str(SUPPORT)]
from release_contract import require, sha, read_json
from regenerate_logging import TOOL_HASHES, dex_types
from smali_static_checks import definition, check
from platform_abi import contract

cfg = read_json(ROOT / 'metadata/local-tools.json')
require(Path(sys.executable).resolve() == Path(cfg['python']).resolve(), 'Use fixed Python')
candidate = read_json(HERE / 'candidate.json')
watched = {HERE / 'candidate.json': sha(HERE / 'candidate.json')}
for item in candidate['files']:
    src, saved, proposed = ROOT / item['source'], HERE / item['before'], HERE / item['candidate']
    require(sha(src) == sha(saved) == item['beforeSha256'], 'Production/baseline drift')
    require(sha(proposed) == item['candidateSha256'], 'Candidate drift')
    watched.update({src: sha(src), saved: sha(saved), proposed: sha(proposed)})
jdk = Path(cfg['jdk'])
tools = {name: jdk / ('bin/' + name + '.exe') for name in ('java', 'javac', 'javap')}
tools.update({'modules': jdk / 'lib/modules', 'release': jdk / 'release', 'ct.sym': jdk / 'lib/ct.sym',
              'android': Path(cfg['androidJar']),
              'd8': Path(cfg['sdk']) / 'build-tools' / cfg['buildTools'] / 'lib/d8.jar',
              'apktool': ROOT / cfg['apktoolJar']})
for name, path in tools.items():
    require(sha(path) == TOOL_HASHES[name], 'Tool drift: ' + name)
driver = ROOT / cfg['toolRoot'] / 'scripts/RuntimeDex.java'
assembler = SUPPORT / 'CandidateAssembler.java'
for path in [driver, assembler, Path(__file__), SUPPORT / 'platform_abi.py']:
    watched[path] = sha(path)
work = Path(tempfile.mkdtemp(prefix='compile-', dir=HERE))
for name in ('classes', 'dex', 'driver', 'smali', 'assembled', 'logs', 'tmp', 'home', 'empty-sourcepath'):
    (work / name).mkdir()
env = os.environ.copy()
for key in ('JAVA_TOOL_OPTIONS', '_JAVA_OPTIONS', 'JDK_JAVA_OPTIONS', 'CLASSPATH'):
    env.pop(key, None)
env.update({'TMP': str(work / 'tmp'), 'TEMP': str(work / 'tmp'),
            'JAVA_TOOL_OPTIONS': '-Djava.io.tmpdir=' + str(work / 'tmp') + ' -Duser.home=' + str(work / 'home') + ' -XX:-UsePerfData'})
report = {'status': 'failed', 'work': str(work), 'commands': [], 'unitTestsRun': False,
          'productionChanged': False, 'runtimeVerified': False,
          'inputs': {str(p): value for p, value in watched.items()},
          'tools': {name: {'path': str(path), 'sha256': sha(path)} for name, path in tools.items()}}


def run(label, argv):
    args = list(map(str, argv))
    result = subprocess.run(args, cwd=work, env=env, capture_output=True)
    (work / 'logs' / (label + '.stdout.txt')).write_bytes(result.stdout)
    (work / 'logs' / (label + '.stderr.txt')).write_bytes(result.stderr)
    report['commands'].append({'label': label, 'argv': args, 'exitCode': result.returncode})
    require(result.returncode == 0, label + ' failed: ' + str(work / 'logs'))


try:
    javac = [tools['javac'], '-encoding', 'UTF-8', '--release', '8', '-proc:none', '-sourcepath', work / 'empty-sourcepath']
    sources = [HERE / item['candidate'] for item in candidate['files']]
    run('compile-java', [*javac, '-cp', tools['android'], '-d', work / 'classes', *sources])
    classes = sorted((work / 'classes').rglob('*.class'))
    expected = {'Lcom/hozonauto/netahome/dockcard/media/' + p.stem + ';' for p in sources}
    require({'L' + p.relative_to(work / 'classes').as_posix()[:-6] + ';' for p in classes} == expected, 'Unexpected javac class')
    run('d8', [tools['java'], '-cp', tools['d8'], 'com.android.tools.r8.D8', '--min-api', '28', '--lib', tools['android'], '--output', work / 'dex', *classes])
    run('compile-drivers', [*javac, '-cp', tools['apktool'], '-d', work / 'driver', driver, assembler])
    cp = os.pathsep.join(map(str, [tools['apktool'], work / 'driver']))
    dex = work / 'dex/classes.dex'
    owners, _ = dex_types(dex)
    require(owners == expected, 'D8 closure differs')
    run('disassemble', [tools['java'], '-cp', cp, 'RuntimeDex', dex, work / 'smali'])
    platform = {}
    with zipfile.ZipFile(tools['android']) as archive:
        for name in archive.namelist():
            if name.endswith('.class'):
                item = contract(archive.read(name))
                platform[item['owner']] = item
    generated = {}
    for path in (work / 'smali').rglob('*.smali'):
        parsed = definition(path.read_bytes())
        generated[parsed['owner']] = parsed
    require(set(generated) == expected, 'Disassembly closure differs')
    report['staticChecks'] = check({**platform, **generated}, {name: None for name in generated})
    require(not report['staticChecks']['errors'] and not report['staticChecks']['unresolvedInheritedMembers'], 'ABI/register checks failed')
    run('assemble-smali', [tools['java'], '-cp', cp, 'CandidateAssembler', work / 'smali', work / 'assembled/candidate.dex'])
    require(dex_types(work / 'assembled/candidate.dex')[0] == expected, 'Assembly closure differs')
    require(all(sha(p) == value for p, value in watched.items()), 'Inputs changed during verification')
    report.update({'status': 'passed', 'classes': sorted(expected), 'dexSha256': sha(dex),
                   'assembledDexSha256': sha(work / 'assembled/candidate.dex'), 'inputsUnchanged': True})
finally:
    destination = work / 'report.json'
    destination.write_text(json.dumps(report, ensure_ascii=False, indent=2) + '\n', encoding='utf-8')
    pointer = {'status': report['status'], 'report': str(destination), 'sha256': sha(destination),
               'runtimeVerified': False, 'unitTestsRun': False}
    (HERE / 'verification.json').write_text(json.dumps(pointer, indent=2) + '\n', encoding='utf-8')
    print(json.dumps(pointer))
