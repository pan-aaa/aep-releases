"""Compare actual signed V217/V218 APKs using the unique final verifier readback."""
from pathlib import Path
from datetime import datetime, timezone
import ast
import hashlib
import json
import os
import re
import subprocess
import sys
import zipfile

sys.dont_write_bytecode = True
ROOT = Path('E:/muwindown/HozonMultiWindow-app-enhance')
HERE = Path(__file__).resolve().parent
sys.path[:0] = [str(ROOT / 'scripts'), str(ROOT / '.tools/app-enhance/scripts')]
from aep_runtime import canonical_smali
from release_contract import outside_methods, load_normalizer
from snapshot_log_methods import parse_methods
from regenerate_logging import dex_types


def read(path):
    return json.loads(Path(path).read_bytes())


def sha(path):
    result = hashlib.sha256()
    with Path(path).open('rb') as stream:
        for block in iter(lambda: stream.read(1024 * 1024), b''):
            result.update(block)
    return result.hexdigest()


def save(name, value):
    with (HERE / name).open('x', encoding='utf-8', newline='\n') as stream:
        json.dump(value, stream, ensure_ascii=False, indent=2)
        stream.write('\n')


def at():
    return datetime.now(timezone.utc).isoformat()


assert Path.cwd().resolve() == ROOT.resolve() and not sys.flags.optimize
assert not (HERE / 'V217-DELTA.json').exists()
driver = read(HERE / 'DRIVER-RESULT.json')
assert driver['status'] == 'passed' and driver['fullBuildInvocations'] == 1
assert len(driver['newAudits']) == 1
audit = ROOT / '.work' / driver['newAudits'][0]
entry = read(audit / 'entry-result.json')
final = read(audit / 'final-verification.json')
assert entry['exitCode'] == entry['buildExitCode'] == entry['finalVerificationExitCode'] == final['exitCode'] == 0
assert final['independentStructureExitCode'] == 0
new_record_path = ROOT / 'out' / (entry['buildId'] + '.json')
new_record = read(new_record_path)
new = ROOT / 'out' / new_record['apk']
old_receipt_path = ROOT / 'patches/v217-health-follow-cover-retain-release-20261110/RELEASE-RECEIPT.json'
old_receipt = read(old_receipt_path)
old_record_path = ROOT / 'out' / (old_receipt['buildId'] + '.json')
old_record = read(old_record_path)
old = ROOT / 'out' / old_record['apk']
assert old_receipt['status'] == 'passed' and old_receipt['revision'] == 'V2.0.17'
for item in old_receipt['artifacts'] + final['artifacts']:
    path = ROOT / item['path']
    assert sha(path) == item['sha256'] and path.stat().st_size == item['size'], str(path)
assert sha(old) == old_record['sha256'] == '0a3ee23328cb69f65fd0c3fb18f7f12bc759c2d58374333200f8c98c6313b7f2'
assert sha(new) == new_record['sha256'] == final['sha256']
old_freeze_path = ROOT / 'patches/v217-mainline-integration-20261110/FREEZE.json'
new_freeze_path = ROOT / 'patches/v218-mainline-integration-20261110/FREEZE.json'
assert sha(old_freeze_path) == '08d81b0c724d14ca711b1e63cce2ec5baee2c74552e4d9f0993fec7e7245aef0'
assert sha(new_freeze_path) == 'd0b9a58e811bdd91a19fd81311bf9d1b54ed267bf1d992f88f528a11e28a0018'
old_inputs, new_inputs = read(old_freeze_path)['inputs'], read(new_freeze_path)['inputs']
source_deltas = [p for p in sorted(old_inputs.keys() | new_inputs.keys()) if old_inputs.get(p) != new_inputs.get(p)]
assert len(source_deltas) == 21 and not old_inputs.keys() - new_inputs.keys()
expected_changes, expected_additions = set(), set()
for relative in source_deltas:
    if relative.startswith('target/decoded/') and relative.endswith('.smali'):
        owner = parse_methods((ROOT / relative).read_bytes())[0]
        (expected_changes if relative in old_inputs else expected_additions).add(owner)

config = read(ROOT / 'metadata/local-tools.json')
baseline = read(ROOT / 'metadata/build-baseline.json')
verifier = ROOT / 'scripts/verify_release.py'
assert sha(verifier) == '44d8f281090081749cb5bf414e8e8180d588dbb9aeef4a4191ea714c6ea798e8'
normalizer = load_normalizer(baseline, canonical_smali)
node = next(n for n in ast.parse(verifier.read_bytes()).body
            if isinstance(n, ast.FunctionDef) and n.name == 'canonical_class')
namespace = dict(re=re, parse_methods=parse_methods, outside_methods=outside_methods)
exec(compile(ast.Module(body=[node], type_ignores=[]), 'pinned-final-class-canonicalizer', 'exec'), namespace)
canonical = namespace['canonical_class']
work = ROOT / '.work' / ('v218-v217-comparison-' + entry['buildId'])
work.mkdir()
environment = os.environ.copy()
environment.update(read(audit / 'invocation.json')['environment'])
for name in ['temp', 'home', 'java-home', 'cache']:
    (work / name).mkdir()
