"""Pin the existing preparation helper sources and current generation metadata, read-only."""
from pathlib import Path
import hashlib
import json

HERE=Path(__file__).resolve().parent
APP=HERE.parents[1]
pins=json.loads((HERE/'SOURCE-PINS.json').read_text('utf-8'))
names=['scripts/release_contract.py','scripts/snapshot_log_methods.py','metadata/feature-generation.json']
for name in names:
    src=APP/name;raw=src.read_bytes();dst=HERE/'inputs/supplement'/name
    dst.parent.mkdir(parents=True,exist_ok=True);assert not dst.exists();dst.write_bytes(raw)
    pins.append(dict(source=str(src),snapshot=dst.relative_to(HERE).as_posix(),bytes=len(raw),sha256=hashlib.sha256(raw).hexdigest()))
meta=json.loads((APP/'metadata/feature-generation.json').read_text('utf-8'))
assert meta['dexPartition']=='smali_classes3' and meta['minApi']==28
assert 'com/hozonauto/multiwindow/roadtest/' in meta['packagePrefixes']
assert 'com/hozonauto/sr/util/' in meta['packagePrefixes']
assert 'from release_contract import method_delta, outside_methods' in (HERE/'inputs/preparation/prepare_application.py').read_text('utf-8')
assert 'from snapshot_log_methods import parse_methods' in (HERE/'inputs/preparation/prepare_application.py').read_text('utf-8')
(HERE/'SOURCE-PINS.json').write_text(json.dumps(pins,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
print(json.dumps(dict(status='PASS-read-only-source-pins',supplementalSourcePins=3,totalSnapshotPins=len(pins),currentGeneratorMinApi=28,currentGeneratorDexPartition='smali_classes3',existingPackagePrefixesIncludeBothAffectedPackages=True,generationPerformed=False)))
