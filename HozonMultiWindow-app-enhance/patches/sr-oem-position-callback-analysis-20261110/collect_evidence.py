"""Read-only source/provenance inspection; writes only this exclusive directory.

Does not extract or disassemble target DEX, modify readers, or run Android code.
"""
from pathlib import Path
import hashlib
import importlib.util
import json
import re
import struct
import subprocess
import traceback
import zipfile
import zlib

ROOT = Path(__file__).resolve().parent
APP = ROOT.parents[1]
WORK = APP / '.work/car1-sr-framework-20261110T122639'
V216 = APP / 'patches/v216-sr-display-isolated-20261110'
DESKTOP = APP / 'patches/sr-desktop-clip-analysis-20261110'
EXPECTED = '30a861610bd63e3a38335a5be7e04d0ae12e0169059b31af68a19a7c5078516b'
JAVAP = Path('C:/Program Files/Microsoft/jdk-17.0.18.8-hotspot/bin/javap.exe')
LEGACY_JAR = APP / 'patches/strict-source-next-20261109/input/prior/input/v215/tools/apktool-2.12.1.jar'
INDEPENDENT_JAR = V216 / 'candidate/project/.tools/apktool/apktool-2.12.1.jar'


def sha(raw):
    return hashlib.sha256(raw).hexdigest()


def emit(name, data):
    dest = (ROOT / name).resolve()
    assert dest.is_relative_to(ROOT)
    dest.parent.mkdir(parents=True, exist_ok=True)
    if isinstance(data, bytes):
        dest.write_bytes(data)
    else:
        dest.write_text(json.dumps(data, ensure_ascii=False, indent=2) + '\n', encoding='utf-8')


pins = []


def pin(path, snapshot=None):
    path = Path(path).resolve()
    raw = path.read_bytes()
    row = dict(path=str(path), bytes=len(raw), sha256=sha(raw))
    if snapshot:
        emit(snapshot, raw)
        row['snapshot'] = snapshot
    pins.append(row)
    return raw


assert not (ROOT / 'SOURCE-PINS.json').exists(), 'Collect once; preserve original observations'
source_files = [
    ('collection-commands.json', WORK/'COMMANDS.json'),
    ('inspection-commands.json', WORK/'INSPECTION-COMMANDS.json'),
    ('framework-inspection.json', WORK/'FRAMEWORK-INSPECTION.json'),
    ('device-framework-sha256.txt', WORK/'framework-sha256-before.stdout.txt'),
    ('StaticDexSeams.java', WORK/'driver/StaticDexSeams.java'),
    ('framework-inspection-source.py.txt', APP/'patches/car1-sr-framework-readonly-20261110/inspect_framework.py'),
    ('framework-reception.json', APP/'patches/car1-sr-framework-readonly-20261110/RECEPTION.json'),
    ('SelectedDex.java', V216/'support/SelectedDex.java'),
    ('independent-wanted.txt', V216/'framework-supplement/wanted.txt'),
    ('independent-readback.receipt.json', V216/'framework-supplement/logs/independent-framework-surface-readback.receipt.json'),
    ('independent-readback.stdout.txt', V216/'framework-supplement/logs/independent-framework-surface-readback.stdout.txt'),
    ('independent-readback.stderr.txt', V216/'framework-supplement/logs/independent-framework-surface-readback.stderr.txt'),
    ('prior-source-pins.json', V216/'framework-supplement/SOURCE-PINS.json'),
    ('prior-framework-supplement.json', V216/'FRAMEWORK-SUPPLEMENT.json'),
    ('inspect_framework_dumps.py.txt', DESKTOP/'inspect_framework_dumps.py'),
    ('offline_dex_refs.py.txt', DESKTOP/'inputs/previous-stage/offline_dex_refs.py'),
    ('prior-integrity-failure.json', DESKTOP/'analysis/framework-dump-inspection-failure.json'),
    ('prior-v216-manifest.json', DESKTOP/'inputs/v216-reference/SHA256.json'),
    ('SurfaceView.smali', WORK/'classes3.dex-scan/smali/android/view/SurfaceView.smali'),
    ('prior-mechanism-report.md', APP/'patches/sr-position-recovery-analysis-20261110/REPORT.md'),
]
for name, path in source_files:
    pin(path, 'inputs/'+name)
for path in [WORK/'driver/StaticDexSeams.class', V216/'car1-static/driver/SelectedDex.class', JAVAP, LEGACY_JAR, INDEPENDENT_JAR]:
    pin(path)

