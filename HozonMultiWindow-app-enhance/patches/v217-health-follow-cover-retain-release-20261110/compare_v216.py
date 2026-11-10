"""Supplement the unique release verifier with an actual signed V216/V217 comparison."""
from pathlib import Path
from datetime import datetime
from types import SimpleNamespace
import ast
import hashlib
import json
import os
import re
import subprocess
import sys

ROOT = Path('E:/muwindown/HozonMultiWindow-app-enhance')
HERE = Path(__file__).resolve().parent
source_script = ROOT / '.work/v216-health-builder-20261110-r1/compare_v215.py'
assert Path.cwd() == ROOT and not sys.flags.optimize
sys.path[:0] = [str(ROOT / 'scripts'), str(ROOT / '.tools/app-enhance/scripts')]
import aep_runtime
from aep_runtime import canonical_smali, DexTools
from release_contract import outside_methods, load_normalizer
from snapshot_log_methods import parse_methods


def read(path):
    return json.loads(path.read_bytes())


def sha(path):
    digest = hashlib.sha256()
    with path.open('rb') as stream:
        for block in iter(lambda: stream.read(1024 * 1024), b''):
            digest.update(block)
    return digest.hexdigest()


def save(name, data):
    with (HERE / name).open('x', encoding='utf-8') as stream:
        json.dump(data, stream, ensure_ascii=False, indent=2)
        stream.write('\n')


def at():
    return datetime.now().astimezone().isoformat(timespec='milliseconds')


driver = read(HERE / 'driver-result.json')
assert driver['status'] == 'passed' and driver['fullBuildInvocations'] == 1
assert len(driver['newAudits']) == 1
audit = ROOT / '.work' / driver['newAudits'][0]
entry = read(audit / 'entry-result.json')
final = read(audit / 'final-verification.json')
assert entry['exitCode'] == final['exitCode'] == 0
assert entry['buildExitCode'] == entry['finalVerificationExitCode'] == 0
assert final['independentStructureExitCode'] == 0
new = ROOT / 'out' / (entry['buildId'] + '.apk')
old_receipt = read(ROOT / 'patches/v216-health-release-20261110-r1/RELEASE-RECEIPT.json')
old = ROOT / 'out/multiwindow-05.33.33-20261110-104404634.apk'
old_record_path = old.with_suffix('.json')
new_record_path = new.with_suffix('.json')
old_record, new_record = read(old_record_path), read(new_record_path)
for item in old_receipt['artifacts']:
    path = ROOT / item['path']
    assert path.stat().st_size == item['size'] and sha(path) == item['sha256'], str(path)
for item in final['artifacts']:
    path = Path(item['path'])
    assert path.stat().st_size == item['size'] and sha(path) == item['sha256'], str(path)
assert sha(old) == old_record['sha256'] == 'c5597a6eda441f7445f4538eafde816c0dd4f3d2182da65dfdac67f457255e0f'
assert sha(new) == new_record['sha256'] == final['sha256']
old_freeze_path = ROOT / 'patches/lyrics-health-r7-next-20261110/FREEZE.json'
new_freeze_path = ROOT / 'patches/v217-mainline-integration-20261110/FREEZE.json'
assert sha(old_freeze_path) == '93452d3a84be01f8b9a59551376cad653bd20954a738ca74be16a0c352b17520'
assert sha(new_freeze_path) == '08d81b0c724d14ca711b1e63cce2ec5baee2c74552e4d9f0993fec7e7245aef0'
old_inputs, new_inputs = read(old_freeze_path)['inputs'], read(new_freeze_path)['inputs']
source_deltas = [p for p in sorted(old_inputs.keys() | new_inputs.keys()) if old_inputs.get(p) != new_inputs.get(p)]
assert len(source_deltas) == 75
expected_changes, expected_additions = set(), set()
for relative in source_deltas:
    if relative.startswith('target/decoded/') and relative.endswith('.smali'):
        owner = parse_methods((ROOT / relative).read_bytes())[0]
        (expected_changes if relative in old_inputs else expected_additions).add(owner)

config = read(ROOT / 'metadata/local-tools.json')
baseline = read(ROOT / 'metadata/build-baseline.json')
assert sha(ROOT / 'scripts/verify_release.py') == '44d8f281090081749cb5bf414e8e8180d588dbb9aeef4a4191ea714c6ea798e8'
normalizer = load_normalizer(baseline, canonical_smali)
node = next(n for n in ast.parse((ROOT / 'scripts/verify_release.py').read_bytes()).body
            if isinstance(n, ast.FunctionDef) and n.name == 'canonical_class')
