"""Freeze or recheck the sole production input set after the release plan is approved."""
from pathlib import Path
import argparse,hashlib,json,sys
HERE=Path(__file__).resolve().parent;PROJECT=HERE.parents[1]
sys.path.insert(0,str(PROJECT/'scripts'))
from release_contract import require,sha,load_plan,check_changes,check_feature_generation,check_historical_hosts,verify_versions,current_inputs
parser=argparse.ArgumentParser();parser.add_argument('--check',action='store_true');args=parser.parse_args()
def inventory():
    values={'target/decoded/'+p:s for p,s in current_inputs().items()}
    for root,glob in [('target/java','*.java'),('scripts','*.py'),('metadata','*.json')]:
        for p in sorted((PROJECT/root).rglob(glob)):values[p.relative_to(PROJECT).as_posix()]=sha(p)
    return dict(sorted(values.items()))
path=HERE/'FREEZE.json'
if args.check:
    frozen=json.loads(path.read_text(encoding='utf-8'))
    require(frozen['frozen'] is True and inventory()==frozen['inputs'],'Frozen production inputs changed')
    for p,s in frozen['evidence'].items():require(sha(PROJECT/p)==s,'Frozen verification evidence changed')
    print(json.dumps({'status':'passed','inputSetSha256':frozen['inputSetSha256'],'inputCount':len(frozen['inputs'])}))
else:
    require(not path.exists(),'Existing freeze; explicit thaw required')
    _,plan,previous=load_plan()
    require(plan['enhancementRevision']=='V2.0.8','Wrong stage revision')
    check_changes(plan,previous);check_feature_generation(plan);check_historical_hosts(plan)
    verify_versions(plan,json.loads((PROJECT/'metadata/aep.json').read_text(encoding='utf-8')))
    evidence={}
    for pointer in ['verification.json','resource-verification.json']:
        summary=json.loads((HERE/pointer).read_text(encoding='utf-8'))
        require(summary['status']=='passed' and sha(Path(summary['report']))==summary['sha256'],'Verification evidence not passed')
        evidence[Path(summary['report']).relative_to(PROJECT).as_posix()]=summary['sha256']
    evidence[plan['featureGeneration']['report']]=plan['featureGeneration']['sha256']
    values=inventory();digest=hashlib.sha256(json.dumps(values,sort_keys=True,separators=(',',':')).encode()).hexdigest()
    record={'frozen':True,'revision':'V2.0.8','profile':'historical','project':str(PROJECT),'inputs':values,'inputSetSha256':digest,
            'evidence':evidence,'buildOwnerThread':'01a1b52c-b023-7ea1-a393-445e36c96569','fullBuildStarted':False,
            'sourcePickerIncluded':False,'strictNativeComplete':False,'runtime':'unverified',
            'rule':'No target/metadata/scripts writes until the sole build finishes or the coordinator explicitly thaws this snapshot.'}
    path.write_text(json.dumps(record,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
    print(json.dumps({'status':'frozen','inputSetSha256':digest,'inputCount':len(values),'freezeSha256':sha(path)}))
