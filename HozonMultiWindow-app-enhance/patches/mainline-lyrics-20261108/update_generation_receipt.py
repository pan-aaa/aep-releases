"""Refresh only the exact regenerated class hashes after a documented source repair."""
from pathlib import Path
import argparse,json,sys
HERE=Path(__file__).resolve().parent;PROJECT=HERE.parents[1]
sys.path.insert(0,str(PROJECT/'scripts'))
from release_contract import require,sha,load_plan,check_changes,check_feature_generation,check_historical_hosts
p=argparse.ArgumentParser();p.add_argument('report');args=p.parse_args()
path,plan,previous=load_plan(ready=False)
require(plan['enhancementRevision']=='V2.0.8' and plan['reviewed'] is False,'Frozen or unexpected plan')
source=PROJECT/args.report;generation=json.loads(source.read_text(encoding='utf-8'))
require(generation['status']=='passed' and generation['installed'],'New generation failed')
old=json.loads((PROJECT/plan['featureGeneration']['report']).read_text(encoding='utf-8'))
require(old['dexClasses']==generation['dexClasses'],'Class closure changed beyond repair')
generated={item['path'][len('target/decoded/'):]:item for item in generation['generated']}
changes=[]
for item in plan['allowedChanges']:
    if item['path'] in generated:
        new=generated[item['path']]['sha256']
        if new!=item['afterSha256']:changes.append({'path':item['path'],'beforeSha256':item['afterSha256'],'afterSha256':new})
        item['afterSha256']=new
plan['featureGeneration']={'report':args.report,'sha256':sha(source)}
check_changes(plan,previous);check_feature_generation(plan);check_historical_hosts(plan)
path.write_text(json.dumps(plan,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
receipt={'reason':'Preserve OEM progress for null lyric metadata under unchanged selection/ingress; provider still requires track.',
         'generation':plan['featureGeneration'],'changedGeneratedClasses':changes}
(HERE/'progress-fix-generation.json').write_text(json.dumps(receipt,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
print(json.dumps(receipt,ensure_ascii=False))
