"""Apply the reviewed combined Java and exact OEM method delta after V2.0.9 completes."""
from pathlib import Path
from datetime import datetime
import json
import sys

HERE=Path(__file__).resolve().parent
ROOT=HERE.parents[1]
sys.path.insert(0,str(ROOT/'scripts'))
from release_contract import read_json, sha, require, method_delta, outside_methods
from reverify_release import inventory
from snapshot_log_methods import parse_methods

require(not (HERE/'THAW.json').exists(),'Already applied; keep the prior before image')
freeze_path=ROOT/'patches/lyrics-visible-baseline-20261108/FREEZE.json'
freeze=read_json(freeze_path)
before=inventory()
require(before==freeze['inputs'],'V2.0.9 frozen production changed')
audit=ROOT/'.work/release-20261108T171818333'
entry=read_json(audit/'entry-result.json')
require(entry['buildId']=='multiwindow-05.33.33-20261108-171839487'
        and entry['exitCode']==entry['buildExitCode']==entry['finalVerificationExitCode']==0,'V2.0.9 release incomplete')
final=read_json(audit/'final-verification.json')
require(final['exitCode']==0 and final['sha256']=='68c369b8037f661695f544f7c4dad86b6c698d6908403c2a43a454cef8350d81'
        and sha(Path(final['finalApk']))==final['sha256'],'V2.0.9 artifact changed')
preflight=read_json(HERE/'preflight.json')
for name,digest in preflight['productionJava'].items():
    require(sha(ROOT/name)==digest,'Production Java drift: '+name)
allowed_sources={item['path'] for item in preflight['sources']}
allowed_sources.add('target/java/com/hozonauto/netahome/dockcard/media/sources/SourceCard.java')
prepared={}
for candidate in sorted((HERE/'candidate/target/java').rglob('*.java')):
    relative=candidate.relative_to(HERE/'candidate').as_posix()
    current=ROOT/relative
    text=candidate.read_text(encoding='utf-8')
    if current.exists() and current.read_text(encoding='utf-8')==text:
        continue
    require(relative in allowed_sources,'Unreviewed source: '+relative)
    original=current.read_bytes() if current.exists() else b''
    newline='\r\n' if b'\r\n' in original else '\n'
    prepared[relative]=text.replace('\n',newline).encode('utf-8')
require(len(prepared)==16,'Unexpected changed/new source count')
export='scripts/offline_music_export.py'
require(not (ROOT/export).exists(),'Exporter destination already exists')
data=(HERE/'candidate'/export).read_bytes()
compile(data,export,'exec')
prepared[export]=data

delivery=ROOT.parent/'specs/enhancement-roadmap/parallel-20261107/third-party-lyrics/implementation-20261108/picker-delta-20261108'
hosts={}
for item in preflight['hostMethods']:
    relative='target/decoded/'+item['path']
    path=ROOT/relative
    require(sha(path)==item['currentFileSha256'],'Host changed since preflight')
    owner,methods=parse_methods(path.read_bytes())
    old=methods[item['method']]['text']
    new=(delivery/item['after']).read_text(encoding='utf-8').rstrip('\n')
    newline='\r\n' if '\r\n' in old else '\n'
    new=new.replace('\n',newline)+(newline if old.endswith('\n') else '')
    body=prepared.get(relative,path.read_bytes()).decode('utf-8')
    require(body.count(old)==1,'Ambiguous OEM method')
    prepared[relative]=body.replace(old,new,1).encode('utf-8')
    hosts.setdefault(relative,set()).add(item['method'])
for relative,methods in hosts.items():
    old=(ROOT/relative).read_bytes();new=prepared[relative]
    require({m['signature'] for m in method_delta(old,new)}==methods
            and outside_methods(old)==outside_methods(new),'Host method scope changed')

feature=read_json(ROOT/'metadata/feature-generation.json')
for item in feature['preservedHostClasses']:
    if item['path'] in hosts:
        import hashlib
        item['sha256']=hashlib.sha256(prepared[item['path']]).hexdigest()
prepared['metadata/feature-generation.json']=(json.dumps(feature,ensure_ascii=False,indent=2)+'\n').encode()
deps=read_json(ROOT/'metadata/logging-generation-dependencies.json')
for item in deps['sources']:
    if item['path'] in prepared:
        import hashlib
        item['sha256']=hashlib.sha256(prepared[item['path']]).hexdigest();item['size_bytes']=len(prepared[item['path']])
