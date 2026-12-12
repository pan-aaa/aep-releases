"""Bind only the authorized V230 delta to existing fail-closed release contracts."""
from pathlib import Path
import hashlib,json,sys,shutil
P=Path(__file__).resolve().parent; R=P.parent.parent
sys.path.insert(0,str(R/'scripts'))
from release_contract import file_map,method_delta,outside_methods,check_changes,check_feature_generation,check_historical_hosts,verify_versions
assert Path.cwd()==R and sys.dont_write_bytecode and not sys.flags.optimize
W=R/'.work/perf-log-fix-20261121'
sha=lambda p:hashlib.sha256(p.read_bytes()).hexdigest()
read=lambda p:json.loads(p.read_text(encoding='utf-8'))
def save(p,d): p.write_text(json.dumps(d,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
assert not (P/'INTEGRATION.json').exists()
oldplan=read(W/'before/metadata/release-plan.json'); plan=read(R/'metadata/release-plan.json')
assert oldplan['enhancementRevision']=='V2.0.29' and plan['reviewed'] is False
assert all(plan[k]==v for k,v in oldplan.items() if k!='reviewed')
previous=read(R/plan['previousRecord']['path']); baseline=file_map(previous)
v229=read(R/'patches/v229-local-release-20261120/FREEZE.json')['inputs']
v229_receipt=read(R/'patches/v229-local-release-20261120/FINAL-RECEPTION.json')
assert v229_receipt['buildId']=='multiwindow-05.33.33-20261121-002804813'
fg_path=R/'.work/feature-generation-dxj2s91q/report.json'; fg=read(fg_path)
lg=R/'.work/logging-generation-yuw2dbfn'; logger=read(lg/'report.json')
assert fg['status']=='passed' and fg['installed'] and fg['inputsUnchanged'] and len(fg['generated'])==229
assert len(fg['sources'])==52 and all(c['exitCode']==0 for c in fg['commands'])
assert logger['inputs_unchanged'] and len(logger['dex_classes'])==5 and all(c['exit_code']==0 for c in logger['commands'])
assert all(i['byte_equal'] for i in logger['differences'])
assert not logger['added_classes_vs_manifest'] and not logger['removed_classes_vs_manifest']
for item in fg['generated']:
    assert sha(R/item['path'])==item['sha256']==sha(R/item['generatedPath'])
current={p.relative_to(R/'target/decoded').as_posix():sha(p) for p in (R/'target/decoded').rglob('*')
         if p.is_file() and not any(x in {'build','dist','__pycache__'} for x in p.relative_to(R/'target/decoded').parts)}
v229_dec={p[len('target/decoded/'):]:h for p,h in v229.items() if p.startswith('target/decoded/')}
delta=sorted(p for p in current.keys()|v229_dec.keys() if current.get(p)!=v229_dec.get(p))
required={
 'smali_classes2/com/hozonauto/multiwindow/roadtest/RoadTestLog.smali',
 'smali_classes2/com/hozonauto/multiwindow/roadtest/RoadTestLog$1.smali',
 'smali_classes2/com/hozonauto/multiwindow/roadtest/RoadTestLog$StateObservation.smali',
 'smali_classes2/com/hozonauto/adas/DrivingStatusHelper.smali',
 'smali_classes3/com/hozonauto/sr/util/SrUnityHelper.smali',
 'smali_classes3/com/hozonauto/sr/util/SrUnityHelper$2.smali'}
generated_nav={i['path'][len('target/decoded/'):] for i in fg['generated']
               if i['class']=='Lcom/hozonauto/multiwindow/collection/NavCollector;' or i['class'].startswith('Lcom/hozonauto/multiwindow/collection/NavCollector$')}
assert required<=set(delta) and set(delta)<=required|generated_nav,delta
allowed={i['path']:i for i in plan['allowedChanges']}
oldfg=read(R/oldplan['featureGeneration']['report'])
old_generated={i['path'][len('target/decoded/'):]:R/i['generatedPath'] for i in oldfg['generated']}
for relative in delta:
    assert relative in current, 'No deletions authorized'
    if relative in allowed:
        item=allowed[relative]
        assert item['beforeSha256']==baseline.get(relative)
        before=R/item['beforeFile'] if item['beforeSha256'] is not None else None
    else:
        item={'path':relative,'beforeSha256':baseline.get(relative)}; before=None
        if item['beforeSha256'] is not None:
            candidates=[W/'before/target/decoded'/relative,old_generated.get(relative)]
            source=next((p for p in candidates if p and p.is_file() and sha(p)==item['beforeSha256']),None)
            assert source is not None,relative
            before=P/'before/target/decoded'/relative; before.parent.mkdir(parents=True,exist_ok=True)
            with before.open('xb') as f: f.write(source.read_bytes())
            item['beforeFile']=before.relative_to(R).as_posix()
    item['afterSha256']=current[relative]
    if before:
        assert sha(before)==item['beforeSha256']
        item['methods']=method_delta(before.read_bytes(),(R/'target/decoded'/relative).read_bytes())
        item['outsideMethodsBeforeSha256']=hashlib.sha256(outside_methods(before.read_bytes()).encode()).hexdigest()
        item['outsideMethodsAfterSha256']=hashlib.sha256(outside_methods((R/'target/decoded'/relative).read_bytes()).encode()).hexdigest()
    allowed[relative]=item
plan['allowedChanges']=sorted(allowed.values(),key=lambda i:i['path'])
plan['enhancementRevision']='V2.0.30'
plan['loggingGeneration']={'directory':lg.relative_to(R).as_posix(),'reportSha256':sha(lg/'report.json')}
plan['featureGeneration']={'report':fg_path.relative_to(R).as_posix(),'sha256':sha(fg_path)}
meta=read(R/'metadata/aep.json'); oldmeta=read(W/'before/metadata/aep.json'); assert meta==oldmeta
meta['description']=('V1.3.1\n【增强修订】V2.0.30（日志阻塞修复与性能诊断·实车测试版）\n'
 '【日志修复】将诊断文件检查、锁定、轮转和追加写入移到单一后台线程；业务侧有界、非等待入队，队满/竞争/速率超限只丢诊断并计数，保留原文件保护和容量规则。\n'
 '【性能诊断】增加SR回调、任务准备/执行、Unity桥调用及图标状态通知边界的累计耗时和有限慢事件，每5秒汇总，无SR正文；桥返回不代表Unity消费或上屏。\n'
 '【验证范围】针对已实测RoadTestLog锁阻塞实施修复，卡顿快进是否全部消除及剩余瓶颈仍须实车验证；保留此前车1播放跟随诊断和车2暂停修补，尚不宣称两车全部问题根治。\n'
 '【V2.0.29历史说明】以下完整保留上一版累计记录，时态和验证结论对应当时版本。\n'
 +oldmeta['description'].split('\n',1)[1])
save(R/'metadata/aep.json',meta);save(R/'metadata/release-plan.json',plan)
verify_versions(plan,meta)
changes=check_changes(plan,previous,current)
features=check_feature_generation(plan); protected,overlays=check_historical_hosts(plan)
modified_nondecoded={
 'target/java/com/hozonauto/multiwindow/roadtest/RoadTestLog.java',
 'target/java/com/hozonauto/multiwindow/collection/NavCollector.java',
 'scripts/verify_release.py', 'metadata/aep.json','metadata/release-plan.json',
 'metadata/feature-generation.json','metadata/logging-generation-dependencies.json'}
for path,digest in v229.items():
    if not path.startswith('target/decoded/') and path not in modified_nondecoded:
        assert sha(R/path)==digest,'Unrelated input changed: '+path
for path in modified_nondecoded:
    before=W/'before'/path; assert before.is_file() and sha(before)==v229[path],path
    dest=P/'before'/path; dest.parent.mkdir(parents=True,exist_ok=True)
    if not dest.exists(): shutil.copyfile(before,dest)
source_rows={p:{'beforeSha256':v229[p],'afterSha256':sha(R/p)} for p in sorted(modified_nondecoded)}
receipt={'status':'integrated-static-verified-not-runtime-verified','revision':'V2.0.30',
 'userAuthorization':'按你的建议推进吧','changedDecodedFromV229':delta,'sourceChanges':source_rows,
 'loggingGeneration':plan['loggingGeneration'],'featureGeneration':plan['featureGeneration'],
 'cumulativeAllowedChanges':len(changes),'historicalProtected':len(protected),'hostOverlays':overlays,
 'localInstalledGenerationOnly':True,'unitTestsRun':False,'deviceOperations':0,'runtimeVerified':False,
 'previousLocalBuild':v229_receipt['buildId'],'prepareToolSha256':sha(Path(__file__))}
save(P/'INTEGRATION.json',receipt)
print(json.dumps({'status':receipt['status'],'delta':delta,'allowedChanges':len(changes),'sources':len(features['sources']),'generated':len(features['generated'])}))
