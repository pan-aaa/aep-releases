"""Compile an isolated source-bar candidate and check actual host/SDK contracts."""
from pathlib import Path
import ast
import difflib
import hashlib
import json
import os
import re
import subprocess
import sys
import zipfile

HERE = Path(__file__).resolve().parent
ROOT = next(p for p in HERE.parents if (p / 'metadata/local-tools.json').is_file())
sys.dont_write_bytecode = True
sys.path.insert(0, str(ROOT / 'scripts'))
sys.path.insert(0, str(ROOT / '.tools/app-enhance/scripts'))
from reverify_release import inventory
from release_contract import load_normalizer, outside_methods
from snapshot_log_methods import parse_methods
from aep_runtime import canonical_smali
from regenerate_logging import dex_types
from smali_static_checks import definition, check

def sha(p):
    return hashlib.sha256(Path(p).read_bytes()).hexdigest()

def read(p):
    return json.loads(Path(p).read_bytes())

def write(name, data):
    (HERE / name).write_text(json.dumps(data, ensure_ascii=False, indent=2) + '\n', encoding='utf-8')

inputs = read(HERE / 'INPUTS.json')
assert inventory() == inputs['inputs'], 'Production drift before candidate verification'
generation_path = ROOT / '.work/feature-generation-rpxi0xbm/report.json'
assert sha(generation_path) == '8e32cd25ff5b31a9bb7aab5f5fb23f5f42551dbc20b8416dc1d6144f6628d959'
generation = read(generation_path)
baseline = ROOT / generation['work']
tools = {k: generation['tools'][k] for k in ['java', 'javac', 'android', 'd8', 'apktool']}
for entry in tools.values():
    assert sha(entry['path']) == entry['sha256'], 'Tool drift'
for entry in generation['classInputs']:
    assert sha(baseline / entry['path']) == entry['sha256'], 'Classpath drift'
work = HERE / 'verification'
work.mkdir(exist_ok=False)
for name in ['classes', 'dex', 'smali', 'readback', 'logs', 'tmp', 'empty-sourcepath']:
    (work / name).mkdir()
env = os.environ.copy()
for name in ['JAVA_TOOL_OPTIONS', '_JAVA_OPTIONS', 'JDK_JAVA_OPTIONS', 'CLASSPATH']:
    env.pop(name, None)
env['JAVA_TOOL_OPTIONS'] = '-Djava.io.tmpdir=' + str(work / 'tmp') + ' -XX:-UsePerfData'
report = dict(status='running', productionChanged=False, runtimeVerified=False, unitTestsRun=False,
              fullBuildRun=False, commands=[], tools=tools, work=work.relative_to(ROOT).as_posix())

def run(label, command):
    command = [str(x) for x in command]
    result = subprocess.run(command, cwd=ROOT, env=env, capture_output=True,
                            creationflags=subprocess.CREATE_NO_WINDOW, timeout=120)
    for suffix, value in [('stdout', result.stdout), ('stderr', result.stderr)]:
        (work / 'logs' / (label + '.' + suffix + '.txt')).write_bytes(value)
    report['commands'].append(dict(label=label, argv=command, exitCode=result.returncode))
    write('VERIFICATION.json', report)
    assert result.returncode == 0, label + ' failed'

sources = sorted((HERE / 'java').rglob('*.java'))
assert len(sources) == 1 and sources[0].name == 'SourceBar.java'
classpath = os.pathsep.join([tools['android']['path'], str(baseline / 'classes'), str(baseline / 'stub-classes')])
run('compile', [tools['javac']['path'], '--release', '8', '-encoding', 'UTF-8', '-proc:none',
    '-sourcepath', work / 'empty-sourcepath', '-cp', classpath, '-d', work / 'classes', *sources])
classes = sorted((work / 'classes').rglob('*.class'))
expected = {'L' + p.relative_to(work / 'classes').as_posix()[:-6] + ';' for p in classes}
assert expected == {
    'Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;',
    'Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar$1;',
}
run('d8', [tools['java']['path'], '-cp', tools['d8']['path'], 'com.android.tools.r8.D8',
    '--min-api', '28', '--lib', tools['android']['path'], '--classpath', baseline / 'classes',
    '--classpath', baseline / 'stub-classes', '--output', work / 'dex', *classes])
