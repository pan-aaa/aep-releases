"""Read-only source, retained protocol and actual SDK/host checks. No app execution."""
from pathlib import Path
import ast
import hashlib
import json
import re
import subprocess
import sys
import zipfile

BASE = Path(__file__).resolve().parent
ROOT = BASE.parent.parent
assert BASE.name == 'v225-neta-control-closure-chat-20261115'
assert Path(sys.executable).resolve() == Path('E:/WorkBuddy/resources/vendor/python/python.exe').resolve()
assert not sys.flags.optimize
assert not (BASE / 'STATIC-RECHECK.json').exists(), 'Retain earlier attempts; never overwrite an audit'
sys.dont_write_bytecode = True
SUPPORT = ROOT / 'patches/selected-observation-lifecycle-candidate-20261112-r2/support'
sys.path[:0] = [str(ROOT / 'scripts'), str(SUPPORT), str(ROOT / '.tools/app-enhance/scripts')]
from smali_static_checks import definition, check
from snapshot_log_methods import parse_methods
from platform_abi import contract
from release_contract import outside_methods
from aep_runtime import canonical_smali


def sha(data):
    return hashlib.sha256(data).hexdigest()


def file_sha(path):
    digest = hashlib.sha256()
    with path.open('rb') as stream:
        for block in iter(lambda: stream.read(1024 * 1024), b''):
            digest.update(block)
    return digest.hexdigest()


def save(name, value):
    path = BASE / name
    assert not path.exists(), name
    path.write_text(json.dumps(value, ensure_ascii=False, indent=2) + '\n', encoding='utf-8')


pins = []


def pin(path, snapshot=False):
    path = path.resolve()
    data = path.read_bytes()
    relative = path.relative_to(ROOT.parent).as_posix()
    row = dict(path=str(path), bytes=len(data), sha256=sha(data))
    if snapshot:
        target = BASE / 'before' / relative
        target.parent.mkdir(parents=True, exist_ok=True)
        assert not target.exists()
        target.write_bytes(data)
        row['snapshot'] = target.relative_to(BASE).as_posix()
    pins.append(row)
    return data


PKG = 'target/java/com/hozonauto/netahome/dockcard/media/sources/'
core = ['NetaControls.java', 'NetaControlState.java', 'NetaControlDiagnostics.java']
shared = ['BrowserSession.java', 'SourceRuntime.java', 'SourceCard.java', 'SelectionGuard.java',
          'SourceAvailability.java', 'SourceCatalog.java']
source_bytes = {PKG + name: pin(ROOT / PKG / name, True) for name in core + shared}
for rel in ['scripts/neta_control_export.py', 'scripts/offline_music_export.py',
            'docs/吒友爱听对外广播接口 (1).md',
            'patches/v225-mainline-integration-20261115/ACCEPTANCE-STATUS.md',
            'patches/v225-existing-behavior-evidence-20261115/ACCEPTANCE.md',
            'docs/media-v225-local-release.md', 'metadata/local-tools.json',
            'scripts/smali_static_checks.py', 'scripts/snapshot_log_methods.py',
            'scripts/verify_release.py', 'scripts/release_contract.py']:
    pin(ROOT / rel)
pin(SUPPORT / 'platform_abi.py')
pin(ROOT / '.tools/app-enhance/scripts/aep_runtime.py')
for rel in ['spec.md', 'map.md', 'tickets/10-lyrics-migration.md',
            'tickets/selected-source-observation-20261112.md']:
    pin(ROOT.parent / 'specs/enhancement-roadmap' / rel)
host_base = 'target/decoded/smali_classes3/com/hozonauto/netahome/dockcard/media/'
for name in ['DockCardMediaHolder.smali', 'DockCardMediaHolder$5.smali']:
    pin(ROOT / host_base / name)
for name in ['list', 'cycle_loop', 'single_loop', 'random_loop', 'collect', 'uncollect']:
    pin(ROOT / ('target/decoded/res/drawable/dock_card_button_' + name + '.xml'))
pin(ROOT / 'target/decoded/res/layout/dock_card_media_play_panel.xml')

head = subprocess.run(['git', 'rev-parse', 'HEAD'], cwd=ROOT, capture_output=True, check=True,
                      creationflags=subprocess.CREATE_NO_WINDOW).stdout.decode().strip()
OLD = ROOT / 'patches/neta-mode-favorite-v223-fusion-20261113'
original_review = []
for name in core:
    path = OLD / 'candidate' / PKG / name
    original = pin(path)
    assert source_bytes[PKG + name] == original, name + ' differs from reviewed V223 core'
    original_review.append(dict(path=PKG + name, byteEqualToReviewedV223=True,
                                sha256=sha(original)))
