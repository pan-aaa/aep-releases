"""Record the actual failed gate and bounded existing-output diagnostics only."""
from pathlib import Path
from datetime import datetime, timezone
import ast
import difflib
import hashlib
import json
import re
import subprocess
import sys
import os
import zipfile

sys.dont_write_bytecode = True
ROOT = Path('E:/muwindown/HozonMultiWindow-app-enhance')
HERE = Path(__file__).resolve().parent
sys.path[:0] = [str(ROOT / 'scripts'), str(ROOT / '.tools/app-enhance/scripts')]
from release_contract import load_normalizer
from aep_runtime import canonical_smali
from snapshot_log_methods import parse_methods
from regenerate_logging import dex_types


def sha(path):
    result = hashlib.sha256()
    with Path(path).open('rb') as stream:
        for block in iter(lambda: stream.read(1024 * 1024), b''):
            result.update(block)
    return result.hexdigest()


def read(path):
    return json.loads(Path(path).read_bytes())


def save(name, value):
    with (HERE / name).open('x', encoding='utf-8', newline='\n') as stream:
        json.dump(value, stream, ensure_ascii=False, indent=2)
        stream.write('\n')


assert Path.cwd().resolve() == ROOT.resolve() and not sys.flags.optimize
assert not (HERE / 'FAILURE-DIAGNOSIS.json').exists()
driver = read(HERE / 'DRIVER-RESULT.json')
assert driver['status'] == 'failed' and driver['fullBuildInvocations'] == 1
assert driver['releaseExitCode'] == 1 and driver['postcheckExitCode'] == 0
audit = ROOT / '.work' / driver['newAudits'][0]
entry = read(audit / 'entry-result.json')
assert entry['buildExitCode'] == 0 and entry['finalVerificationExitCode'] == 1
record_path = ROOT / 'out' / (entry['buildId'] + '.json')
record = read(record_path)
new = ROOT / 'out' / record['apk']
assert sha(new) == record['sha256'] and new.stat().st_size == record['filesize']
old_receipt_path = ROOT / 'patches/v217-health-follow-cover-retain-release-20261110/RELEASE-RECEIPT.json'
old_receipt = read(old_receipt_path)
old = ROOT / 'out' / (old_receipt['buildId'] + '.apk')
old_record = read(old.with_suffix('.json'))
assert sha(old) == old_record['sha256'] == '0a3ee23328cb69f65fd0c3fb18f7f12bc759c2d58374333200f8c98c6313b7f2'
baseline = read(ROOT / 'metadata/build-baseline.json')
normalizer = load_normalizer(baseline, canonical_smali)
source = ROOT / 'target/decoded/smali_classes2/com/hozonauto/multiwindow/map/nav/view/CardScrollLayout.smali'
final = audit / 'final-extracted/classes2/com/hozonauto/multiwindow/map/nav/view/CardScrollLayout.smali'
signature = 'sPositionRequest()V'
source_body = parse_methods(source.read_bytes())[1][signature]['text']
final_body = parse_methods(final.read_bytes())[1][signature]['text']
source_norm = normalizer(source_body, signature)[0]
final_norm = normalizer(final_body, signature)[0]
assert source_norm != final_norm
assert 'const/4 v0, 1' in source_norm and 'const/4 v0, 0x1' in final_norm
assert source_norm.replace('const/4 v0, 1\n', 'const/4 v0, 0x1\n', 1) == final_norm
assert 1 == int('0x1', 16)
for name, data in [('failure-source-method.smali', source_body), ('failure-final-method.smali', final_body),
                   ('failure-source-normalized.txt', source_norm), ('failure-final-normalized.txt', final_norm)]:
    with (HERE / name).open('x', encoding='utf-8', newline='\n') as stream:
        stream.write(data + '\n')
with (HERE / 'failure-normalized.diff').open('x', encoding='utf-8', newline='\n') as stream:
    stream.write(''.join(difflib.unified_diff(source_norm.splitlines(True), final_norm.splitlines(True),
        fromfile='frozen-source-normalized', tofile='actual-final-dex-normalized')))
selected = read(ROOT / 'patches/sr-position-observer-candidate-20261110-r2/INTEGRATION.json')['hosts']
selected_results = []
for host in selected:
    path = ROOT / 'target/decoded' / host['path']
    owner, methods = parse_methods(path.read_bytes())
    dex = 'classes2' if host['path'].startswith('smali_classes2/') else 'classes3'
    out = audit / 'final-extracted' / dex / (owner[1:-1] + '.smali')
    actual = parse_methods(out.read_bytes())[1]
    for sig in host['methods']:
        left = normalizer(methods[sig]['text'], sig)[0]
        right = normalizer(actual[sig]['text'], sig)[0]
        # Diagnostic-only classification of decimal const/4 v0 immediates.
        # This never changes the pinned gate or treats diagnostic equality as release approval.
        rewritten = re.sub(r'(?m)^(const/4 v0, )([0-9]+)$',
                           lambda m: m[1] + hex(int(m[2], 10)), left)
        selected_results.append(dict(owner=owner, signature=sig, originalGateEqual=left == right,
            exactDecimalConst4V0OnlyEquivalent=left != right and rewritten == right,
            sourceNormalizedSha256=hashlib.sha256(left.encode()).hexdigest(),
            finalNormalizedSha256=hashlib.sha256(right.encode()).hexdigest()))