for name in ['TMP', 'TEMP', 'TMPDIR']:
    environment[name] = str(work / 'temp')
for name in ['HOME', 'USERPROFILE', 'ANDROID_USER_HOME', 'ANDROID_SDK_HOME']:
    environment[name] = str(work / 'home')
for name in ['XDG_CACHE_HOME', 'LOCALAPPDATA', 'APPDATA', 'PYTHONPYCACHEPREFIX']:
    environment[name] = str(work / 'cache')
environment['JAVA_TOOL_OPTIONS'] = ('-Djava.io.tmpdir=' + str(work / 'temp')
    + ' -Duser.home=' + str(work / 'java-home') + ' -Dfile.encoding=UTF-8 -XX:-UsePerfData')
for name in ['_JAVA_OPTIONS', 'JDK_JAVA_OPTIONS', 'CLASSPATH']:
    environment.pop(name, None)
helper = audit / 'final-extracted/dex-helper'
assert (helper / 'RuntimeDex.class').is_file()
helper_pin = sha(helper / 'RuntimeDex.class')
save('V217-COMPARISON-ENVIRONMENT.json', dict(work=work.relative_to(ROOT).as_posix(),
    sourceInvocationSha256=sha(audit / 'invocation.json'), javaToolOptions=environment['JAVA_TOOL_OPTIONS'],
    strictExistingDriver=str(helper), strictExistingDriverSha256=helper_pin,
    adaptedFrom='patches/v217-health-follow-cover-retain-release-20261110/compare_v216.py',
    compilerInvocations=0, featureRegeneration=False, fullBuildRerun=False))
commands = []


def disassemble(dex_path, output):
    argv = [str(Path(config['jdk']) / 'bin/java.exe'), '-cp',
            str(ROOT / config['apktoolJar']) + os.pathsep + str(helper),
            'RuntimeDex', str(dex_path), str(output)]
    started = at()
    result = subprocess.run(argv, cwd=ROOT, env=environment, capture_output=True)
    label = 'v217-dex-%02d' % len(commands)
    for stream, raw in [('stdout', result.stdout), ('stderr', result.stderr)]:
        with (HERE / (label + '.' + stream + '.log')).open('xb') as destination:
            destination.write(raw)
    row = dict(argv=argv, cwd=str(ROOT), startedAtUtc=started, endedAtUtc=at(), exitCode=result.returncode,
               stdoutSha256=hashlib.sha256(result.stdout).hexdigest(), stderrSha256=hashlib.sha256(result.stderr).hexdigest(),
               inputDexSha256=sha(dex_path), driverSha256=sha(helper / 'RuntimeDex.class'))
    save(label + '-result.json', row)
    commands.append(row)
    assert result.returncode == 0 and row['driverSha256'] == helper_pin
    text = result.stdout.decode('utf-8')
    count = re.search(r'^classes=(\d+)\s*$', text, re.M)
    assert count and 'error' not in text.lower() and 'exception' not in text.lower()
    owners, _ = dex_types(dex_path)
    actual = {parse_methods(p.read_bytes())[0] for p in output.rglob('*.smali')}
    assert actual == owners and len(actual) == int(count[1])
    return len(actual)