driver_cp = os.pathsep.join([tools['apktool']['path'], str(baseline / 'driver')])
run('readback', [tools['java']['path'], '-cp', driver_cp, 'RuntimeDex',
    work / 'dex/classes.dex', work / 'smali'])
assembler_dir = ROOT / '.work/media-integration-check-tt_s35vr/driver'
assembler_cp = os.pathsep.join([tools['apktool']['path'], str(assembler_dir)])
run('assemble', [tools['java']['path'], '-cp', assembler_cp, 'CandidateAssembler',
    work / 'smali', work / 'assembled.dex'])
run('assembled-readback', [tools['java']['path'], '-cp', driver_cp, 'RuntimeDex',
    work / 'assembled.dex', work / 'readback'])
assert dex_types(work / 'dex/classes.dex')[0] == dex_types(work / 'assembled.dex')[0] == expected

support = ROOT.parent / 'specs/enhancement-roadmap/parallel-20261107/third-party-lyrics/implementation-20261108'
sys.path.insert(0, str(support))
from platform_abi import contract
definitions = {}
for directory in (ROOT / 'target/decoded').glob('smali*'):
    for path in directory.rglob('*.smali'):
        item = definition(path.read_bytes())
        assert item['owner'] not in definitions
        definitions[item['owner']] = item
for path in (work / 'smali').rglob('*.smali'):
    item = definition(path.read_bytes())
    definitions[item['owner']] = item
with zipfile.ZipFile(tools['android']['path']) as archive:
    for name in archive.namelist():
        if name.endswith('.class'):
            item = contract(archive.read(name))
            definitions.setdefault(item['owner'], item)
static = check(definitions, {owner: None for owner in expected})
write('SDK-HOST-STATIC.json', static)
assert not static['errors'] and not static['unresolvedInheritedMembers'], 'Host/SDK ABI checks failed'
normalizer = load_normalizer(read(ROOT / 'metadata/build-baseline.json'), canonical_smali)
node = next(n for n in ast.parse((ROOT / 'scripts/verify_release.py').read_bytes()).body
            if isinstance(n, ast.FunctionDef) and n.name == 'canonical_class')
namespace = dict(re=re, parse_methods=parse_methods, outside_methods=outside_methods)
exec(compile(ast.Module(body=[node], type_ignores=[]), 'candidate-canonical', 'exec'), namespace)
canonical = namespace['canonical_class']
for path in (work / 'smali').rglob('*.smali'):
    other = work / 'readback' / path.relative_to(work / 'smali')
    assert canonical(path.read_bytes(), normalizer, canonical_smali) == canonical(other.read_bytes(), normalizer, canonical_smali)
suffix = sources[0].relative_to(HERE / 'java')
before = HERE / 'before' / suffix
assert sha(before) == inputs['baselineSourceSha256']
delta = ''.join(difflib.unified_diff(before.read_text(encoding='utf-8').splitlines(True),
    sources[0].read_text(encoding='utf-8').splitlines(True), fromfile='production/SourceBar.java', tofile='candidate/SourceBar.java'))
(HERE / 'SourceBar.java.diff').write_text(delta, encoding='utf-8')
assert inventory() == inputs['inputs'], 'Production changed during candidate verification'
report.update(status='passed', sourceCount=1, classCount=len(classes), staticChecks=static,
    generatedDexSha256=sha(work / 'dex/classes.dex'), assembledDexSha256=sha(work / 'assembled.dex'),
    canonicalReadbackEqual=True, productionInputCount=len(inputs['inputs']),
    sourceSha256=sha(sources[0]), platformAbiReaderSha256=sha(support / 'platform_abi.py'),
    runtimeDriverClassSha256=sha(baseline / 'driver/RuntimeDex.class'),
    assemblerDriverClassSha256=sha(assembler_dir / 'CandidateAssembler.class'),
    boundary='Isolated source candidate compiled with real SDK/host classes and assembled/read back. No APK/AEP build, production integration, unit test, installation or pixel/touch claim.')
write('VERIFICATION.json', report)
print(json.dumps(dict(status='passed', sources=1, classes=len(classes), commands=len(report['commands']),
    counts=static['counts'], errors=len(static['errors']), unresolved=len(static['unresolvedInheritedMembers']),
    productionChanged=False, runtimeVerified=False), ensure_ascii=False))