changed, preserved, native, dexes = [], [], [], []
with zipfile.ZipFile(old) as left, zipfile.ZipFile(new) as right, zipfile.ZipFile(ROOT / 'input/original.apk') as stock:
    assert left.testzip() is None and right.testzip() is None
    assert set(left.namelist()) == set(right.namelist())
    for name in sorted(left.namelist()):
        (preserved if left.read(name) == right.read(name) else changed).append(name)
    assert set(changed) == {'classes2.dex', 'classes3.dex', 'META-INF/APP-ENHA.RSA', 'META-INF/APP-ENHA.SF', 'META-INF/MANIFEST.MF'}
    for item in record['runtime']['dex']:
        name = item['dex']
        raw = right.read(name)
        extracted = audit / 'final-extracted' / name
        assert raw == extracted.read_bytes() and hashlib.sha256(raw).hexdigest() == item['sha256']
        owners, _ = dex_types(extracted)
        files = list((audit / 'final-extracted' / Path(name).stem).rglob('*.smali'))
        actual = [parse_methods(path.read_bytes())[0] for path in files]
        assert len(actual) == len(set(actual)) == item['classes'] and set(actual) == owners
        dexes.append(dict(dex=name, sha256=item['sha256'], classes=len(actual),
                          completeExistingReadbackOwnerSet=True,
                          v217ByteEqual=left.read(name) == raw))
    for name in sorted(n for n in right.namelist() if n.startswith('lib/') and n.endswith('.so')):
        raw = right.read(name)
        assert raw == left.read(name)
        present = name in stock.namelist()
        assert not present or raw == stock.read(name)
        native.append(dict(path=name, sha256=hashlib.sha256(raw).hexdigest(),
                           v217Equal=True, stockPresent=present, stockEqual=present))
assert record['aep']['payloadVerified'] and record['aep']['apkSignatureVerified']
stable = {}
for key in ['authorKeyFingerprint', 'enhancementId', 'activationMode', 'authorProfileSha256',
            'platformPublicKeySha256', 'platformConfigSha256']:
    assert old_record['aep'][key] == record['aep'][key]
    stable[key] = record['aep'][key]
assert old_record['runtime']['signature']['certificateSha256'] == record['runtime']['signature']['certificateSha256']
save('FAILURE-DIAGNOSIS.json', dict(status='diagnosed-final-gate-failure-not-release-accepted',
    checkedAtUtc=datetime.now(timezone.utc).isoformat(), buildId=entry['buildId'],
    failingVerifier='scripts/verify_release.py', failingVerifierSha256=sha(ROOT / 'scripts/verify_release.py'),
    line=104, owner='Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;', signature=signature,
    sourcePath=source.relative_to(ROOT).as_posix(), sourceSha256=sha(source),
    actualReadbackPath=final.relative_to(ROOT).as_posix(), actualReadbackSha256=sha(final),
    sourceImmediate='1', finalImmediate='0x1', literalValuesEqual=True,
    originalNormalizerReproducesFailure=True, singleExactLiteralSpellingDifference=True,
    pinnedNormalizerDoesNotNormalizeInstructionIntegerRadix=True,
    interpretation='原固定规范化函数保留指令立即数进制字面写法；此失败方法除了1/0x1表示差异外，原规范化结果完全相同。原最终门禁仍失败，未修改/重跑，不能据此宣告整个包通过。',
    selectedHostMethods=selected_results, selectedHostMethodCount=len(selected_results),
    completeExistingDexOwnerReadbacks=dexes, nativeLibraries=native,
    signedV217ArchiveChangedEntries=changed, signedV217ArchivePreservedEntries=len(preserved),
    resourcesManifestAndNativeBytePreserved=True, stableIdentity=stable,
    buildExitCode=0, finalVerificationExitCode=1, fullBuildInvocations=1,
    originalFinalGatePassed=False, furtherFinalVerificationStagesNotReached=True,
    supplementalSignedV217SemanticComparisonNotPerformed=True,
    compilerInvocations=0, targetCodeExecuted=False, sourceChanged=False,
    unitTestsRun=False, deviceRun=False, runtimeVerified=False, srRepairIncluded=False))
config = read(ROOT / 'metadata/local-tools.json')
argv = [str(Path(sys.executable)), '-X', 'utf8', '-B',
        str(ROOT / config['toolRoot'] / 'scripts/aep.py'), 'verify',
        str(ROOT / 'out' / record['aep']['file']), '--mode', 'structure', '--include-header',
        '--work-dir', str(audit / 'temp')]
environment = os.environ.copy()
environment.update(read(audit / 'invocation.json')['environment'])
start = datetime.now(timezone.utc).isoformat()
result = subprocess.run(argv, cwd=ROOT, env=environment, capture_output=True)
for stream, raw in [('stdout', result.stdout), ('stderr', result.stderr)]:
    with (HERE / ('independent-structure.' + stream + '.json')).open('xb') as out:
        out.write(raw)
save('INDEPENDENT-STRUCTURE-RUN.json', dict(argv=argv, cwd=str(ROOT), startedAtUtc=start,
    endedAtUtc=datetime.now(timezone.utc).isoformat(), exitCode=result.returncode,
    stdoutSha256=hashlib.sha256(result.stdout).hexdigest(), stderrSha256=hashlib.sha256(result.stderr).hexdigest()))
assert result.returncode == 0
structure = json.loads(result.stdout)
assert structure['headerVerified'] and structure['loaderSchemaVerified']
assert not structure['payloadVerified'] and not structure['envelopeVerified'] and not structure['apkSignatureVerified']
print(json.dumps(dict(status='failed-gate-preserved-diagnosis-complete',
    singleLiteralRadixMismatch=True, selectedMethods=len(selected_results),
    originalEqual=sum(r['originalGateEqual'] for r in selected_results),
    decimalConst4Only=sum(r['exactDecimalConst4V0OnlyEquivalent'] for r in selected_results),
    independentStructureExitCode=0, fullBuildInvocations=1, finalVerificationExitCode=1)))
