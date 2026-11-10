"""Capture existing, bounded evidence; never open an APK/DEX or change a source.

All writes stay inside this script's exclusive analysis directory. No execution
of target Android code, extraction, decoding, network, or device access occurs.
"""
from pathlib import Path
import hashlib
import json

ROOT = Path(__file__).resolve().parent
PROJECT = ROOT.parent.parent
ORIGINAL = PROJECT / 'patches/sr-desktop-clip-analysis-20261110'
FRAMEWORK = PROJECT / '.work/car1-sr-framework-20261110T122639'


def digest(data):
    return hashlib.sha256(data).hexdigest()


def write(relative, data):
    dest = (ROOT / relative).resolve()
    assert dest.is_relative_to(ROOT)
    dest.parent.mkdir(parents=True, exist_ok=True)
    dest.write_bytes(data)


def write_json(relative, value):
    write(relative, (json.dumps(value, ensure_ascii=False, indent=2) + '\n').encode('utf-8'))


specs = [
    ('correlation', ORIGINAL / 'analysis/encodedviews-r2/CORRELATION.json', 'inputs/CORRELATION.json'),
    ('card', ORIGINAL / 'inputs/v215-readback/classes2/com/hozonauto/multiwindow/map/nav/view/CardScrollLayout.smali', 'inputs/CardScrollLayout.smali'),
    ('unity', ORIGINAL / 'inputs/v215-readback/classes3/com/hozonauto/sr/view/UnityViewHelper.smali', 'inputs/UnityViewHelper.smali'),
    ('v215_refs', ORIGINAL / 'analysis/v215-page-byte-refs.json', None),
    ('smali_comparison', ORIGINAL / 'analysis/smali-exact-comparison.json', 'inputs/smali-exact-comparison.json'),
    ('apk_comparison', ORIGINAL / 'analysis/apk-page-comparison.json', 'inputs/apk-page-comparison.json'),
    ('framework_smali', FRAMEWORK / 'classes3.dex-scan/smali/android/view/SurfaceView.smali', 'inputs/SurfaceView.smali'),
    ('framework_receipt', FRAMEWORK / 'FRAMEWORK-INSPECTION.json', 'inputs/FRAMEWORK-INSPECTION.json'),
    ('strict_failure', ORIGINAL / 'analysis/framework-dump-inspection-failure.json', 'inputs/framework-dump-inspection-failure.json'),
    ('framework_methods', FRAMEWORK / 'classes3.dex-scan/methods.tsv', None),
    ('existing_diag_report', PROJECT / 'patches/v216-sr-display-isolated-20261110/inputs/sr-author/REPORT.md', 'inputs/existing-sr-diag-REPORT.md'),
    ('existing_diag_contract', PROJECT / 'patches/v216-sr-display-isolated-20261110/inputs/sr-author/READING.md', 'inputs/existing-sr-diag-READING.md'),
]
payloads = {}
pins = []
for key, source, snapshot in specs:
    blob = source.read_bytes()
    payloads[key] = blob
    if snapshot:
        write(snapshot, blob)
    pins.append({'id': key, 'source': str(source), 'bytes': len(blob),
                 'sha256': digest(blob), 'snapshot': snapshot})

refs = json.loads(payloads['v215_refs'].decode('utf-8-sig'))
selection = {
    'CardScrollLayout;': {'isMoving', 'updateSrLoactionX', 'dispatchDraw', 'onLayout', 'requestLayout', 'setOverridePage', 'trackMotionScroll', 'tryOffsetChildrenLeftAndRight'},
    'CardScrollLayout$FlingRunnable;': {'run', 'start', 'updateCurrentPage'},
    'ThemeConstraintLayout;': {'animteChangeSize', 'unityChangeCardSize'},
    'ThemeConstraintLayout$1;': {'run'},
    'ThemeConstraintLayout$7;': {'onAnimationEnd'},
    'ThemeConstraintLayout$8;': {'onAnimationUpdate'},
    'ThemeConstraintLayout$9;': {'onAnimationEnd'},
    'ThemeConstraintLayout$10;': {'onAnimationUpdate'},
    'ThemeConstraintLayout$11;': {'onAnimationEnd'},
}
selected = [m for m in refs['methods'] if m['name'] in selection.get(m['owner'].split('/')[-1], set())]
assert len(selected) == sum(len(names) for names in selection.values())
write_json('evidence/v215-selected-methods.json', {
    'provenance': 'Exact existing APK-derived method objects, not reparsed or decoded here',
    'sourcePin': 'v215_refs',
    'apk': {k: refs[k] for k in ('source', 'sha256', 'dex')},
    'offsetConvention': 'codeOffset is DEX code_item start; fileOffset is instruction start; codeUnit is offset after the 16-byte code_item header',
    'methods': selected,
})
index = []
for m in selected:
    index.append({'owner': m['owner'], 'name': m['name'], 'prototype': m['prototype'],
                  'dex': m['dex'], 'methodIndex': m['methodIndex'],
                  'codeOffset': m['codeOffset'], 'codeOffsetHex': hex(m['codeOffset']),
                  'codeUnits': m['code']['codeUnits'],
                  'instructionBytesSha256': m['code']['instructionBytesSha256']})