old_export = pin(OLD / 'candidate/scripts/neta_control_export.py')
assert old_export == (ROOT / 'scripts/neta_control_export.py').read_bytes()
original_review.append(dict(path='scripts/neta_control_export.py', byteEqualToReviewedV223=True,
                            sha256=sha(old_export)))
scanner = ROOT / 'patches/neta-mode-favorite-adaptation-20261112/make_method_patches.py'
node = next(n for n in ast.parse(pin(scanner)).body if isinstance(n, ast.FunctionDef) and n.name == 'method')
namespace = dict(re=re)
exec(compile(ast.Module(body=[node], type_ignores=[]), str(scanner), 'exec'), namespace)
method = namespace['method']
method_headers = {
    'BrowserSession.java': ['private void attach(MediaController next)', 'void close()',
                            'boolean netaClick(boolean favorite)', 'NetaControlState netaState()'],
    'SourceRuntime.java': ['private static void render()', 'public static boolean handleClick(Object owner, View view)',
                           'static void refreshNetaControls(SelectionGuard.Stamp observed)'],
    'SourceCard.java': ['void prepareOem()', 'void netaControls(SourceCatalog.Entry entry, NetaControlState state)',
                        'private void netaButton(String id, String icon, String description, boolean enabled)']}
shared_comparison = []
for name, headers in method_headers.items():
    previous = pin(OLD / 'candidate' / PKG / name).decode('utf-8').replace('\r\n', '\n')
    current = source_bytes[PKG + name].decode('utf-8').replace('\r\n', '\n')
    for header in headers:
        a, b = method(previous, header), method(current, header)
        shared_comparison.append(dict(path=PKG + name, header=header, normalizedByteEqual=a == b,
                                      reviewedSha256=sha(a.encode()), currentSha256=sha(b.encode())))

SOURCE = ROOT / 'patches/neta-mode-favorite-adaptation-20261112'
matrix = json.loads(pin(SOURCE / 'evidence-final-r4/STATIC-V009-MATRIX.json'))
protocol_methods = []
for row in matrix['methods']:
    data = pin(SOURCE / row['path'])
    owner, methods = parse_methods(data)
    observed = methods[row['method']]
    assert sha(data) == row['classSha256'] and owner == row['owner']
    assert sha(observed['text'].encode()) == row['methodSha256']
    assert (observed['start_line'], observed['end_line']) == (row['startLine'], row['endLine'])
    protocol_methods.append(dict(purpose=row['purpose'], path=row['path'], method=row['method'],
                                 methodSha256=row['methodSha256']))
apk = SOURCE / 'static-v009/io.neta.music-0.0.9.apk'
assert file_sha(apk) == matrix['apkSha256']

generation_path = ROOT / '.work/feature-generation-ka_x46ao/report.json'
generation_data = pin(generation_path)
assert sha(generation_data) == '974eae827d59f789f7bcf9c391d9b2444b3df4573aa54fbace7c23518c3f843f'
generation = json.loads(generation_data)
assert generation['status'] == 'passed' and generation['installed'] and generation['inputsUnchanged']
assert not generation['stubInDex']
all_sources_current = all(file_sha(ROOT / row['path']) == row['sha256'] for row in generation['sources'])
assert all_sources_current
validation_base = ROOT / 'patches/v225-mainline-integration-20261115/validation-candidate'
validation = json.loads(pin(validation_base / 'REPORT.json'))
assert validation['status'] == 'passed' and validation['strictDebugOnlyReadbackEqual']
assert validation['sourceGenerationSha256'] == sha(generation_data)
assert all(row['exitCode'] == 0 for row in generation['commands'] + validation['commands'])
assert file_sha(validation_base / 'candidate-host.dex') == validation['assembledDexSha256']

# Reuse existing generated/readback artifacts; no full generation, compilation or APK build.
chosen = {}
for row in generation['generated']:
    if '/sources/NetaControl' in row['class'] or row['class'].removesuffix(';').endswith(
            ('/sources/BrowserSession', '/sources/SourceRuntime', '/sources/SourceCard')):
        p = ROOT / row['path']
        assert file_sha(p) == row['sha256'] == file_sha(ROOT / row['generatedPath'])
        chosen[row['class']] = p
