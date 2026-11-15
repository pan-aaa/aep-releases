"""Seal completed independent axes and actual static audit. No production write or approval."""
from pathlib import Path
import argparse
import hashlib
import json
import sys

P = Path(__file__).resolve().parent
R = P.parents[1]
I = R / 'patches/v225-mainline-integration-20261115'
SCOPE = 'v225-unified-production-and-metadata-independent-review'
PINS = 'ee4fe4e476970008c08343e66be91bc34432fa09f6e1d2310ddc16aa8157ffe4'

def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()

def read(path):
    return json.loads(path.read_bytes())

def save(name, value):
    with (P / name).open('x', encoding='utf-8', newline='\n') as stream:
        json.dump(value, stream, ensure_ascii=False, indent=2)
        stream.write('\n')

def copy_local(source, relative):
    target = P / relative
    assert target.resolve().is_relative_to(P.resolve())
    target.parent.mkdir(parents=True, exist_ok=True)
    with target.open('xb') as stream:
        stream.write(source.read_bytes())
    assert sha(target) == sha(source)

parser = argparse.ArgumentParser()
parser.add_argument('--spec-result-sha256', required=True)
parser.add_argument('--spec-seal-sha256', required=True)
args = parser.parse_args()
assert Path.cwd().resolve() == R and not sys.flags.optimize and sys.dont_write_bytecode
assert not (P / 'RESULT.json').exists() and not (P / 'SEAL.json').exists()
assert sha(I / 'FINAL-REVIEW-PINS.json') == PINS
data = read(P / 'attempt-1/AUDIT-DATA.json')
assert data['status'] == 'passed' and read(P / 'attempt-1/ATTEMPT.json')['status'] == 'passed'
assert data['expectedRootPinsSha256'] == PINS
axis_receipts = []
for axis, expected_result, expected_seal in (
    ('Standards', '53302cb0c916ca691e1948cc439ee51c3a9c319d5790483db546e3ba68546264', 'ac20a5f475e95d603e9c7dc72b2b743de8474a7f99c44dd1ab25c126f69af48a'),
    ('Spec', args.spec_result_sha256, args.spec_seal_sha256),
):
    folder = R / ('patches/v225-production-' + axis.lower() + '-20261115')
    seal = read(folder / 'SEAL.json')
    result = read(folder / 'RESULT.json')
    assert sha(folder / 'SEAL.json') == expected_seal
    assert sha(folder / 'RESULT.json') == seal['resultSha256'] == expected_result
    assert sha(folder / 'REVIEW.md') == seal['reviewSha256']
    assert sha(folder / 'MANIFEST.json') == seal['manifestSha256']
    assert seal['scope'] == SCOPE and result['axis'] == axis
    counts = result['priorityCounts']
    assert counts['P1'] == counts['P2'] == 0
    assert result['findings'] == []
    if axis == 'Standards':
        assert result['scope'] == SCOPE and result['rootPinsSha256'] == PINS
        assert result['openFindings'] == 0 and result['manualReviewComplete'] is True
        assert result['freezeDriverReviewed'] is True and result['independentAuditExitCode'] == 0
        assert result['specFinalReportConsulted'] is False
        for key in ('runtimeVerified', 'crossAppOemFixed', 'fullReflectionAbiVerified',
                    'newApkBuiltByReviewer', 'releaseApprovedByReviewer'):
            assert result[key] is False
        open_findings = result['openFindings']
        normalization = 'Original openFindings/manualReviewComplete/freezeDriverReviewed fields'
    else:
        assert result['reviewScope'] == SCOPE
        assert result['finalPins']['sha256'] == seal['finalPinsSha256'] == PINS
        assert result['finalPins']['items'] == 54
        assert result['formalAudit']['exitCode'] == 0 and result['staticSpecReviewPassed'] is True
        assert len(result['manualSpecAssessment']) == 6 and all(result['manualSpecAssessment'])
        assert result['standardsFinalReportRead'] is False
        assert result['freezeDriver']['sha256'] == '7016a93e0b1354782dba1c99f5aede7019e0e25e0d73b2d2f2c8238f2243d4e8'
        assert result['freezeDriver']['candidateSealSha256'] == 'a3f3bd1a32d4d6bd471447f7401800e2c0b47a95b2c66b72205484db6a145910'
        assert result['freezeDriver']['candidateEntryPointsExecuted'] == 0
        assert result['freezeDriver']['reviewReceiptAbsent'] is True
        assert result['freezeDriver']['formalFreezeAbsent'] is True
        assert result['actualHostEvidence']['completeReflectionAbiClaimed'] is False
        for key in ('runtimeVerified', 'releaseApproved', 'wholeReleaseReviewPassed',
                    'productionWritten', 'metadataWritten', 'gitWritten', 'unitTestsRun',
                    'syntheticRows', 'freezeExecuted', 'fullBuildStarted'):
            assert result[key] is False
        for key in ('compilerOrAssemblyRuns', 'logReplays', 'candidateEntrypointsExecuted',
                    'deviceOperations'):
            assert result[key] == 0
        spec_audit = read(folder / result['formalAudit']['result'])
        assert spec_audit['status'] == 'passed' and spec_audit['freezeDriverReviewed'] is True
        assert spec_audit['productionUnchangedDuringAudit'] is True
        assert spec_audit['productionInputs'] == data['productionInputs']
        assert spec_audit['javaSources'] == 47 and spec_audit['generatedClasses'] == 207
        spec_fresh = read(folder / result['formalAudit']['freshSealVerification'])
        assert spec_fresh['status'] == 'passed' and spec_fresh['finalPinsSha256'] == PINS
        assert spec_fresh['productionUnchangedSinceFormalAudit'] is True
        open_findings = 0
        normalization = 'Empty findings, zero priorityCounts, staticSpecReviewPassed, manualSpecAssessment and formal AUDIT.freezeDriverReviewed'
    rows = read(folder / 'MANIFEST.json')
    actual = {path.relative_to(folder).as_posix() for path in folder.rglob('*')
        if path.is_file() and path.name not in {'MANIFEST.json', 'SEAL.json', 'POST-SEAL.json'}}
    assert len(rows) == len(actual) == seal['files']
    assert {row['path'] for row in rows} == actual
    assert sum(row['bytes'] for row in rows) == seal['bytes']
    snapshot_rows = [row for row in rows if row['path'] == 'PRODUCTION-SNAPSHOT.json']
    assert len(snapshot_rows) == 1
    assert read(folder / 'PRODUCTION-SNAPSHOT.json')['inputs'] == read(I / 'FINAL-RELEASE-INPUTS.json')
    for row in rows:
        source = folder / row['path']
        assert source.resolve().is_relative_to(folder.resolve())
        assert source.stat().st_size == row['bytes'] and sha(source) == row['sha256']
        copy_local(source, 'axes/' + axis.lower() + '/' + row['path'])
    copy_local(folder / 'MANIFEST.json', 'axes/' + axis.lower() + '/MANIFEST-ORIGIN.json')
    copy_local(folder / 'SEAL.json', 'axes/' + axis.lower() + '/SEAL-ORIGIN.json')
    axis_receipts.append(dict(axis=axis, sourceDirectory=folder.relative_to(R).as_posix(),
        resultSha256=expected_result, sealSha256=expected_seal,
        manifestSha256=seal['manifestSha256'], reviewSha256=seal['reviewSha256'],
        productionSnapshotSha256=snapshot_rows[0]['sha256'],
        files=seal['files'], bytes=seal['bytes'], openFindings=open_findings, counts=counts,
        normalization=normalization))

