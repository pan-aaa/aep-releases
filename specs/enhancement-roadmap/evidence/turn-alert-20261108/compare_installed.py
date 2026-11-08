"""Bind the earlier branch audit to the actually mounted V2.0.8 final extraction."""
from pathlib import Path
from datetime import datetime
import json
import sys

HERE = Path(__file__).resolve().parent
REPO = HERE.parents[3]
ROOT = REPO / 'HozonMultiWindow-app-enhance'
sys.path[:0] = [str(ROOT / 'scripts'), str(ROOT / '.tools/app-enhance/scripts')]
from release_contract import read_json, require, sha, canonical_class, load_normalizer
from aep_runtime import canonical_smali

require(Path(sys.executable).resolve() == Path(read_json(ROOT / 'metadata/local-tools.json')['python']).resolve(), 'Fixed Python required')
old_path = HERE.parent / 'turn-alert-20261107/comparison.json'
old = read_json(old_path)
audit = ROOT / '.work/reverify-20261108T163443-da7p36nl'
entry = read_json(audit / 'entry-result.json')
require(entry['exitCode'] == entry['finalVerificationExitCode'] == 0 and entry['postFreezeError'] is None, 'V2.0.8 full audit did not pass')
apk = ROOT / 'out/multiwindow-05.33.33-20261108-154055052.apk'
expected_apk = '031058233bef1979f1464cce3d05a3d1798d209c50ace45b6b05a220e907159e'
require(sha(apk) == expected_apk, 'Mounted baseline APK differs')
normalizer = load_normalizer(read_json(ROOT / 'metadata/build-baseline.json'), canonical_smali)
items = []
for item in old['classes']:
    before = Path(item['versions']['v206']['path'])
    require(sha(before) == item['versions']['v206']['sha256'], 'Old audit preimage drift')
    relative = item['owner'][1:-1] + '.smali'
    final = audit / 'final-extracted' / item['dex'] / relative
    target = ROOT / 'target/decoded' / ('smali_' + item['dex']) / relative
    a, b, c = [canonical_class(p.read_bytes(), normalizer, canonical_smali) for p in (before, final, target)]
    changed = [sig for sig in sorted(a[2].keys() | b[2].keys()) if a[2].get(sig) != b[2].get(sig)]
    items.append({'owner': item['owner'], 'v206': {'path': str(before), 'sha256': sha(before)},
        'v208Final': {'path': str(final), 'sha256': sha(final)},
        'v209Target': {'path': str(target), 'sha256': sha(target)}, 'methodCount': len(b[2]),
        'v206ToV208Equal': a == b, 'v208ToV209TargetEqual': b == c,
        'changedMethods': changed, 'outsideMethodsEqual': a[1] == b[1]})
report = {'status': 'compared', 'at': datetime.now().astimezone().isoformat(),
    'apk': {'path': str(apk), 'sha256': expected_apk},
    'priorComparison': {'path': str(old_path), 'sha256': sha(old_path)},
    'finalEntryResult': {'path': str(audit / 'entry-result.json'), 'sha256': sha(audit / 'entry-result.json')},
    'classCount': len(items), 'methodCount': sum(i['methodCount'] for i in items), 'classes': items,
    'v206ToV208ChangedClasses': [i['owner'] for i in items if not i['v206ToV208Equal']],
    'v208ToV209TargetChangedClasses': [i['owner'] for i in items if not i['v208ToV209TargetEqual']],
    'scope': 'Reuses completed final-APK extraction. No new APK build, DEX extraction, vehicle access, unit test or runtime/consumer proof.'}
(HERE / 'comparison.json').write_text(json.dumps(report, ensure_ascii=False, indent=2) + '\n', encoding='utf-8')
print(json.dumps({k: value for k, value in report.items() if k != 'classes'}, ensure_ascii=False))