namespace = dict(re=re, parse_methods=parse_methods, outside_methods=outside_methods)
exec(compile(ast.Module(body=[node], type_ignores=[]), 'pinned-final-class-canonicalizer', 'exec'), namespace)
canonical = namespace['canonical_class']
work = HERE / 'v216-comparison'
work.mkdir()
commands = []
environment = os.environ.copy()
environment.update(read(audit / 'invocation.json')['environment'])
for name in ('temp', 'home', 'java-home', 'cache'):
    (work / name).mkdir()
for name in ('TMP', 'TEMP', 'TMPDIR'):
    environment[name] = str(work / 'temp')
for name in ('HOME', 'USERPROFILE', 'ANDROID_USER_HOME', 'ANDROID_SDK_HOME'):
    environment[name] = str(work / 'home')
for name in ('XDG_CACHE_HOME', 'LOCALAPPDATA', 'APPDATA', 'PYTHONPYCACHEPREFIX'):
    environment[name] = str(work / 'cache')
environment['JAVA_TOOL_OPTIONS'] = ('-Djava.io.tmpdir=' + str(work / 'temp')
                                  + ' -Duser.home=' + str(work / 'java-home')
                                  + ' -Dfile.encoding=UTF-8 -XX:-UsePerfData')
for name in ('_JAVA_OPTIONS', 'JDK_JAVA_OPTIONS', 'CLASSPATH'):
    environment.pop(name, None)
save('v216-comparison-environment.json', dict(
    sourceInvocation=str(audit / 'invocation.json'),
    sourceInvocationSha256=sha(audit / 'invocation.json'),
    javaToolOptions=environment['JAVA_TOOL_OPTIONS'],
    adaptedFrom=str(source_script), adaptationRecord='PROCESS-ADAPTATION.json',
    productionInputsChanged=False, releaseRebuilt=False))


def recorded_run(*args):
    command = [str(arg) for arg in args]
    started = at()
    result = subprocess.run(command, cwd=ROOT, env=environment, stdout=subprocess.PIPE, stderr=subprocess.STDOUT)
    log = work / ('command-%02d.log' % len(commands))
    log.write_bytes(result.stdout)
    commands.append(dict(command=command, startedAt=started, endedAt=at(), exitCode=result.returncode,
                         output=str(log), outputSha256=sha(log)))
    save('v216-comparison-command-%02d.json' % (len(commands) - 1), commands[-1])
    if result.returncode:
        raise RuntimeError('Supplemental DEX command failed; retained output: ' + str(log))
    return result.stdout.decode('utf-8', errors='replace')


aep_runtime.run = recorded_run
import zipfile
changed, preserved, dex_bindings, class_changes, additions = [], [], [], [], []
compared_existing = unchanged_dex_classes = 0
with zipfile.ZipFile(old) as left, zipfile.ZipFile(new) as right:
    assert left.testzip() is None and right.testzip() is None
    assert len(left.namelist()) == len(set(left.namelist()))
    assert len(right.namelist()) == len(set(right.namelist()))
    assert set(left.namelist()) == set(right.namelist())
    for name in sorted(left.namelist()):
        (preserved if left.read(name) == right.read(name) else changed).append(name)
    assert set(changed) == {'classes2.dex', 'classes3.dex', 'META-INF/APP-ENHA.RSA', 'META-INF/APP-ENHA.SF', 'META-INF/MANIFEST.MF'}, changed
    tools = DexTools(SimpleNamespace(java=Path(config['jdk']) / 'bin/java.exe',
                                    javac=Path(config['jdk']) / 'bin/javac.exe',
                                    apktool_jar=ROOT / config['apktoolJar']), work)
    for dex in sorted(n for n in left.namelist() if re.fullmatch(r'classes\d*\.dex', n)):
        old_bytes, new_bytes = left.read(dex), right.read(dex)
        final_dex = audit / 'final-extracted' / dex
        assert final_dex.read_bytes() == new_bytes
        old_count = next(i['classes'] for i in old_record['runtime']['dex'] if i['dex'] == dex)
        new_count = next(i['classes'] for i in final['allDexExtracted'] if i['dex'] == dex)
        binding = dict(dex=dex, oldSha256=hashlib.sha256(old_bytes).hexdigest(),
                       newSha256=hashlib.sha256(new_bytes).hexdigest(),
                       oldClasses=old_count, newClasses=new_count, byteEqual=old_bytes == new_bytes)
        dex_bindings.append(binding)
        if old_bytes == new_bytes:
            assert old_count == new_count
            unchanged_dex_classes += old_count
            continue
        dex_path = work / ('v216-' + dex)
        dex_path.write_bytes(old_bytes)
        output = work / ('v216-' + dex[:-4])
        count = tools.disassemble(dex_path, output)
        before, after = {}, {}
        for folder, index in ((output, before), (audit / 'final-extracted' / dex[:-4], after)):
            for path in sorted(folder.rglob('*.smali')):
                item = canonical(path.read_bytes(), normalizer, canonical_smali)
                assert item[0] not in index
                index[item[0]] = item
        assert count == len(before) == old_count and len(after) == new_count
        assert not before.keys() - after.keys(), 'Existing final classes removed'
        additions += sorted(after.keys() - before.keys())
        for owner in sorted(before):
            compared_existing += 1
            if before[owner] != after[owner]:
                old_methods, new_methods = before[owner][2], after[owner][2]
                methods = sorted(k for k in old_methods.keys() | new_methods.keys() if old_methods.get(k) != new_methods.get(k))
                class_changes.append(dict(owner=owner, dex=dex, changedMethods=methods,
                                          fieldsOrClassMetadataChanged=before[owner][1] != after[owner][1]))
