from pathlib import Path
import json,sys,argparse
ROOT=Path(__file__).resolve().parents[2];P=Path(__file__).resolve().parent
sys.path.insert(0,str(ROOT/'scripts'))
from reverify_release import inventory
from release_contract import read_json,sha,require,method_delta,outside_methods,digest,check_changes,check_feature_generation,check_historical_hosts,verify_versions
require(not (P/'production-verification.json').exists(),'Preserve receipt')
parser=argparse.ArgumentParser();parser.add_argument('--generation',required=True);parser.add_argument('--combined',required=True);args=parser.parse_args()
generation=args.generation;combined=args.combined
f=read_json(ROOT/generation);c=read_json(ROOT/combined)
require(f['status']=='passed' and f['installed'] and f['inputsUnchanged'],'Generation failed')
require(c['status']=='passed' and c['featureReportSha256']==sha(ROOT/generation),'Combined binding failed')
require(not c['staticChecks']['errors'] and not c['staticChecks']['unresolvedInheritedMembers'],'Combined ABI failure')
require(all(row['exitCode']==0 for row in f['commands']+c['commands']),'Command failure')
require(all(sha(ROOT/path)==h for path,h in c['inputs'].items()),'Combined input changed')
before=read_json(P/'INPUTS-BEFORE.json');current=inventory();names={'LyricHost','SmallLyricView','ExternalLyrics'}
allowed={row['path'] for row in f['sources'] if Path(row['path']).stem in names}
allowed|={row['path'] for row in f['generated'] if row['class'].split('/')[-1].split('$')[0].rstrip(';') in names}
allowed|={'metadata/release-plan.json','metadata/aep.json'}
delta={path for path in before.keys()|current.keys() if before.get(path)!=current.get(path)}
require(delta<=allowed and not before.keys()-current.keys(),'Unexpected production changes')
plan=read_json(ROOT/'metadata/release-plan.json');require(not plan['reviewed'] and plan['enhancementRevision']=='V2.0.15','Wrong preparation state')
plan['featureGeneration']={'report':generation,'sha256':sha(ROOT/generation)}
for item in plan['allowedChanges']:
 path=ROOT/'target/decoded'/item['path'];item['afterSha256']=sha(path)
 if item['beforeSha256'] is not None and path.suffix=='.smali':
  left,right=(ROOT/item['beforeFile']).read_bytes(),path.read_bytes()
  item['methods']=method_delta(left,right)
  item['outsideMethodsBeforeSha256']=digest(outside_methods(left).encode())
  item['outsideMethodsAfterSha256']=digest(outside_methods(right).encode())
history=read_json(ROOT/plan['previousRecord']['path']);check_changes(plan,history);check_feature_generation(plan);check_historical_hosts(plan)
meta=read_json(ROOT/'metadata/aep.json');lines=[line for line in meta['description'].splitlines() if not line.startswith('【本轮歌词】')]
lines[1]='【增强修订】V2.0.15（片头等待时预览首句，覆盖第三方与开头空行）'
lines.insert(2,'【本轮歌词】首句开始前在歌词框中间显示等待提示、下一行按歌手普通色预览已读取首句；到时间后沿原进度高亮。覆盖开头空时间行与合法第三方会话经验歌词，保留文档空行及时间戳、曲中休止、身份和匹配规则，不把预览计为歌词成功。未新增严格原生供词或合成片头元信息；大小卡和主题像素待实车验证。')
meta['description']='\n'.join(lines);verify_versions(plan,meta)
for path,value in [(ROOT/'metadata/release-plan.json',plan),(ROOT/'metadata/aep.json',meta)]:path.write_text(json.dumps(value,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
current=inventory();delta={path for path in before.keys()|current.keys() if before.get(path)!=current.get(path)}
require(delta<=allowed and not before.keys()-current.keys(),'Unexpected final production changes')
result={'status':'passed','revision':'V2.0.15','featureGeneration':plan['featureGeneration'],'combinedVerification':{'report':combined,'sha256':sha(ROOT/combined)},'featureClasses':len(f['generated']),'changedProductionFiles':{path:{'beforeSha256':before.get(path),'afterSha256':current[path]} for path in sorted(delta)},'inputs':current,'preservedInputs':len(current)-len(delta),'sourceReview':{'path':'patches/lyric-intro-preview-v2-20261109/review/REVIEW.json','sha256':sha(ROOT/'patches/lyric-intro-preview-v2-20261109/review/REVIEW.json')},'runtimeVerified':False,'fullBuildStarted':False,'reviewedReleaseApproved':False,'unitTestsRun':False}
(P/'production-verification.json').write_text(json.dumps(result,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
print(json.dumps({'status':'passed','changedProductionInputs':len(delta),'preserved':result['preservedInputs'],'featureClasses':len(f['generated']),'combinedCounts':c['staticChecks']['counts']}))
