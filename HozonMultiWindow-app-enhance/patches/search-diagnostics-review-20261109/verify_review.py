"""Independent static review checks; no application execution, tests or production writes."""
from pathlib import Path
import ast
import importlib.util
import json
import os
import re
import subprocess
import sys
import zipfile

from capture_inputs import HERE, ROOT, CANDIDATE, HOST, sha, read, write

assert not sys.flags.optimize and sys.dont_write_bytecode
assert Path(sys.executable).resolve() == Path('E:/WorkBuddy/resources/vendor/python/python.exe').resolve()
audit = read(HERE / 'INPUT-AUDIT.json')
assert all(sha(CANDIDATE / rel) == row['sha256'] for rel, row in audit['candidateFiles'].items())
assert all(sha(HOST / rel) == row['sha256'] for rel, row in audit['hostFiles'].items())
assert all(sha(Path(row['path'])) == row['sha256'] for row in audit['tools'].values())
assert all(sha(Path(path)) == row['sha256'] for path, row in audit['support'].items())
assert all(sha(ROOT / rel / name) == row['sha256'] for rel, files in audit['compileDependencies'].items()
           for name, row in files.items())
sys.path[:0] = [str(ROOT / 'scripts'), str(ROOT / '.tools/app-enhance/scripts')]
from smali_static_checks import definition, check
from snapshot_log_methods import parse_methods
from release_contract import load_normalizer, outside_methods
from aep_runtime import canonical_smali

verification = read(CANDIDATE / 'VERIFICATION.json')
original_work = ROOT / verification['work']
assert verification['status'] == 'passed' and all(c['exitCode'] == 0 for c in verification['commands'])
assert verification['assembledDexSha256'] == sha(original_work / 'assembled.dex')
output = HERE / 'fresh-readback'
output.mkdir()
(output / 'tmp').mkdir()
env = os.environ.copy()
for key in ['JAVA_TOOL_OPTIONS', '_JAVA_OPTIONS', 'JDK_JAVA_OPTIONS', 'CLASSPATH']:
    env.pop(key, None)
env['JAVA_TOOL_OPTIONS'] = '-Djava.io.tmpdir=' + str(output / 'tmp') + ' -XX:-UsePerfData'
commands = []
for label, dex in [('d8', original_work / 'dex/classes.dex'), ('assembled', original_work / 'assembled.dex')]:
    argv = [audit['tools']['java']['path'], '-cp', os.pathsep.join([audit['tools']['apktool']['path'],
            str(ROOT / '.work/feature-generation-rpxi0xbm/driver')]), 'RuntimeDex', str(dex), str(output / label)]
    result = subprocess.run(argv, cwd=ROOT, env=env, capture_output=True)
    (output / (label + '.stdout.txt')).write_bytes(result.stdout)
    (output / (label + '.stderr.txt')).write_bytes(result.stderr)
    commands.append({'label': 'fresh-' + label + '-readback', 'argv': argv, 'exitCode': result.returncode})
    assert result.returncode == 0, label

reader = ROOT / 'patches/car1-v213-observation-20261109/intro-candidate-review/integration/platform_abi.snapshot.py'
spec = importlib.util.spec_from_file_location('review_pinned_abi', reader)
abi = importlib.util.module_from_spec(spec)
spec.loader.exec_module(abi)
definitions = {}
for folder in (ROOT / 'target/decoded').glob('smali*'):
    for path in folder.rglob('*.smali'):
        item = definition(path.read_bytes())
        assert item['owner'] not in definitions, path
        definitions[item['owner']] = item
host_count = len(definitions)
owners = set()
for path in (output / 'd8').rglob('*.smali'):
    item = definition(path.read_bytes())
    definitions[item['owner']] = item
    assert item['owner'] not in owners
    owners.add(item['owner'])
with zipfile.ZipFile(audit['tools']['android']['path']) as archive:
    sdk_count = 0
    for name in archive.namelist():
        if name.endswith('.class'):
            item = abi.contract(archive.read(name))
            definitions.setdefault(item['owner'], item)
            sdk_count += 1
static = check(definitions, {owner: None for owner in owners})
assert not static['errors'] and not static['unresolvedInheritedMembers']
assert static['counts'] == read(HOST / 'REPORT.json')['staticChecks']['counts']

normalizer = load_normalizer(read(ROOT / 'metadata/build-baseline.json'), canonical_smali)
node = next(n for n in ast.parse((ROOT / 'scripts/verify_release.py').read_bytes()).body
            if isinstance(n, ast.FunctionDef) and n.name == 'canonical_class')
ns = dict(re=re, parse_methods=parse_methods, outside_methods=outside_methods)
exec(compile(ast.Module(body=[node], type_ignores=[]), 'pinned-canonical-class', 'exec'), ns)
canonical = ns['canonical_class']
class_owners = {'L' + p.relative_to(original_work / 'classes').as_posix()[:-6] + ';'
                for p in (original_work / 'classes').rglob('*.class')}
