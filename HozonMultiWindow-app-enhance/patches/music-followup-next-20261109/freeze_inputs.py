"""Use the existing approval/freeze gates for the reviewed V216 six-target integration."""
from pathlib import Path
import hashlib

ROOT = Path(__file__).resolve().parents[2]
source = ROOT / 'patches/intro-preview-next-20261109/freeze_inputs.py'
raw = source.read_bytes()
assert hashlib.sha256(raw).hexdigest() == 'ab96049a22b7b10036b0bcdfbc4f0277cbf6e7b2be14ac509d80fd4b98a07b05', 'Freeze gate source changed'
code = raw.decode('utf-8')
replacements = {
    "'V2.0.15'": "'V2.0.16'",
    "== 94, 'Unexpected closure'": "== 95, 'Unexpected closure'",
    'patches/intro-preview-next-review-20261109/REVIEW.json': 'patches/music-followup-integration-review-20261109/REVIEW.json',
}
for old, new in replacements.items():
    assert old in code, old
    code = code.replace(old, new)
anchor = "'strictNativeComplete': False, 'thirdPartyFullLyricsComplete': False,"
assert code.count(anchor) == 1
code = code.replace(anchor, anchor + "\n        'searchDiagnosticsIncluded': True, 'expandedSourceBarRepairIncluded': True, 'sourceFollowIncluded': False,")
exec(compile(code, str(__file__), 'exec'))
