"""Apply reviewed passive SR observation sources; never approve a release."""
import argparse
import hashlib
import json
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
ROOT = HERE.parent.parent
PREP = ROOT / 'patches/post-v217-sr-position-preflight-20261110'
CANDIDATE = ROOT / 'patches/sr-position-observer-candidate-20261110-r2'
REVIEW = ROOT / 'patches/sr-position-observer-independent-review-20261110-r2'
sys.dont_write_bytecode = True
sys.path.insert(0, str(ROOT / 'scripts'))
from reverify_release import inventory
from release_contract import file_map, method_delta, outside_methods
from smali_static_checks import definition


def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def load(path):
    return json.loads(path.read_bytes())


def save_new(path, value):
    path.parent.mkdir(parents=True, exist_ok=True)
    with path.open('x', encoding='utf-8') as stream:
        json.dump(value, stream, ensure_ascii=False, indent=2)
        stream.write('\n')


def snapshot(relative, destination):
    source = ROOT / relative
    destination.parent.mkdir(parents=True, exist_ok=True)
    with destination.open('xb') as stream:
        stream.write(source.read_bytes())
    assert sha(source) == sha(destination)


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument('--apply', action='store_true', required=True)
    parser.parse_args()
    assert Path.cwd().resolve() == ROOT.resolve()
    assert not (HERE / 'RECEPTION.json').exists()
    review_pins = {
        'SHA256.json': '7ccd613a9990f7f79b17fe4a71fa45503ac9e4c2f9f3d89b0660751f04bdaf69',
        'REVIEW.json': '7af2046a82e5278ffd5b9c45a2c35f0936af0a45570e50f691691c858d65bb1d'}
    for name, value in review_pins.items():
        assert sha(REVIEW / name) == value
    review = load(REVIEW / 'REVIEW.json')
    assert review['completed'] and review['status'] == 'passed-with-explicit-static-runtime-boundaries'
    assert all(review['axes'][axis]['findings'] == 0 for axis in ('Standards', 'Spec', 'Tools'))
    candidate_seal = '89874752c40ea956f61d54ca9a0261220d6fbe37b777d382efcf7b9655dece42'
    assert sha(CANDIDATE / 'SHA256.json') == review['candidateManifestSha256'] == candidate_seal
    before = inventory()
    assert before == load(ROOT / 'patches/v217-mainline-integration-20261110/FREEZE.json')['inputs']
    plan = load(ROOT / 'metadata/release-plan.json')
    assert plan['reviewed'] and plan['enhancementRevision'] == 'V2.0.17'
    history = file_map(load(ROOT / plan['previousRecord']['path']))
    assert sha(ROOT / plan['previousRecord']['path']) == plan['previousRecord']['sha256']
    proposed = load(PREP / 'APPLICATION-PREFLIGHT.json')['rows']
    expected = load(CANDIDATE / 'INTEGRATION.json')
    host_rows = {('target/decoded/' + row['path']): row for row in expected['hosts']}
    for row in proposed:
        target, source = ROOT / row['target'], ROOT / row['proposedPath']
        assert (sha(target) if target.exists() else None) == row['beforeSha256']
        assert sha(source) == row['afterSha256']
        if row['methods'] is not None:
            assert method_delta(target.read_bytes(), source.read_bytes()) == row['methods']
            assert {x['signature'] for x in row['methods']} == set(host_rows[row['target']]['methods'])
            assert outside_methods(target.read_bytes()) == outside_methods(source.read_bytes())
        else:
            assert sha(ROOT / row['candidate']) == row['afterSha256']
    preimages = {'target/decoded/' + row['path']: row['beforeFile']
                 for row in plan['allowedChanges'] if row.get('beforeFile')}
    new_preimages = {}
    for target in host_rows:
        relative = target.removeprefix('target/decoded/')
        if target not in preimages:
            assert before[target] == history[relative]
            new_preimages[target] = (HERE / 'historical-preimages' / target).relative_to(ROOT).as_posix()
    for target, origin in preimages.items():
        assert sha(ROOT / origin) == history[target.removeprefix('target/decoded/')]
    cfg = load(ROOT / 'metadata/feature-generation.json')
    prefix = 'com/hozonauto/sr/util/'
    assert prefix not in cfg['packagePrefixes']
    preserved = []
    for path in sorted((ROOT / 'target/decoded/smali_classes3' / prefix).rglob('*.smali')):
        owner = definition(path.read_bytes())['owner']
        assert not owner.startswith('Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics')
        preserved.append({'path': path.relative_to(ROOT).as_posix(), 'class': owner, 'sha256': sha(path)})
    assert len(preserved) == 23
    cfg['packagePrefixes'].append(prefix)
    cfg['preservedHostClasses'].extend(preserved)
    old_generation = load(ROOT / plan['featureGeneration']['report'])
    expected_generated = {row['path']: row['sha256'] for row in old_generation['generated']}
    expected_generated.update({row['target']: row['sha256'] for row in expected['generatedClasses']})
    expected_sources = {row['path']: row['sha256'] for row in old_generation['sources']}
    for relative in expected['javaSources']:
        target = relative.removeprefix('candidate/')
        expected_sources[target] = sha(CANDIDATE / relative)
    metadata = load(ROOT / 'metadata/aep.json')
    old_title = '【增强修订】V2.0.17（音源自动跟随、封面顺序与暂停保词修复、SR诊断）'
    new_title = '【增强修订】V2.0.18（SR位置诊断）'
    assert metadata['description'].count(old_title) == 1
    metadata['description'] = metadata['description'].replace(old_title, new_title, 1)
    lines = metadata['description'].splitlines(keepends=True)
    addition = ('【本轮新增】增加有界SR位置诊断，记录卡片布局、显示层相关位置和缓存可用性，'
                '并提供独立离线导出。未取得的字段明确为空，保留真实有符号页码。'
                '本包未增加SR位置恢复修复，车模、道路和环境显示仍需实车证据；'
                '新增观察不能证明底层场景绘制、最终事务或画面正常。\n')
    metadata['description'] = ''.join(lines[:2]) + addition + ''.join(lines[2:])
    save_new(HERE / 'INPUTS-BEFORE.json', before)
    for row in proposed:
        if (ROOT / row['target']).exists():
            snapshot(row['target'], HERE / 'before-production' / row['target'])
    for rel in ('metadata/release-plan.json', 'metadata/aep.json', 'metadata/feature-generation.json'):
        snapshot(rel, HERE / 'before-production' / rel)
    for target, destination in new_preimages.items():
        snapshot(target, ROOT / destination)
    # All target/preimage/source checks complete before any production write.
    for row in proposed:
        target = ROOT / row['target']
        target.parent.mkdir(parents=True, exist_ok=True)
        target.write_bytes((ROOT / row['proposedPath']).read_bytes())
        assert sha(target) == row['afterSha256']
    plan['reviewed'] = False
    plan['enhancementRevision'] = 'V2.0.18'
    for rel, value in [('metadata/feature-generation.json', cfg),
                       ('metadata/release-plan.json', plan), ('metadata/aep.json', metadata)]:
        (ROOT / rel).write_text(json.dumps(value, ensure_ascii=False, indent=2) + '\n', encoding='utf-8')
    preimages.update(new_preimages)
    save_new(HERE / 'RECEPTION.json', {
        'status': 'reviewed-sources-applied-generation-pending', 'candidateAccepted': True,
        'revision': 'V2.0.18', 'candidateSealSha256': candidate_seal,
        'targets': proposed, 'productionPreimages': preimages,
        'preservedNewPackageHosts': preserved,
        'independentReviews': [{'path': (REVIEW / name).relative_to(ROOT).as_posix(), 'sha256': value}
                               for name, value in review_pins.items()],
        'expectedGeneration': {'sources': len(expected_sources), 'classes': len(expected_generated),
                               'sourceSha256': expected_sources, 'generatedSha256': expected_generated},
        'approvedDescription': metadata['description'], 'srPositionDiagnosticsIncluded': True,
        'srRecoveryProven': False, 'runtimeVerified': False, 'releaseApproved': False,
        'fullBuildStarted': False})
    print(json.dumps({'status': 'applied-generation-pending', 'directTargets': len(proposed),
                      'hostFiles': len(host_rows), 'newHistoricalPreimages': len(new_preimages),
                      'preservedOemUtilHosts': len(preserved), 'sources': len(expected_sources),
                      'expectedClasses': len(expected_generated), 'releaseApproved': False}))


if __name__ == '__main__':
    main()
