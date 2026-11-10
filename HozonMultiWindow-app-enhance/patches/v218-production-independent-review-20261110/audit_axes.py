"""Independent source/AST review evidence. Never executes a production tool."""
from pathlib import Path
from datetime import datetime, timezone
import ast
import difflib
import hashlib
import json
import sys

sys.dont_write_bytecode = True
ROOT = Path('E:/muwindown/HozonMultiWindow-app-enhance')
HERE = Path(__file__).resolve().parent
H = ROOT / 'patches/v218-mainline-integration-20261110'
OLD = ROOT / 'patches/v217-mainline-integration-20261110'
C = ROOT / 'patches/sr-position-observer-candidate-20261110-r2'
S = ROOT / 'patches/v218-standards-independent-review-20261110'
BASE = json.loads((HERE / 'SOURCE-BINDINGS.json').read_bytes())['sources']
ADDITIONAL = {}


def digest(raw):
    return hashlib.sha256(raw).hexdigest()


def fetch(path):
    path = Path(path)
    raw = path.read_bytes()
    key = path.relative_to(ROOT).as_posix() if path.is_relative_to(ROOT) else path.as_posix()
    if key in BASE:
        row = BASE[key]
        assert digest(raw) == row['sha256'] and len(raw) == row['sizeBytes'], key
        assert raw == (HERE / row['captured']).read_bytes(), key
    else:
        relative = path.relative_to(ROOT).as_posix() if path.is_relative_to(ROOT) else 'external/' + path.name
        out = HERE / 'captured-additional' / relative
        out.parent.mkdir(parents=True, exist_ok=True)
        if out.exists():
            assert out.read_bytes() == raw, key
        else:
            with out.open('xb') as stream:
                stream.write(raw)
        ADDITIONAL[key] = dict(sha256=digest(raw), sizeBytes=len(raw),
                               captured=out.relative_to(HERE).as_posix())
    return raw


def text(path):
    return fetch(path).decode('utf-8').replace('\r\n', '\n')


def read(path):
    return json.loads(fetch(path))


def save(name, value):
    with (HERE / name).open('x', encoding='utf-8', newline='\n') as stream:
        json.dump(value, stream, ensure_ascii=False, indent=2)
        stream.write('\n')


def anchor(source, phrase):
    assert phrase in source, phrase
    return dict(phrase=phrase, line=source[:source.index(phrase)].count('\n') + 1)


assert Path.cwd().resolve() == ROOT.resolve() and not sys.flags.optimize
assert not (HERE / 'TOOLS.json').exists() and not (HERE / 'SPEC.json').exists()
pins = read(HERE / 'PINS.json')['suppliedPins']
for relative, value in pins.items():
    assert digest(fetch(ROOT / relative)) == value, relative

tool_names = ['apply_reviewed.py', 'prepare_tools.py', 'verify_combined.py',
              'finalize_production.py', 'freeze_inputs.py']
tools = {}
sources = {}
for name in tool_names:
    path = H / name
    raw = fetch(path)
    source = text(path)
    sources[name] = source
    tree = ast.parse(source, filename=str(path))
    guards = []
    for node in ast.walk(tree):
        if isinstance(node, ast.Assert):
            guards.append(dict(line=node.lineno, kind='assert', text=ast.get_source_segment(source, node)))
        elif isinstance(node, ast.Call) and isinstance(node.func, ast.Name) and node.func.id == 'require':
            guards.append(dict(line=node.lineno, kind='require', text=ast.get_source_segment(source, node)))
    tools[name] = dict(path=path.relative_to(ROOT).as_posix(), sha256=digest(raw),
                       pythonAstParsed=True, executed=False, guards=sorted(guards, key=lambda x: x['line']))

preparation = read(H / 'TOOLS-PREPARATION.json')
transformations = {}
changes = {
    'finalize_production.py': [
        ("allowed = targets | generated | {'metadata/release-plan.json', 'metadata/aep.json'}",
         "allowed = targets | generated | {'metadata/release-plan.json', 'metadata/aep.json', 'metadata/feature-generation.json'}"),
        ("'srRecoveryProven': False, 'strictNativeSupplyComplete': False}",
         "'srRecoveryProven': False, 'strictNativeSupplyComplete': False,\n          'srPositionDiagnosticsIncluded': True}")],
    'freeze_inputs.py': [
        ("and not frozen['srRepairIncluded'], 'Wrong freeze/scope')",
         "and frozen['srPositionDiagnosticsIncluded']\n            and not frozen['srRepairIncluded'], 'Wrong freeze/scope')"),
        ("and not receipt['srRecoveryProven'], 'Wrong production verification')",
         "and receipt['srPositionDiagnosticsIncluded']\n            and not receipt['srRecoveryProven'], 'Wrong production verification')"),
        ("'srDiagnosticsIncluded': True, 'srRepairIncluded': False, 'strictNativeComplete': False,",
         "'srDiagnosticsIncluded': True, 'srPositionDiagnosticsIncluded': True,\n              'srRepairIncluded': False, 'strictNativeComplete': False,")],
    'verify_combined.py': []}
