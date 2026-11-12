"""Bind production generation and cumulative overlays; leave release unapproved."""
from pathlib import Path
import hashlib
import json
import sys

P = Path(__file__).resolve().parent
R = P.parents[1]
sys.path.insert(0, str(R / 'scripts'))
from release_contract import (current_inputs, file_map, method_delta, outside_methods,
    check_changes, check_feature_generation, check_historical_hosts, verify_versions)
sha = lambda p: hashlib.sha256(p.read_bytes()).hexdigest()
read = lambda p: json.loads(p.read_bytes())
gp = R / '.work/feature-generation-75bf27gz/report.json'
assert sha(gp) == 'aefe7cc43476b05f893a69fa9b3c0a8e278b8cd323505750b3c83da42b7bab76'
generation = read(gp)
assert generation['status'] == 'passed' and generation['installed']
approved = read(R / '.work/feature-generation-tziloyle/report.json')
expected = {row['class']: row['sha256'] for row in approved['generated']}
actual = {row['class']: row['sha256'] for row in generation['generated']}
assert actual == expected and len(actual) == 171
for row in generation['generated']:
    assert sha(R / row['path']) == sha(R / row['generatedPath']) == row['sha256']
plan = read(R / 'metadata/release-plan.json')
assert not plan['reviewed'] and plan['enhancementRevision'] == 'V2.0.21'
assert not (P / 'RELEASE-PREPARATION.json').exists()
history_path = R / plan['previousRecord']['path']
assert sha(history_path) == plan['previousRecord']['sha256']
history = read(history_path)
old, now = file_map(history), current_inputs()
assert not old.keys() - now.keys()
listed = {row['path']: row for row in plan['allowedChanges']}
changed = {rel for rel in old.keys() | now.keys() if old.get(rel) != now.get(rel)}
rows = []
for rel in sorted(changed):
    row = dict(listed.get(rel, dict(path=rel, beforeSha256=old.get(rel))))
    assert row['beforeSha256'] == old.get(rel)
    row['afterSha256'] = now[rel]
    if old.get(rel) is not None and rel.endswith('.smali'):
        assert 'beforeFile' in row, rel
        before = R / row['beforeFile']
        assert sha(before) == old[rel]
        after = (R / 'target/decoded' / rel).read_bytes()
        row['methods'] = method_delta(before.read_bytes(), after)
        row['outsideMethodsBeforeSha256'] = hashlib.sha256(outside_methods(before.read_bytes()).encode()).hexdigest()
        row['outsideMethodsAfterSha256'] = hashlib.sha256(outside_methods(after).encode()).hexdigest()
    rows.append(row)
plan.update(reviewed=False, enhancementRevision='V2.0.22', allowedChanges=rows,
    featureGeneration=dict(report=gp.relative_to(R).as_posix(), sha256=sha(gp)))
meta = read(R / 'metadata/aep.json')
old_header = '【增强修订】V2.0.21（选中音源持续观察与吒友循环收藏）'
assert meta['description'].count(old_header) == 1
meta['description'] = meta['description'].replace(old_header,
    '【增强修订】V2.0.22（搜词候选歧义诊断）\n'
    '【本轮诊断】真实搜词请求最多记录前三候选的字段校验、时长差、专辑关系与请求内匿名分组，'
    '复用现有本地有界日志并配套离线导出，不记录曲名、歌手、专辑或歌词正文。'
    '诊断失败保留原搜词返回和异常；旧日志导出兼容。匹配规则保持，候选不唯一仍可能出现，'
    '本包用于取得具体候选差异，未包含消歧、空行清屏或纵向滚动修复；真实新增日志与性能待实车验证。\n'
    '【前版保留】V2.0.21选中音源持续观察与吒友循环收藏', 1)
verify_versions(plan, meta)
check_changes(plan, history)
check_feature_generation(plan)
check_historical_hosts(plan)
for rel, data in [('metadata/release-plan.json', plan), ('metadata/aep.json', meta)]:
    (R / rel).write_text(json.dumps(data, ensure_ascii=False, indent=2)+'\n', encoding='utf-8')
report = dict(status='prepared-unapproved', revision='V2.0.22',
    productionGeneratedClasses=171, exactApprovedCandidateBytes=True,
    allowedChanges=len(rows), newOverlayPaths=sorted(changed-listed.keys()),
    featureGeneration=plan['featureGeneration'], matchingBehaviorChanged=False,
    runtimeVerified=False, fullBuildStarted=False,
    metadataHashes={rel:sha(R/rel) for rel in ('metadata/release-plan.json','metadata/aep.json')})
(P / 'RELEASE-PREPARATION.json').write_text(json.dumps(report, ensure_ascii=False, indent=2)+'\n', encoding='utf-8')
print(json.dumps(report, ensure_ascii=False))