assert {item['owner'] for item in class_changes} <= expected_changes
assert set(additions) == expected_additions
assert compared_existing + unchanged_dex_classes == sum(i['classes'] for i in old_record['runtime']['dex']) == 11207
assert len(expected_additions) == 30
stable = {}
for key in ('target', 'originalApkSha256'):
    assert old_record[key] == new_record[key]
    stable[key] = old_record[key]
for key in ('authorKeyFingerprint', 'enhancementId', 'activationMode', 'authorProfileSha256',
            'platformPublicKeySha256', 'platformConfigSha256'):
    assert old_record['aep'][key] == new_record['aep'][key]
    stable[key] = old_record['aep'][key]
assert old_record['runtime']['signature']['certificateSha256'] == new_record['runtime']['signature']['certificateSha256']
stable['certificateSha256'] = new_record['runtime']['signature']['certificateSha256']
report = dict(status='passed', at=at(), baselineRevision='V2.0.16', revision='V2.0.17',
              oldApk=str(old), oldSha256=sha(old), newApk=str(new), newSha256=sha(new),
              oldReleaseReceiptSha256=sha(ROOT / 'patches/v216-health-release-20261110-r1/RELEASE-RECEIPT.json'),
              newFinalVerificationSha256=sha(audit / 'final-verification.json'),
              sourceInputChanges=source_deltas, sourceInputChangeCount=len(source_deltas),
              sourceClassesWithByteChanges=sorted(expected_changes), sourceClassAdditions=sorted(expected_additions),
              archiveChangedEntries=changed, archivePreservedEntryCount=len(preserved),
              resourcesManifestAndNativePreserved=True, nativeLibraryCount=sum(n.startswith('lib/') and n.endswith('.so') for n in preserved),
              dexBindings=dex_bindings, existingClassCount=11207, existingClassesInUnchangedDex=unchanged_dex_classes,
              freshlyComparedExistingClasses=compared_existing, changedClasses=class_changes, addedClasses=additions,
              semanticUnchangedExistingClasses=11207 - len(class_changes), stableIdentityAndCompatibility=stable,
              pinnedVerifierSha256=sha(ROOT / 'scripts/verify_release.py'), toolCommands=commands,
              runtimeVerified=False, deviceDeployed=False, remotelyPublished=False,
              scope='Signed APK entry comparison. V216 changed DEX freshly disassembled with the same pinned API; V217 uses the unique final verifier readback, byte-bound to its signed DEX. Byte-identical DEX are retained without redundant disassembly. No runtime or pixel claim.')
save('V216-DELTA.json', report)
print(json.dumps({k:report[k] for k in ('status','oldSha256','newSha256','sourceInputChangeCount','archiveChangedEntries','nativeLibraryCount','existingClassCount','freshlyComparedExistingClasses','semanticUnchangedExistingClasses','addedClasses')}, ensure_ascii=False, indent=2))