prepared['metadata/logging-generation-dependencies.json']=(json.dumps(deps,ensure_ascii=False,indent=2)+'\n').encode()
plan=read_json(ROOT/'metadata/release-plan.json')
require(plan['reviewed'] and plan['enhancementRevision']=='V2.0.9','Unexpected release state')
plan['reviewed']=False;plan['enhancementRevision']='V2.0.10'
prepared['metadata/release-plan.json']=(json.dumps(plan,ensure_ascii=False,indent=2)+'\n').encode()
meta=read_json(ROOT/'metadata/aep.json')
rows=meta['description'].splitlines()
replacements={
    '【增强修订】':'【增强修订】V2.0.10（音源管理与车端离线诊断）',
    '【本次修复】':'【本次新增】展开音源栏末尾增加＋，发现当前用户已安装的音源并管理加入/移除与持久化。打开应用、合法媒体连接、播放控制和歌词分别显示能力；新增或已加入不代表歌词可用。保留V2.0.9卡内歌词绘制修复。',
    '【第三方音源】':'【第三方音源】汽水、风火轮及用户添加的公开音源按安装、启动、合法服务和当前播放会话能力工作；连接失败显示原因，切换/断开释放旧连接及回调。当前完整第三方歌词尚未接通，明确显示尚未接入，不绕过服务权限或签名。',
    '【实测诊断】':'【本地音乐诊断】有界后台队列复用F10两卷日志，记录源、选择/连接代次、请求/文档、清词、宿主和绘制事件，可离线导出时间线。已注册应用使用稳定包名键，额外最多64源，超限显式计数；不保存歌词、曲名、歌手、VIN、账号、token或私有路径，不上传，不改导航采集意愿。绘制记录不代替实际像素验收。'
}
for prefix,replacement in replacements.items():
    indexes=[i for i,line in enumerate(rows) if line.startswith(prefix)]
    require(len(indexes)==1,'Release description section changed: '+prefix)
    rows[indexes[0]]=replacement
meta['description']='\n'.join(rows)
prepared['metadata/aep.json']=(json.dumps(meta,ensure_ascii=False,indent=2)+'\n').encode()

for relative in prepared:
    path=ROOT/relative
    if path.exists():
        saved=HERE/'before-production'/relative;saved.parent.mkdir(parents=True,exist_ok=True);saved.write_bytes(path.read_bytes())
# Preserve generator inputs before their subsequent controlled installation.
for relative in before:
    if relative.startswith('target/decoded/') and relative.endswith('.smali') and (
        '/multiwindow/roadtest/RoadTestLog' in relative or '/multiwindow/roadtest/SrLogStore' in relative):
        saved=HERE/'before-production'/relative;saved.parent.mkdir(parents=True,exist_ok=True);saved.write_bytes((ROOT/relative).read_bytes())
import hashlib
receipt={'status':'sources_applied_requires_generation','at':datetime.now().astimezone().isoformat(),
 'authorization':'Coordinator explicitly released completed V2.0.9 production lock and assigned actual picker/offline diagnostics integration; latest user deferred intermittent NetEase investigation.',
 'priorFreeze':{'path':freeze_path.relative_to(ROOT).as_posix(),'sha256':sha(freeze_path)},
 'priorEntry':{'path':(audit/'entry-result.json').relative_to(ROOT).as_posix(),'sha256':sha(audit/'entry-result.json')},
 'inputsBefore':before,'revision':'V2.0.10','writes':[{ 'path':p,'beforeSha256':before.get(p),'afterSha256':hashlib.sha256(d).hexdigest()} for p,d in prepared.items()],
 'hostMethodCount':sum(map(len,hosts.values())),'runtimeVerified':False,'unitTestsRun':False,'fullBuildStarted':False}
(HERE/'THAW.json').write_text(json.dumps(receipt,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
for relative,data in prepared.items():
    path=ROOT/relative;path.parent.mkdir(parents=True,exist_ok=True);path.write_bytes(data)
    require(sha(path)==hashlib.sha256(data).hexdigest(),'Write verification failed')
print(json.dumps({'status':receipt['status'],'java':16,'hostMethods':4,'writtenFiles':len(prepared),'revision':'V2.0.10'}))
