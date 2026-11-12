"""Apply independently accepted diagnostic supplement to the existing three-repair production."""
from pathlib import Path
import argparse,hashlib,json,shutil,sys
P=Path(__file__).resolve().parent;R=P.parent.parent;D=R/'patches/three-repair-diagnostic-supplement-20261112';O=R/'patches/three-bug-mainline-integration-20261112'
sys.dont_write_bytecode=True;sys.path.insert(0,str(R/'scripts'))
from reverify_release import inventory
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def read(p):return json.loads(p.read_bytes())
def save(p,j):
 with p.open('x',encoding='utf-8',newline='\n') as f:json.dump(j,f,ensure_ascii=False,indent=2);f.write('\n')
parser=argparse.ArgumentParser();parser.add_argument('--review',required=True);parser.add_argument('--review-sha256',required=True);a=parser.parse_args()
assert Path.cwd().resolve()==R and not sys.flags.optimize and not (P/'RECEPTION.json').exists()
rp=R/a.review;assert rp.resolve().is_relative_to(R) and sha(rp)==a.review_sha256
review=read(rp);assert review['status']=='passed' and review['candidateAccepted'] is True
assert review['candidateSealSha256']=='351a1f9d21fd3eb425f712f7eb7586401612132fb236ea1e25f350a6e96c016a'
for axis in ['standards','spec','tools']:assert review[axis]['findingCount']==0 and not review[axis]['findings']
assert sha(D/'SEAL.json')==review['candidateSealSha256']
manifest_sha=sha(D/'MANIFEST.json')
assert manifest_sha==read(D/'SEAL.json')['manifestSha256']==review['candidateManifestSha256']
manifest=read(D/'MANIFEST.json');assert manifest['fileCount']==1564
actual_files={p.relative_to(D).as_posix() for p in D.rglob('*') if p.is_file() and p.relative_to(D).as_posix() not in {'MANIFEST.json','SEAL.json'}}
assert actual_files==set(manifest['files'])
for relative,pinned in manifest['files'].items():
 path=D/relative;assert path.resolve().is_relative_to(D.resolve()) and path.stat().st_size==pinned['bytes'] and sha(path)==pinned['sha256']
assert sha(O/'production-verification.json')=='994bade0acc3ad114f6e8b4c1460151e718444f3357d138db28f7969c559788c'
assert inventory()==read(O/'production-verification.json')['inputs']
changes=read(D/'CANDIDATE.json')['changes'];assert len(changes)==6
for row in changes:
 assert sha(R/row['path'])==row['beforeSha256'] and sha(D/'candidate/project'/row['path'])==row['afterSha256']
 assert sha(D/'before'/row['path'])==row['beforeSha256']
for name in ['validation-host/REPORT.json','offline-validation/REPORT.json']:assert read(D/name)['status']=='passed'
g=read(D/'candidate/project/.work/feature-generation-ufoptemf/report.json');assert g['status']=='passed' and g['installed'] and len(g['generated'])==146
assert all(sha(D/'candidate/project'/row['path'])==row['sha256'] for row in g['sources'])
shutil.copytree(O/'before-production',P/'before-production')
save(P/'INPUTS-BEFORE.json',read(O/'INPUTS-BEFORE.json'))
for row in changes:
 path=row['path'];dst=P/'before-supplement'/path;dst.parent.mkdir(parents=True,exist_ok=True);shutil.copyfile(R/path,dst)
assert not read(R/'metadata/release-plan.json')['reviewed']
received=read(O/'RECEPTION.json');targets={row['path']:row for row in received['targets']}
for row in changes:
 path=row['path'];src=D/'candidate/project'/path
 if path not in targets:
  targets[path]=dict(path=path,beforeSha256=row['beforeSha256'])
 targets[path].update(afterSha256=row['afterSha256'],source=str(src))
for row in changes:(R/row['path']).write_bytes((D/'candidate/project'/row['path']).read_bytes())
meta=read(R/'metadata/aep.json');text='【本轮新增诊断】旧手动抑制退休、选中音源自动恢复的确认/拒绝/结果、真实暂停回执确认、完整歌词暂停保留及失效均有固定事件；本地有界日志和离线导出，监控同时保留跟随域。新增事件落盘及实车效果待验证。\n'
assert '【本轮新增诊断】' not in meta['description'];meta['description']+=text
(R/'metadata/aep.json').write_text(json.dumps(meta,ensure_ascii=False,indent=2)+'\n',encoding='utf-8',newline='\n')
received.update(status='sources-applied-generation-pending',targets=list(targets.values()),approvedDescription=meta['description'],diagnosticSupplementReview=dict(path=a.review,sha256=a.review_sha256),diagnosticSupplementSealSha256=review['candidateSealSha256'])
save(P/'RECEPTION.json',received)
save(P/'EXPECTED-GENERATION.json',dict(sources={r['path']:r['sha256'] for r in g['sources']},classes={r['path']:r['sha256'] for r in g['generated']}))
print(json.dumps(dict(status='supplement-applied-production-generation-pending',newTargets=6,cumulativeTargets=len(targets),releaseApproved=False)))
