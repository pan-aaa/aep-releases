"""Read/index real source and signed-package artifacts; never run application inputs.

Reuses the release canonical comparison functions without invoking the build driver.
Writes only this task directory. No unit tests, playback samples or device actions.
"""
import ast
import hashlib
import json
from pathlib import Path
import re
import sys
import zipfile

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[1]
assert HERE.name == 'v225-car2-scroll-closure-chat-20261115'
assert Path(sys.executable).resolve() == Path('E:/WorkBuddy/resources/vendor/python/python.exe').resolve()
assert not sys.flags.optimize
sys.dont_write_bytecode = True
sys.path.insert(0, str(ROOT / 'scripts'))
sys.path.insert(0, str(ROOT / '.tools/app-enhance/scripts'))
from snapshot_log_methods import parse_methods
from release_contract import outside_methods
from aep_runtime import canonical_smali

MEDIA = Path('com/hozonauto/netahome/dockcard/media')
CURRENT = ROOT / 'target/java' / MEDIA
R2 = ROOT / 'patches/car2-lyric-gap-implementation-20261112-r2'
RELEASE = ROOT / '.work/release-20261115T191637549'
SIGNED = RELEASE / 'final-extracted/classes3' / MEDIA
DECODED = ROOT / 'target/decoded/smali_classes3' / MEDIA
APK = ROOT / 'out/multiwindow-05.33.33-20261115-191709351.apk'
inputs = {}


def pin(path):
    data = path.read_bytes()
    key = path.relative_to(ROOT).as_posix() if path.is_relative_to(ROOT) else str(path)
    inputs[key] = dict(bytes=len(data), sha256=hashlib.sha256(data).hexdigest())
    return data


def load(path):
    return json.loads(pin(path).decode('utf-8'))


def existing_function(path, name, namespace):
    source = pin(path).decode('utf-8')
    node = next(n for n in ast.parse(source).body if isinstance(n, ast.FunctionDef) and n.name == name)
    exec(compile(ast.Module(body=[node], type_ignores=[]), str(path), 'exec'), namespace)
    return namespace[name]


def write(name, value):
    (HERE / name).write_text(json.dumps(value, ensure_ascii=False, indent=2) + '\n', encoding='utf-8')


# Use only existing pure comparison helpers, not top-level build/release execution.
namespace = dict(re=re, parse_methods=parse_methods, outside_methods=outside_methods,
                 canonical_smali=canonical_smali)
baseline = load(ROOT / 'metadata/build-baseline.json')
historical_node = next(n for n in ast.parse(baseline['normalizedSource']).body
                       if isinstance(n, ast.FunctionDef) and n.name == 'normalized')
exec(compile(ast.Module(body=[historical_node], type_ignores=[]), '<existing-baseline-normalized>', 'exec'), namespace)
namespace['_historical_normalized'] = namespace['normalized']
namespace['_const4_literal'] = re.compile(r'^(const/4 [vp][0-9]+, )(-?(?:0x[0-9a-fA-F]+|0|[1-9][0-9]*))$')
namespace['_const16_literal'] = re.compile(r'^(const/16 [vp][0-9]+, )(-?(?:0x[0-9a-fA-F]+|0|[1-9][0-9]*))$')
normalized = existing_function(ROOT / 'scripts/verify_release.py', 'normalized', namespace)
canonical_class = existing_function(ROOT / 'scripts/verify_release.py', 'canonical_class', namespace)
java_body = existing_function(R2 / 'verify_pause_path.py', 'body', dict(re=re))
pin(ROOT / 'scripts/snapshot_log_methods.py')
pin(ROOT / 'scripts/release_contract.py')
pin(ROOT / '.tools/app-enhance/scripts/aep_runtime.py')

source_comparisons = []
for stem in ['LyricDocument', 'LyricFrame', 'LyricHost', 'McLyricEngine', 'SmallLyricView']:
    actual = pin(CURRENT / (stem + '.java'))
    previous = pin(R2 / 'java' / MEDIA / (stem + '.java'))
    assert actual == previous, stem
    source_comparisons.append(dict(source=stem + '.java', r2BytesEqual=True))

method_comparisons = []
for stem, methods in {
    'ExternalLyrics': ['validState', 'position', 'present', 'frameDrawn'],
    'OfflineMusicDiagnostics': ['lyricFrame'],
}.items():
    actual = pin(CURRENT / (stem + '.java')).decode('utf-8')
    previous = pin(R2 / 'java' / MEDIA / (stem + '.java')).decode('utf-8')
    for method in methods:
        a, b = java_body(actual, method), java_body(previous, method)
        assert a == b, (stem, method)
        method_comparisons.append(dict(source=stem + '.java', method=method, r2MethodTextEqual=True,
                                       sha256=hashlib.sha256(a.encode()).hexdigest()))

