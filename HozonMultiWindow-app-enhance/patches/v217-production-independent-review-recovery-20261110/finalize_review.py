"""Record the human read-only review, bound to measured passing evidence."""
from pathlib import Path
import hashlib
import json
import sys

sys.dont_write_bytecode = True
ROOT = Path('E:/muwindown/HozonMultiWindow-app-enhance')
R = Path(__file__).resolve().parent
H = ROOT / 'patches/v217-mainline-integration-20261110'
sys.path.insert(0, str(ROOT / 'scripts'))
from reverify_release import inventory

def sha(p): return hashlib.sha256(Path(p).read_bytes()).hexdigest()
def read(p): return json.loads(Path(p).read_text(encoding='utf-8-sig'))
def save(name, value):
    with (R / name).open('x', encoding='utf-8') as stream:
        json.dump(value, stream, ensure_ascii=False, indent=2)
        stream.write('\n')

assert Path.cwd().resolve() == ROOT.resolve() and not sys.flags.optimize
assert read(R / 'attempt2/AUDIT-RUN.json')['exitCode'] == 0
assert read(R / 'SUPPLEMENT-RUN.json')['exitCode'] == 0
audit = read(R / 'attempt2/PRODUCTION-CHECK.json')
supplement = read(R / 'SUPPLEMENT-CHECK.json')
assert audit['status'] == 'passed-independent-exact-production' and supplement['status'] == 'passed'
assert audit['inputCount'] == 14626 and audit['changedFiles'] == 75 and audit['preservedFiles'] == 14551
inputs = read(R / 'attempt2/INPUTS.json')
receipt = read(H / 'production-verification.json')
assert inventory() == inputs == receipt['inputs']
assert sha(H / 'production-verification.json') == '001b12891d21f516538fab4027f88ffa396e9091011de1df33a25fb45eeea4ac'
assert not read(ROOT / 'metadata/release-plan.json')['reviewed']
assert not (H / 'FREEZE.json').exists() and not (H / 'REVIEW-RECEIPT.json').exists()
sources = read(R / 'SOURCES.json')['sources']
for relative, item in sources.items():
    assert sha(ROOT / relative) == item['sha256'] == sha(R / item['captured'])
for item in read(R / 'SUPPLEMENT-SOURCES.json')['sources']:
    assert sha(item['path']) == item['sha256'] == sha(R / item['captured'])

axis = {'status': 'passed', 'findingCount': 0, 'findings': []}
save('STANDARDS.json', dict(axis, reviewMode='sequential-independent-read-only',
    baseline='Fixed V216 freeze, exact sealed candidate and prior passing cumulative finalaudit; no Git operations.',
    sources=['PLAN.md', 'evidence/supplement/0-spec.md', 'FIVE-TOOL-EVIDENCE.json'],
    conclusions=[
        'Author Java remains authoritative; actual controlled 34-source/131-class generation matches every independently accepted source and generated hash.',
        'Eight hosts match reviewed method deltas and exact applied text hunks; the sole outside-method change is the reviewed sSrDiagnosticRequest:J field.',
        'All 26 old historical beforeFiles remain unchanged and all 4 additions are true previous-release preimages; 58 preserved host classes equal accepted host bytes.',
        'Original checker, baseline, logging generation, stable identity, activation mode and isolated local-tools are preserved.',
        'No production write, approval, freeze, compilation, full build, device operation or unit test was performed by this reviewer.'
    ]))
save('SPEC.json', dict(axis, reviewMode='sequential-independent-read-only',
    acceptedScope={'sourceFollow': True, 'coverOrdering': True, 'pauseRetentionR3': True, 'srDiagnostics': True, 'srRecoveryRepair': False, 'strictNativeSupplyComplete': False},
    reusedEvidence={'candidateSealSha256': '2d59cf0bd8f0156790cb0431d137c0fdc9fec4d991a30005d621b42b35f19d47', 'cumulativeReviewSha256': '8d523df4b31a74b7f4dfa9cee6db2d10cff3ff59abd0b331d86381f049955b05', 'cumulativeSealSha256': '94ebb4597face990ec35d27a2fd8f938b9f081ec5be6499cf5f471441b5c549b'},
    conclusions=[
        'Actual fixed production has precisely the reviewed source/generated set and 19 direct targets; 74 candidate/preflight rows independently derived and 75 total production input changes bound.',
        'Actual installed generation and combined verification reports are bound, all recorded commands exit 0, and actual combined DEX matches the previously independently inspected 280-class DEX.',
        'Actual full-platform combined verification has 0 errors and 0 unresolved inherited members; generation-only unresolved references are not misrepresented as full-platform proof.',
        'Release description alone changed in aep metadata; it identifies V2.0.17 fixes and explicitly says SR recovery is not proven.',
        'Prior candidate semantics are reused without re-review or recompilation; no claim of final signed APK, ART access, runtime acceptance or rescued SR is made.'
    ]))