changed, preserved, dex_bindings, class_changes, additions = [], [], [], [], []
compared_existing = unchanged_dex_classes = 0
native = []
with zipfile.ZipFile(old) as left, zipfile.ZipFile(new) as right, zipfile.ZipFile(ROOT / 'input/original.apk') as stock:
    assert left.testzip() is None and right.testzip() is None
    assert len(left.namelist()) == len(set(left.namelist())) and len(right.namelist()) == len(set(right.namelist()))
    assert set(left.namelist()) == set(right.namelist())
    for name in sorted(left.namelist()):
        (preserved if left.read(name) == right.read(name) else changed).append(name)
    assert set(changed) == {'classes2.dex', 'classes3.dex', 'META-INF/APP-ENHA.RSA', 'META-INF/APP-ENHA.SF', 'META-INF/MANIFEST.MF'}, changed
    for name in sorted(n for n in right.namelist() if n.startswith('lib/') and n.endswith('.so')):
        raw = right.read(name)
        assert raw == left.read(name)
        stock_present = name in stock.namelist()
        assert not stock_present or raw == stock.read(name)
        native.append(dict(path=name, sha256=hashlib.sha256(raw).hexdigest(), v217Equal=True,
                           stockPresent=stock_present, stockEqual=True if stock_present else None))
    for dex in sorted(n for n in left.namelist() if re.fullmatch(r'classes\d*\.dex', n)):
        old_bytes, new_bytes = left.read(dex), right.read(dex)
        assert (audit / 'final-extracted' / dex).read_bytes() == new_bytes
        old_count = next(i['classes'] for i in old_record['runtime']['dex'] if i['dex'] == dex)
        new_count = next(i['classes'] for i in final['allDexExtracted'] if i['dex'] == dex)
        dex_bindings.append(dict(dex=dex, oldSha256=hashlib.sha256(old_bytes).hexdigest(),
                                 newSha256=hashlib.sha256(new_bytes).hexdigest(),
                                 oldClasses=old_count, newClasses=new_count, byteEqual=old_bytes == new_bytes))
        if old_bytes == new_bytes:
            assert old_count == new_count
            unchanged_dex_classes += old_count
            continue
        old_path = work / ('v217-' + dex)
        with old_path.open('xb') as stream:
            stream.write(old_bytes)
        output = work / ('v217-' + dex[:-4])
        count = disassemble(old_path, output)
        before, after = {}, {}
        for folder, index in [(output, before), (audit / 'final-extracted' / dex[:-4], after)]:
            for path in sorted(folder.rglob('*.smali')):
                item = canonical(path.read_bytes(), normalizer, canonical_smali)
                assert item[0] not in index
                index[item[0]] = item
        assert count == len(before) == old_count and len(after) == new_count
        assert not before.keys() - after.keys()
        additions += sorted(after.keys() - before.keys())
        for owner in sorted(before):
            compared_existing += 1
            if before[owner] != after[owner]:
                methods = sorted(k for k in before[owner][2].keys() | after[owner][2].keys()
                                 if before[owner][2].get(k) != after[owner][2].get(k))
                class_changes.append(dict(owner=owner, dex=dex, changedMethods=methods,
                                          fieldsOrClassMetadataChanged=before[owner][1] != after[owner][1]))
assert {row['owner'] for row in class_changes} <= expected_changes
assert set(additions) == expected_additions
existing_count = sum(i['classes'] for i in old_record['runtime']['dex'])
assert compared_existing + unchanged_dex_classes == existing_count == 11237
stable = {}
for key in ['target', 'originalApkSha256']:
    assert old_record[key] == new_record[key]
    stable[key] = new_record[key]
for key in ['authorKeyFingerprint', 'enhancementId', 'activationMode', 'authorProfileSha256',
            'platformPublicKeySha256', 'platformConfigSha256']:
    assert old_record['aep'][key] == new_record['aep'][key]
    stable[key] = new_record['aep'][key]
assert old_record['runtime']['signature']['certificateSha256'] == new_record['runtime']['signature']['certificateSha256']
stable['certificateSha256'] = new_record['runtime']['signature']['certificateSha256']
report = dict(status='passed', checkedAtUtc=at(), baselineRevision='V2.0.17', revision='V2.0.18',
              oldApk=old.relative_to(ROOT).as_posix(), oldSha256=sha(old), newApk=new.relative_to(ROOT).as_posix(),
              newSha256=sha(new), oldReleaseReceiptSha256=sha(old_receipt_path),
              newFinalVerificationSha256=sha(audit / 'final-verification.json'),
              work=work.relative_to(ROOT).as_posix(), sourceInputChanges=source_deltas,
              sourceInputChangeCount=len(source_deltas), sourceClassesWithByteChanges=sorted(expected_changes),
              sourceClassAdditions=sorted(expected_additions), archiveChangedEntries=changed,
              archivePreservedEntryCount=len(preserved), resourcesManifestAndNativePreserved=True,
              nativeLibraryCount=len(native), native=native, dexBindings=dex_bindings,
              existingClassCount=existing_count, existingClassesInUnchangedDex=unchanged_dex_classes,
              freshlyComparedExistingClasses=compared_existing, changedClasses=class_changes,
              addedClasses=additions, semanticUnchangedExistingClasses=existing_count-len(class_changes),
              stableIdentityAndCompatibility=stable, pinnedVerifierSha256=sha(verifier), toolCommands=commands,
              compilerInvocations=0, fullBuildInvocations=1, runtimeVerified=False, deviceDeployed=False,
              remotelyPublished=False,
              scope='Actual signed APK entry comparison; changed V217 DEX freshly decoded using original strict driver; V218 bound to unique final verifier extracted DEX. No runtime or pixel claim.')
save('V217-DELTA.json', report)
save('FINAL-PACKAGE-FACTS.json', dict(status='passed', archiveChangedEntries=changed,
    resourceEntriesUnchanged=True, manifestUnchanged=True, native=native, dex=final['allDexExtracted'],
    entryVerificationExitCode=0, sourceClassCount=len(final['comparisons']),
    featureClasses=len(final['finalFeatureClasses']), staticErrors=len(final['finalFeatureStaticChecks']['errors']),
    runtimeVerified=False))
print(json.dumps(dict(status='passed', sourceInputChanges=len(source_deltas),
    changedExistingClasses=len(class_changes), addedClasses=len(additions),
    semanticUnchangedExistingClasses=existing_count-len(class_changes), archiveChangedEntries=changed), ensure_ascii=False))
