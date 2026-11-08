"""Apply reviewed diagnostics to the single production project, preserving V210 evidence."""
from pathlib import Path
import difflib
import json
import sys

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[1]
TURN = ROOT / 'patches/turn-diagnostics-20261108'
COLLECTION = ROOT.parent / 'specs/enhancement-roadmap/parallel-20261107/geometry-lcc/collection-diagnostics-candidate-20261108'
sys.path.insert(0, str(ROOT / 'scripts'))
from release_contract import read_json, sha, require
from reverify_release import inventory

require(not (HERE / 'INTEGRATION.json').exists(), 'Preserve existing integration receipt')
previous_freeze = ROOT / 'patches/mainline-media-next-20261108/FREEZE.json'
require(sha(previous_freeze) == '5cc401348415b4ffab523f158480625d3c7bc3d2b94370e70d2d94e644d23274', 'V210 freeze changed')
baseline = inventory()
require(baseline == read_json(previous_freeze)['inputs'], 'Production differs from V210 before integration')
for folder, expected in [(TURN, '703aa422ff55be4694572509d62517ffca7750455e86b443b00b79289c229aaf'),
                         (COLLECTION, '6278bcd3f57146f2785d6ddf28080376ba74d165f927ece99319d2b55923131f')]:
    require(sha(folder / 'manifest.json') == expected, 'Candidate manifest changed')
    for item in read_json(folder / 'manifest.json')['files']:
        candidate = (folder / item['path']).resolve()
        require(candidate.is_relative_to(folder.resolve()) and sha(candidate) == item['sha256'], 'Candidate changed')
require(read_json(TURN / 'audit.json')['status'] == 'passed', 'Turn audit not passed')
require(read_json(TURN / 'collection-review.json')['status'] == 'candidate_reviewed_not_integrated', 'Collection review missing')
writes = {}
for item in read_json(COLLECTION / 'FILE-SUMMARY.json')['files']:
    relative = 'target/java/com/hozonauto/multiwindow/collection/' + item['name']
    require(sha(ROOT / relative) == item['beforeSha256'], 'Collection before changed')
    if item['changed']:
        writes[relative] = (COLLECTION / 'candidate/com/hozonauto/multiwindow/collection' / item['name']).read_bytes()
relative = 'target/java/com/hozonauto/multiwindow/roadtest/TurnDiagnostics.java'
require(not (ROOT / relative).exists(), 'TurnDiagnostics already installed')
writes[relative] = (TURN / 'java/com/hozonauto/multiwindow/roadtest/TurnDiagnostics.java').read_bytes()
writes['scripts/offline_turn_export.py'] = (TURN / 'export_turn_diagnostics.py').read_bytes()
for host in read_json(TURN / 'hosts.json')['hosts']:
    relative = 'target/decoded/' + host['path']
    require(sha(ROOT / relative) == host['beforeSha256'], 'Host before changed')
    writes[relative] = (TURN / 'after' / host['path']).read_bytes()

cfg = read_json(ROOT / 'metadata/feature-generation.json')
cfg['packagePrefixes'].append('com/hozonauto/multiwindow/roadtest/')
stubs = [
    ('android/car/hardware/CarPropertyValue.java', 'smali/android/car/hardware/CarPropertyValue.smali',
     'package android.car.hardware; public class CarPropertyValue<T> { public int getPropertyId(){return 0;} public int getAreaId(){return 0;} public int getStatus(){return 0;} public long getTimestamp(){return 0;} public T getValue(){return null;} }\n',
     ['getPropertyId()I', 'getAreaId()I', 'getStatus()I', 'getTimestamp()J', 'getValue()Ljava/lang/Object;'], []),
    ('com/hozonauto/bridge/bean/CarMapData.java', 'smali_classes2/com/hozonauto/bridge/bean/CarMapData.smali',
     'package com.hozonauto.bridge.bean; public class CarMapData { public String action; public com.hozonauto.sr.unity.data.CarAdasValue canData; }\n',
     [], ['action:Ljava/lang/String;', 'canData:Lcom/hozonauto/sr/unity/data/CarAdasValue;']),
    ('com/hozonauto/sr/unity/data/CarAdasValue.java', 'smali_classes3/com/hozonauto/sr/unity/data/CarAdasValue.smali',
     'package com.hozonauto.sr.unity.data; public class CarAdasValue { public int mPropertyId,mAreaId,mStatus; public long mTimestamp; public String mValue; }\n',
     [], ['mPropertyId:I', 'mAreaId:I', 'mStatus:I', 'mTimestamp:J', 'mValue:Ljava/lang/String;'])]
