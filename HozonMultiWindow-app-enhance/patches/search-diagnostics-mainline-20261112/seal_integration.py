"""Seal production integration evidence before independent release review."""
from pathlib import Path
import argparse
import hashlib
import json
import sys

P = Path(__file__).resolve().parent
R = P.parents[1]
sys.path.insert(0, str(R/'scripts'))
from reverify_release import inventory
from release_contract import (load_plan,check_changes,check_feature_generation,
                              check_historical_hosts,verify_versions)
sha = lambda p: hashlib.sha256(p.read_bytes()).hexdigest()
read = lambda p: json.loads(p.read_bytes())
def save(name, data):
    with (P/name).open('x', encoding='utf-8', newline='\n') as stream:
        json.dump(data, stream, ensure_ascii=False, indent=2)
        stream.write('\n')

args=argparse.ArgumentParser()
args.add_argument('--check', action='store_true')
opt=args.parse_args()
if not opt.check:
    assert not (P/'SEAL.json').exists()
    _,plan,history=load_plan(ready=False)
    assert not plan['reviewed'] and plan['enhancementRevision']=='V2.0.22'
    check_changes(plan,history)
    check_feature_generation(plan)
    check_historical_hosts(plan)
    verify_versions(plan,read(R/'metadata/aep.json'))
    validation=read(P/'validation-candidate/REPORT.json')
    assert validation['status']=='passed' and validation['selectedClasses']==171
    assert validation['strictDebugOnlyReadbackEqual']
    assert validation['actualTargetUnchangedDuringValidation']
    assert validation['assembledDexSha256']=='4fc52fcf388e02bd02e536f74784b4c62ccd4ab70513ad5d767cb594cb89689b'
    assert read(P/'OFFLINE-REPORT.json')['status']=='passed'
    frozen=read(R/'patches/media-candidate-fusion-preflight-20261112-r2/FREEZE.json')['inputs']
    current=inventory()
    delta={name:dict(beforeSha256=frozen.get(name),afterSha256=current.get(name))
           for name in sorted(frozen.keys()|current.keys()) if frozen.get(name)!=current.get(name)}
    assert len(delta)==16, len(delta)
    expected={row['path'] for row in read(P/'APPLICATION.json')['files']}
    expected.update({'metadata/aep.json','metadata/release-plan.json'})
    prior=read(R/'.work/feature-generation-iq7s0ufs/report.json')
    prior_hashes={row['class']:row['sha256'] for row in prior['generated']}
    generation=read(R/plan['featureGeneration']['report'])
    expected.update(row['path'] for row in generation['generated']
                    if prior_hashes.get(row['class'])!=row['sha256'])
    assert set(delta)==expected
    assert not any(row['afterSha256'] is None for row in delta.values())
    save('PRODUCTION-SNAPSHOT.json',dict(inputs=current, deltaFromV221=delta,
        sourceGeneration=plan['featureGeneration'], cumulativeOverlayCount=len(plan['allowedChanges']),
        independentProductionReviewPassed=False, runtimeVerified=False))
    values={p.relative_to(P).as_posix():sha(p) for p in sorted(P.rglob('*')) if p.is_file()
            and p.name not in ('MANIFEST.json','SEAL.json')}
    save('MANIFEST.json',dict(files=values))
    save('SEAL.json',dict(manifestSha256=sha(P/'MANIFEST.json'),files=len(values),
        productionSnapshotSha256=sha(P/'PRODUCTION-SNAPSHOT.json'),
        runtimeVerified=False, fullBuildStarted=False))
seal=read(P/'SEAL.json')
assert sha(P/'MANIFEST.json')==seal['manifestSha256']
assert sha(P/'PRODUCTION-SNAPSHOT.json')==seal['productionSnapshotSha256']
for name,expected in read(P/'MANIFEST.json')['files'].items():
    assert sha(P/name)==expected,name
assert inventory()==read(P/'PRODUCTION-SNAPSHOT.json')['inputs']
print(json.dumps(dict(status='verified',files=seal['files'],
    productionInputs=len(read(P/'PRODUCTION-SNAPSHOT.json')['inputs']),
    changesFromV221=len(read(P/'PRODUCTION-SNAPSHOT.json')['deltaFromV221']),
    sealSha256=sha(P/'SEAL.json'),manifestSha256=sha(P/'MANIFEST.json'),
    snapshotSha256=sha(P/'PRODUCTION-SNAPSHOT.json'))))
