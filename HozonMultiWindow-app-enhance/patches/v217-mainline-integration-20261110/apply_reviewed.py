"""Apply the exact independently reviewed cumulative sources and host text hunks."""
from pathlib import Path
import difflib
import hashlib
import json
import re
import sys

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[1]
CANDIDATE = ROOT / 'patches/v216-health-follow-cover-sr-retain-r3-isolated-20261110'
PROJECT = CANDIDATE / 'candidate/project'
REVIEW = ROOT / 'patches/v216-cumulative-independent-review-20261110/finalaudit'
sys.dont_write_bytecode = True
sys.path.insert(0, str(ROOT / 'scripts'))
from release_contract import file_map, located, method_delta, outside_methods
from snapshot_log_methods import parse_methods
from reverify_release import inventory


def sha(path):
    h = hashlib.sha256()
    with path.open('rb') as stream:
        for block in iter(lambda: stream.read(1048576), b''):
            h.update(block)
    return h.hexdigest()


def load(path):
    return json.loads(path.read_bytes())


def save_new(path, value):
    path.parent.mkdir(parents=True, exist_ok=True)
    with path.open('x', encoding='utf-8') as stream:
        json.dump(value, stream, ensure_ascii=False, indent=2)
        stream.write('\n')


def snapshot(path, destination):
    assert not destination.exists()
    destination.parent.mkdir(parents=True, exist_ok=True)
    with destination.open('xb') as stream:
        stream.write(path.read_bytes())
    assert sha(destination) == sha(path)


assert len(sys.argv) == 2 and sys.argv[1] == '--apply'
assert Path.cwd().resolve() == ROOT.resolve()
assert not (HERE / 'RECEPTION.json').exists(), 'Do not repeat an application'
assert sha(REVIEW / 'SHA256.json') == '94ebb4597face990ec35d27a2fd8f938b9f081ec5be6499cf5f471441b5c549b'
assert sha(REVIEW / 'REVIEW.json') == '8d523df4b31a74b7f4dfa9cee6db2d10cff3ff59abd0b331d86381f049955b05'
review = load(REVIEW / 'REVIEW.json')
assert review['status'] == 'passed' and review['finalCumulativeReview']
assert not review['finalReleaseReview'] and not review['productionApplicationApproved']
for axis in ('standards', 'spec', 'tools'):
    assert review[axis] == {'status': 'passed', 'findingCount': 0, 'findings': []}
assert sha(CANDIDATE / 'SHA256.json') == review['candidateSealSha256']
assert review['candidateSealSha256'] == '2d59cf0bd8f0156790cb0431d137c0fdc9fec4d991a30005d621b42b35f19d47'
preflight = load(HERE / 'APPLICATION-PREFLIGHT.json')
assert preflight['candidateSealSha256'] == review['candidateSealSha256']
before = inventory()
old_freeze = load(ROOT / 'patches/lyrics-health-r7-next-20261110/FREEZE.json')
assert before == old_freeze['inputs'], 'Production changed since V216 freeze'
plan = load(ROOT / 'metadata/release-plan.json')
assert plan['reviewed'] and plan['enhancementRevision'] == 'V2.0.16'
history = file_map(load(located(plan['previousRecord']['path'])))
existing_overlays = {item['path']: item for item in plan['allowedChanges']}
cfg = load(PROJECT / 'metadata/feature-generation.json')
generation = load(PROJECT / '.work/feature-generation-5y46avq_/report.json')
assert len(generation['sources']) == 34 and len(generation['generated']) == 131
sources = {x['path']: x['sha256'] for x in generation['sources']}
generated = {x['path']: x['sha256'] for x in generation['generated']}
assert len(sources) == 34 and len(generated) == 131
pending = []
for row in preflight['rows']:
    target = located(row['target'])
    assert (sha(target) if target.is_file() else None) == row['beforeSha256']
    assert sha(located(row['candidatePath'])) == row['afterSha256']
    if row['action'] == 'await-independent-review-and-exact-application':
        pending.append(row)
    else:
        assert row['action'] in ('exclude-isolated-tool-relocation', 'regenerate-from-reviewed-java')
    if 'methods' in row:
        left, right = target.read_bytes(), located(row['candidatePath']).read_bytes()
        assert method_delta(left, right) == row['methods']
        old_out, new_out = outside_methods(left), outside_methods(right)
        if old_out != new_out:
            assert row['target'].endswith('/MultiWindowDataManager$2.smali')
            assert new_out.replace('\n.field sSrDiagnosticRequest:J', '', 1) == old_out
            assert '.field sSrDiagnosticRequest:J' not in old_out