for source, host, content, methods, fields in stubs:
    path = HERE / 'compile-only' / source
    path.parent.mkdir(parents=True, exist_ok=True)
    require(not path.exists(), 'Preserve existing stub')
    path.write_text(content, encoding='utf-8')
    cfg['compileOnlyStubs'].append({'path': path.relative_to(ROOT).as_posix(), 'sha256': sha(path),
        'hostPath': 'target/decoded/' + host, 'hostSha256': sha(ROOT / 'target/decoded' / host),
        'class': 'L' + source[:-5] + ';', 'methods': methods, 'fields': fields})

plan = read_json(ROOT / 'metadata/release-plan.json')
require(plan['reviewed'] and plan['enhancementRevision'] == 'V2.0.10', 'Unexpected previous plan')
plan.update(reviewed=False, enhancementRevision='V2.0.11')
meta = read_json(ROOT / 'metadata/aep.json')
meta['description'] = meta['description'].replace('【增强修订】V2.0.10（音源管理与车端离线诊断）', '【增强修订】V2.0.11（转弯路径与采集阶段诊断）')
old = '当前完整第三方歌词尚未接通，明确显示尚未接入，不绕过服务权限或签名。'
require(old in meta['description'], 'Metadata expected wording changed')
meta['description'] = meta['description'].replace(old, 'Browser失败后仅在宿主已有合法系统媒体控制权限且选中应用唯一会话时兼容连接；按真实会话元数据走既有经验搜词并显示卡内歌词。连接、控制、经验匹配与严格源端供词分开判定，不绕过权限或签名，实车支持仍待逐源核实。')
line = '【本次诊断】增加原有LCA/AVM属性订阅、注册、接收、门控、切卡和Unity桥调用的有界F10阶段记录；导航采集增加有界worker阶段、覆盖/截断和写入质量收据。只观察原逻辑，不改变告警阈值、转向控制、原厂灯效或导航有效性判断。调用返回不代表画面/声音成功；未新增蓝绿色小灯，消费者仍未验证。\n'
meta['description'] = meta['description'].replace('【本次新增】', line + '【既有音源管理】', 1)
for relative, data in [('metadata/feature-generation.json', cfg), ('metadata/release-plan.json', plan), ('metadata/aep.json', meta)]:
    newline = '\r\n' if b'\r\n' in (ROOT / relative).read_bytes() else '\n'
    writes[relative] = (json.dumps(data, ensure_ascii=False, indent=2) + '\n').replace('\n', newline).encode('utf-8')

# Snapshot changed source inputs and all feature outputs before the single regeneration.
snapshots = set(writes) | {item['path'] for item in read_json(ROOT / read_json(ROOT / 'metadata/release-plan.json')['featureGeneration']['report'])['generated']}
for relative in snapshots:
    path = ROOT / relative
    if path.exists():
        destination = HERE / 'before-production' / relative
        destination.parent.mkdir(parents=True, exist_ok=True)
        destination.write_bytes(path.read_bytes())
receipt = {'status': 'reviewed_sources_applied_generation_pending', 'revision': 'V2.0.11',
    'inputsBefore': baseline, 'writes': [], 'hostMethods': read_json(TURN / 'hosts.json')['hosts'],
    'v210FreezeSha256': sha(previous_freeze), 'runtimeVerified': False, 'fullBuildStarted': False}
for relative, data in writes.items():
    path = ROOT / relative
    before = path.read_bytes() if path.exists() else b''
    require((sha(path) if path.exists() else None) == baseline.get(relative), 'Production drift during preflight')
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_bytes(data)
    receipt['writes'].append({'path': relative, 'beforeSha256': baseline.get(relative), 'afterSha256': sha(path)})
    patch = ''.join(difflib.unified_diff(before.decode('utf-8').splitlines(True), data.decode('utf-8').splitlines(True),
                                       fromfile=relative, tofile=relative, n=3))
    diff = HERE / 'diffs' / (relative + '.diff')
    diff.parent.mkdir(parents=True, exist_ok=True)
    diff.write_text(patch, encoding='utf-8', newline='\n')
(HERE / 'INTEGRATION.json').write_text(json.dumps(receipt, ensure_ascii=False, indent=2) + '\n', encoding='utf-8')
print(json.dumps({'status': receipt['status'], 'sourceWrites': len(writes), 'next': 'regenerate_features.py --install'}))
