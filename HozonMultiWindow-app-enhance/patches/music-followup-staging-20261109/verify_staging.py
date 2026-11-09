"""Compile staged follow-up sources together, without installing or approving them."""
from pathlib import Path
import ast
import hashlib
import importlib.util
import json
import os
import re
import shutil
import subprocess
import sys
import zipfile

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[1]
sys.path[:0] = [str(ROOT / 'scripts'), str(ROOT / '.tools/app-enhance/scripts')]
from reverify_release import inventory
from release_contract import load_normalizer, outside_methods
from smali_static_checks import definition, check
from snapshot_log_methods import parse_methods
from aep_runtime import canonical_smali

def sha(path):
    return hashlib.sha256(Path(path).read_bytes()).hexdigest()

def read(path):
    return json.loads(Path(path).read_bytes())

stage = read(HERE / 'STAGING.json')
before = inventory()
assert before == read(ROOT / 'patches/intro-preview-next-20261109/FREEZE.json')['inputs']
for row in stage['rows']:
    assert sha(ROOT / row['target']) == row['baseSha256']
    assert sha(ROOT / row['candidateSource']) == sha(ROOT / row['staged']) == row['candidateSha256']
generation = read(ROOT / '.work/feature-generation-rpxi0xbm/report.json')
tools = {key: generation['tools'][key] for key in ['java', 'javac', 'android', 'd8', 'apktool']}
for item in tools.values():
    assert sha(item['path']) == item['sha256']
work = HERE / 'verification-v2'
work.mkdir(exist_ok=False)
for name in ['src', 'classes', 'dex', 'smali', 'readback', 'logs', 'tmp', 'empty-sourcepath']:
    (work / name).mkdir()
sources = []
for row in generation['sources']:
    production = ROOT / row['path']
    assert sha(production) == row['sha256']
    relative = production.relative_to(ROOT / 'target/java')
    staged = HERE / 'java' / relative
    destination = work / 'src' / relative
    destination.parent.mkdir(parents=True, exist_ok=True)
    shutil.copyfile(staged if staged.exists() else production, destination)
    sources.append(destination)
assert len(sources) == 28
baseline = ROOT / generation['work']
for row in generation['compileOnlyStubs']:
    assert sha(ROOT / row['path']) == row['sha256']
for row in generation['hostContracts']:
    assert sha(ROOT / row['path']) == row['sha256']
commands = []
env = os.environ.copy()
for key in ['JAVA_TOOL_OPTIONS', '_JAVA_OPTIONS', 'JDK_JAVA_OPTIONS', 'CLASSPATH']:
    env.pop(key, None)
env['JAVA_TOOL_OPTIONS'] = '-Djava.io.tmpdir=' + str(work / 'tmp') + ' -XX:-UsePerfData'

def run(label, argv):
    argv = [str(x) for x in argv]
    result = subprocess.run(argv, cwd=ROOT, env=env, capture_output=True,
                            creationflags=subprocess.CREATE_NO_WINDOW, timeout=180)
    commands.append(dict(label=label, argv=argv, exitCode=result.returncode))
    for suffix, data in [('stdout', result.stdout), ('stderr', result.stderr)]:
        (work / 'logs' / (label + '.' + suffix + '.txt')).write_bytes(data)
    (HERE / 'COMMANDS.json').write_text(json.dumps(commands, indent=2) + '\n', encoding='utf-8')
    assert result.returncode == 0, label

run('compile', [tools['javac']['path'], '--release', '8', '-encoding', 'UTF-8', '-proc:none',
    '-sourcepath', work / 'empty-sourcepath', '-cp', os.pathsep.join([
        tools['android']['path'], str(baseline / 'stub-classes')]), '-d', work / 'classes', *sources])
classes = sorted((work / 'classes').rglob('*.class'))
run('d8', [tools['java']['path'], '-cp', tools['d8']['path'], 'com.android.tools.r8.D8',
    '--min-api', '28', '--lib', tools['android']['path'], '--classpath', baseline / 'stub-classes',
    '--output', work / 'dex', *classes])
