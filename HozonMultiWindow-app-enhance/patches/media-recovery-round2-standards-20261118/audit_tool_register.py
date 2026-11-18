"""Review exact register declaration correction and bounded old-pin reception."""
from pathlib import Path
import ast
import hashlib
import json
import sys

OUT = Path(__file__).resolve().parent
ROOT = OUT.parent.parent
C = ROOT / 'patches/media-recovery-round2-20261118'
assert sys.dont_write_bytecode and not sys.flags.optimize

def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()

old_pins = {
    'inspect_generated.py': '4da9a53c051694f1fb2db7e72ea93c75b717e02e90e50ef1060b17ace63ef207',
    'receive_generated_reviews.py': '57904a9713a5ab05125852377be5968e141faefa5ffa7f1be11a0630ebc7dc65',
}
for name, digest in old_pins.items():
    assert sha(C / 'before-checker-fix' / name) == digest
    ast.parse((C / name).read_bytes(), filename=name)
before = (C / 'before-checker-fix/inspect_generated.py').read_text('utf-8')
replacements = [
    ("new_bridge_expected={B: ['.locals 0'", "new_bridge_expected={B: ['.registers 1'"),
    ("                     N: ['.locals 0'", "                     N: ['.registers 2'"),
]
for old, new in replacements:
    assert before.count(old) == 1
    before = before.replace(old, new)
assert before.encode() == (C / 'inspect_generated.py').read_bytes()
current_receiver = (C / 'receive_generated_reviews.py').read_text('utf-8')
for digest in old_pins.values():
    assert current_receiver.count(digest) == 1
assert "if name=='TOOLS-REVIEW.json' and row['path'] in superseded:" in current_receiver
assert "assert row['sha256']==superseded[row['path']]" in current_receiver
assert "assert all(fix_pins.get(name)==sha(R/name) for name in superseded)" in current_receiver
assert "for name,digest in superseded.items(): assert sha(P/'before-checker-fix'/Path(name).name)==digest" in current_receiver
inputs = [C / name for name in old_pins] + [C / 'before-checker-fix' / name for name in old_pins]
inputs += [C / 'CHECKER-REPAIR.md', OUT / 'TOOLS-REVIEW.json', ROOT / '.work/feature-generation-2dmdukg6/report.json']
inputs += [ROOT / 'target/decoded/smali_classes3/com/hozonauto/netahome/dockcard/media/sources' / name for name in ['BrowserSession.smali', 'NetaControls.smali']]
pins = [{'path': p.relative_to(ROOT).as_posix(), 'sha256': sha(p), 'bytes': p.stat().st_size} for p in sorted(inputs)]
result = {
    'axis': 'standards', 'stage': 'register-declaration-tool-repair-review',
    'accepted': True, 'P1': 0, 'P2': 0, 'P3': 0, 'findings': [], 'inputPins': pins,
    'observedFailure': 'Initial inspect exited 1 because expected bridge frame spelling was .locals 0 while the unchanged default generator emits .registers 1 and .registers 2. Original tool review pins are retained as historical evidence.',
    'assessment': [
        'Checker changes exactly two expected declarations, preserving complete bridge body, descriptor, method, field and class whitelist checks. Both expected frames match actual generated bridge parameter-word counts.',
        'Receiver permits only the two exact historical path/SHA pairs in TOOLS-REVIEW.json, checks immutable preimages, requires current tool SHA in both independent repair reviews, and verifies their nonempty inputPins normally. No other stale pin is exempted.',
        'No production source, generator, generated output, strict readback helper, build gate or runtime behavior changes. The original production generator remains a single recorded execution.'
    ],
    'fullApkBuilt': False, 'deviceOperations': 0, 'unitTestsRun': False, 'runtimeVerified': False,
}
with (OUT / 'TOOLS-REGISTER-REVIEW.json').open('x', encoding='utf-8', newline='\n') as stream:
    json.dump(result, stream, ensure_ascii=False, indent=2)
    stream.write('\n')
print(json.dumps({'accepted': True, 'P1': 0, 'P2': 0, 'P3': 0, 'inputPins': len(pins), 'currentTools': {name: sha(C / name) for name in old_pins}}))