assert class_owners == owners and len(owners) == 27
equal = []
for path in (output / 'd8').rglob('*.smali'):
    rel = path.relative_to(output / 'd8')
    reference = canonical(path.read_bytes(), normalizer, canonical_smali)
    for folder in [original_work / 'smali', original_work / 'readback', output / 'assembled']:
        assert canonical((folder / rel).read_bytes(), normalizer, canonical_smali) == reference, str(folder / rel)
    equal.append(rel.as_posix())

media = CANDIDATE / 'java/com/hozonauto/netahome/dockcard/media'
client = (media / 'HistoricalLyricsClient.java').read_text(encoding='utf-8')
baseline = (ROOT / 'target/java/com/hozonauto/netahome/dockcard/media/HistoricalLyricsClient.java').read_text(encoding='utf-8')
def java_method(text, marker):
    start = text.index(marker)
    begin = text.index('{', start)
    level = 1
    end = begin + 1
    while level:
        if text[end] == '{': level += 1
        elif text[end] == '}': level -= 1
        end += 1
    return text[start:end]
unchanged = {}
for marker in ['static int failureReason(', 'static boolean eligible(', 'private static String normalize(', 'private static String get(']:
    assert java_method(client, marker) == java_method(baseline, marker)
    unchanged[marker] = True
for name, old, new in [
    ('ExternalLyrics', 'fetch(track, cancellation)', 'fetch(track, cancellation, trace)'),
    ('HistoricalLyricProvider', 'fetch(track, cancellation)', 'fetch(track, cancellation, attempt)')]:
    before = (ROOT / 'target/java/com/hozonauto/netahome/dockcard/media' / (name + '.java')).read_text(encoding='utf-8')
    after = (media / (name + '.java')).read_text(encoding='utf-8')
    assert before.count(old) == after.count(new) == 1
    assert before.replace(old, new) == after
    unchanged[name + ':only-captured-trace-argument-added'] = True

diag = (media / 'OfflineMusicDiagnostics.java').read_text(encoding='utf-8')
exporter_path = CANDIDATE / 'scripts/offline_music_export.py'
exporter = ast.parse(exporter_path.read_bytes())
search_fields = ast.literal_eval(next(n for n in exporter.body if isinstance(n, ast.Assign)
                     and any(isinstance(t, ast.Name) and t.id == 'SEARCH_FIELDS' for t in n.targets)).value.func.value).split()
java_fields = re.findall(r'"([a-z_]+)"', diag.split('SEARCH_FIELDS={', 1)[1].split('};', 1)[0])
assert java_fields == search_fields and len(java_fields) == 19
assert 'if(stage>=NETEASE_FLAG_INIT) return;' in diag
assert 'SearchState(int[] captured) { values=captured.clone(); }' in diag
assert 'trace.request<=0' in diag and 'enqueue(SEARCH_DIAGNOSTIC,OBSERVED,trace,null,snapshot)' in diag
fetch_smali = next(p for p in (output / 'd8').rglob('HistoricalLyricsClient.smali')).read_bytes()
fetch_key = next(key for key in parse_methods(fetch_smali)[1] if key.startswith('fetch('))
fetch_text = parse_methods(fetch_smali)[1][fetch_key]['text']
finally_calls = [line.strip() for line in fetch_text.splitlines() if '->search(' in line]
assert len(finally_calls) == 2 and len(set(finally_calls)) == 1 and '{p3, v0}' in finally_calls[0]
assert '.catchall' in fetch_text

write('STATIC-VERIFICATION.json', {'status': 'passed-independent-static-review-checks',
      'hostClasses': host_count, 'sdkClassesParsed': sdk_count, 'candidateClasses': len(owners),
      'staticChecks': static, 'commands': commands, 'freshReadbackEqual': equal,
      'classClosureMatches': True, 'unchangedMethodsAndCallers': unchanged,
      'searchFields': java_fields, 'sourceFinallyCallSites': 1, 'dexFinallyExitCopies': len(finally_calls),
      'compileD8Assembly': {'action': 'reuse-rehashed-immutable-evidence',
       'reason': 'Four Java sources, 27 classes, D8/assembled DEX, complete command logs, pinned toolchain and dependency trees are unchanged; fresh full host/SDK ABI and both DEX readbacks executed here. No source modification requiring another compile/D8/assembly.',
       'sourceReport': str((CANDIDATE / 'VERIFICATION.json').relative_to(ROOT)),
       'sourceReportSha256': sha(CANDIDATE / 'VERIFICATION.json')},
      'runtimeVerified': False, 'ARTVerified': False, 'unitTestsRun': False, 'networkRequests': 0,
      'boundary': static['boundary']})
print(json.dumps({'status': 'passed', 'candidateClasses': len(owners), 'hostClasses': host_count,
                  'counts': static['counts'], 'readbackClasses': len(equal)}))
