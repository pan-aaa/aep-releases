"""Prepare exact reviewed Owner integration paths; never stage unrelated files."""
from pathlib import Path
import hashlib,json,subprocess
P=Path(__file__).resolve().parent;R=P.parents[1]
sha=lambda p:hashlib.sha256(p.read_bytes()).hexdigest()
read=lambda p:json.loads(p.read_bytes())
receipt=read(P/'PRODUCTION-REVIEW-RECEPTION.json')
assert receipt['status']=='accepted-owner-production-integration'
assert not receipt['releaseApproved']
V=R/'patches/strict-app-owner-production-review-20261112'
genpath=R/'.work/feature-generation-7ou7p3ud/report.json'
assert sha(genpath)=='5a2e080fb0981c21d522a8dd4616cb8f6dff9ce8270d4d265416274b6afe39fd'
freeze=read(R/'patches/search-diagnostics-release-freeze-20261112/FREEZE.json')['inputs']
paths=set()
for row in read(P/'APPLICATION.json')['files']:
    assert sha(R/row['path'])==row['afterSha256']
    paths.add(row['path'])
for row in read(genpath)['generated']:
    rel=row['path'];assert sha(R/rel)==row['sha256']
    if freeze.get(rel)!=row['sha256']:paths.add(rel)
for folder in [P/'before',P/'diffs']:
    paths.update(p.relative_to(R).as_posix() for p in folder.rglob('*') if p.is_file())
for p in P.iterdir():
    if p.is_file():paths.add(p.relative_to(R).as_posix())
for rel in ['validation-candidate/REPORT.json','validation-candidate/SDK-ACTUAL-HOST-ABI.json',
            'validation-candidate/READBACK-MISMATCHES.json','validation-candidate/ACTUAL-HOST-INPUTS.json']:
    paths.add((P/rel).relative_to(R).as_posix())
for rel in ['MANIFEST.json','SEAL.json','POST-SEAL-VERIFICATION.json']+[row['path'] for row in read(V/'MANIFEST.json')['files']]:
    paths.add((V/rel).relative_to(R).as_posix())
paths.update(['metadata/release-plan.json',genpath.relative_to(R).as_posix(),
              'docs/app-enhance-work-log.md','docs/roadmap-static-frontier-v222-20261112.md',
              '../specs/enhancement-roadmap/map.md'])
paths.discard((P/'COMMIT-PATHS.txt').relative_to(R).as_posix())
pending=subprocess.run(['git','-c','core.longpaths=true','diff','--cached','--name-only'],cwd=R,capture_output=True,check=True)
assert not pending.stdout.strip(),'Existing index must be inspected, not overwritten'
(P/'COMMIT-PATHS.txt').write_text('\n'.join(sorted(paths))+'\n',encoding='utf-8')
print(json.dumps(dict(exactPaths=len(paths),pathspec=(P/'COMMIT-PATHS.txt').relative_to(R).as_posix())))