sys.path.insert(0, str(R / 'scripts'))
from reverify_release import inventory
current = inventory()
assert current == read(I / 'FINAL-RELEASE-INPUTS.json') == read(P / 'attempt-1/PRODUCTION-SNAPSHOT.json')['inputs']
for name, row in read(P / 'attempt-1/BOUND-INPUTS.json').items():
    path = R / name
    assert path.stat().st_size == row['bytes'] and sha(path) == row['sha256'], 'Audit input drift: ' + name
assert sha(I / 'FINAL-REVIEW-PINS.json') == PINS
assert not read(R / 'metadata/release-plan.json')['reviewed']
copy_local(P / 'attempt-1/PRODUCTION-SNAPSHOT.json', 'PRODUCTION-SNAPSHOT.json')
copy_local(P / 'attempt-1/METADATA-STATE.json', 'METADATA-STATE.json')
copy_local(I / 'FINAL-REVIEW-PINS.json', 'ROOT-PINS.json')
save('AXES-RECEPTION.json', dict(scope=SCOPE, rootPinsSha256=PINS,
    axes=axis_receipts, formalReportsReadAfterDelivery=True,
    axisReviewersDidNotReadEachOtherFinalReports=True, productionWritten=False))
audit = dict(data, standardsOpenFindings=axis_receipts[0]['openFindings'], specOpenFindings=axis_receipts[1]['openFindings'])
save('AUDIT.json', audit)

