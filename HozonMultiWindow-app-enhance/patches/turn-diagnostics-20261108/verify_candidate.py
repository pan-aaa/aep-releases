"""Compile Java authority and exact host candidate; ABI, assembly and readback, no execution."""
from pathlib import Path
import json
import os
import shutil
import subprocess
import sys
import tempfile
import zipfile

HERE = Path(__file__).resolve().parent
PROJECT = HERE.parents[1]
SUPPORT = PROJECT.parent / 'specs/enhancement-roadmap/parallel-20261107/third-party-lyrics/implementation-20261108'
sys.path[:0] = [str(PROJECT / 'scripts'), str(SUPPORT)]
from release_contract import read_json, sha, require
from regenerate_logging import TOOL_HASHES, dex_types
from smali_static_checks import definition, check
from platform_abi import contract

cfg = read_json(PROJECT / 'metadata/local-tools.json')
require(Path(sys.executable).resolve() == Path(cfg['python']).resolve(), 'Use fixed Python')
work = Path(tempfile.mkdtemp(prefix='turn-candidate-check-', dir=PROJECT / '.work'))
for name in ['classes', 'stubs', 'stub-classes', 'dex', 'generated', 'combined', 'readback', 'readback2', 'driver', 'logs', 'tmp', 'home', 'empty']:
    (work / name).mkdir()
report = {'status': 'failed', 'productionWrites': False, 'unitTestsRun': False, 'runtimeVerified': False, 'commands': []}
env = os.environ.copy()
for name in ['JAVA_TOOL_OPTIONS', '_JAVA_OPTIONS', 'JDK_JAVA_OPTIONS', 'CLASSPATH']:
    env.pop(name, None)
env['JAVA_TOOL_OPTIONS'] = '-Djava.io.tmpdir=' + str(work / 'tmp') + ' -Duser.home=' + str(work / 'home') + ' -XX:-UsePerfData'


def run(label, args):
    argv = list(map(str, args))
    process = subprocess.run(argv, cwd=work, env=env, capture_output=True)
    (work / 'logs' / (label + '.stdout.txt')).write_bytes(process.stdout)
    (work / 'logs' / (label + '.stderr.txt')).write_bytes(process.stderr)
    report['commands'].append({'label': label, 'argv': argv, 'exitCode': process.returncode})
    require(process.returncode == 0, 'Failed command: ' + label)


