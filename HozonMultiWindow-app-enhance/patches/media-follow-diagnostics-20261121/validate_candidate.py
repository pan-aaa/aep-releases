"""Read-only actual host/SDK ABI and strict API28 DEX roundtrip for a sealed generation."""
from pathlib import Path
import ast
import hashlib
import json
import os
import re
import shutil
import subprocess
import sys
import zipfile

P = Path(__file__).resolve().parent
R = P.parents[1]
G = P / 'generation'
O = R / 'patches/selected-observation-lifecycle-candidate-20261112-r2'
assert R.name == 'HozonMultiWindow-app-enhance'
assert len(sys.argv) == 3, 'generation report and new validation directory required'
assert sys.dont_write_bytecode and not sys.flags.optimize and Path.cwd().resolve() == R
assert Path(sys.executable).resolve() == Path('E:/WorkBuddy/resources/vendor/python/python.exe').resolve()
assert G.is_dir() and not G.is_symlink() and not G.is_junction() and G.resolve() == G
assert sys.argv[2] not in ('', '.', '..') and Path(sys.argv[2]).name == sys.argv[2], 'Use a new direct child name of d/g'
gp = (R / sys.argv[1]).absolute()
W = G / sys.argv[2]
assert gp.is_relative_to(G) and gp.resolve().is_relative_to(G) and W.resolve().is_relative_to(G)
assert not W.exists(), 'Do not overwrite prior evidence'
W.mkdir()
for name in ['logs', 'driver', 'smali', 'readback', 'tmp', 'home']:
    (W / name).mkdir()
sys.path[:0] = [str(R / 'scripts'), str(O / 'support')]
sys.path.insert(0,str(P))
from exception_topology import class_topology
from regenerate_logging import TOOL_HASHES, dex_types
from smali_static_checks import definition, check
from snapshot_log_methods import parse_methods
from release_contract import outside_methods
from aep_runtime import canonical_smali
from platform_abi import contract

def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()

def save(path, value):
    path.write_text(json.dumps(value, ensure_ascii=False, indent=2) + '\n', encoding='utf-8')

cfg = json.loads((R / 'metadata/local-tools.json').read_bytes())
assert Path(sys.executable).resolve() == Path(cfg['python']).resolve()

tools = {n: Path(cfg['jdk']) / ('bin/' + n + '.exe') for n in ['java', 'javac']}
tools.update(android=Path(cfg['androidJar']), apktool=R / cfg['apktoolJar'])
for name, path in tools.items():
    assert sha(path) == TOOL_HASHES[name], name
report = dict(status='running', unitTestsRun=False, applicationSimulated=False,
              fullApkBuilt=False, deviceOperations=0, productionWrites=False,
              runtimeVerified=False, commands=[])

env = os.environ.copy()
for key in ['JAVA_TOOL_OPTIONS', '_JAVA_OPTIONS', 'JDK_JAVA_OPTIONS', 'CLASSPATH']:
    env.pop(key, None)
env.update(TEMP=str(W / 'tmp'), TMP=str(W / 'tmp'), TMPDIR=str(W / 'tmp'),
           PYTHONDONTWRITEBYTECODE='1', JAVA_TOOL_OPTIONS='-Djava.io.tmpdir=' + str(W / 'tmp')
           + ' -Duser.home=' + str(W / 'home')
           + ' -XX:-UsePerfData -Xms16m -Xmx256m -XX:MaxMetaspaceSize=128m -XX:ReservedCodeCacheSize=32m -XX:+UseSerialGC -XX:ActiveProcessorCount=2')

def run(name, args):
    args = list(map(str, args))
    result = subprocess.run(args, cwd=W, env=env, capture_output=True,
                            creationflags=subprocess.CREATE_NO_WINDOW, timeout=360)
    for ext, data in [('stdout', result.stdout), ('stderr', result.stderr)]:
        (W / 'logs' / (name + '.' + ext + '.txt')).write_bytes(data)
    report['commands'].append(dict(label=name, argv=args, exitCode=result.returncode))
    save(W / 'REPORT.json', report)
    assert result.returncode == 0, name
    print(json.dumps(dict(completed=name)), flush=True)

