"""Bind only actual completed business evidence for V223 metadata preparation."""
from pathlib import Path
import hashlib, json
P=Path(__file__).resolve().parent;R=P.parents[1]
sha=lambda p:hashlib.sha256(p.read_bytes()).hexdigest()
read=lambda p:json.loads(p.read_bytes())
assert not (P/'V223-METADATA-BINDING.json').exists()
receipt=read(P/'INTEGRATION-VERIFICATION.json')
assert receipt['status']=='core-and-route-production-static-verified-awaiting-final-review'
assert not receipt['releaseApproved'] and not read(R/'metadata/release-plan.json')['reviewed']
for rel,digest in receipt['files'].items():assert sha(P/rel)==digest,rel
for rel,row in read(P/'PRODUCTION-SNAPSHOT.json').items():
    assert sha(R/rel)==row['sha256'] and (R/rel).stat().st_size==row['bytes'],rel
def pin(path):return dict(path=path.relative_to(R).as_posix(),sha256=sha(path))
evidence=[P/'INTEGRATION-VERIFICATION.json',P/'OFFLINE-REPORT.json',P/'DIAGNOSTIC-EXPORTS.json',
          P/'REFLECTION-SOURCE-EVIDENCE.json',P/'RECEPTION.json',
          R/'patches/car1-package-update-independent-review-20261113/RESULT.json',
          R/'patches/cross-app-oem-follow-diagnostics-independent-review-20261113/RESULT.json',
          R/'patches/car2-gap-production-independent-review-20261113/RESULT.json',
          R/'patches/final-media-fusion-production-independent-review-20261113/REFLECTION-STATIC.json']
binding=dict(scope='v223-metadata-candidate-inputs',sourceThreadId='01a1b16b-8c6a-7ee3-92f2-d395f939e163',
             revision='V2.0.23',businessInputsFinalized=True,productionReviewed=False,
             generation=pin(R/receipt['generationReport']),validation=pin(P/'validation-candidate/REPORT.json'),
             sourceSnapshot=pin(P/'PRODUCTION-SNAPSHOT.json'),
             actualHostInputs=pin(P/'validation-candidate/ACTUAL-HOST-INPUTS.json'),
             abi=pin(P/'validation-candidate/SDK-ACTUAL-HOST-ABI.json'),
             readbackMismatches=pin(P/'validation-candidate/READBACK-MISMATCHES.json'),
             evidence=[pin(path) for path in evidence],trustedPreimages={})
path=P/'V223-METADATA-BINDING.json'
path.write_text(json.dumps(binding,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
print(json.dumps(dict(path=path.relative_to(R).as_posix(),sha256=sha(path),productionReviewed=False)),flush=True)