try:
    java = Path(cfg['jdk']) / 'bin/java.exe'
    javac = Path(cfg['jdk']) / 'bin/javac.exe'
    android = Path(cfg['androidJar'])
    d8 = Path(cfg['sdk']) / 'build-tools' / cfg['buildTools'] / 'lib/d8.jar'
    apktool = PROJECT / cfg['apktoolJar']
    tools = {'java': java, 'javac': javac, 'android': android, 'd8': d8, 'apktool': apktool}
    for name, path in tools.items():
        require(sha(path) == TOOL_HASHES[name], 'Tool changed: ' + name)
    report['tools'] = {name: {'path': str(path), 'sha256': sha(path)} for name, path in tools.items()}
    manifest = read_json(HERE / 'hosts.json')
    watched = {str(p): sha(p) for p in (HERE / 'java').rglob('*.java')}
    watched[str(HERE / 'hosts.json')] = sha(HERE / 'hosts.json')
    selected = {}
    for host in manifest['hosts']:
        production = PROJECT / 'target/decoded' / host['path']
        candidate = HERE / 'after' / host['path']
        require(sha(production) == host['beforeSha256'], 'Production host drift: ' + host['path'])
        require(sha(candidate) == host['afterSha256'], 'Candidate drift: ' + host['path'])
        watched[str(production)] = sha(production)
        watched[str(candidate)] = sha(candidate)
        parsed = definition(candidate.read_bytes())
        selected[parsed['owner']] = {item['method'] for item in host['methods']}
    stubs = {
        'android/car/hardware/CarPropertyValue.java': '''package android.car.hardware;
public class CarPropertyValue<T> { public int getPropertyId(){return 0;} public int getAreaId(){return 0;}
public int getStatus(){return 0;} public long getTimestamp(){return 0;} public T getValue(){return null;} }''',
        'com/hozonauto/bridge/bean/CarMapData.java': '''package com.hozonauto.bridge.bean;
public class CarMapData { public String action; public com.hozonauto.sr.unity.data.CarAdasValue canData; }''',
        'com/hozonauto/sr/unity/data/CarAdasValue.java': '''package com.hozonauto.sr.unity.data;
public class CarAdasValue { public int mPropertyId,mAreaId,mStatus; public long mTimestamp; public String mValue; }''',
        'com/hozonauto/multiwindow/roadtest/RoadTestLog.java': '''package com.hozonauto.multiwindow.roadtest;
public class RoadTestLog { public static long[] ssDiagnosticCounters(){return null;} public static void ssLog(String tag,String value){} }'''}
    for relative, source in stubs.items():
        path = work / 'stubs' / relative
        path.parent.mkdir(parents=True, exist_ok=True)
        path.write_text(source, encoding='utf-8')
    run('compile-stubs', [javac, '--release', '8', '-encoding', 'UTF-8', '-proc:none', '-d', work / 'stub-classes', *sorted((work / 'stubs').rglob('*.java'))])
    sources = sorted((HERE / 'java').rglob('*.java'))
    run('compile-authority', [javac, '--release', '8', '-encoding', 'UTF-8', '-proc:none', '-sourcepath', work / 'empty', '-cp', os.pathsep.join(map(str, [work / 'stub-classes', android])), '-d', work / 'classes', *sources])
    classes = sorted((work / 'classes').rglob('*.class'))
    expected = {'L' + p.relative_to(work / 'classes').with_suffix('').as_posix() + ';' for p in classes}
    require(expected and all(n.startswith('Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics') for n in expected), 'Unexpected generated class')
    run('d8', [java, '-cp', d8, 'com.android.tools.r8.D8', '--min-api', '28', '--lib', android, '--classpath', work / 'stub-classes', '--output', work / 'dex', *classes])
    require(dex_types(work / 'dex/classes.dex')[0] == expected, 'D8 class closure differs or stub leaked')
    driver = PROJECT / cfg['toolRoot'] / 'scripts/RuntimeDex.java'
    assembler = SUPPORT / 'CandidateAssembler.java'
    watched[str(driver)] = sha(driver)
    watched[str(assembler)] = sha(assembler)
    run('compile-drivers', [javac, '--release', '8', '-encoding', 'UTF-8', '-cp', apktool, '-d', work / 'driver', driver, assembler])
    cp = os.pathsep.join(map(str, [apktool, work / 'driver']))
    run('disassemble-generated', [java, '-cp', cp, 'RuntimeDex', work / 'dex/classes.dex', work / 'generated'])
    collection = {}
    for folder in (PROJECT / 'target/decoded').glob('smali*'):
        for path in folder.rglob('*.smali'):
            parsed = definition(path.read_bytes())
            require(parsed['owner'] not in collection, 'Duplicate production class')
            collection[parsed['owner']] = parsed
    with zipfile.ZipFile(android) as archive:
        for name in archive.namelist():
            if name.endswith('.class'):
                parsed = contract(archive.read(name))
                collection.setdefault(parsed['owner'], parsed)
    for path in (work / 'generated').rglob('*.smali'):
        parsed = definition(path.read_bytes())
        require(parsed['owner'] not in collection, 'Candidate class already installed')
        collection[parsed['owner']] = parsed
        selected[parsed['owner']] = None
        destination = work / 'combined' / path.relative_to(work / 'generated')
        destination.parent.mkdir(parents=True, exist_ok=True)
        shutil.copyfile(path, destination)
    for host in manifest['hosts']:
        path = HERE / 'after' / host['path']
        parsed = definition(path.read_bytes())
        collection[parsed['owner']] = parsed
        destination = work / 'combined' / (parsed['owner'][1:-1] + '.smali')
        destination.parent.mkdir(parents=True, exist_ok=True)
        shutil.copyfile(path, destination)
    report['staticChecks'] = check(collection, selected)
    require(not report['staticChecks']['errors'], 'Static check errors')
    require(not report['staticChecks']['unresolvedInheritedMembers'], 'Unresolved real ABI')
    # Stub owners never override the real platform or OEM definitions in this check.
    report['stubOwnersUsedOnlyForCompilation'] = list(stubs)
    run('assemble-candidate', [java, '-cp', cp, 'CandidateAssembler', work / 'combined', work / 'candidate.dex'])
    require(dex_types(work / 'candidate.dex')[0] == set(selected), 'Combined class closure differs')
    run('readback-candidate', [java, '-cp', cp, 'RuntimeDex', work / 'candidate.dex', work / 'readback'])
    readback = {definition(p.read_bytes())['owner']: definition(p.read_bytes()) for p in (work / 'readback').rglob('*.smali')}
    report['readbackStaticChecks'] = check({**collection, **readback}, selected)
    require(not report['readbackStaticChecks']['errors'] and not report['readbackStaticChecks']['unresolvedInheritedMembers'], 'Readback static errors')
    run('reassemble-readback', [java, '-cp', cp, 'CandidateAssembler', work / 'readback', work / 'roundtrip.dex'])
    run('readback-roundtrip', [java, '-cp', cp, 'RuntimeDex', work / 'roundtrip.dex', work / 'readback2'])
    first = {p.relative_to(work / 'readback').as_posix(): sha(p) for p in (work / 'readback').rglob('*.smali')}
    second = {p.relative_to(work / 'readback2').as_posix(): sha(p) for p in (work / 'readback2').rglob('*.smali')}
    # Compare complete same-tool disassemblies, including operands, branches, payloads and debug info.
    # DEX serialization bytes can differ despite identical complete disassembly; record both hashes.
    require(first == second, 'Assembly readback smali differs')
    require(all(sha(Path(path)) == digest for path, digest in watched.items()), 'Inputs changed during verification')
    report.update({'status': 'passed', 'generatedClasses': len(expected), 'hostClasses': len(manifest['hosts']),
                   'hostMethods': sum(len(item['methods']) for item in manifest['hosts']), 'inputs': watched,
                   'generated': [{'owner': definition(p.read_bytes())['owner'], 'path': str(p), 'sha256': sha(p)} for p in sorted((work / 'generated').rglob('*.smali'))],
                   'candidateDexSha256': sha(work / 'candidate.dex'), 'roundtripDexSha256': sha(work / 'roundtrip.dex'),
                   'dexBytesIdentical': sha(work / 'candidate.dex') == sha(work / 'roundtrip.dex'),
                   'readbackSmali': first, 'readbackIdentical': True, 'inputsUnchanged': True})
except Exception as failure:
    report['error'] = type(failure).__name__ + ': ' + str(failure)
finally:
    result = work / 'report.json'
    result.write_text(json.dumps(report, ensure_ascii=False, indent=2) + '\n', encoding='utf-8')
    pointer = {'status': report['status'], 'report': str(result), 'sha256': sha(result)}
    (HERE / 'verification.json').write_text(json.dumps(pointer, indent=2) + '\n', encoding='utf-8')
    print(json.dumps(pointer))
sys.exit(0 if report['status'] == 'passed' else 1)
