"""Apply only reviewed preview source files, leaving generation and approval to separate stages."""
from pathlib import Path
import json,sys,hashlib
ROOT=Path(__file__).resolve().parents[2];P=Path(__file__).resolve().parent
sys.path.insert(0,str(ROOT/'scripts'))
from release_contract import read_json,require,sha
from reverify_release import inventory
candidate=ROOT/'patches/lyric-intro-preview-v2-20261109'
review=read_json(candidate/'review/REVIEW.json')
require(review['standards']['findingCount']==review['spec']['findingCount']==0,'Unresolved candidate review')
require(review['status']=='passed','Review not passed')
sealed=read_json(candidate/'OUTPUT-SHA256.json')
for path,expected in sealed['files'].items():require(sha(candidate/path)==expected,'Candidate changed: '+path)
before=read_json(P/'INPUTS-BEFORE.json');require(inventory()==before,'Production drift before exact apply')
inputs=read_json(candidate/'INPUT.json')['inputs'];require(len(inputs)==3,'Unexpected source count')
for row in inputs:
 target=ROOT/row['path'];require(sha(target)==row['sha256'],'Source preimage differs')
plan_path=ROOT/'metadata/release-plan.json';old_plan=plan_path.read_bytes();plan=read_json(plan_path)
require(plan['reviewed'] and plan['enhancementRevision']=='V2.0.14','Not the reviewed V214 baseline')
plan['reviewed']=False;plan['enhancementRevision']='V2.0.15'
writes={}
for row in inputs:
 target=ROOT/row['path'];rel=target.relative_to(ROOT/'target/java');backup=P/'before'/row['path'];backup.parent.mkdir(parents=True,exist_ok=True);backup.write_bytes(target.read_bytes())
 data=(candidate/'java'/rel).read_text(encoding='utf-8');ending='\r\n' if b'\r\n' in target.read_bytes() else '\n';writes[target]=data.replace('\n',ending).encode('utf-8')
writes[plan_path]=(json.dumps(plan,ensure_ascii=False,indent=2)+'\n').encode('utf-8')
backups={path:path.read_bytes() for path in writes}
try:
 for path,data in writes.items():path.write_bytes(data)
 current=inventory();delta={path for path in current if current[path]!=before[path]}
 require(delta=={path.relative_to(ROOT).as_posix() for path in writes},'Unexpected exact apply delta')
except BaseException:
 for path,data in backups.items():path.write_bytes(data)
 require(inventory()==before,'Rollback did not preserve baseline')
 raise
result={'status':'sources-applied-generation-pending','revision':'V2.0.15','candidateReviewSha256':sha(candidate/'review/REVIEW.json'),'appliedSources':[row['path'] for row in inputs],'fullBuildStarted':False,'runtimeVerified':False}
(P/'RECEPTION.json').write_text(json.dumps(result,ensure_ascii=False,indent=2)+'\n',encoding='utf-8');print(json.dumps(result))