external_actual = (CURRENT / 'ExternalLyrics.java').read_text('utf-8')
external_old = (R2 / 'java' / MEDIA / 'ExternalLyrics.java').read_text('utf-8')
for anchor, method in [('private static final class Request', 'close'),
                       ('private static final class Binding', 'cancel'),
                       ('private static final class Binding', 'close')]:
    a = java_body(external_actual[external_actual.index(anchor):], method)
    b = java_body(external_old[external_old.index(anchor):], method)
    assert a == b, (anchor, method)
    method_comparisons.append(dict(source='ExternalLyrics.java', scope=anchor, method=method,
                                   r2MethodTextEqual=True, sha256=hashlib.sha256(a.encode()).hexdigest()))

final_report = load(RELEASE / 'final-verification.json')
assert final_report['exitCode'] == 0
assert final_report['sha256'] == '426ff64b4f2a937b48844d91c761a3cf6a0ad78c8a9ad96bd0359da7614b76b3'
assert hashlib.file_digest(APK.open('rb'), 'sha256').hexdigest() == final_report['sha256']
inputs[APK.relative_to(ROOT).as_posix()] = dict(bytes=APK.stat().st_size, sha256=final_report['sha256'])
signed_dex = []
with zipfile.ZipFile(APK) as archive:
    for record in final_report['allDexExtracted']:
        dex_name = record['dex']
        actual = archive.read(dex_name)
        saved = pin(RELEASE / 'final-extracted' / dex_name)
        assert actual == saved
        assert hashlib.sha256(actual).hexdigest() == record['sha256']
        signed_dex.append(dict(dex=dex_name, bytes=len(actual), sha256=record['sha256'],
                               existingExtractEqualsSignedBytes=True))

# Compare whole class definitions using the real release normalization. No fresh DEX generation.
class_comparisons = []
for stem in ['LyricDocument', 'LyricFrame', 'LyricHost', 'McLyricEngine', 'SmallLyricView',
             'ExternalLyrics', 'OfflineMusicDiagnostics']:
    names = sorted(p.name for p in DECODED.glob(stem + '*.smali')
                   if p.stem == stem or p.stem.startswith(stem + '$'))
    assert names
    for name in names:
        source = pin(DECODED / name)
        extracted = pin(SIGNED / name)
        a = canonical_class(source, normalized, canonical_smali)
        b = canonical_class(extracted, normalized, canonical_smali)
        assert a == b, name
        class_comparisons.append(dict(file=name, methods=len(a[2]),
                                     instructionsBranchesRegistersExceptionsAndFieldsMatch=True))

# Inventory every direct call into the engine from real production smali, with actual caller method.
engine = 'Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->'
overlay = 'Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->'
calls, draw_calls = [], []
host_method_counts = {}
for partition in sorted((ROOT / 'target/decoded').glob('smali*')):
    for path in partition.rglob('*.smali'):
        data = path.read_bytes()
        if engine.encode() not in data and overlay.encode() not in data:
            continue
        owner, methods = parse_methods(data)
        pin(path)
        for signature, method in methods.items():
            for offset, line in enumerate(method['text'].splitlines()):
                if not line.strip().startswith('invoke-'):
                    continue
                row = dict(file=path.relative_to(ROOT).as_posix(), owner=owner, method=signature,
                           line=method['start_line'] + offset, call=line.strip())
                if engine in line:
                    calls.append(row)
                if overlay in line:
                    draw_calls.append(row)
                if engine + 'afterHostUpdate' in line:
                    host_method_counts[signature] = host_method_counts.get(signature, 0) + 1

assert any(engine + 'bind(' in row['call'] and 'DockCardMediaHolder;' in row['owner'] for row in calls)
assert any(engine + 'queueNativeLyric(' in row['call'] for row in calls)
assert any(engine + 'onSeek(' in row['call'] for row in calls)
assert any(engine + 'onPlaybackState(' in row['call'] for row in calls)
assert any(engine + 'onProgress(' in row['call'] for row in calls)
set_frame = [row for row in draw_calls if overlay + 'setFrame(' in row['call']]
assert len(set_frame) == 1 and set_frame[0]['owner'].endswith('/LyricHost;')
caller_comparisons = []
for relative in sorted({row['file'] for row in calls + draw_calls}):
    path = ROOT / relative
    relative_smali = path.relative_to(ROOT / 'target/decoded')
    partition = {'smali': 'classes', 'smali_classes2': 'classes2', 'smali_classes3': 'classes3'}[relative_smali.parts[0]]
    extracted_path = RELEASE / 'final-extracted' / partition / Path(*relative_smali.parts[1:])
    actual = canonical_class(pin(path), normalized, canonical_smali)
    saved = canonical_class(pin(extracted_path), normalized, canonical_smali)
    assert actual == saved, relative
    caller_comparisons.append(dict(file=relative, methods=len(actual[2]),
                                    signedWholeClassEquivalent=True))

