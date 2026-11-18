"""Prepare a precise text-only integration commit; preserve unrelated changes."""
from pathlib import Path
import hashlib
import json
import subprocess
import sys
P=Path(__file__).resolve().parent
R=P.parent.parent
G=R.parent
def read(p):return json.loads(p.read_bytes())
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def git(*args):return subprocess.check_output(['git','-c','core.longpaths=true',*args],cwd=G)
assert Path.cwd().resolve()==R and sys.dont_write_bytecode and not sys.flags.optimize
candidate=read(P/'CANDIDATE.json');integration=read(P/'INTEGRATION.json')
assert git('symbolic-ref','--short','HEAD').strip()==b'main'
assert git('rev-parse','HEAD').decode().strip()==candidate['baseCommit']
assert not git('diff','--cached','--name-only','-z')
assert integration['status']=='media_recovery_round2_static_integration_verified'
assert not integration['reviewed'] and not integration['runtimeVerified'] and not integration['fullApkBuilt']
prefix=R.name+'/'
production=set(integration['changedProductionInputs'])
actual={p.decode().removeprefix(prefix) for p in git('diff','--name-only','-z','--',prefix+'target',prefix+'scripts',prefix+'metadata').split(b'\0') if p}
assert actual==production,(actual,production)
plan=read(R/'metadata/release-plan.json')
assert plan['reviewed'] is False and plan['featureGeneration']['sha256']==integration['generation']['sha256']
names=set(production)|{integration['generation']['path'],'docs/app-enhance-work-log.md','docs/media-static-recovery-round2-20261118.md'}
manifest=P/'COMMIT-PATHS.json';assert not manifest.exists()
directories=[P,R/'patches/browser-disconnect-recovery-20261118',R/'patches/pause-state-recovery-20261118',R/'patches/view-lifecycle-recovery-20261118']
directories.extend(R/('patches/media-recovery-round2-'+axis+'-20261118') for axis in ['standards','spec'])
extensions={'.java','.smali','.json','.md','.py','.txt','.diff'}
for directory in directories:
    assert directory.is_dir()
    for path in directory.rglob('*'):
        if not path.is_file():continue
        rel=path.relative_to(directory).as_posix()
        if directory==P and rel.startswith('validation-candidate/'):
            if rel not in {'validation-candidate/REPORT.json','validation-candidate/SDK-ACTUAL-HOST-ABI.json','validation-candidate/ACTUAL-HOST-INPUTS.json','validation-candidate/READBACK-MISMATCHES.json'}:continue
        assert path.suffix in extensions,path
        names.add(path.relative_to(R).as_posix())
names.add(manifest.relative_to(R).as_posix())
for name in names:
    path=R/name
    assert path.resolve().is_relative_to(R.resolve()) and (path==manifest or path.is_file()),name
    assert path.suffix in extensions,name
for name,row in read(R/'patches/pause-boundary-mainline-20261115/PRESERVATION.json')['unrelatedFiles'].items():
    assert sha(R/name)==row['sha256'] and (R/name).stat().st_size==row['bytes'],name
receipt=dict(scope='media-recovery-round2-reviewed-static-integration',sourceCommit=candidate['baseCommit'],paths=sorted(prefix+n for n in names),
    productionPaths=sorted(production),noBinaryArtifacts=True,unrelatedFilesPreserved=3,reviewed=False,runtimeVerified=False)
with manifest.open('x',encoding='utf-8',newline='\n') as f:json.dump(receipt,f,ensure_ascii=False,indent=2);f.write('\n')
print(json.dumps(dict(paths=len(names),manifestSha256=sha(manifest))))