# Pin every selected production member scope to the independently rebuilt content.
scope = load(REVIEW / 'SELECTED-SCOPE.json')
selected = []
for owner, source in scope['sourceFiles'].items():
    relative_class = owner[1:-1] + '.smali'
    candidates = [folder / relative_class for folder in (PROJECT / 'target/decoded').glob('smali*')
                  if (folder / relative_class).is_file()]
    assert len(candidates) == 1, owner
    path = candidates[0]
    assert sha(path) == sha(Path(source)), owner
    selected.append({'class': owner, 'path': path.relative_to(PROJECT).as_posix(),
                     'sha256': sha(path),
                     'methods': None if owner in scope['primary'] else scope['incoming'][owner]})
assert len(selected) == 280
surface_relative = '.work/car1-sr-framework-20261110T122639/classes3.dex-scan/smali/android/view/SurfaceView.smali'
assert sha(ROOT / surface_relative) == 'ee2539439af0fad957b84d61abccc15999477da3824ae0dbfdad3225d2c767c0'

# Resolve every historical preimage before the first production write.
preimages = {f'target/decoded/{item["path"]}': item['beforeFile']
             for item in plan['allowedChanges'] if item.get('beforeFile')}
for path in set(generated) | {row['target'] for row in pending}:
    if not path.startswith('target/decoded/') or not path.endswith('.smali'):
        continue
    relative = path.removeprefix('target/decoded/')
    if relative in history and path not in preimages:
        assert before.get(path) == history[relative], 'Missing true historical preimage: ' + path
        preimages[path] = (HERE / 'historical-preimages' / path).relative_to(ROOT).as_posix()
for path, preimage in preimages.items():
    expected = history[path.removeprefix('target/decoded/')]
    dest = ROOT / preimage
    if dest.exists():
        assert sha(dest) == expected
    else:
        assert sha(ROOT / path) == expected
        snapshot(ROOT / path, dest)

save_new(HERE / 'INPUTS-BEFORE.json', before)
for row in pending:
    target = ROOT / row['target']
    if target.exists():
        snapshot(target, HERE / 'before-production' / row['target'])
for name in ('metadata/release-plan.json', 'metadata/aep.json'):
    snapshot(ROOT / name, HERE / 'before-production' / name)

dependencies = []
for item in cfg['compileOnlyStubs']:
    source, target = PROJECT / item['path'], ROOT / item['path']
    assert sha(source) == item['sha256']
    old = sha(target) if target.exists() else None
    dependencies.append({'path': item['path'], 'beforeSha256': old, 'sha256': item['sha256']})
    if old != item['sha256']:
        if target.exists():
            snapshot(target, HERE / 'before-dependencies' / item['path'])
        target.parent.mkdir(parents=True, exist_ok=True)
        target.write_bytes(source.read_bytes())