for name, pairs in changes.items():
    row = preparation['tools'][name]
    previous_path = ROOT / row['source']
    assert previous_path == OLD / name
    previous_raw = fetch(previous_path)
    assert digest(previous_raw) == row['sourceSha256']
    previous = text(previous_path)
    expected = previous.replace('V217', 'V218').replace('v217', 'v218').replace('V2.0.17', 'V2.0.18')
    for before, after in pairs:
        assert expected.count(before) == 1, (name, before)
        expected = expected.replace(before, after, 1)
    actual = fetch(H / name)
    assert actual == expected.encode('utf-8'), name
    assert digest(actual) == row['sha256'], name
    patch_name = 'tools-' + name + '.diff'
    with (HERE / patch_name).open('x', encoding='utf-8', newline='\n') as stream:
        stream.write(''.join(difflib.unified_diff(previous.splitlines(True), expected.splitlines(True),
                                                fromfile=row['source'], tofile=tools[name]['path'])))
    transformations[name] = dict(source=row['source'], sourceSha256=row['sourceSha256'],
                                exactExpectedBytes=True, revisionReplacement=True,
                                boundedExtraReplacements=len(pairs), diff=patch_name)

base_verifier = fetch(ROOT / 'patches/media-next-20261108/verify_combined.py')
assert digest(base_verifier) == '31cf21bf29e708bab9207813a77570ccabe6b8b53a32e406ddb15d6b41ee65aa'
ast.parse(base_verifier)
guard_phrases = {
    'apply_reviewed.py': [
        "review['completed']", "before == load(ROOT / 'patches/v217-mainline-integration-20261110/FREEZE.json')['inputs']",
        "method_delta(target.read_bytes(), source.read_bytes()) == row['methods']",
        'outside_methods(target.read_bytes()) == outside_methods(source.read_bytes())',
        "snapshot(row['target'], HERE / 'before-production' / row['target'])",
        "plan['reviewed'] = False", "'releaseApproved': False"],
    'prepare_tools.py': [
        "generation['status'] == 'passed' and generation['installed'] and generation['inputsUnchanged']",
        "actual == expected[expected_field]", "'methods': None", "len(generation['sources']) == expected['sources'] == 35",
        "len(generation['generated']) == len(generation['dexClasses']) == expected['classes'] == 136",
        'assert text.count(before) == 1'],
    'verify_combined.py': [
        '31cf21bf29e708bab9207813a77570ccabe6b8b53a32e406ddb15d6b41ee65aa',
        "hashlib.sha256(path.read_bytes()).hexdigest() == item['sha256']",
        "actual_surface['owner'] == 'Landroid/view/SurfaceView;'", 'ART access unverified',
        "report['staticChecks']=check(collection,selected)"],
    'finalize_production.py': [
        "source_hashes == expected['sourceSha256']", "generated_hashes == expected['generatedSha256']",
        "not combined['staticChecks']['unresolvedInheritedMembers']", "all(x['exitCode'] == 0",
        "delta <= allowed and not before.keys() - current.keys()", "Never refresh trusted historical preimages",
        "meta['description'] == received['approvedDescription']", "not plan['reviewed']"],
    'freeze_inputs.py': [
        'add_mutually_exclusive_group(required=True)', "independent['finalReleaseReview'] is True",
        "for axis in ('standards', 'spec', 'tools')", "result['findingCount'] == 0",
        "current == independent['inputs'] == receipt['inputs']",
        "not (set(independent['artifacts']) & current.keys())", "bind(independent['artifacts'])",
        "inventory() == approval['inputs']", "sha(located(review['path'])) == review['sha256']",
        "'buildOwnerThread': '01a1b52c-b023-7ea1-a393-445e36c96569'",
        "'srRepairIncluded': False", "'deviceDeploymentApproved': False"]}
for name, phrases in guard_phrases.items():
    tools[name]['reviewedGuardAnchors'] = [anchor(sources[name], phrase) for phrase in phrases]

production = read(HERE / 'PRODUCTION-CHECK.json')
readback = read(HERE / 'READBACK-CHECK.json')
assert production['status'] == 'passed-independent-exact-production'
assert readback['status'] == 'passed' and readback['touchedHostMethodsPresent'] == 15
assert production['combinedUnresolvedMembers'] == 0
standard = read(S / 'REVIEW.json')
assert digest(fetch(S / 'REVIEW.json')) == '88a1c8ed0f17798d0f8a03338d33e5aab032bdee8fb157a8e642b20021c9bce1'
assert standard['standards'] == dict(status='passed', findingCount=0, findings=[])