assert len(chosen) >= 10
definitions = {}
host_pins = []
for path in (ROOT / 'target/decoded').glob('smali*/**/*.smali'):
    data = path.read_bytes()
    item = definition(data)
    assert item['owner'] not in definitions, item['owner']
    definitions[item['owner']] = item
    host_pins.append(dict(path=path.relative_to(ROOT).as_posix(), sha256=sha(data)))
actual_hosts = len(definitions)
cfg = json.loads((ROOT / 'metadata/local-tools.json').read_bytes())
android = Path(cfg['androidJar'])
assert file_sha(android) == generation['tools']['android']['sha256']
sdk_count = 0
with zipfile.ZipFile(android) as archive:
    for name in archive.namelist():
        if name.endswith('.class'):
            item = contract(archive.read(name))
            assert item['owner'] not in definitions
            definitions[item['owner']] = item
            sdk_count += 1
abi = check(definitions, {owner: None for owner in chosen})
assert not abi['errors'] and not abi['unresolvedInheritedMembers'], 'actual SDK/host ABI failed'

canonical_path = ROOT / 'scripts/verify_release.py'
nodes = [n for n in ast.parse(canonical_path.read_bytes()).body
         if isinstance(n, ast.FunctionDef) and n.name in ['canonical_class', 'normalized']
         or isinstance(n, ast.Assign) and any(isinstance(t, ast.Name) and t.id in
             ['_const4_literal', '_const16_literal'] for t in n.targets)]
assert len(nodes) == 4
namespace = dict(re=re, parse_methods=parse_methods, outside_methods=outside_methods,
                 _historical_normalized=lambda text, signature: (canonical_smali(text), None))
exec(compile(ast.Module(body=nodes, type_ignores=[]), str(canonical_path), 'exec'), namespace)
canonical = lambda data: namespace['canonical_class'](data, namespace['normalized'], canonical_smali)
readbacks = []
for owner, path in sorted(chosen.items()):
    back = validation_base / 'readback' / (owner[1:-1] + '.smali')
    assert canonical(path.read_bytes()) == canonical(back.read_bytes()), owner
    readbacks.append(dict(owner=owner, productionSha256=file_sha(path),
                          readback=str(back.relative_to(ROOT)), readbackSha256=file_sha(back),
                          strictCanonicalEqual=True))
assert all(file_sha(ROOT / row['path']) == row['sha256'] for row in host_pins)
assert all(file_sha(Path(row['path'])) == row['sha256'] for row in pins)
save('INPUTS.json', dict(schema='neta-control-static-inputs-v1', head=head, files=pins))
save('SDK-ACTUAL-HOST-ABI.json', abi)
save('READBACK-RECHECK.json', readbacks)
save('REVIEWED-COMPARISON.json', dict(coreAndExporter=original_review, sharedMethods=shared_comparison,
                                    sourceProtocolMethods=protocol_methods))
result = dict(schema='neta-control-static-recheck-v1', date='2026-11-15', timezone='Asia/Shanghai',
              head=head, status='passed-static-recheck-only',
              coreAndExporterByteEqual=len(original_review), sharedMethodsCompared=len(shared_comparison),
              sharedMethodDifferences=[row for row in shared_comparison if not row['normalizedByteEqual']],
              sourceApk=dict(path=str(apk), sha256=matrix['apkSha256'], versionName='0.0.9', versionCode=9,
                             methodsRechecked=len(protocol_methods), current0010Acquired=False),
              productionGeneration=dict(path=str(generation_path), sha256=sha(generation_data),
                                        sourceFilesRehashed=len(generation['sources']), allSourcesCurrent=all_sources_current),
              actualHostDefinitions=actual_hosts, sdkDefinitions=sdk_count, selectedClasses=len(chosen),
              abiErrors=len(abi['errors']), unresolvedInheritedMembers=len(abi['unresolvedInheritedMembers']),
              abiCounts=abi['counts'], existingStrictReadbackFilesCompared=len(readbacks),
              allExistingStrictReadbackEqual=True, freshSdkActualHostAbiExecuted=True,
              freshCompilerExecuted=False, freshD8Executed=False, freshAssemblyExecuted=False,
              freshDexDisassemblyExecuted=False, productionChanged=False, gitOrIndexChanged=False,
              deviceOperations=0, connectionRetries=0, unitTestsRun=False, applicationSimulation=False,
              fabricatedSamples=0, fullBuildExecuted=False, runtimeVerified=False,
              decision='No confirmed violation of the approved event-driven control contract; no production patch.',
              residual='Control-only metadata changes are outside delegated passive comparison; runtime cause remains unproved.')
save('STATIC-RECHECK.json', result)
print(json.dumps(result, ensure_ascii=False), flush=True)
