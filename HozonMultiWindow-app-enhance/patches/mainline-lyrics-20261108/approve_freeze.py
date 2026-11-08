"""Record the received coordinator review against exact source and generation hashes."""
from pathlib import Path
import json,sys
HERE=Path(__file__).resolve().parent;PROJECT=HERE.parents[1]
sys.path.insert(0,str(PROJECT/'scripts'))
from release_contract import require,sha,load_plan,check_changes,check_feature_generation,check_historical_hosts
review=PROJECT.parent/'specs/enhancement-roadmap/parallel-20261107/dispatch-20261108/coordinator-progress-fix-review-20261108.json'
require(sha(review)=='ae3db11420b98c8bfcc4e8a951fce272477ece32c8b614a11d63957365eadaa1','Coordinator approval changed')
path,plan,previous=load_plan(ready=False)
require(plan['enhancementRevision']=='V2.0.8' and plan['reviewed'] is False,'Unexpected approval state')
check_changes(plan,previous);check_feature_generation(plan);check_historical_hosts(plan)
plan['reviewed']=True
path.write_text(json.dumps(plan,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
reservation=HERE/'RELEASE-RESERVATION.json';record=json.loads(reservation.read_text(encoding='utf-8'))
record.update({'reviewed':True,'planSha256':sha(path),'coordinatorReview':str(review),'coordinatorReviewSha256':sha(review),
               'generation':plan['featureGeneration'],'frozen':False})
reservation.write_text(json.dumps(record,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
print(json.dumps({'reviewed':True,'planSha256':sha(path),'metadataSha256':sha(PROJECT/'metadata/aep.json')}))