position_path = ROOT / 'target/java/com/hozonauto/sr/util/SrSurfacePositionDiagnostics.java'
position = text(position_path)
writer_path = ROOT / 'target/java/com/hozonauto/multiwindow/roadtest/TurnDiagnostics.java'
writer = text(writer_path)
parser_path = ROOT / 'scripts/offline_sr_position_export.py'
parser = text(parser_path)
io_path = ROOT / 'scripts/_sr_position_io.py'
io_raw = fetch(io_path)
ast.parse(parser)
ast.parse(io_raw)
assert io_raw == fetch(C / 'candidate/scripts/_sr_position_io.py')
schema = read(C / 'SCHEMA.json')
reading = text(C / 'READING.md')
assert schema['rawMissingSentinel'] == -(1 << 63) and schema['stride'] == 128
assert schema['transformChain'] == 'includes target SurfaceView as index0, then two parents; count bounded12; no RenderNode animationMatrix'
assert not schema['realPositiveSampleVerified'] and not schema['cacheAccessRuntimeVerified']
spec_phrases = [
    'private static final long MISSING = Long.MIN_VALUE;',
    'Arrays.fill(d.values, at, at + 128, MISSING);',
    'if (stage >= 1 && stage <= 3)',
    'a[at + 3] = page; a[at + 4] = override; a[at + 5] = moving;',
    'if (finished == 0 || finished == 1) a[at + 6] = finished;',
    'if (!trigger && (d == null || d.active == null)) return;',
    'depth > 8 || d.walk >= 64', 'd.handler.postDelayed(w, 1000L)',
    'if (kept < 3)', 'total < 12', 'total > kept || cursor != null',
    'new WeakReference', 'draws >= 2', 'observer.removeOnPreDrawListener',
    'surface.removeOnAttachStateChangeListener']
position_evidence = [anchor(position, phrase) for phrase in spec_phrases]
writer_evidence = [anchor(writer, phrase) for phrase in [
    'store.positionOperations >= 16', 'slot.positionOperations >= 2',
    'store.attempts >= 4096', 'store.credit < 1000L',
    "out.append(','); out.append(data[i]);", 'out.length() <= 32768',
    'finally { com.hozonauto.sr.util.SrSurfacePositionDiagnostics.release(data); }']]
parser_evidence = [anchor(parser, phrase) for phrase in [
    'MISSING = -(1 << 63)', 'scalars=[None if x == MISSING else x for x in row]',
    "'line_bytes': 36 * 1024", "'observations': 512", "runtimeVerified=False, realPositiveSampleVerified=False"]]
assert '== -1' not in parser and 'x < 0' not in parser
assert '最多保存3层（自身及两个父层）' in reading

routing = ROOT / 'patches/sr-page-routing-recovery-plan-20261110'
routing_manifest_raw = fetch(routing / 'SHA256.json')
routing_seal = '4cb1963bfca6706ff71188aaf7432d409cea5f853a905b280ddeff6a6b68bf86'
assert digest(routing_manifest_raw) == routing_seal
routing_manifest = json.loads(routing_manifest_raw)
routing_raw = fetch(routing / 'REPORT.md')
assert digest(routing_raw) == routing_manifest['files']['REPORT.md']
routing_report = text(routing / 'REPORT.md')
assert '14baa1b' in routing_report and '不在这三项内' in routing_report

limitations = [
    '仅保存Surface自身与向上两个父层，共3项；最多12级计数和scope边界不能替代更远父层的完整几何。',
    '现场已知父卡14baa1b不在上述3项内；本补丁不能还原该父卡完整变换链。',
    '没有跨异步回调的上游事件或调用者ID，不能凭相邻时间建立车辆输入、页路由、Surface变化的因果。',
    '所有View和缓存读取为顺序快照；私有字段访问与缓存新鲜度未经实车验证。',
    'offset/holder/RT/native层身份、最终事务、RenderNode animationMatrix、合成像素和内部场景仍缺证。',
    '真实sr_position正样本为0，未证明导出器现场接收通过，也未证明SR恢复。',
    '静态DEX解码和ABI检查不等同于完整ART访问、数据流或运行时正确性证明。',
    '本次仅确认既有音乐修复字节保留；新音源截图尚未定位根因，不作为已修复或运行验收通过。']