# Full filename search ignores ignore-files and includes hidden directories. No traversal outside local evidence roots.
search_roots = [APP/'.work', APP/'patches']
argv = ['rg', '--files', '-uu', *map(str, search_roots), '-g', 'SurfaceView*', '-g', '*framework*.jar', '-g', '*Framework*.jar']
proc = subprocess.run(argv, capture_output=True)
assert proc.returncode == 0
emit('evidence/file-search.stdout.txt', proc.stdout)
emit('evidence/file-search.stderr.txt', proc.stderr)
paths = sorted({Path(s).resolve() for s in proc.stdout.decode('utf-8-sig').splitlines() if s.strip() and not Path(s).resolve().is_relative_to(ROOT)}, key=str)
targets = ['positionChanged(JIIII)V', 'positionLost(J)V']
inventory = []
for path in paths:
    raw = pin(path)
    row = dict(path=str(path), bytes=len(raw), sha256=sha(raw))
    if path.suffix in ['.smali', '.java', '.txt']:
        lines = raw.decode('utf-8-sig').splitlines()
        row['targetMethodDeclarationLines'] = [{'line':i, 'text':s} for i,s in enumerate(lines,1) if s.startswith('.method ') and any(t in s for t in targets)]
        row['declaredClass'] = next((s for s in lines if s.startswith('.class ')), None)
    inventory.append(row)
emit('evidence/file-search.json', dict(argv=argv, exitCode=proc.returncode, excludedOutputDirectory=str(ROOT), files=inventory,
    boundary='Filename inventory only. No claim about every unnamed binary, alternate archive, other disk, or future collection.'))

declarations = []
for name in ['methods.tsv', 'types.tsv']:
    path = WORK/'classes3.dex-scan'/name
    raw = pin(path)
    rows = [{'source':str(path), 'line':i, 'text':s} for i,s in enumerate(raw.decode('utf-8-sig').splitlines(),1) if 'Landroid/view/SurfaceView$1;' in s]
    declarations.extend(rows)
emit('evidence/callback-declarations.json', dict(rows=declarations, limitation='hasCode=true is a legacy reader observation, not emitted instructions or an independently strict-verified method body.'))

# Check archive and DEX headers as bytes only. Never change embedded signatures.
archives = []
for path in [WORK/'framework.jar', WORK/'framework-retry.jar', V216/'framework-supplement/inputs/framework-retry.jar']:
    raw = pin(path)
    row = dict(path=str(path), bytes=len(raw), sha256=sha(raw), zipReadable=zipfile.is_zipfile(path))
    archives.append(row)
    if path.name == 'framework-retry.jar':
        assert row['sha256'] == EXPECTED
emit('evidence/archive-inventory.json', archives)

reader_path = DESKTOP/'inputs/previous-stage/offline_dex_refs.py'
spec = importlib.util.spec_from_file_location('unchanged_strict_reader', reader_path)
reader = importlib.util.module_from_spec(spec)
spec.loader.exec_module(reader)
dex_rows = []
with zipfile.ZipFile(WORK/'framework-retry.jar') as archive:
    zip_rows = []
    for info in archive.infolist():
        zip_rows.append(dict(name=info.filename, bytes=info.file_size, compressedBytes=info.compress_size, crc32=f'{info.CRC:08x}', compression=info.compress_type))
        if not re.fullmatch(r'classes\d*\.dex', info.filename):
            continue
        raw = archive.read(info)
        row = dict(member=info.filename, bytes=len(raw), sha256=sha(raw), zipCrc32Valid=(zlib.crc32(raw)&0xffffffff)==info.CRC,
            magic=raw[:8].hex(), fileSizeHeader=struct.unpack_from('<I',raw,32)[0], headerSize=struct.unpack_from('<I',raw,36)[0],
            endianTag=f'{struct.unpack_from("<I",raw,40)[0]:08x}', adler32Stored=f'{struct.unpack_from("<I",raw,8)[0]:08x}',
            adler32Computed=f'{zlib.adler32(raw[12:])&0xffffffff:08x}', sha1Stored=raw[12:32].hex(), sha1Computed=hashlib.sha1(raw[32:]).hexdigest())
        row['adler32Valid'] = row['adler32Stored'] == row['adler32Computed']
        row['sha1SignatureValid'] = row['sha1Stored'] == row['sha1Computed']
        extracted = WORK/info.filename
        existing_raw = pin(extracted)
        row['existingExtraction'] = dict(path=str(extracted), byteEqual=existing_raw==raw, sha256=sha(existing_raw))
        assert existing_raw == raw
        if info.filename == 'classes3.dex':
            other = V216/'framework-supplement/classes3.dex'
            other_raw = pin(other)
            row['independentReadbackInput'] = dict(path=str(other), byteEqual=other_raw==raw, sha256=sha(other_raw))
            assert other_raw == raw
        try:
            reader.Dex(raw)
        except AssertionError:
            tb = traceback.format_exc()
            assert "assert raw[12:32] == hashlib.sha1(raw[32:]).digest()" in tb
            emit('evidence/strict-'+info.filename+'.failure.txt', tb.encode('utf-8'))
            row['unchangedStrictReader'] = dict(status='rejected-at-embedded-sha1-assertion', codeTablesRead=False, methodsDecoded=False,
                traceback='evidence/strict-'+info.filename+'.failure.txt')
        else:
            raise AssertionError('Unexpected strict acceptance; reassess evidence')
        dex_rows.append(row)
    emit('evidence/zip-directory.json', zip_rows)
