"""Capture inputs without editing production; candidate outputs stay in this directory."""
from pathlib import Path
from datetime import datetime
import hashlib
import json
import sys

HERE = Path(__file__).resolve().parent
ROOT = next(p for p in HERE.parents if (p / 'metadata/local-tools.json').is_file())
sys.dont_write_bytecode = True
sys.path.insert(0, str(ROOT / 'scripts'))
from reverify_release import inventory

def sha(p):
    return hashlib.sha256(p.read_bytes()).hexdigest()

suffix = Path('com/hozonauto/netahome/dockcard/media/sources/SourceBar.java')
source = ROOT / 'target/java' / suffix
baseline = HERE / 'before' / suffix
baseline.parent.mkdir(parents=True, exist_ok=True)
with baseline.open('xb') as f:
    f.write(source.read_bytes())
inputs = inventory()
evidence = {}
for relative in [
    'target/decoded/res/layout/dock_card_item_media.xml',
    'target/decoded/res/layout/dock_card_media_type_expand.xml',
    'target/java/com/hozonauto/netahome/dockcard/media/LyricHost.java',
    'target/java/com/hozonauto/netahome/dockcard/media/sources/SourceCard.java',
    'target/java/com/hozonauto/netahome/dockcard/media/sources/SourceRuntime.java',
    'target/java/com/hozonauto/netahome/dockcard/media/sources/SelectionGuard.java',
    '.work/feature-generation-rpxi0xbm/report.json',
    '.work/media-integration-check-tt_s35vr/report.json',
]:
    evidence[relative] = sha(ROOT / relative)
record = dict(at=datetime.now().astimezone().isoformat(), inputs=inputs,
    context=evidence, baselineSourceSha256=sha(source),
    authorization='User selected 展开时歌名、歌手让位（推荐）; cover retained, controls accessible, background opacity about35%.',
    reproducedByUser=True,
    baselineFindings=[
        'Expanded source row budgets across the card while metadata retains fixed166px start.',
        'Metadata sibling follows source bar in XML; no expansion stacking policy.',
        'Existing background resources are opaque; no expanded-only background alpha.',
        'LyricHost and SourceCard can restore individual TextView visibility during updates.',
    ],
    boundary='Isolated UI candidate only. No production edits, APK/AEP build, unit tests or device operations.')
with (HERE / 'INPUTS.json').open('x', encoding='utf-8') as f:
    json.dump(record, f, ensure_ascii=False, indent=2)
    f.write('\n')
print(json.dumps(dict(status='baseline-captured', productionInputs=len(inputs),
    recordedBaselineFindings=len(record['baselineFindings']), productionChanged=False)))
