"""Adapt previous reviewed integration tooling into a new immutable evidence scope."""
from pathlib import Path
import hashlib
import json
P=Path(__file__).resolve().parent
R=P.parent.parent
A=R/'patches/media-static-continuation-20261118'
def sha(p): return hashlib.sha256(p.read_bytes()).hexdigest()
pins={}
for name in ['generate.py','validate_production.py']:
    source=A/name;destination=P/name
    assert not destination.exists()
    destination.write_bytes(source.read_bytes());pins[name]=sha(source)
source=A/'finalize_production.py'
text=source.read_text('utf-8')
changes=[
    ("deltas['executableChangedClasses'] == 1", "deltas['executableChangedClasses'] == 5"),
    ("['closed-binding-standards-review-20261118', 'closed-binding-spec-review-20261118']", "['media-recovery-round2-standards-20261118', 'media-recovery-round2-spec-20261118']"),
    ("patches/pause-boundary-mainline-20261115/PRODUCTION-INPUTS-FINAL.json", "patches/media-static-continuation-20261118/PRODUCTION-INPUTS-FINAL.json"),
    ("expected = {'metadata/release-plan.json', read(P / 'APPLICATION.json')['source']['path']}", "expected = {'metadata/release-plan.json'} | {row['path'] for row in read(P / 'APPLICATION.json')['sources']}"),
    ("closed_binding_recovery_static_integration_verified", "media_recovery_round2_static_integration_verified"),
    ("executableChangedClasses=1", "executableChangedClasses=deltas['executableChangedClasses']"),
    ("plan_path.write_bytes(encoded)", "assert read(P / 'GENERATED-REVIEW-RECEPTION.json')['status'] == 'both_generated_reviews_received'\nplan_path.write_bytes(encoded)")]
for old,new in changes:
    assert text.count(old)==1,old
    text=text.replace(old,new)
assert not (P/'finalize_production.py').exists()
(P/'finalize_production.py').write_text(text,encoding='utf-8',newline='\n')
pins['finalize_production.py']=sha(source)
with (P/'TOOL-ADAPTATIONS.json').open('x',encoding='utf-8',newline='\n') as f:
    json.dump(dict(sourceDirectory=A.relative_to(R).as_posix(),templatePins=pins,finalizerReplacements=changes),f,ensure_ascii=False,indent=2);f.write('\n')
print(json.dumps(pins))