holder_path = DECODED / 'DockCardMediaHolder.smali'
_, holder_methods = parse_methods(pin(holder_path))
holder_exits = []
for name in ['onMusicCardSizeChanged', 'updateLyric', 'updateMediaView', 'updateProgress']:
    method = next(v for key, v in holder_methods.items() if key.startswith(name + '('))
    lines = method['text'].splitlines()
    for index, line in enumerate(lines):
        if line.strip().startswith('return'):
            holder_exits.append(dict(method=method['signature'], line=method['start_line'] + index,
                                     precedingContext=lines[max(0, index - 6):index + 1]))
write('HOST-ENTRY-INDEX.json', dict(engineCallSites=calls, smallViewCallSites=draw_calls,
                                     holderAfterHostUpdateMethods=host_method_counts,
                                     uniqueSetFrameCaller=set_frame, holderReturnContexts=holder_exits))

prior_validation = load(R2 / 'verification-final/REPORT.json')
integration = load(ROOT / 'patches/v225-mainline-integration-20261115/INTEGRATION-VERIFICATION.json')
prior_review = load(ROOT / 'patches/car2-gap-production-independent-review-20261113/RESULT.json')
pin(ROOT / 'scripts/lyric_frame_export.py')
pin(ROOT / 'scripts/capture_music_monitor.py')
pin(ROOT / 'scripts/export_lyric_health.py')
pin(ROOT / 'scripts/offline_music_export.py')
pin(HERE / 'audit_static.py')
write('INPUTS.json', dict(schemaVersion=1, date='2026-11-15', timezone='Asia/Shanghai', files=inputs))
write('RESULT.json', dict(
    status='completed-static-analysis-no-additional-proven-defect',
    scope='Both vehicles; continuous adjacent-line scroll, timed rest, seek, pause during transition',
    sourceComparisons=source_comparisons, r2PreservedMethodComparisons=method_comparisons,
    signedDex=signed_dex, signedClassComparisons=class_comparisons,
    signedCallerClassComparisons=caller_comparisons,
    directEngineCallSites=len(calls), smallViewCallSites=len(draw_calls),
    holderAfterHostUpdateMethods=host_method_counts,
    existingValidationReferences=dict(
        r2=dict(status=prior_validation['status'], javaSources=prior_validation['javaSources'],
                javaClasses=prior_validation['javaClasses'],
                actualHostDefinitionsRead=prior_validation['actualHostDefinitionsRead'],
                sdkDefinitions=prior_validation['sdkDefinitions'],
                strictExecutableReadbackEqual=prior_validation['strictExecutableReadbackEqual']),
        v225=dict(javaSources=integration['javaSources'], generatedClasses=integration['generatedClasses'],
                  actualHostDefinitions=integration['actualHostDefinitions'], sdkDefinitions=integration['sdkDefinitions']),
        productionReviewStatus=prior_review['status']),
    inputFiles=len(inputs), sourceChanges=0, productionWrites=0, deviceOperations=0,
    unitTestsRun=False, simulatedInputs=0, fullGenerationRepeated=False, fullApkBuildRun=False,
    sdkAbiOrAssemblyRerun=False, freshVerification='real bytes/hash/canonical comparison and call-site inventory only',
    additionalRuntimeDiagnosticsProposed=False, runtimeVerified=False, visualRuntimeVerified=False,
    boundary='Existing compile/SDK/ABI/readback receipts are reused through exact inputs; no new execution claim. '
             'Signed-package contents and static branches do not prove installed vehicle version or smooth pixels.'))
print(json.dumps(dict(status='completed-static-analysis-no-additional-proven-defect',
                      sourceFilesExactlyR2=len(source_comparisons), preservedMethods=len(method_comparisons),
                      signedClassesCompared=len(class_comparisons),
                      signedCallerClassesCompared=len(caller_comparisons), engineCallSites=len(calls),
                      holderAfterHostUpdateMethods=host_method_counts, inputFiles=len(inputs),
                      runtimeVerified=False), ensure_ascii=False))