try:
    generation = json.loads(gp.read_bytes())
    assert generation['status'] == 'passed' and generation['inputsUnchanged']
    assert generation['installed'] is False, 'Candidate validation cannot accept production installation'
    adapter = generation['executionAdapter']
    assert Path(adapter['path']).as_posix() == (P / 'run_generation.py').relative_to(R).as_posix()
    assert adapter['sha256'] == sha(P / 'run_generation.py') and adapter['install'] is False
    assert adapter['allRequiresPreserved'] and adapter['productionWrites'] is False
    assert not generation['stubInDex'] and all(c['exitCode'] == 0 for c in generation['commands'])
    assert all(sha(R / row['path']) == row['sha256'] for row in generation['sources'])
    assert sha(R / generation['configuration']['path']) == generation['configuration']['sha256']
    selected = {row['class']: R / row['generatedPath'] for row in generation['generated']}
    assert set(selected) == set(generation['dexClasses'])
    assert all(sha(R / row['generatedPath']) == row['sha256'] for row in generation['generated'])
    selected_hosts = {}
    for path in (P / 'candidate/target/decoded').rglob('*.smali'):
        selected_hosts[definition(path.read_bytes())['owner']] = path
    assert len(selected_hosts) == 2
    selected.update(selected_hosts)
    definitions, host_inputs = {}, {}
    for i, path in enumerate((R / 'target/decoded').glob('smali*/**/*.smali'), 1):
        raw = path.read_bytes()
        item = definition(raw)
        assert item['owner'] not in definitions, item['owner']
        definitions[item['owner']] = item
        host_inputs[path.relative_to(R).as_posix()] = hashlib.sha256(raw).hexdigest()
        if i % 4000 == 0:
            print(json.dumps(dict(actualHostDefinitionsRead=i)), flush=True)
    report['actualTargetDefinitions'] = len(definitions)
    for owner, path in selected.items():
        definitions[owner] = definition(path.read_bytes())
    with zipfile.ZipFile(tools['android']) as archive:
        count = 0
        for name in archive.namelist():
            if name.endswith('.class'):
                item = contract(archive.read(name))
                assert item['owner'] not in definitions, 'SDK collision ' + item['owner']
                definitions[item['owner']] = item
                count += 1
    report['sdkDefinitions'] = count
    result = check(definitions, {owner: None for owner in selected})
    save(W / 'SDK-ACTUAL-HOST-ABI.json', result)
    assert not result['errors'] and not result['unresolvedInheritedMembers'], 'Actual host/SDK ABI rejected'
    save(W / 'ACTUAL-HOST-INPUTS.json', host_inputs)
    canonical_source = R / 'scripts/verify_release.py'
    tree = ast.parse(canonical_source.read_bytes())
    nodes = [n for n in tree.body if isinstance(n, ast.FunctionDef) and n.name in ['canonical_class', 'normalized']
             or isinstance(n, ast.Assign) and any(isinstance(t, ast.Name) and t.id in ['_const4_literal', '_const16_literal'] for t in n.targets)]
    assert len(nodes) == 4
    baseline_path = R / 'metadata/build-baseline.json'
    baseline = json.loads(baseline_path.read_bytes())
    historical_nodes = [n for n in ast.parse(baseline['normalizedSource']).body
                        if isinstance(n, ast.FunctionDef) and n.name == 'normalized']
    assert len(historical_nodes) == 1
    namespace = dict(re=re, parse_methods=parse_methods, outside_methods=outside_methods,
                     canonical_smali=canonical_smali)
    exec(compile(ast.Module(body=historical_nodes, type_ignores=[]), str(baseline_path), 'exec'), namespace)
    namespace['_historical_normalized'] = namespace['normalized']
    exec(compile(ast.Module(body=nodes, type_ignores=[]), str(canonical_source), 'exec'), namespace)
    canonical = lambda data: namespace['canonical_class'](data, namespace['normalized'], canonical_smali)
    report['canonicalSourceSha256'] = sha(canonical_source)
    report['historicalNormalizerBaselineSha256'] = sha(baseline_path)
    report['canonicalScope'] = 'Unchanged production strict canonical_class/normalized; debug-only and exact const numeric spelling normalization.'
    for owner, path in selected.items():
        dest = W / 'smali' / (owner[1:-1] + '.smali')
        dest.parent.mkdir(parents=True, exist_ok=True)
        shutil.copyfile(path, dest)
    driver = R / cfg['toolRoot'] / 'scripts/RuntimeDex.java'
    run('compile-drivers', [tools['javac'], '--release', '8', '-encoding', 'UTF-8', '-proc:none',
        '-cp', tools['apktool'], '-d', W / 'driver', O / 'support/CandidateAssembler.java', driver, P / 'HostHandlerAudit.java'])
    cp = os.pathsep.join(map(str, [tools['apktool'], W / 'driver']))
    run('assemble-generated-api28', [tools['java'], '-cp', cp, 'CandidateAssembler', W / 'smali', W / 'candidate.dex'])
    assert dex_types(W / 'candidate.dex')[0] == set(selected)
    run('readback-generated', [tools['java'], '-cp', cp, 'RuntimeDex', W / 'candidate.dex', W / 'readback'])
    run('actual-host-handler-audit', [tools['java'], '-cp', cp, 'HostHandlerAudit', W / 'candidate.dex'])
    readback = {definition(p.read_bytes())['owner']: p for p in (W / 'readback').rglob('*.smali')}
    assert set(readback) == set(selected)
    raw_mismatches = [owner for owner, path in selected.items() if canonical(path.read_bytes()) != canonical(readback[owner].read_bytes())]
    save(W / 'RAW-READBACK-MISMATCHES.json', raw_mismatches)
    assert set(raw_mismatches)<=set(selected_hosts), 'Generated classes require unchanged strict comparison'
    def compared(owner,data):
        value=canonical(data)
        return class_topology(value) if owner in selected_hosts else value
    mismatches = [owner for owner, path in selected.items() if compared(owner,path.read_bytes()) != compared(owner,readback[owner].read_bytes())]
    save(W / 'READBACK-MISMATCHES.json', mismatches)
    assert not mismatches, 'Strict readback differs'
    assert all(sha(R / path) == digest for path, digest in host_inputs.items()), 'Target changed during verification'
    assert all(sha(R / row['path']) == row['sha256'] for row in generation['sources']), 'Sources changed during verification'
    report.update(status='passed', sourceGeneration=gp.relative_to(R).as_posix(), sourceGenerationSha256=sha(gp),
                  generatedClasses=len(selected)-2, methodPatchedHostClasses=2, parameterWordChecks=True,
                  strictDebugOnlyReadbackEqual=not raw_mismatches, strictGeneratedDebugOnlyReadbackEqual=True,
                  hostHandlerAuditSha256=sha(P / 'HostHandlerAudit.java'), hostDiagnosticFirstHandlerChecks=True,
                  hostExceptionTopologySha256=sha(P / 'exception_topology.py'), hostAllInstructionsAndOrderedExceptionCoverageEqual=True,
                  hostCandidateSha256={str(p.relative_to(P)):sha(p) for p in selected_hosts.values()},
                  assembledDexSha256=sha(W / 'candidate.dex'), actualTargetUnchangedDuringValidation=True,
                  boundary='Complete generated closure only; actual host/SDK resolution and strict DEX roundtrip do not establish device behavior or full APK/AEP acceptance.')
except BaseException as error:
    report.update(status='failed', failure=repr(error))
    raise
finally:
    save(W / 'REPORT.json', report)
print(json.dumps({k: report[k] for k in ['status', 'generatedClasses', 'assembledDexSha256', 'strictDebugOnlyReadbackEqual']}), flush=True)
