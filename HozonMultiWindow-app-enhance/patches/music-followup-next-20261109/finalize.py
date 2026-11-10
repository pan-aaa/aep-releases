"""Bind only the received six-target integration to real generation and release gates."""
from pathlib import Path
import argparse
import json
import sys

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[1]
sys.path.insert(0, str(ROOT / 'scripts'))
from reverify_release import inventory
from release_contract import (read_json, sha, require, method_delta, outside_methods, digest,
    check_changes, check_feature_generation, check_historical_hosts, verify_versions, file_map)

parser = argparse.ArgumentParser()
parser.add_argument('--generation', required=True)
parser.add_argument('--combined', required=True)
args = parser.parse_args()
require(not (HERE / 'production-verification.json').exists(), 'Preserve receipt')
received = read_json(HERE / 'RECEPTION.json')
require(received['status'] == 'sources-applied-generation-pending', 'Sources not received')
generation = read_json(ROOT / args.generation)
combined = read_json(ROOT / args.combined)
require(generation['status'] == 'passed' and generation['installed'] and generation['inputsUnchanged'], 'Generation failed')
require(combined['status'] == 'passed' and combined['featureReportSha256'] == sha(ROOT / args.generation), 'Combined binding failed')
require(not combined['staticChecks']['errors'] and not combined['staticChecks']['unresolvedInheritedMembers'], 'ABI failed')
require(all(row['exitCode'] == 0 for row in generation['commands'] + combined['commands']), 'Command failed')
require(all(sha(ROOT / path) == expected for path, expected in combined['inputs'].items()), 'Combined input changed')
before = read_json(HERE / 'INPUTS-BEFORE.json')
current = inventory()
names = {'ExternalLyrics', 'HistoricalLyricProvider', 'HistoricalLyricsClient', 'OfflineMusicDiagnostics', 'SourceBar'}
allowed = {row['target'] for row in received['targets']}
allowed |= {row['path'] for row in generation['generated'] if row['class'].split('/')[-1].split('$')[0].rstrip(';') in names}
allowed |= {'metadata/release-plan.json', 'metadata/aep.json'}
delta = {p for p in before.keys() | current.keys() if before.get(p) != current.get(p)}
require(delta <= allowed and not before.keys() - current.keys(), 'Unexpected production delta')
require(len(generation['generated']) == len(generation['dexClasses']) == 95, 'Unexpected feature closure')
for row in received['targets']:
    require(sha(ROOT / row['target']) == row['candidateSha256'], 'Received source changed')
plan_path = ROOT / 'metadata/release-plan.json'
plan = read_json(plan_path)
require(not plan['reviewed'] and plan['enhancementRevision'] == 'V2.0.16', 'Wrong preparation state')
plan['featureGeneration'] = dict(report=args.generation, sha256=sha(ROOT / args.generation))
history = read_json(ROOT / plan['previousRecord']['path'])
require(sha(ROOT / plan['previousRecord']['path']) == plan['previousRecord']['sha256'], 'History changed')
old = file_map(history)
new_owner = 'target/decoded/smali_classes3/com/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$SearchState.smali'
require(new_owner not in before and current.get(new_owner) is not None, 'Expected new diagnostic class absent')
relative = new_owner.removeprefix('target/decoded/')
require(relative not in {row['path'] for row in plan['allowedChanges']} and old.get(relative) is None, 'New class already present')
plan['allowedChanges'].append(dict(path=relative, beforeSha256=None, afterSha256=current[new_owner]))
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
lines = [line for line in meta['description'].splitlines() if not line.startswith('【本轮音乐诊断】')]
lines[1] = '【增强修订】V2.0.16（搜词细分诊断与展开音源栏布局修复）'
lines.insert(2, '【本轮音乐诊断】新增有界搜词形态和候选筛选计数，便于定位未匹配或歧义；不记录曲名歌手原文，不放宽匹配条件。离线导出器隔离无效新版记录，保留既有统计。修复展开音源栏与曲名歌手区域重叠；真实触摸、主题及诊断样本待驻车验证。本轮不含自动音源跟随或新增严格原生供词。')
meta['description'] = '\n'.join(lines)
verify_versions(plan, meta)
for path, value in [(plan_path, plan), (meta_path, meta)]:
    path.write_text(json.dumps(value, ensure_ascii=False, indent=2) + '\n', encoding='utf-8')
current = inventory()
delta = {p for p in before.keys() | current.keys() if before.get(p) != current.get(p)}
require(delta <= allowed and not before.keys() - current.keys(), 'Unexpected final delta')
result = dict(status='passed', revision='V2.0.16', featureGeneration=plan['featureGeneration'],
    combinedVerification=dict(report=args.combined, sha256=sha(ROOT / args.combined)),
    featureClasses=len(generation['generated']), inputs=current,
    changedProductionFiles={p:dict(beforeSha256=before.get(p), afterSha256=current[p]) for p in sorted(delta)},
    preservedInputs=len(current) - len(delta), candidateReceptionSha256=received['candidateReceptionSha256'],
    runtimeVerified=False, fullBuildStarted=False, reviewedReleaseApproved=False, unitTestsRun=False,
    sourceFollowIncluded=False, strictNativeSupplyComplete=False)
(HERE / 'production-verification.json').write_text(json.dumps(result, ensure_ascii=False, indent=2) + '\n', encoding='utf-8')
print(json.dumps(dict(status='passed', changedInputs=len(delta), featureClasses=len(generation['generated']), combinedCounts=combined['staticChecks']['counts'])))