review = f'''# V225 统一生产与 metadata 最终独立静态审查

结论：Standards 与 Spec 开放发现均为0，P1=0、P2=0。两轴分别完成、正式交付并封存后才由本目录聚合；两份报告均绑定同一54项最终pins，SHA `{PINS}`。本目录独立只读审计实际退出0，人工审查与冻结driver审查完成。此结论不批准发行或完整构建，不代表运行场景、新包或装车通过。

## Standards（规范）

正式报告见 `axes/standards/REVIEW.md`，原RESULT SHA `{axis_receipts[0]['resultSha256']}`，原SEAL SHA `{axis_receipts[0]['sealSha256']}`。发现数组为空，开放0项；独立人工审查、原只读合同和封存载荷核验通过。原完整生产库存范围、唯一Java生成器、可信前像、日志与发行工具边界保持；原helper遗漏schema快照的P2已在执行前关闭并保留旧字节，当前双delegate角色绑定既有机器schema文件，文档另固定证据。

## Spec（规格）

正式报告见 `axes/spec/REVIEW.md`，原RESULT SHA `{axis_receipts[1]['resultSha256']}`，原SEAL SHA `{axis_receipts[1]['sealSha256']}`。发现数组为空，开放0项；完整固定生产与metadata、冻结driver及业务证据边界已由独立规格轴审阅。两轴原始RESULT/REVIEW与清单载荷在本目录精确复制，来源清单和SEAL以ORIGIN命名保留，实际摘要见AXES-RECEPTION.json。

## 本目录独立实际核验

完整生产库存 `{data['productionInputs']}` 项在审计前后逐项重算相等。相对V224固定 `{data['frozenV224Inputs']}` 项，既有变化 `{data['existingChangesFromV224']}`、新增 `{data['additionsFromV224']}`、删除0，全部属于17项应用合同、真实生产生成输出与两份metadata的精确授权集合，额外delta0。四份schema/说明和相邻比较文档在原库存之外单独按固定摘要核验，没有扩大库存glob。

47源、207安装/生成类与受审候选逐项同字节；generation SHA `974eae827d59f789f7bcf9c391d9b2444b3df4573aa54fbace7c23518c3f843f`。当前完整宿主映射精确等于实际验证清单，共11312定义，SDK6270。已有五命令均0、ABI errors与未解析继承成员为空、组装DEX SHA `{data['assembledDexSha256']}`；本目录再次用原严格规范化函数比较207个现有source/readback类，全部相等。没有重跑编译、D8、汇编或旧日志回放。九项生成和五项验证命令成功只引用已固定的真实执行报告。

亲自执行原只读 `load_plan(ready=False)`、`check_changes`、`check_feature_generation`、`check_historical_hosts` 与 `verify_versions`。1857累计基线不变，累计白名单248：39个既有smali覆盖、207个累计新增smali类、2项原资源覆盖；303行方法差异及方法外摘要逐项重新计算，六个历史宿主/方法快照保护通过。生成配置、唯一builder、OEM exporter和生产release/verify/reverify门禁与V224冻字节一致。ready=false只用于未审批静态审查，原builder的reviewed=true门槛保留。

两份metadata逐字等于materialized候选；全部前像与xb备份、根参数/binding、前后完整库存和279项业务快照一致。plan仍reviewed=false，除revision/allowedChanges/featureGeneration外保留原顶层字段；AEP仅替换真实新前缀，旧description尾部及其他字段完整保留。相邻成品基线为V224 `multiwindow-05.33.33-20261114-190655486`，累计变更基线仍为1857；车1可证V223运行属于另一证据口径。

完整重哈希准备封存111项/7730082B与冻结候选54项/629690B；根54个pins、15,653个本审计绑定输入在末次均无漂移。freeze driver逐段审阅：原路径范围、8reader上限、每轮fresh摘要/二次键枚举、原method/outside与生成/历史宿主门槛保留；approve须五个实际SHA及独审完整通过后才唯一转换reviewed，freeze/check复核同一完整inputs/evidence/root参数与唯一builder。root的接收助手只生成接收收据，不转换reviewed。没有执行candidate approve/freeze/check或其并行inventory，静态等价审阅不冒称这些模式运行通过。

## 证据边界

新v9与music_delegate真实正样本仍0；本版未完整出包、装车或发布。自然冷启动/静默回调、A→B→A切源、35秒暂停恢复、车2连续换行/rest/seek、吒友request/reply/metadata与最终SR回归仍按既有ACCEPTANCE待实际证据。V223已有暂停保词、滚动及控制接线未计为V225新增；旧20份日志不补造完整暂停/控制闭环，车2版本未知与SR用户确认正常的边界保留，偶发空白独立追踪。缺行、旧日志零行和静态回读不能证明声音、可见像素、源端控制原子性或新分支运行通过。用户提出先处理其他列明问题再打包的条件仍由root作发行决策；本次静态通过不关闭自然验收，也不授权builder。

本目录只写审查证据。未写生产/metadata/Git，未运行单测、合成输入、日志回放、设备、构建/冻结/审批或编译汇编进程；runtimeVerified、crossAppOemFixed、fullReflectionAbiVerified、newApkBuiltByReviewer、releaseApprovedByReviewer均false。原始审计、所有尝试记录和两轴正式载荷全部保留。
'''
with (P / 'REVIEW.md').open('x', encoding='utf-8', newline='\n') as stream:
    stream.write(review)
