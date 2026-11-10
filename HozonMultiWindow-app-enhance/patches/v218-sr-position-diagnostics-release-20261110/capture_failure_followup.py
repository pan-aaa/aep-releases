"""Capture all three observed radix differences without changing any gate."""
from pathlib import Path
import difflib
import hashlib
import json
import sys

sys.dont_write_bytecode = True
ROOT = Path('E:/muwindown/HozonMultiWindow-app-enhance')
HERE = Path(__file__).resolve().parent
sys.path[:0] = [str(ROOT / 'scripts'), str(ROOT / '.tools/app-enhance/scripts')]
from release_contract import load_normalizer
from aep_runtime import canonical_smali
from snapshot_log_methods import parse_methods
baseline = json.loads((ROOT / 'metadata/build-baseline.json').read_bytes())
normalizer = load_normalizer(baseline, canonical_smali)
audit = ROOT / '.work/release-20261110T204757016'
checks = [
    ('CardScrollLayout', 'sPositionRequest()V', 'v0', '1'),
    ('CardScrollLayout', 'sPositionLayout()V', 'v0', '3'),
    ('CardScrollLayout$FlingRunnable', 'sPositionTerminal()V', 'v1', '2')]
folder = HERE / 'failure-methods'
folder.mkdir()
bindings = {}
for relative in ['metadata/build-baseline.json', '.tools/app-enhance/scripts/aep_runtime.py']:
    path = ROOT / relative
    dest = HERE / 'failure-sources' / relative
    dest.parent.mkdir(parents=True, exist_ok=True)
    with dest.open('xb') as stream:
        stream.write(path.read_bytes())
    bindings[relative] = dict(sha256=hashlib.sha256(path.read_bytes()).hexdigest(),
                              snapshot=dest.relative_to(HERE).as_posix())
rows = []
for owner, signature, register, value in checks:
    base = 'com/hozonauto/multiwindow/map/nav/view/' + owner + '.smali'
    source = ROOT / 'target/decoded/smali_classes2' / base
    final = audit / 'final-extracted/classes2' / base
    left = parse_methods(source.read_bytes())[1][signature]['text']
    right = parse_methods(final.read_bytes())[1][signature]['text']
    a, b = normalizer(left, signature)[0], normalizer(right, signature)[0]
    before = 'const/4 ' + register + ', ' + value + '\n'
    after = 'const/4 ' + register + ', ' + hex(int(value)) + '\n'
    assert a != b and a.count(before) == 1 and a.replace(before, after, 1) == b
    prefix = owner.replace('$', '-') + '-' + signature.split('(')[0]
    for suffix, raw in [('source.smali', left), ('final.smali', right), ('source.normalized.txt', a), ('final.normalized.txt', b)]:
        with (folder / (prefix + '.' + suffix)).open('x', encoding='utf-8', newline='\n') as stream:
            stream.write(raw + '\n')
    diff = ''.join(difflib.unified_diff(a.splitlines(True), b.splitlines(True),
                                      fromfile='frozen-source-normalized', tofile='actual-signed-dex-normalized'))
    with (folder / (prefix + '.diff')).open('x', encoding='utf-8', newline='\n') as stream:
        stream.write(diff)
    rows.append(dict(owner=owner, signature=signature, register=register,
                     sourceLiteral=value, signedDexLiteral=hex(int(value)),
                     numericalValue=int(value), exactOtherNormalizedBytesEqual=True,
                     evidencePrefix='failure-methods/' + prefix))
    for label, path in [('source', source), ('final', final)]:
        dest = HERE / 'failure-sources' / (label + '-' + owner + '.smali')
        if not dest.exists():
            with dest.open('xb') as stream:
                stream.write(path.read_bytes())
        bindings[path.relative_to(ROOT).as_posix()] = dict(
            sha256=hashlib.sha256(path.read_bytes()).hexdigest(), snapshot=dest.relative_to(HERE).as_posix())
result = dict(status='diagnostic-only-original-gate-still-failed', originalSelectedMethods=15,
              originalGateEqual=12, unequalOnlyByExactConst4RadixSpelling=3,
              differences=rows, allOriginalNormalizedLabelsAndCatchBoundariesMatch=True,
              verifierChanged=False, frozenInputsChanged=False, buildRerun=False,
              fullVerificationResumed=False, releaseAccepted=False,
              repairCandidateOwner='Mainline assigned 53de; no repair candidate produced here',
              bindingSources=bindings)
with (HERE / 'FAILURE-FOLLOWUP.json').open('x', encoding='utf-8') as stream:
    json.dump(result, stream, ensure_ascii=False, indent=2)
    stream.write('\n')
print(json.dumps({k: result[k] for k in ['status', 'originalGateEqual', 'unequalOnlyByExactConst4RadixSpelling', 'releaseAccepted']}))
