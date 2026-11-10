"""Read-only sealed preparation review audit. No producer/consumer/device execution."""
from pathlib import Path
import hashlib
import json
import sys

HERE=Path(__file__).resolve().parent
def sha(raw):return hashlib.sha256(raw).hexdigest()
def load(p):return json.loads(p.read_text('utf-8'))
assert len(sys.argv)==3 and sys.argv[1]=='--manifest-sha256'
fixed=sys.argv[2];raw=(HERE/'SHA256.json').read_bytes();assert sha(raw)==fixed
manifest=json.loads(raw);assert manifest['exclusions']==['SHA256.json','SEAL.json']
paths={p.relative_to(HERE).as_posix():p for p in HERE.rglob('*') if p.is_file() and p.relative_to(HERE).as_posix() not in {'SHA256.json','SEAL.json'}}
assert set(paths)==set(manifest['files'])
for name,p in paths.items():
    data=p.read_bytes();row=manifest['files'][name];assert len(data)==row['bytes'] and sha(data)==row['sha256'],name
seal=load(HERE/'SEAL.json');assert seal['manifestSha256']==fixed and seal['payloadFiles']==len(paths)
for row in load(HERE/'SOURCE-PINS.json'):
    data=(HERE/row['snapshot']).read_bytes();assert len(data)==row['bytes'] and sha(data)==row['sha256']
review=load(HERE/'REVIEW.json');assert review['status']=='pass_preparation_only' and not review['findings']
assert sha((HERE/'inputs/integration/SHA256.json').read_bytes())==review['integrationManifestSha256']
assert sha((HERE/'inputs/r2/SHA256.json').read_bytes())==review['r2ManifestSha256']
assert sha((HERE/'inputs/r2-review/SHA256.json').read_bytes())==review['r2ReviewManifestSha256']
assert sha((HERE/'inputs/preparation/PREPARATION.json').read_bytes())==review['preparationReceiptSha256']
assert sha((HERE/'inputs/preparation/prepare_application.py').read_bytes())==review['preparationScriptSha256']
prep_pins=load(HERE/'PREPARATION-PINS.json')['files']
assert {p.relative_to(HERE/'inputs/preparation').as_posix() for p in (HERE/'inputs/preparation').rglob('*') if p.is_file()}==set(prep_pins)
for name,row in prep_pins.items():
    data=(HERE/'inputs/preparation'/name).read_bytes();assert len(data)==row['bytes'] and sha(data)==row['sha256']
host=load(HERE/'HOST-MERGE-REVIEW.json')
assert (host['selectedMethods'],host['addedHelpers'],host['untouchedMethods'])==(9,12,114)
assert all(r['originalErasedBytesEqual'] and r['allCandidateMethodBytesEqual'] and r['outsideOriginalBytesPreserved'] for r in host['hosts'])
closure=load(HERE/'DESCRIPTOR-CLOSURE-REVIEW.json')
assert closure['allRelevantDescriptorsUniqueOrAbsent'] and not closure['binaryDEXDescriptorUniquenessVerified']
assert (closure['existingClassCount'],closure['newClassCount'],closure['changedExisting'],closure['byteIdenticalExisting'])==(13,8,4,9)
scan=load(HERE/'SCANNED-SMALI-PINS.json')
assert len(scan['files'])==11241 and not closure['declarationErrors']
assert all(len(r['descriptors'])==r['classDeclarations']==1 for r in scan['files'])
assert load(HERE/'LIVE-PREIMAGES.json')['recheckedAfterReview']
for label in ['independent-preparation-r1','supplement-source-pins']:
    record=load(HERE/'commands'/label/'COMMAND.json');assert record['exitCode']==0
    for name in ['stdout','stderr']:
        row=record[name];data=(HERE/row['path']).read_bytes();assert len(data)==row['bytes'] and sha(data)==row['sha256']
assert not any(review[k] for k in ['runtimeVerified','srRootCauseProven','srRecoveryProven']) and review['realPositiveSamples']==0
assert not any(review['acceptance'][k] for k in ['productionApplied','generatedClassesCopied','generationPerformed','finalAPKAccepted','aepAccepted','deviceAcceptance'])
print(json.dumps(dict(status='PASS-read-only-preparation-review-seal',manifestSha256=fixed,payloadFiles=len(paths),payloadBytes=sum(r['bytes'] for r in manifest['files'].values()),reviewStatus=review['status'],findings=0,hostMethods=21,untouchedMethods=114,closureEntries=21,smaliSourceFilesScanned=11241,binaryDEXDescriptorVerification=False,runtimeVerified=False,srRecoveryProven=False,realPositiveSamples=0,writes=False)))