tool_details = {
    'prepare_reception.py': 'Pins sealed candidate, derives exact preflight rows, separates excluded local-tools and regenerated classes, records host method/outside hashes, and grants no acceptance.',
    'apply_reviewed.py': 'Pins prior passing cumulative review and V216 inventory; resolves true historical preimages first; records actual before snapshots; applies exact reviewed host hunks and source bytes; compile-only changes remain separate; leaves release unapproved.',
    'verify_combined.py': 'Pins the original verifier hash and exact single replacement anchors, adds the exact reviewed owner/member scope and actual SurfaceView declaration, preserves original full-platform/static/assembly gates and records ART access as unverified.',
    'finalize_production.py': 'Binds actual generation/combined report and every reviewed source/generated hash; enforces exact allowed production delta and no deletion; retains true historical preimages and final contract gates; emits unapproved, nonruntime receipt.',
    'freeze_inputs.py': 'Separates approve/freeze/check; approval requires three zero-finding axes, exact production inputs/receipt and immutable artifacts without input overlap; freezing binds approved inventory/evidence and unique existing builder; does not claim SR repair or runtime proof.'
}
save('TOOLS.json', dict(axis, reviewMode='full-source-reading-plus-actual-immutable-output-review',
    tools=[dict(x, conclusion=tool_details[Path(x['path']).name]) for x in read(R / 'FIVE-TOOL-EVIDENCE.json')['tools']],
    executionBoundary='Five production tools were read, not executed by reviewer. Only own read-only audit and evidence-writing scripts ran.',
    reviewHarnessIncident={'status': 'corrected-and-reverified', 'firstAttemptExitCode': 1, 'secondAttemptExitCode': 0, 'cause': 'Unchanged compile-only dependency checked for an intentionally absent changed-dependency snapshot before short circuit.', 'fix': 'Require before snapshot only when before hash exists and differs from after; retain exact actual/candidate hashes and strict changed-dependency snapshot check.', 'originalAndFailurePreserved': True, 'evidence': 'AUDITOR-FIX.json'},
    productionGateRelaxationFound=False))
report = '''V2.0.17 固定生产接收与五工具独审通过。Standards / Spec / Tools 均为 0 项发现。

实际只读核验：14626 输入，75 变化、14551 保持；19 直接目标，74 preflight 行，8 宿主逐方法/hunks，34 Java、131 实际生成 DEX 类，280 范围（163 主类、117 入站类、171 入站方法）。

历史前像为 26 保留 + 4 真历史新增；58 preserved 宿主与封存候选字节一致；8 compile-only 依赖分别为 3 未变、1 既有变更、4 新增，均未进入实际生成 DEX。实际组合 DEX SHA256 为 58aa5a246f8af7347b5f63a37ae7b7658acaac77be39b46c2b918732224f5e30，与既有独审读回结果相同。完整平台组合检查 0 错误、0 未解析继承成员。

已顺序完成规范、规格及 prepare_reception/apply_reviewed/verify_combined/finalize_production/freeze_inputs 五工具源码与实际回执审查。遵守本次不新建代理、不 Git、不编译、不设备、不执行五工具的范围。

首轮审查脚本因未变化编译依赖的可选备份求值顺序错误退出 1；原脚本、INPUTS、退出码、日志均保留。仅修适用条件后，attempt2 实际退出 0，补充核验退出 0；不涉及生产修改或断言弱化。

本结论仅接收当前固定生产集。release-plan 仍 reviewed=false，无批准回执、无冻结、无完整 APK/AEP 构建、无 ART 调用或实车验收，SR 恢复仍未证明。主线消费 REVIEW.json 与封存验证后，由既定唯一 builder 继续。
'''
with (R / 'REVIEW.md').open('x', encoding='utf-8') as stream:
    stream.write(report)

# Only immutable evidence is bound as artifacts; current production inputs are separate.
artifacts = {}
for path in sorted(R.rglob('*')):
    if path.is_file() and path.relative_to(R).as_posix() not in {'REVIEW.json', 'SHA256.json', 'COMPLETION.json'}:
        artifacts[path.relative_to(ROOT).as_posix()] = sha(path)
for relative, item in sources.items():
    if relative not in inputs and relative.startswith(('patches/', '.work/')):
        artifacts[relative] = item['sha256']
for item in read(H / 'RECEPTION.json')['independentReviews']:
    artifacts[item['path']] = item['sha256']
for item in supplement['historicalPreimages']['rows']:
    artifacts[item['snapshot']] = item['sha256']
combined_path = ROOT / receipt['combinedVerification']['report']
artifacts[combined_path.with_name('combined.dex').relative_to(ROOT).as_posix()] = audit['actualCombinedDexSha256']
assert not artifacts.keys() & inputs.keys()
for relative, expected in artifacts.items():
    assert sha(ROOT / relative) == expected
review = {'status': 'passed', 'finalReleaseReview': True, 'revision': 'V2.0.17',
    'standards': dict(axis), 'spec': dict(axis), 'tools': dict(axis), 'inputs': inputs,
    'productionVerificationSha256': sha(H / 'production-verification.json'), 'artifacts': artifacts,
    'reviewMode': 'sequential-independent-read-only-production-and-five-tools',
    'productionApplicationRechecked': True, 'priorCumulativeSemanticsReused': True,
    'productionWrites': False, 'releaseApprovalPerformed': False, 'freezePerformed': False,
    'fullBuildStarted': False, 'runtimeVerified': False, 'srRecoveryProven': False,
    'reports': {'standards': 'STANDARDS.json', 'spec': 'SPEC.json', 'tools': 'TOOLS.json'},
    'limitations': ['No final signed APK/AEP produced in this review.', 'No device/runtime or ART access verified.', 'SR diagnostics only; SR recovery remains unproven.']}
save('REVIEW.json', review)
save('SCHEMA-CHECK.json', {'status': 'passed', 'consumer': 'patches/v217-mainline-integration-20261110/freeze_inputs.py --approve', 'requiredFieldsPresent': True, 'threeAxesZeroFindings': True, 'exactInputs': len(inputs), 'immutableArtifacts': len(artifacts), 'inputArtifactOverlap': 0, 'productionReceiptSha256': review['productionVerificationSha256'], 'reviewSha256': sha(R / 'REVIEW.json'), 'approvalExecuted': False})
print(json.dumps({'status': 'passed', 'axes': {'standards': 0, 'spec': 0, 'tools': 0}, 'inputCount': len(inputs), 'artifactCount': len(artifacts), 'reviewSha256': sha(R / 'REVIEW.json'), 'productionWrites': False}))