emit('evidence/fresh-integrity-and-binding.json', dict(source=str(WORK/'framework-retry.jar'), sourceSha256=EXPECTED,
    originalReader=str(reader_path), originalReaderSha256=sha(reader_path.read_bytes()), dex=dex_rows,
    targetAndroidCodeExecuted=False, targetMethodsParsed=False, signaturesModified=False))

# Inspect host-side reader implementation, not target framework bytecode.
class_names = [
    'com.android.tools.smali.dexlib2.dexbacked.DexBackedDexFile',
    'com.android.tools.smali.dexlib2.util.DexUtil',
    'com.android.tools.smali.dexlib2.dexbacked.raw.HeaderItem',
]
jar_classes = []
for jar in [LEGACY_JAR, INDEPENDENT_JAR]:
    with zipfile.ZipFile(jar) as archive:
        jar_classes.append(dict(path=str(jar), classes=[dict(name=n, sha256=sha(archive.read(n))) for n in [s.replace('.','/')+'.class' for s in class_names]]))
emit('evidence/reader-class-bindings.json', jar_classes)
commands = []
for label, cp, classes in [
    ('dexlib-reader', str(LEGACY_JAR), class_names),
    ('legacy-driver', str(LEGACY_JAR)+';'+str(WORK/'driver'), ['StaticDexSeams']),
    ('independent-driver', str(INDEPENDENT_JAR)+';'+str(V216/'car1-static/driver'), ['SelectedDex']),
]:
    argv = [str(JAVAP), '-c', '-p', '-classpath', cp, *classes]
    proc = subprocess.run(argv, capture_output=True)
    emit('evidence/'+label+'.javap.txt', proc.stdout)
    emit('evidence/'+label+'.javap.stderr.txt', proc.stderr)
    commands.append(dict(label=label, argv=argv, exitCode=proc.returncode, stdout='evidence/'+label+'.javap.txt', stderr='evidence/'+label+'.javap.stderr.txt'))
    assert proc.returncode == 0
emit('evidence/reader-inspection-commands.json', commands)

# Emit existing outer method text with actual source line numbers; do not invent DEX offsets.
raw = (WORK/'classes3.dex-scan/smali/android/view/SurfaceView.smali').read_bytes()
lines = raw.decode('utf-8-sig').splitlines()
selected_names = ['<init>(Landroid/content/Context;Landroid/util/AttributeSet;IIZ)V', 'access$002(', 'access$100(', 'access$200(',
    'applySurfaceTransforms(', 'setParentSpaceRectangle(', 'requestUpdateSurfacePositionAndScale(', 'updateSurface(',
    'onDetachedFromWindow(', 'getSurfaceRenderPosition(']
methods = []
start = None
for index, line in enumerate(lines):
    if line.startswith('.method '):
        start = index
    if line == '.end method' and start is not None:
        declaration = lines[start]
        if any(name in declaration for name in selected_names):
            methods.append(dict(declaration=declaration, startLine=start+1, endLine=index+1, dexCodeOffset=None,
                lines=[dict(line=n+1, text=lines[n]) for n in range(start,index+1)]))
        start = None
emit('evidence/existing-outer-methods.json', dict(source=str(WORK/'classes3.dex-scan/smali/android/view/SurfaceView.smali'), sha256=sha(raw),
    authentication='Existing legacy disassembly bound by source hashes/commands; no independent strict DEX method verification.', methods=methods))
emit('SOURCE-PINS.json', dict(sources=pins))
print(json.dumps(dict(status='collected', sourcePins=len(pins), searchedFiles=len(inventory), dexMembers=len(dex_rows),
    strictSha1Failures=sum(not r['sha1SignatureValid'] for r in dex_rows), targetMethodsParsed=False)))
