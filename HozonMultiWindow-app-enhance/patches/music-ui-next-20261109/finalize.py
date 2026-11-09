"""Bind the current UI/discovery delta to generation, combined ABI and release contracts."""
from pathlib import Path
import json
import sys

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[1]
sys.path.insert(0, str(ROOT/'scripts'))
from release_contract import (read_json, sha, require, method_delta, outside_methods, digest,
    check_changes, check_feature_generation, check_historical_hosts, verify_versions)
from reverify_release import inventory

def write(path, value):
    ending = '\r\n' if path.exists() and b'\r\n' in path.read_bytes() else '\n'
    path.write_bytes((json.dumps(value, ensure_ascii=False, indent=2)+'\n').replace('\n', ending).encode())

require(len(sys.argv)==2, 'Pass the completed feature generation report')
destination = HERE/'production-verification.json'
require(not destination.exists(), 'Preserve completion receipt')
before = read_json(HERE/'INPUTS-BEFORE.json')
generation = ROOT/sys.argv[1]
feature = read_json(generation)
require(feature['status']=='passed' and feature['installed'] and feature['inputsUnchanged'], 'Generation failed')
verification = read_json(HERE/'verification.json')
require(verification['status']=='passed' and sha(ROOT/verification['report'])==verification['sha256'], 'Combined check failed')
combined = read_json(ROOT/verification['report'])
require(combined['featureReportSha256']==sha(generation), 'Generation binding differs')
require(all(sha(ROOT/p)==h for p,h in combined['inputs'].items()), 'Combined input drift')
require(not combined['staticChecks']['errors'] and not combined['staticChecks']['unresolvedInheritedMembers'], 'ABI failed')
require(all(row['exitCode']==0 for row in feature['commands']+combined['commands']), 'Verification command failed')
current = inventory()
source_names = {'SmallLyricView', 'LyricHost', 'ExternalLyrics', 'SourceCard', 'SourceCapabilities',
                'SourceCatalog', 'SourceDiscovery', 'SourcePicker', 'SourceDirectory',
                'SourceRuntime', 'SelectionGuard', 'SourceBar'}
source_paths = {row['path'] for row in feature['sources'] if Path(row['path']).stem in source_names}
generated_paths = {row['path'] for row in feature['generated']
                   if row['class'].split('/')[-1].split('$')[0].rstrip(';') in source_names}
allowed = source_paths | generated_paths | {'metadata/feature-generation.json',
    'target/decoded/smali_classes3/com/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper.smali'}
delta = {p for p in before.keys()|current.keys() if before.get(p)!=current.get(p)}
require(delta<=allowed|{'metadata/release-plan.json','metadata/aep.json'} and not before.keys()-current.keys(), 'Unexpected delta: '+str(delta-allowed))
plan_path = ROOT/'metadata/release-plan.json'
plan = read_json(plan_path)
require(not plan['reviewed'] and plan['enhancementRevision']=='V2.0.13', 'Wrong preparation state')
plan['featureGeneration']={'report':sys.argv[1], 'sha256':sha(generation)}
for item in plan['allowedChanges']:
    path = ROOT/'target/decoded'/item['path']
    item['afterSha256']=sha(path)
    if item['beforeSha256'] is not None and path.suffix=='.smali':
        left, right = (ROOT/item['beforeFile']).read_bytes(), path.read_bytes()
        item['methods']=method_delta(left,right)
        item['outsideMethodsBeforeSha256']=digest(outside_methods(left).encode())
        item['outsideMethodsAfterSha256']=digest(outside_methods(right).encode())
history=read_json(ROOT/plan['previousRecord']['path'])
require(sha(ROOT/plan['previousRecord']['path'])==plan['previousRecord']['sha256'], 'History drift')
check_changes(plan,history)
check_feature_generation(plan)
check_historical_hosts(plan)
meta_path=ROOT/'metadata/aep.json'
meta=read_json(meta_path)
lines=meta['description'].splitlines()
lines=[line for line in lines if not line.startswith('【音乐卡片】')]
lines[1]='【增强修订】V2.0.13（小卡歌词空间、状态提示、音源发现及广播生命周期修复）'
lines.insert(2,'【音乐卡片】小卡默认隐藏进度条，为歌词留出空间；大卡保留既有进度。歌手栏仅显示歌手，外部搜词等待与失败状态移至歌词框，状态不计为歌词显示成功。音源管理补充Media3服务及已有合法授权下的系统播放会话发现，加入状态以桌面实际音源列表为准；原厂仅备注、不按包名强映射，原厂及第三方均可增减，移除选择持久保留。实际像素、发现和连接能力待驻车验收。')
meta['description']='\n'.join(lines)
verify_versions(plan,meta)
write(plan_path,plan)
write(meta_path,meta)
current=inventory()
delta={p for p in before.keys()|current.keys() if before.get(p)!=current.get(p)}
require(delta <= allowed|{'metadata/release-plan.json','metadata/aep.json'}, 'Unexpected final delta')
result={'status':'passed','revision':'V2.0.13','featureGeneration':plan['featureGeneration'],
        'combinedVerification':verification,'featureClasses':len(feature['generated']),
        'changedProductionFiles':{p:{'beforeSha256':before.get(p),'afterSha256':current[p]} for p in sorted(delta)},
        'inputs':current,'preservedInputs':len(current)-len(delta),'unitTestsRun':False,
        'runtimeVerified':False,'reviewedReleaseApproved':False,'fullBuildStarted':False,
        'historicalLifecycleReceipt':'patches/lifecycle-next-20261109/production-verification.json'}
write(destination,result)
print(json.dumps({'status':'passed','changedInputs':len(delta),'featureClasses':len(feature['generated'])}))
