"""Bind the health integration to actual production generation and cumulative release checks."""
from pathlib import Path
import argparse
import json
import sys

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[1]
sys.path.insert(0, str(ROOT / 'scripts'))
from reverify_release import inventory
from release_contract import (read_json, sha, require, method_delta, outside_methods, digest,
                              check_changes, check_feature_generation, check_historical_hosts,
                              verify_versions, file_map, located)

parser = argparse.ArgumentParser()
parser.add_argument('--generation', required=True)
parser.add_argument('--combined', required=True)
args = parser.parse_args()
require(not (HERE / 'production-verification.json').exists(), 'Preserve production receipt')
received = read_json(HERE / 'RECEPTION.json')
require(received['status'] == 'sources-applied-generation-pending', 'Sources not applied')
review = received['independentReview']
require(sha(located(review['path'])) == review['sha256'], 'Candidate review changed')
generation_path, combined_path = located(args.generation), located(args.combined)
generation, combined = read_json(generation_path), read_json(combined_path)
require(generation['status'] == 'passed' and generation['installed'] and generation['inputsUnchanged'],
        'Generation failed')
require(len(generation['sources']) == 30 and len(generation['generated']) == len(generation['dexClasses']) == 101,
        'Health feature closure differs from the reviewed candidate')
require(combined['status'] == 'passed' and combined['featureReportSha256'] == sha(generation_path),
        'Combined verification binding failed')
require(not combined['staticChecks']['errors'] and not combined['staticChecks']['unresolvedInheritedMembers'],
        'Combined host/SDK checks failed')
require(all(row['exitCode'] == 0 for row in generation['commands'] + combined['commands']), 'Command failed')
require(all(sha(ROOT / path) == expected for path, expected in combined['inputs'].items()), 'Combined input drift')
before, current = read_json(HERE / 'INPUTS-BEFORE.json'), inventory()
families = {Path(row['target']).stem for row in received['targets'] if row['target'].endswith('.java')}
generated = {row['path'] for row in generation['generated']
             if row['class'].split('/')[-1].split('$')[0].rstrip(';') in families}
allowed = {row['target'] for row in received['targets']} | generated | {'metadata/release-plan.json', 'metadata/aep.json'}
delta = {p for p in before.keys() | current.keys() if before.get(p) != current.get(p)}
require(delta <= allowed and not before.keys() - current.keys(), 'Unexpected production delta')
for row in received['targets']:
    require(sha(ROOT / row['target']) == row['afterSha256'], 'Applied target changed')
plan_path = ROOT / 'metadata/release-plan.json'
plan = read_json(plan_path)
require(not plan['reviewed'] and plan['enhancementRevision'] == 'V2.0.16', 'Wrong preparation state')
plan['featureGeneration'] = dict(report=args.generation, sha256=sha(generation_path))
history_path = located(plan['previousRecord']['path'])
require(sha(history_path) == plan['previousRecord']['sha256'], 'History changed')
history = read_json(history_path)
old = file_map(history)
listed = {row['path'] for row in plan['allowedChanges']}
for path in sorted(generated):
    relative = path.removeprefix('target/decoded/')
    if relative not in listed:
        require(path not in before and old.get(relative) is None, 'Unlisted existing generated change')
        plan['allowedChanges'].append(dict(path=relative, beforeSha256=None, afterSha256=current[path]))
        listed.add(relative)
for item in plan['allowedChanges']:
    path = ROOT / 'target/decoded' / item['path']
    item['afterSha256'] = sha(path)
    if item['beforeSha256'] is not None and path.suffix == '.smali':
        left, right = (ROOT / item['beforeFile']).read_bytes(), path.read_bytes()
        item['methods'] = method_delta(left, right)
        item['outsideMethodsBeforeSha256'] = digest(outside_methods(left).encode())
        item['outsideMethodsAfterSha256'] = digest(outside_methods(right).encode())
check_changes(plan, history)
check_feature_generation(plan)
check_historical_hosts(plan)
meta_path = ROOT / 'metadata/aep.json'
meta = read_json(meta_path)
lines = [line for line in meta['description'].splitlines() if not line.startswith('【歌词稳定性诊断】')]
lines[1] = '【增强修订】V2.0.16（歌词稳定性诊断与展开音源栏布局修复）'
lines.insert(2, '【歌词稳定性诊断】新增供词、播放缓存、请求、显示提交与绘制状态的本地诊断；健康和事件分别两卷，每卷最多1MB，重复成功及失败合并。健康快照随既有活动回调约30秒采样，静默或休眠期间不保证持续记录。未记录歌词、曲名和歌手原文；新增离线健康导出器。偶发无词根因及长期留存、性能、真实显示待实车验证；本轮不改变匹配、重试、播放、SR或严格原生供词规则。')
meta['description'] = '\n'.join(lines)
verify_versions(plan, meta)
for path, value in [(plan_path, plan), (meta_path, meta)]:
    path.write_text(json.dumps(value, ensure_ascii=False, indent=2) + '\n', encoding='utf-8')
current = inventory()
delta = {p for p in before.keys() | current.keys() if before.get(p) != current.get(p)}
require(delta <= allowed and not before.keys() - current.keys(), 'Unexpected finalized delta')
result = dict(status='passed', revision='V2.0.16', featureGeneration=plan['featureGeneration'],
              combinedVerification=dict(report=args.combined, sha256=sha(combined_path)),
              featureClasses=len(generation['generated']), inputs=current,
              changedProductionFiles={p: dict(beforeSha256=before.get(p), afterSha256=current[p]) for p in sorted(delta)},
              preservedInputs=len(current)-len(delta), independentCandidateReview=review,
              candidateReceptionSha256=received['candidateReceptionSha256'],
              reviewedReleaseApproved=False, fullBuildStarted=False, runtimeVerified=False,
              unitTestsRun=False, sourceFollowIncluded=False, strictNativeSupplyComplete=False)
(HERE / 'production-verification.json').write_text(json.dumps(result, ensure_ascii=False, indent=2) + '\n', encoding='utf-8')
print(json.dumps(dict(status='passed', changedInputs=len(delta), featureClasses=101,
                      combinedCounts=combined['staticChecks']['counts'])))