host_hunks = []
for row in pending:
    target, source = ROOT / row['target'], ROOT / row['candidatePath']
    target.parent.mkdir(parents=True, exist_ok=True)
    if 'methods' in row:
        old_lines = target.read_bytes().decode('utf-8').splitlines(keepends=True)
        new_lines = source.read_bytes().decode('utf-8').splitlines(keepends=True)
        opcodes = difflib.SequenceMatcher(None, old_lines, new_lines, autojunk=False).get_opcodes()
        changed = [op for op in opcodes if op[0] != 'equal']
        # Patch only the exact changed spans; unchanged methods and host declarations stay intact.
        updated = list(old_lines)
        for _, start, end, new_start, new_end in reversed(changed):
            updated[start:end] = new_lines[new_start:new_end]
        data = ''.join(updated).encode('utf-8')
        assert hashlib.sha256(data).hexdigest() == row['afterSha256']
        assert method_delta(target.read_bytes(), data) == row['methods']
        host_hunks.append({'path': row['target'], 'hunks': changed, 'methods': row['methods']})
        target.write_bytes(data)
    else:
        target.write_bytes(source.read_bytes())
    assert sha(target) == row['afterSha256']

meta_path = ROOT / 'metadata/aep.json'
meta = load(meta_path)
description = meta['description']
description = description.replace('【增强修订】V2.0.16（歌词稳定性诊断与展开音源栏布局修复）',
    '【增强修订】V2.0.17（音源自动跟随、封面顺序与暂停保词修复、SR诊断）', 1)
description = description.replace('本轮不含自动音源跟随或新增严格原生供词。',
    '该前序诊断未新增严格原生供词。', 1)
addition = ('【本轮修复】接入播放音源自动跟随，按实际播放与音源目录状态更新音乐卡片；'
    '修复同曲重复元数据导致封面更新被取消的顺序问题。暂停后保留已确认曲目的歌词画面，'
    '防止播放位置样本约5秒过期及迟到同值暂停回调引起清词；恢复、拖动、切歌、切源与真实会话关闭仍按身份失效。'
    '实际多软件跟随、暂停恢复和长期稳定性待驻车验证。\n'
    '【SR诊断】新增页面、生命周期、显隐、桥接请求与回调的有界本地诊断及离线导出；'
    '当前车模、道路和环境空白的恢复修复仍在核实，本包不宣称已解决SR渲染故障。'
    '未新增严格原生供词或第三方循环、收藏适配。\n')
lines = description.splitlines(keepends=True)
description = ''.join(lines[:2]) + addition + ''.join(lines[2:])
assert '【增强修订】V2.0.17' in description
meta['description'] = description
meta_path.write_text(json.dumps(meta, ensure_ascii=False, indent=2) + '\n', encoding='utf-8')
plan['reviewed'] = False
plan['enhancementRevision'] = 'V2.0.17'
(ROOT / 'metadata/release-plan.json').write_text(json.dumps(plan, ensure_ascii=False, indent=2) + '\n', encoding='utf-8')
save_new(HERE / 'HOST-APPLICATION-HUNKS.json', host_hunks)
receipt = {'status': 'reviewed-sources-applied-generation-pending', 'revision': 'V2.0.17',
    'candidateAccepted': True, 'candidateSealSha256': review['candidateSealSha256'],
    'targets': [{k: row[k] for k in ('target', 'beforeSha256', 'afterSha256')} for row in pending],
    'productionPreimages': preimages, 'compileOnlyDependencies': dependencies,
    'independentReviews': [{'path': (REVIEW / name).relative_to(ROOT).as_posix(), 'sha256': sha(REVIEW / name)}
                           for name in ('REVIEW.json', 'SHA256.json', 'RECEIPT.json', 'COMPLETION.json')],
    'hostVerificationScope': selected,
    'actualFrameworkSurface': {'path': surface_relative, 'sha256': sha(ROOT / surface_relative)},
    'expectedGeneration': {'sources': 34, 'classes': 131, 'sourceSha256': sources, 'generatedSha256': generated},
    'approvedDescription': description, 'srDiagnosticsOnly': True, 'srRecoveryProven': False,
    'runtimeVerified': False, 'fullBuildStarted': False, 'releaseApproved': False}
save_new(HERE / 'RECEPTION.json', receipt)
print(json.dumps({'status': receipt['status'], 'targets': len(pending), 'hostFiles': len(host_hunks),
                  'compileOnlyDependencies': len(dependencies), 'checkedScope': len(selected),
                  'receptionSha256': sha(HERE / 'RECEPTION.json')}), flush=True)
