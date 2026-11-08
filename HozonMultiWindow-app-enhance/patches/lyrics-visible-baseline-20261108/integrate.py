"""Apply only the reviewed two-source candidate; reconcile its controlled generation receipt."""
from pathlib import Path
from datetime import datetime
import argparse
import json
import sys

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[1]
sys.path.insert(0, str(ROOT / 'scripts'))
from release_contract import read_json, require, sha, check_changes, check_feature_generation, check_historical_hosts, verify_versions
from reverify_release import inventory

parser = argparse.ArgumentParser()
parser.add_argument('--generation')
args = parser.parse_args()
plan_path = ROOT / 'metadata/release-plan.json'
meta_path = ROOT / 'metadata/aep.json'
candidate = read_json(HERE / 'candidate.json')
expected_decoded = {'target/decoded/smali_classes3/com/hozonauto/netahome/dockcard/media/' + name + '.smali'
                    for name in ('SmallLyricView', 'LyricDiagnostics')}

if not args.generation:
    require(not (HERE / 'THAW.json').exists(), 'Already applied; do not overwrite baseline')
    old_freeze = ROOT / 'patches/verify-switch-20261108/VERIFICATION-FREEZE.json'
    frozen = read_json(old_freeze)
    before = inventory()
    require(before == frozen['inputs'], '1540 production freeze has drifted')
    entry = ROOT / '.work/reverify-20261108T163443-da7p36nl/entry-result.json'
    terminal = read_json(entry)
    require(terminal['exitCode'] == terminal['finalVerificationExitCode'] == 0 and terminal['postFreezeError'] is None, 'Reverification not terminal/passed')
    verification = read_json(HERE / 'verification.json')
    require(verification['status'] == 'passed' and sha(Path(verification['report'])) == verification['sha256'], 'Candidate compile not passed')
    plan, meta = read_json(plan_path), read_json(meta_path)
    require(plan['reviewed'] is True and plan['enhancementRevision'] == 'V2.0.8', 'Unexpected existing plan')
    for item in candidate['files']:
        require(sha(ROOT / item['source']) == item['beforeSha256'] and sha(HERE / item['candidate']) == item['candidateSha256'], 'Candidate source drift')
    for path in [plan_path, meta_path, *[ROOT / p for p in sorted(expected_decoded)]]:
        destination = HERE / 'before-production' / path.relative_to(ROOT)
        destination.parent.mkdir(parents=True, exist_ok=True)
        require(not destination.exists(), 'Preserve earlier preimage')
        destination.write_bytes(path.read_bytes())
    receipt = {'at': datetime.now().astimezone().isoformat(), 'status': 'bounded_production_thaw',
        'authorization': 'Coordinator 01a1b3c4-239e-7ee1-9341-14ede327f2ed explicitly released the completed 1540 lock and assigned SmallLyricView, necessary diagnostics, generated output and release metadata to the sole production writer.',
        'oldFreeze': {'path': old_freeze.relative_to(ROOT).as_posix(), 'sha256': sha(old_freeze)},
        'entryResult': {'path': entry.relative_to(ROOT).as_posix(), 'sha256': sha(entry)},
        'inputsBefore': before, 'revision': 'V2.0.9', 'newFullBuildStarted': False}
    (HERE / 'THAW.json').write_text(json.dumps(receipt, ensure_ascii=False, indent=2) + '\n', encoding='utf-8')
    for item in candidate['files']:
        (ROOT / item['source']).write_bytes((HERE / item['candidate']).read_bytes())
    plan['reviewed'] = False
    plan['enhancementRevision'] = 'V2.0.9'
    old_title = '【增强修订】V2.0.8（主工程阶段实测：原经验供词与音源接入）'
    require(meta['description'].count(old_title) == 1, 'Unexpected release description')
    meta['description'] = meta['description'].replace(old_title,
        '【增强修订】V2.0.9（卡片歌词绘制门控修复）\n【本次修复】修正卡片内Overlay歌词View沿普通父链判断可见性而提前退出的问题，保留真实卡片可见性、边界和生命周期检查；增加固定view_draw计数区分已提交帧与已执行绘制。实车卡内显示及持续供词仍须分别验收。', 1)
    for path, value in [(plan_path, plan), (meta_path, meta)]:
        path.write_text(json.dumps(value, ensure_ascii=False, indent=2) + '\n', encoding='utf-8')
    print(json.dumps({'status': 'source_applied', 'revision': 'V2.0.9', 'productionSources': [i['source'] for i in candidate['files']]}))
else:
    baseline = read_json(HERE / 'THAW.json')['inputsBefore']
    plan = read_json(plan_path)
    require(plan['reviewed'] is False and plan['enhancementRevision'] == 'V2.0.9', 'Unexpected plan state')
    report_path = ROOT / args.generation
    generated = read_json(report_path)
    require(generated['status'] == 'passed' and generated['installed'] and generated['inputsUnchanged'], 'Generation failed')
    old = read_json(ROOT / plan['featureGeneration']['report'])
    require(generated['dexClasses'] == old['dexClasses'], 'Unexpected class closure change')
    current = inventory()
    delta = {p for p in baseline.keys() | current.keys() if baseline.get(p) != current.get(p)}
    expected = expected_decoded | {item['source'] for item in candidate['files']} | {'metadata/release-plan.json', 'metadata/aep.json'}
    require(delta == expected, 'Unexpected production delta: ' + str(sorted(delta ^ expected)))
    outputs = {item['path'][len('target/decoded/'):]: item for item in generated['generated']}
    for change in plan['allowedChanges']:
        if change['path'] in outputs:
            change['afterSha256'] = outputs[change['path']]['sha256']
    plan['featureGeneration'] = {'report': args.generation, 'sha256': sha(report_path)}
    previous = read_json(ROOT / plan['previousRecord']['path'])
    check_changes(plan, previous)
    check_feature_generation(plan)
    check_historical_hosts(plan)
    verify_versions(plan, read_json(meta_path))
    plan_path.write_text(json.dumps(plan, ensure_ascii=False, indent=2) + '\n', encoding='utf-8')
    current = inventory()
    receipt = {'status': 'passed', 'revision': 'V2.0.9', 'featureGeneration': plan['featureGeneration'],
        'changedProductionFiles': {p: {'beforeSha256': baseline[p], 'afterSha256': current[p]} for p in sorted(expected)},
        'preservedProductionFiles': len(baseline) - len(expected), 'classCount': len(generated['dexClasses']),
        'unitTestsRun': False, 'runtimeVerified': False, 'buildStarted': False,
        'boundary': 'Exactly two Java and two generated classes plus two release metadata files changed relative to verified 1540 inputs; original historical-baseline gates retained.'}
    (HERE / 'production-verification.json').write_text(json.dumps(receipt, ensure_ascii=False, indent=2) + '\n', encoding='utf-8')
    print(json.dumps(receipt, ensure_ascii=False))
