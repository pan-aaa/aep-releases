"""Final one-time seal. After this runs, this candidate receives no further writes."""
from pathlib import Path
import hashlib
import json

P=Path(__file__).resolve().parent
C=P/'candidate/project'
R=P.parent.parent

def digest(path):
    data=path.read_bytes()
    return dict(bytes=len(data),sha256=hashlib.sha256(data).hexdigest())
def save(path,value):
    with path.open('x',encoding='utf-8',newline='\n') as stream:
        json.dump(value,stream,indent=2)
        stream.write('\n')

assert not (P/'FROZEN-MANIFEST.json').exists() and not (P/'FROZEN-SEAL.json').exists()
baseline=json.loads((P/'CANDIDATE-BASELINE.json').read_bytes())
assert len(baseline)==178
assert all(digest(R/name)==pin for name,pin in baseline.items())
changes=json.loads((P/'CHANGES.json').read_bytes())
assert len(changes)==6
for row in changes:
    assert digest(C/row['path'])['sha256']==row['after']
    if row['before'] is not None:
        assert digest(P/'before'/row['path'])['sha256']==row['before']
pins=['CANDIDATE-BASELINE.json','CHANGES.json','SCHEMA.md','HANDOFF.md',
      'SOURCE-CONTRACT.json','RESULT.json','EXPORT-COMPATIBILITY.json',
      'GENERATED-DELTAS.json','GENERATION-ARGUMENTS.json','VALIDATION-DRIVER.json',
      'candidate/project/.work/feature-generation-6prn6aw0/report.json',
      'candidate/project/.work/feature-generation-beot8xrt/report.json',
      'validation-candidate/REPORT.json','validation-candidate/SDK-ACTUAL-HOST-ABI.json',
      'validation-candidate/ACTUAL-HOST-INPUTS.json','validation-candidate/READBACK-MISMATCHES.json',
      'validation-candidate/candidate-host.dex','ATTEMPTS.md','MANIFEST.json']
files={path.relative_to(P).as_posix():digest(path) for path in sorted(P.rglob('*')) if path.is_file()}
save(P/'FROZEN-MANIFEST.json',dict(schema='pause-candidate-complete-file-manifest-v1',files=files))
seal=dict(schema='pause-candidate-frozen-seal-v1',date='2026-11-15',frozen=True,
    afterFreezePolicy='No further candidate writes. Read-only review/verification only. Any revision requires a separate version and seal.',
    productionApplied=False,independentReviewCompleted=False,runtimeVerified=False,
    businessRootCauseConfirmed=False,baselineEntries=178,sourceDeltas=6,
    manifest=digest(P/'FROZEN-MANIFEST.json'),fileEntries=len(files),
    totalFileBytes=sum(x['bytes'] for x in files.values()),
    pins={name:digest(P/name) for name in pins},changes=changes)
save(P/'FROZEN-SEAL.json',seal)
print(json.dumps(dict(status='frozen',files=len(files),manifest=seal['manifest'],
    seal=digest(P/'FROZEN-SEAL.json'),pins=seal['pins'])))
