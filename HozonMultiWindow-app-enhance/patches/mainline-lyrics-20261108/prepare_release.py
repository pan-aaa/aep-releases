"""Prepare the exact reviewed stage-release contract; does not build or approve it."""
from pathlib import Path
import json,sys
HERE=Path(__file__).resolve().parent;PROJECT=HERE.parents[1]
sys.path.insert(0,str(PROJECT/'scripts'))
from release_contract import require,sha,load_plan,current_inputs,file_map,method_delta,outside_methods,digest,check_changes,check_feature_generation,check_historical_hosts,verify_versions
path,plan,previous=load_plan(ready=False)
require(plan['enhancementRevision']=='V2.0.6','Unexpected version reservation; do not overwrite')
for name in ['release-plan.json','aep.json']:
    dest=HERE/'before/metadata'/name;require(not dest.exists(),'Release backup exists');dest.write_bytes((PROJECT/'metadata'/name).read_bytes())
old=file_map(previous);current=current_inputs();allowed={i['path']:i for i in plan['allowedChanges']}
hosts={item['path']:item for item in json.loads((HERE/'hosts.json').read_text(encoding='utf-8'))['hosts']}
items=[]
for relative in sorted(old.keys()|current.keys()):
    if old.get(relative)==current.get(relative):continue
    require(relative in current,'Unexpected deletion')
    if relative in allowed:
        item=allowed[relative];require(item['beforeSha256']==old.get(relative) and item['afterSha256']==current[relative],'Existing approved feature drift')
    else:
        item={'path':relative,'beforeSha256':old.get(relative),'afterSha256':current[relative]}
        if relative.endswith('.smali') and relative in old:
            require(relative in hosts,'Unexpected existing class modification')
            snapshot=PROJECT/hosts[relative]['beforeFile'];require(sha(snapshot)==old[relative],'Host baseline differs from previous release')
            before=snapshot.read_bytes();after=(PROJECT/'target/decoded'/relative).read_bytes()
            item.update({'beforeFile':snapshot.relative_to(PROJECT).as_posix(),'methods':method_delta(before,after),
                         'outsideMethodsBeforeSha256':digest(outside_methods(before).encode()),'outsideMethodsAfterSha256':digest(outside_methods(after).encode())})
    items.append(item)
resources=json.loads((HERE/'resource-link-audit.json').read_text(encoding='utf-8'))
require(resources['status']=='passed','Resource review missing')
gen=PROJECT/'.work/feature-generation-3uug10s1/report.json'
plan.update({'reviewed':False,'enhancementRevision':'V2.0.8','allowedChanges':items,
    'allowedArchiveChanges':resources['allowedArchiveChanges'],'featureGeneration':{'report':gen.relative_to(PROJECT).as_posix(),'sha256':sha(gen)}})
meta_path=PROJECT/'metadata/aep.json';meta=json.loads(meta_path.read_text(encoding='utf-8'))
description=meta['description'].splitlines()
require(description[1].startswith('【增强修订】V2.0.6'),'Unexpected metadata revision')
description[1]='【增强修订】V2.0.8（主工程阶段实测：原经验供词与音源接入）'
description[2:2]=[
 '【歌词】按已授权原经验路径接入原车窗口及有界联网补词；标题/歌手/时长匹配后解析完整LRC，切源/切歌/seek/销毁取消旧请求。匿名回调仍无法严格证明源端身份，可能有切换后晚到旧词或旧进度；严格源适配另在研发，不标严格防串词通过。',
 '【布局】恢复紧凑歌名/歌手/小封面、圆盘上移及下方歌词区域，大卡最多五行；保留测量与无可用区域回退。实际字号、触摸、主题与可见性待驻车验证。',
 '【第三方音源】汽水与风火轮按当前用户安装状态加入候选列表；可打开应用，媒体信息和控制仅在合法服务连接及对应能力存在时启用，失败显示原因。两款完整歌词未接通；用户追加的“＋选择已安装音源”管理入口本阶段尚未纳入。',
 '【实测诊断】McLyricFlow记录固定成功/拒绝/供词/宿主显示事件与有界计数，不含歌词正文、曲目身份、VIN或凭据；host_present表示提交显示帧，必须结合实际画面验收。']
description=[line.replace('歌词和其余地图工单在采集版之后继续。','严格歌词源接口及其余地图工单继续。') for line in description]
meta['description']='\n'.join(description)
verify_versions(plan,meta)
check_changes(plan,previous);check_feature_generation(plan);check_historical_hosts(plan)
meta_path.write_text(json.dumps(meta,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
path.write_text(json.dumps(plan,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
reservation={'enhancementRevision':'V2.0.8','profile':'historical','project':str(PROJECT),'ownerThread':'01a1b16b-8c6a-7ee3-92f2-d395f939e163',
             'buildThread':'01a1b52c-b023-7ea1-a393-445e36c96569','frozen':False,'buildStarted':False,'reviewed':False,
             'planSha256':sha(path),'metadataSha256':sha(meta_path),'strictNativeComplete':False,'sourcePickerIncluded':False}
(HERE/'RELEASE-RESERVATION.json').write_text(json.dumps(reservation,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
print(json.dumps({'revision':'V2.0.8','exactChanges':len(items),'archiveChanges':len(plan['allowedArchiveChanges']),'reviewed':False}))