result = dict(schemaVersion=1, date='2026-11-15', timezone='Asia/Shanghai', scope=SCOPE,
    status='passed-final-unapproved-production-and-v225-metadata-independent-static-review',
    standards=dict(openFindings=axis_receipts[0]['openFindings']), spec=dict(openFindings=axis_receipts[1]['openFindings']),
    counts=dict(P1=0, P2=0), findings=[], independentAuditExitCode=0,
    manualReviewComplete=True, freezeDriverReviewed=True, rootPinsSha256=PINS,
    productionInputs=data['productionInputs'], productionChangesFromV224=data['existingChangesFromV224'],
    productionAdditionsFromV224=data['additionsFromV224'], productionRemovalsFromV224=data['removalsFromV224'],
    unexpectedProductionDeltas=0, rootProductionSnapshotFiles=data['rootProductionSnapshotFiles'],
    javaSources=data['javaSources'], generatedClasses=data['generatedClasses'],
    sdkDefinitions=data['sdkDefinitions'], actualHostDefinitions=data['actualHostDefinitions'],
    strictClassesIndependentlyCompared=data['strictClassesIndependentlyCompared'],
    generationCommandsExitZero=data['generationCommandsExitZero'], validationCommandsExitZero=data['validationCommandsExitZero'],
    assembledDexSha256=data['assembledDexSha256'], cumulativeWhitelist=data['cumulativeWhitelist'],
    original1857SmaliOverlays=data['original1857SmaliOverlays'], cumulativeNewSmaliClasses=data['cumulativeNewSmaliClasses'],
    methodOverlayRowsIndependentlyRecomputed=data['methodOverlayRowsIndependentlyRecomputed'],
    unchangedCumulativeResourceOverlays=data['unchangedCumulativeResourceOverlays'],
    legacyDescriptionTailPreserved=True, metadataReviewedAtAudit=False, newV9RuntimeSamples=0,
    newMusicDelegateRuntimeSamples=0, freezeInventoryStaticEquivalenceReviewed=True,
    freezeInventoryRuntimeEquivalenceExecuted=False, axes=axis_receipts,
    productionUnchangedDuringAudit=True, productionWritten=False, metadataWritten=False,
    gitUsed=False, deviceUsed=False, networkUsed=False, applicationExecuted=False,
    unitTestsRun=False, compilerOrAssemblerRun=False, syntheticInputsUsed=False,
    runtimeVerified=False, crossAppOemFixed=False, fullReflectionAbiVerified=False,
    newApkBuiltByReviewer=False, releaseApprovedByReviewer=False, finalArtifactsApproved=False,
    finalArtifactComparisonComplete=False, fullBuildStarted=False)
save('RESULT.json', result)
excluded = {'MANIFEST.json', 'SEAL.json', 'POST-SEAL.json'}
rows = [dict(path=path.relative_to(P).as_posix(), bytes=path.stat().st_size, sha256=sha(path))
    for path in sorted(P.rglob('*')) if path.is_file() and path.name not in excluded]
save('MANIFEST.json', rows)
seal = dict(scope=SCOPE, status='sealed-independent-static-production-review',
    manifestSha256=sha(P / 'MANIFEST.json'), resultSha256=sha(P / 'RESULT.json'), reviewSha256=sha(P / 'REVIEW.md'),
    productionSnapshotSha256=sha(P / 'PRODUCTION-SNAPSHOT.json'), rootPinsSha256=sha(P / 'ROOT-PINS.json'),
    files=len(rows), bytes=sum(row['bytes'] for row in rows), productionWritten=False, metadataWritten=False,
    runtimeVerified=False, fullReflectionAbiVerified=False, crossAppOemFixed=False, newApkBuiltByReviewer=False,
    releaseApprovedByReviewer=False)
save('SEAL.json', seal)
for row in rows:
    path = P / row['path']
    assert path.stat().st_size == row['bytes'] and sha(path) == row['sha256']
assert inventory() == current
assert sha(P / 'ROOT-PINS.json') == PINS
save('POST-SEAL.json', dict(status='passed', payloadFilesVerified=len(rows), payloadBytesVerified=seal['bytes'],
    sealSha256=sha(P / 'SEAL.json'), productionUnchanged=True, reviewedFlag=False,
    productionWritten=False, metadataWritten=False, runtimeVerified=False))
print(json.dumps(dict(status='sealed', files=seal['files'], bytes=seal['bytes'],
    resultSha256=seal['resultSha256'], reviewSha256=seal['reviewSha256'],
    manifestSha256=seal['manifestSha256'], sealSha256=sha(P / 'SEAL.json'),
    productionSnapshotSha256=seal['productionSnapshotSha256'], rootPinsSha256=PINS)), flush=True)