write_json('evidence/v215-method-index.json', index)


def extract_methods(key, names, output):
    lines = payloads[key].decode('utf-8-sig').splitlines()
    found = []
    for start, line in enumerate(lines):
        if not line.startswith('.method '):
            continue
        signature = line.split()[-1]
        if signature.split('(')[0] not in names:
            continue
        end = next(i for i in range(start, len(lines)) if lines[i] == '.end method')
        found.append({'signature': signature, 'startLine': start + 1, 'endLine': end + 1,
                      'dexCodeOffset': None,
                      'offsetBoundary': 'No independently strict-verified definition offset is present in supplied evidence'})
    write_json(output, {'sourcePin': key, 'methods': found})


extract_methods('framework_smali', {'<init>', 'setParentSpaceRectangle', 'applySurfaceTransforms',
                'onSetSurfacePositionAndScaleRT', 'getSurfaceRenderPosition',
                'requestUpdateSurfacePositionAndScale', 'updateSurface', 'setFrame',
                'lambda$new$0$SurfaceView', 'onAttachedToWindow', 'onDetachedFromWindow'},
                'evidence/framework-method-index.json')
extract_methods('unity', {'initUnity', 'clipUnitySurfaceView', 'hideSurfaceView', 'showSurfaceView',
                'surfaceViewRequestLayout', 'onResume', 'onPause', 'onWindowFocusChanged'},
                'evidence/unity-readback-method-index.json')

framework_lines = payloads['framework_smali'].decode('utf-8-sig').splitlines()
ranges = [(457, 482), (494, 524), (590, 677), (1324, 1385), (2331, 2347),
          (2397, 2430), (3021, 3053), (3086, 3151), (3796, 3842),
          (3909, 4228), (4570, 4677)]
out = ['Source: ' + str(specs[6][1]), 'SHA256: ' + digest(payloads['framework_smali']),
       'Legacy outer disassembly only; DEX SHA1 rejection remains in force. Line numbers, not invented DEX offsets.']
for lo, hi in ranges:
    out.append(f'\n--- lines {lo}-{hi} ---')
    out.extend(f'{i + 1}: {framework_lines[i]}' for i in range(lo - 1, min(hi, len(framework_lines))))
write('evidence/framework-methods.txt', ('\n'.join(out) + '\n').encode('utf-8'))
out = []
for i, line in enumerate(payloads['framework_methods'].decode('utf-8-sig').splitlines()):
    if line.startswith(('Landroid/view/SurfaceView$1;->positionChanged(',
                        'Landroid/view/SurfaceView$1;->positionLost(')):
        out.append(f'{i + 1}: {line}')
assert len(out) == 2
write('evidence/framework-position-callback-declarations.txt',
      ('Source pin: framework_methods; declarations only, no callback bodies\n' + '\n'.join(out) + '\n').encode('utf-8'))

for pin in pins:
    current = Path(pin['source']).read_bytes()
    assert len(current) == pin['bytes'] and digest(current) == pin['sha256'], pin['source']
write_json('SOURCE-PINS.json', {'version': 1, 'sources': pins,
           'sourceStability': 'All 12 original sources matched again at capture completion',
           'executedTargetCode': False, 'zipOrDexReparsed': False})
print(json.dumps({'status': 'existing-evidence-captured', 'sourceCount': len(pins),
                  'selectedMethodCount': len(selected), 'writeRoot': str(ROOT)}, ensure_ascii=False))
