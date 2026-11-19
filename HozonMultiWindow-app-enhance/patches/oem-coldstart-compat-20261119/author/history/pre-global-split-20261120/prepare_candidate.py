from pathlib import Path
import hashlib,json,shutil

P=Path(__file__).resolve().parent;R=P.parents[2]
L=R/'patches/neta-upstream-compat-20261119/author-r3'
S=P/'candidate/target/java'
assert not (P/'candidate').exists(),'Do not overwrite existing candidate evidence'
assert not (P/'INPUTS.json').exists(),'Do not overwrite a fixed baseline'

def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def row(p):return dict(path=p.relative_to(R).as_posix(),sha256=sha(p),bytes=p.stat().st_size)
def save(p,v):p.write_text(json.dumps(v,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
assert sha(L/'SOURCE-SEAL.json')=='3f085b21777358d228f23c3a8844a02d4021f47e2716aac5f9f7c60ceadc9026'
assert sha(L/'VERIFICATION.json')=='740850a8c6ff10a754e96c97741dd6ae76900e2459e1dea7cc9678a3c7415a4a'
lyrics=json.loads((L/'SOURCE-SEAL.json').read_bytes())
assert len(lyrics['sourceClosure'])==49
sources=[]
for previous in lyrics['sourceClosure']:
    fixed=R/previous['path'];assert sha(fixed)==previous['sha256']
    rel=fixed.relative_to(L/'candidate')
    src=R/rel
    assert sha(src)==previous['sha256'],'Root must integrate the fixed r3 source closure before this baseline: '+str(rel)
    dst=P/'candidate'/rel;dst.parent.mkdir(parents=True,exist_ok=True);shutil.copyfile(src,dst)
    sources.append(row(src))
excluded={'com/hozonauto/multiwindow/roadtest/RoadTestLog.java','com/hozonauto/multiwindow/roadtest/SrLogStore.java'}
actual={p.relative_to(R).as_posix() for p in (R/'target/java').rglob('*.java') if p.relative_to(R/'target/java').as_posix() not in excluded}
assert actual=={x['path'] for x in sources},'Production source closure changed'
base='target/decoded/smali_classes3/com/hozonauto/netahome/dockcard/media/'
hosts=[]
for name in ['MediaStatusManager.smali','MediaStatusManager$3.smali','MediaStatusManager$4.smali']:
    src=R/(base+name);dst=P/'candidate'/(base+name);dst.parent.mkdir(parents=True,exist_ok=True);shutil.copyfile(src,dst);hosts.append(row(src))
watched=['metadata/local-tools.json','metadata/feature-generation.json','scripts/regenerate_features.py','scripts/regenerate_logging.py',
    'scripts/release_contract.py','scripts/smali_static_checks.py','scripts/snapshot_log_methods.py','scripts/verify_release.py',
    'patches/oem-coldstart-audit-20261119/REPORT.md','patches/oem-coldstart-audit-20261119/C03-DESIGN.md',
    'patches/oem-coldstart-audit-20261119/INPUTS.json']
save(P/'INPUTS.json',dict(baseline='Post-lyrics-r3 production source closure; root owns production integration',sourceInputs=sources,hostInputs=hosts,
    watchedFiles=[row(R/x) for x in watched],baselineReceipts=[row(L/'SOURCE-SEAL.json'),row(L/'VERIFICATION.json')],
    designInputs=[row(P/'DESIGN.md'),row(P/'REVIEW-NOTES.md')],sourceRoot=S.relative_to(R).as_posix(),
    productionWrites=False,installed=False,unitTestsRun=False,syntheticEvents=False,fullApkBuilt=False,deviceOperations=0))
shutil.copyfile(L/'prepare_generation.py',P/'prepare_generation.py')
print(json.dumps(dict(sources=len(sources),hostInputs=len(hosts),inputsSha256=sha(P/'INPUTS.json'))))
