"""Bind exact cumulative release overlays; leaves approval false."""
from pathlib import Path
import hashlib, json, sys

P = Path(__file__).resolve().parent
R = P.parent.parent
sys.path.insert(0, str(R / 'scripts'))
from release_contract import current_inputs, file_map, method_delta, outside_methods, check_changes, check_feature_generation, check_historical_hosts, verify_versions

sha = lambda p: hashlib.sha256(p.read_bytes()).hexdigest()
read = lambda p: json.loads(p.read_bytes())
plan = read(R / 'metadata/release-plan.json')
assert not plan['reviewed'] and plan['enhancementRevision'] == 'V2.0.20'
assert not (P / 'RELEASE-PLAN-PREPARATION.json').exists()
history_path = R / plan['previousRecord']['path']
assert sha(history_path) == plan['previousRecord']['sha256']
history = read(history_path)
old = file_map(history)
now = current_inputs()
assert not old.keys() - now.keys(), 'Historical baseline deletion requires separate workflow'
listed = {row['path']: row for row in plan['allowedChanges']}
actual = {rel for rel in old.keys() | now.keys() if old.get(rel) != now.get(rel)}
removed_stale = sorted(listed.keys() - actual)
assert removed_stale == ['smali_classes3/com/hozonauto/netahome/dockcard/media/sources/SourceRuntime$6.smali']
rows = []
for rel in sorted(actual):
    row = dict(listed.get(rel, {'path': rel, 'beforeSha256': old.get(rel)}))
    assert row['beforeSha256'] == old.get(rel)
    row['afterSha256'] = now[rel]
    if old.get(rel) is not None and rel.endswith('.smali'):
        if 'beforeFile' not in row:
            snapshot = P / 'production-before/target/decoded' / rel
            assert sha(snapshot) == old[rel], rel
            row['beforeFile'] = snapshot.relative_to(R).as_posix()
        before = (R / row['beforeFile']).read_bytes()
        assert hashlib.sha256(before).hexdigest() == old[rel]
        after = (R / 'target/decoded' / rel).read_bytes()
        row['methods'] = method_delta(before, after)
        row['outsideMethodsBeforeSha256'] = hashlib.sha256(outside_methods(before).encode()).hexdigest()
        row['outsideMethodsAfterSha256'] = hashlib.sha256(outside_methods(after).encode()).hexdigest()
    rows.append(row)
plan.update(reviewed=False, enhancementRevision='V2.0.21', allowedChanges=rows,
            featureGeneration={'report': '.work/feature-generation-iq7s0ufs/report.json',
                               'sha256': '71720209f4a144c6d4e1fd1654262b25b88bddefc14100d6ec2686a87f6f65bc'})
meta_path = R / 'metadata/aep.json'
meta = read(meta_path)
backup = P / 'aep-v220-before.json'
assert not backup.exists()
backup.write_bytes(meta_path.read_bytes())
description = meta['description']
assert description.count('【增强修订】V2.0.20（切源跟随、清理后恢复与暂停保词修订）') == 1
description = description.replace('【增强修订】V2.0.20（切源跟随、清理后恢复与暂停保词修订）',
    '【增强修订】V2.0.21（选中音源持续观察与吒友循环收藏）', 1)
intro = ('【本轮修复】当前桌面选中的第三方音源在卡片暂时移除期间持续观察；沿Activity生命周期管理监听，'
         '恢复卡片时按当前音源、会话和曲目重新核验。补齐失效路由归还观察责任及同音源真实点击升级的交接，'
         '拦截旧卡片和旧回调副作用；不主动启动或控制播放器。实际恢复与长期稳定性待实车验证。\n'
         '【本轮新增】吒友爱听在已核验公开接口、合法当前会话及状态字段齐备时，复用卡片循环与收藏按钮；'
         '真实点击发送明确设置，未知状态不盲切。状态按当前媒体元数据同步，广播回执不直接确认成功。'
         '源端接口缺少指定歌曲原子比较，快速切歌竞态仍存在；其他第三方未新增这两按钮适配。\n'
         '【本轮诊断】新增有界本地持续观察与吒友控制诊断及离线导出，不记录歌词、曲名、歌手或账号正文。'
         '本包未修改经验搜词消歧、空行显示和纵向滚动规则；候选不唯一及车2偶发清屏继续另项闭环。\n')
lines = description.splitlines(keepends=True)
description = ''.join(lines[:2]) + intro + ''.join(lines[2:])
description = description.replace('未新增严格原生供词或第三方循环、收藏适配。',
                                   '该前序SR诊断增量未新增严格原生供词或第三方循环、收藏适配。')
meta['description'] = description
verify_versions(plan, meta)
check_changes(plan, history)
check_feature_generation(plan)
check_historical_hosts(plan)
receipt = {'status': 'prepared-unapproved', 'enhancementRevision': plan['enhancementRevision'],
           'allowedChanges': len(rows), 'removedObsoleteAddition': removed_stale,
           'baselineDeletions': [], 'featureClasses': 169, 'runtimeVerified': False,
           'independentFusionReviewPassed': False}
for dest, value in [(R / 'metadata/release-plan.json', plan), (meta_path, meta)]:
    dest.write_text(json.dumps(value, ensure_ascii=False, indent=2) + '\n', encoding='utf-8', newline='\n')
receipt['metadataHashes'] = {name: sha(R / name) for name in ['metadata/release-plan.json', 'metadata/aep.json']}
(P / 'RELEASE-PLAN-PREPARATION.json').write_text(json.dumps(receipt, ensure_ascii=False, indent=2) + '\n', encoding='utf-8')
print(json.dumps(receipt))