requirements = [
    dict(id='bounded-reviewed-overlay', result='passed', evidence='PRODUCTION-CHECK.json',
         detail='5宿主15方法按候选精确应用，78未选方法及其余原文件字节保留；35源码/136类闭包一致。'),
    dict(id='signed-page-and-missing-r2', result='passed', source=position_path.relative_to(ROOT).as_posix(),
         detail='先整行MIN初始化；仅Card阶段填实际页/override/moving；finished仅0/1，其他Card缺失不补-1。'),
    dict(id='lossless-scalar-output', result='passed', source=writer_path.relative_to(ROOT).as_posix(),
         detail='有符号long原样序列化；writer finally释放原共享槽，无全局-1归一化。'),
    dict(id='strict-offline-seam', result='passed', source=parser_path.relative_to(ROOT).as_posix(),
         detail='仅MIN转null；固定schema与有界IO，原sr_display未修改；32KiB payload/36KiB物理行。'),
    dict(id='passive-finite-window', result='passed', source=position_path.relative_to(ROOT).as_posix(),
         detail='UI入口守卫、弱引用、64View/深度8、两次preDraw与单次1秒清理；受共享SR预算限制。'),
    dict(id='ancestor-scope-and-causality', result='passed-with-explicit-scope-limit',
         source=(C / 'READING.md').relative_to(ROOT).as_posix(),
         detail='原规格已声明只存3项及无RT/native/像素保证；新路由报告的远祖先/因果ID缺口未违背该有界规格，亦不能掩盖。'),
    dict(id='cumulative-feature-preservation', result='passed', evidence='PRODUCTION-CHECK.json',
         detail='262个dockcard文件相对V217输入原样保留；此为版本增量保留，不是新截图实车验收。'),
    dict(id='release-boundaries-and-identity', result='passed', evidence='PRODUCTION-CHECK.json',
         detail='除说明文字外aep身份沿用；reviewed=false，无完整构建、设备验收或SR修复声明。')]
save('SPEC.json', dict(status='passed', findingCount=0, findings=[], revision='V2.0.18',
                       fixedSpec=(C / 'INTEGRATION.json').relative_to(ROOT).as_posix(),
                       requirements=requirements, positionAnchors=position_evidence,
                       writerAnchors=writer_evidence, parserAnchors=parser_evidence,
                       routingAssessment=dict(manifestSha256=routing_seal,
                                              reportSha256=digest(routing_raw),
                                              originalSpecAlreadyLimitsToThree=True,
                                              knownDistantParentCovered=False,
                                              upstreamCausalIdPresent=False,
                                              rootCauseEstablished=False),
                       limitations=limitations, realSrPositionPositiveSamples=0,
                       runtimeVerified=False, srRecoveryProven=False))
save('TOOLS-EVIDENCE.json', dict(status='passed', tools=tools, exactInheritedTransformations=transformations,
                                baseCombinedVerifierSha256=digest(base_verifier),
                                productionToolsExecuted=False, targetCodeExecuted=False,
                                compilerInvocations=0, unitTestsRun=False,
                                scope='源/AST与真实回执、已有DEX输出互证；未执行五个生产入口。'))
save('TOOLS.json', dict(status='passed', findingCount=0, findings=[], evidence='TOOLS-EVIDENCE.json',
                       exactTransformedTools=3, astParsedProductionTools=5,
                       guardedApproval=True, exactInventoryRequired=True,
                       allThreeZeroFindingAxesRequired=True, frozenEvidenceRehashed=True,
                       buildOwnerThread='01a1b52c-b023-7ea1-a393-445e36c96569',
                       productionToolsExecuted=False, approvalPerformed=False,
                       freezePerformed=False, fullBuildStarted=False, deviceRun=False,
                       limitations=['门禁由指定Python且不开启-O执行；本轮仅审源，不执行批准/冻结或完整构建。']))
save('STANDARDS.json', dict(**standard['standards'], externalReport=(S / 'REVIEW.json').relative_to(ROOT).as_posix(),
                            externalReportSha256=digest(fetch(S / 'REVIEW.json')),
                            externalManifestSha256='b8a3847d5d7db02899b8a6d88796f43f39d37c6820902a5adb3a6bf2c485d679',
                            independentlyRehashedPayloadFiles=production['standardsPayloadFiles'],
                            discardedLocalPartial='standards/EVIDENCE.json',
                            localPartialConsumedAsFormalAxis=False))
issue = json.loads((HERE / 'NEW-MEDIA-ISSUE-RECEPTION.json').read_bytes())
photo = fetch(Path(issue['screenshot']))
save('NEW-MEDIA-SCREENSHOT-BINDING.json', dict(source=issue['screenshot'], sha256=digest(photo),
                                             sizeBytes=len(photo),
                                             snapshot=ADDITIONAL[Path(issue['screenshot']).as_posix()]['captured']))
save('ADDITIONAL-SOURCE-BINDINGS.json', dict(sources=ADDITIONAL, productionInputsSeparate=True))
print(json.dumps(dict(status='passed', axes=['spec', 'tools', 'standards'], findings=[0, 0, 0],
                      additionalSources=len(ADDITIONAL), checkedAtUtc=datetime.now(timezone.utc).isoformat(),
                      productionToolsExecuted=False, compilationRun=False)))