driver = os.pathsep.join([tools['apktool']['path'], str(baseline / 'driver')])
run('readback', [tools['java']['path'], '-cp', driver, 'RuntimeDex', work / 'dex/classes.dex', work / 'smali'])
assembler = os.pathsep.join([tools['apktool']['path'], str(ROOT / '.work/media-integration-check-tt_s35vr/driver')])
run('assemble', [tools['java']['path'], '-cp', assembler, 'CandidateAssembler', work / 'smali', work / 'assembled.dex'])
run('assembled-readback', [tools['java']['path'], '-cp', driver, 'RuntimeDex', work / 'assembled.dex', work / 'readback'])
reader_path = ROOT / 'patches/intro-preview-next-review-20261109/platform_abi.snapshot.py'
assert sha(reader_path) == '25566e36abbeffae4258dd537495f955368e1593da11ea5fc37637b1bd44603b'
spec = importlib.util.spec_from_file_location('staging_platform_abi', reader_path)
reader = importlib.util.module_from_spec(spec)
spec.loader.exec_module(reader)
definitions = {}
for folder in (ROOT / 'target/decoded').glob('smali*'):
    for path in folder.rglob('*.smali'):
        item = definition(path.read_bytes())
        assert item['owner'] not in definitions
        definitions[item['owner']] = item
owners = set()
for path in (work / 'smali').rglob('*.smali'):
    item = definition(path.read_bytes())
    definitions[item['owner']] = item
    owners.add(item['owner'])
class_owners = {'L' + p.relative_to(work / 'classes').as_posix()[:-6] + ';' for p in classes}
expected_owners = set(generation['dexClasses']) | {
    'Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$SearchState;'}
assert owners == class_owners == expected_owners and len(owners) == 95
with zipfile.ZipFile(tools['android']['path']) as archive:
    for name in archive.namelist():
        if name.endswith('.class'):
            item = reader.contract(archive.read(name))
            definitions.setdefault(item['owner'], item)
static = check(definitions, {owner: None for owner in owners})
assert not static['errors'] and not static['unresolvedInheritedMembers']
normalizer = load_normalizer(read(ROOT / 'metadata/build-baseline.json'), canonical_smali)
node = next(n for n in ast.parse((ROOT / 'scripts/verify_release.py').read_bytes()).body
            if isinstance(n, ast.FunctionDef) and n.name == 'canonical_class')
namespace = dict(re=re, parse_methods=parse_methods, outside_methods=outside_methods)
exec(compile(ast.Module(body=[node], type_ignores=[]), 'canonical-staging', 'exec'), namespace)
for path in (work / 'smali').rglob('*.smali'):
    other = work / 'readback' / path.relative_to(work / 'smali')
    assert namespace['canonical_class'](path.read_bytes(), normalizer, canonical_smali) == namespace['canonical_class'](other.read_bytes(), normalizer, canonical_smali)
assert inventory() == before
report = dict(status='passed-isolated-combination', sources=len(sources), stagedJava=5,
    classes=len(owners), commands=commands, staticChecks=static, tools=tools,
    sourceHashes={p.relative_to(HERE).as_posix(): sha(p) for p in sources},
    stagingSha256=sha(HERE / 'STAGING.json'), canonicalReadbackEqual=True,
    productionUnchanged=True, productionInputs=len(before), installed=False,
    independentSearchReviewStillRequired=True, playbackFollowIncluded=False,
    runtimeVerified=False, unitTestsRun=False, assembledDexSha256=sha(work / 'assembled.dex'))
(HERE / 'VERIFICATION.json').write_text(json.dumps(report, indent=2) + '\n', encoding='utf-8')
print(json.dumps(dict(status=report['status'], sources=len(sources), classes=len(owners),
    counts=static['counts'], errors=0, unresolved=0, productionChanged=False)), flush=True)
