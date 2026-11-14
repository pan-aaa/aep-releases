"""Close this independent review after the actual successful read-only audit."""
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path
import hashlib
import json
import sys

P = Path(__file__).resolve().parent
R = P.parents[1]
I = R / 'patches/oem-package-diagnostics-mainline-20261113'
F = R / 'patches/v224-release-freeze-20261113'
OLD = R / 'patches/final-media-fusion-production-independent-review-20261113'
SCOPE = 'oem-package-diagnostics-production-and-v224-metadata-independent-review'


def need(value, message):
    if not value:
        raise ValueError(message)


def read(path):
    return json.loads(path.read_bytes())


def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def save(name, data):
    with (P / name).open('x', encoding='utf-8', newline='\n') as stream:
        json.dump(data, stream, ensure_ascii=False, indent=2)
        stream.write('\n')


def write_text(name, data):
    with (P / name).open('x', encoding='utf-8', newline='\n') as stream:
        stream.write(data)


def current_inputs():
    decoded = R / 'target/decoded'
    paths = [f for f in decoded.rglob('*') if f.is_file()
             and not any(s in {'build', 'dist', '__pycache__'} for s in f.relative_to(decoded).parts)]
    for folder, pattern in [('target/java', '*.java'), ('scripts', '*.py'), ('metadata', '*.json')]:
        paths.extend((R / folder).rglob(pattern))
    need(len(paths) == len(set(paths)), 'Duplicate production input')
    with ThreadPoolExecutor(max_workers=8) as pool:
        values = dict(pool.map(lambda f: (f.relative_to(R).as_posix(), sha(f)), paths))
    return dict(sorted(values.items()))


def verify_inputs():
    pins = read(P / 'ROOT-PINS.json')
    need(sha(P / 'ROOT-PINS.json') == '8ac57e097b61ed5bb0c5692e01c3a2fea11019cb4452e9c5b366df3e47325953', 'Root pins changed')
    need((P / 'ROOT-PINS.json').read_bytes() == (I / 'FINAL-REVIEW-PINS.json').read_bytes(), 'Not original root pin bytes')
    for name, digest in {**pins['files'], **read(P / 'EXTRA-PINS.json')}.items():
        need(sha(R / name) == digest, 'Changed pinned file: ' + name)
    values = current_inputs()
    need(values == read(P / 'PRODUCTION-SNAPSHOT.json')['inputs'] == read(I / 'FINAL-RELEASE-INPUTS.json')
         and len(values) == 14724, 'Final full production input drift')
    need(read(R / 'metadata/release-plan.json')['reviewed'] is False, 'Reviewer cannot approve release')
    return values


def main():
    need(Path.cwd().resolve() == R and sys.dont_write_bytecode and not sys.flags.optimize, 'Wrong cwd/flags')
    verify_inputs()
    audit = read(P / 'AUDIT.json')
    need(audit['status'] == 'passed' and audit['productionUnchangedDuringAudit'] is True
         and audit['productionInputs'] == 14724 and audit['javaSources'] == 46 and audit['generatedClasses'] == 205,
         'Missing actual passing audit')
    metadata = read(P / 'METADATA-STATE.json')
    need(metadata['status'] == 'passed-independent-static-cumulative-contract' and metadata['reviewedFlagAtAudit'] is False
         and metadata['cumulativeWhitelist'] == 246, 'Metadata audit incomplete')
    structure = read(P / 'FREEZE-DRIVER-STRUCTURE.json')
    need(len(structure['literalChanges']) == len(structure['unchangedFunctionNames']) == 25,
         'Driver structure proof incomplete')
    save('AUDIT-RUNS.json', [
        dict(attempt=1, exitCode=1, preservedScript='audit-attempt-1.py',
             scriptSha256=sha(P / 'audit-attempt-1.py'), finalToolChunk='f8d929',
             error='ValueError: AST list length', phase='freeze_review preparationHelpers',
             retainedPartialOutput='METADATA-STATE-ATTEMPT-1.json',
             classification='independent-auditor-adaptation-error',
             correction='Only the release freeze driver is constant-only; preparation helper additions are reviewed by their fixed original/candidate/diff and source semantics.'),
        dict(attempt=2, exitCode=0, script='audit.py', scriptSha256=sha(P / 'audit.py'),
             sessionId=22885, finalToolChunk='323a01',
             actualStdout=dict(status='passed', productionInputs=14724, classes=205, hostDefinitions=11310,
                              cumulativeWhitelist=246, methodOverlayRows=303, existingSmaliOverlays=39,
                              newClasses=205, freezeDriverLiteralChanges=25, productionUnchanged=True),
             auditSha256=sha(P / 'AUDIT.json'))])
    freeze = read(OLD / 'FREEZE-DRIVER-REVIEW.json')
    freeze.update(candidateDriverSha256=sha(F / 'freeze_inputs.py'), candidateManifestSha256=sha(F / 'MANIFEST.json'),
                  candidateSealSha256=sha(F / 'SEAL.json'), payloadFiles=26, payloadBytes=244591,
                  unchangedOriginScripts=8, originFiles=11, constantOnlyReleaseDriverChanges=25, releaseDriverFunctions=25,
                  preparationHelperAdaptation='seal.py literal adaptations; verify_candidate.py extends V224-only validation and origin/evidence bindings; exact fixed hunks manually reviewed',
                  fullProductionInventoryReadByThisScript=False)
    freeze['manualSemanticReview'].update(
        preparationHelperAddedChecksReviewed=True, receiverOnlyTwoLiteralChanges=True,
        finalGenerationSources=46, finalGenerationClasses=205, cumulativeWhitelist=246,
        adjacentBaselineV223CumulativeBaseline1857=True)
    save('FREEZE-DRIVER-REVIEW.json', freeze)
    save('AXES.json', dict(
        standards=dict(agent='/root/v224_production_standards', P1=0, P2=0,
                       writtenStandardViolations=0, baselineSmells=0,
                       conclusion='All fixed integration/metadata/receiver hunks and freeze gates reviewed. Pins, list manifest, approval boundary and original contracts retained.'),
        spec=dict(agent='/root/v224_production_spec', P1=0, P2=0, omissions=0, scopeExpansion=0, incorrectImplementation=0,
                  conclusion='14724 inputs,258 snapshot,46/205 generation,246 cumulative changes and303 methods match. Only root may approve and freeze. Runtime cross-app switching remains open.'),
        primaryReviewer=dict(manualReviewComplete=True, P1=0, P2=0, actualAuditExitCode=0),
        clarification='Production delta from the accepted prior review is22 modified plus10 added,32 total,zero removed.'))
    result = dict(schemaVersion=1, date='2026-11-14', timezone='Asia/Shanghai', scope=SCOPE,
        status='accepted-final-production-and-v224-metadata-may-root-approve-freeze',
        standards=dict(openFindings=0), spec=dict(openFindings=0), findings=[],
        independentAuditExitCode=0, manualReviewComplete=True, freezeDriverReviewed=True,
        mainMayReceiveAndCommitThisIntegration=True, mainMayApproveNewFreeze=True,
        rootPinsSha256=sha(P / 'ROOT-PINS.json'), productionInputs=14724,
        productionChangesFromPriorReview=22, productionAdditionsFromPriorReview=10,
        productionRemovalsFromPriorReview=0, unexpectedProductionDeltas=0,
        rootProductionSnapshotFiles=258, javaSources=46, generatedClasses=205,
        directFinalJavaPayloads=4, directFinalPythonPayloads=1,
        sdkDefinitions=6270, actualHostDefinitions=11310, abiErrors=0, unresolvedInheritedMembers=0,
        strictClassesIndependentlyCompared=205, generationCommandsExitZero=9, validationCommandsExitZero=5,
        assembledDexSha256=audit['assembledDexSha256'], cumulativeWhitelist=246,
        original1857SmaliOverlays=39, cumulativeNewSmaliClasses=205,
        methodOverlayRowsIndependentlyRecomputed=303, unchangedCumulativeResourceOverlays=2,
        legacyV223DescriptionTailPreserved=True, metadataReviewedAtAudit=False,
        positiveNewDiagnosticRows=0, realLegacyUnrelatedRows=1625,
        freezeCandidatePayloads=26, freezeCandidateBytes=244591,
        freezeDriverLiteralChanges=25, freezeDriverUnchangedFunctions=25,
        freezeInventoryStaticEquivalenceReviewed=True, freezeInventoryRuntimeEquivalenceExecuted=False,
        productionUnchangedDuringAudit=True, productionWritten=False, metadataWritten=False,
        gitUsed=False, deviceUsed=False, networkUsed=False, applicationExecuted=False,
        unitTestsRun=False, compilerOrAssemblerRun=False, syntheticInputsUsed=False,
        runtimeVerified=False, crossAppOemFixed=False, fullReflectionAbiVerified=False,
        newApkBuiltByReviewer=False, releaseApprovedByReviewer=False, finalArtifactsApproved=False,
        finalArtifactComparisonComplete=False,
        acceptanceConditions=[
            'Root must receive the exact four review pins and unchanged final production inputs, then use the reviewed driver with all five real final SHA arguments.',
            'Only root may perform the exact reviewed=false to true transition, commit intended work and create the new V224 freeze.',
            'The existing single builder must check the new freeze before and after its full build; no old APK substitution.',
            'New APK/AEP require actual final artifact checks and adjacent V224/V223 comparison before delivery.',
            'Static and old-log evidence do not prove runtime recovery, complete reflection ABI or independent Netease to Neta cross-app switching.'
        ])
    save('RESULT.json', result)
    write_text('REVIEW.md', '''# V224 生产、元数据及冻结驱动独立审查

2026-11-14，Asia/Shanghai。沿原固定生产审查继续收束，不重做候选生成、编译或双轴审查。接受本次固定生产组合与 V224 元数据进入主线正式接收、批准和新冻结流程；Standards、Spec 及主审均无 P1/P2 开放问题。本审不批准发行、不构建 APK/AEP、不写生产或 Git。

## Standards（规范）

规范轴 P1=0、P2=0，成文违规0、Fowler坏味道0。逐 hunk 核对六个生产接收/验证工具及冻结门禁；34项主pins、额外receiver摘要、r3精确应用、metadata物化后像及冻结候选均相符。validator仅更新generation绑定，原ABI/汇编/readback断言保留；receiver仅审查目录及收据status两项literal适配。固定list manifest、真实证据绑定和主线批准边界保持。

## Spec（规格）

规格轴 P1=0、P2=0，遗漏0、范围蔓延0、误实现0。完整14,724输入、258业务快照、46源/205类与固定候选一致；累计1857基线246项精确匹配，303条方法覆盖及所有outsideMethods摘要独立重算。metadata保持reviewed=false，紧邻成品比较仍用V223。冻结驱动25常量适配、25函数结构保持，26载荷244,591B完整；准备helper新增校验及接收语义无绕过。

## 主审证据

ROOT-PINS.json保持主线FINAL-REVIEW-PINS原字节，SHA256为8ac57e097b61ed5bb0c5692e01c3a2fea11019cb4452e9c5b366df3e47325953。额外receiver固定在EXTRA-PINS.json，不改动原pins schema。审计前后完整发行输入逐项相同。相对上轮已接收生产为22修改、10新增、0删除，即32项总差异；变化精确限于已审payload/生成类、metadata及已审JVM入口。

三份既有Java按r3两阶段CRLF/LF精确重建，新诊断Java及Python exporter与原审封同字节。6项原应用写入中第6项仅撤销旧reviewed批准。全部46份源、实际编译源、205生成/安装smali与r3候选同字节；原生产release_contract的generation、完整累计变化、历史宿主与版本只读门禁实际通过。生产宿主11,310、SDK6,270，ABI errors/unresolved均0；9条既有生成命令和5条既有验证命令实际退出0。独立canonical严格回读205类相等，DEX类集合闭包一致，DEX SHA256为287369c32c7abd8399cee0825d6c9e088077b3f0d7837a3ecd6c1f19a04e935f。

两份metadata精确等于物化后像。release-plan仅enhancementRevision、allowedChanges、featureGeneration改变；V2.0.24保持reviewed=false，previousRecord仍为原1857，不以V223替换累计基线。246项为39既有smali覆盖、205新类及2项原资源差异；303条方法覆盖及outsideMethods均实际重算。相对238项新增8类、更新16项原生成行。AEP仅description改变，新前缀加原V223描述尾部，其他字段保持。V223记录、收据和四产物实际摘要核对一致。

冻结候选及11份原像快照实际重算，完整driver逐函数与双轴审读。freeze_inputs.py仅25常量适配、25函数结构保持；verify_candidate.py有意新增V224绑定/AST/宿主校验，seal.py为常量适配，两者固定原像、后像及diff逐hunk审查，不声称全部准备helper均constant-only。八线程库存维持原路径范围/排除谓词、逐文件新SHA和路径安全、重复键拒绝、键重枚举及前后全读，无mtime或摘要缓存捷径。未执行候选的任何入口或模式，也未声称运行实测库存等价或文件系统事务原子性。

approve须主线提供5项真实SHA，验证真实list独审全集、双轴结果、AUDIT、METADATA-STATE、ROOT-PINS、完整库存与generation/evidence后，仅写reviewed=false→true；随后重新比较完整输入。freeze/check保留独占创建收据、完整重验、固定唯一builder边界。原1857方法/outsideMethods合同保留，没有build或设备动作；Git仅freeze读取HEAD。额外receiver仅路径/status两literal变化，未执行。

512MiB JVM参数仅按已审构建入口范围接收，不表示所有JVM或总RSS上限；apksigner可有自身参数。旧日志export与r3原字节相同，仅1625条unrelated，无新增tag正向样本。authority=-1，运行反射权限和成本仍未知。桌面/SR和V223挂载正常的既有记录不等于跨应用切源修复；网易独立应用切到再回吒友的故障仍open，循环/收藏已在V223，本轮该业务delta为0。

## 审计终态与交付边界

第一次审计在freeze_review对准备helper误套constant-only AST断言，真实退出1。audit-attempt-1.py、METADATA-STATE-ATTEMPT-1.json及AUDIT-ATTEMPTS.json保留失败；这是本独审适配错误，不是候选故障。修正该断言后完整audit重新执行，session22885/final chunk323a01实际退出0，AUDIT.json为passed。上游Concurrency/503中断没有作为成功或候选故障。未运行单测、模拟事件、Java、编译/汇编、整包或设备动作。

主线接收本封审后可按已有授权批准、精准提交并新冻结；既有唯一builder必须在新整包构建前后实际check，最终APK/AEP重新提取、验签、结构及V224/V223相邻比较通过后才能交付。当前审查只放行静态冻结/构建，未批准最终产物或证明业务实车修复。
''')
    # Result and narrative are now concrete. Seal the exact independent payload set.
    rows = []
    for path in sorted(P.rglob('*')):
        need(not path.is_symlink() and not path.is_junction(), 'Linked review output')
        if path.is_file() and path.name not in {'MANIFEST.json', 'SEAL.json', 'POST-SEAL.json'}:
            rows.append(dict(path=path.relative_to(P).as_posix(), bytes=path.stat().st_size, sha256=sha(path)))
    save('MANIFEST.json', rows)
    save('SEAL.json', dict(scope=SCOPE, manifestSha256=sha(P / 'MANIFEST.json'), resultSha256=sha(P / 'RESULT.json'),
        reviewSha256=sha(P / 'REVIEW.md'), files=len(rows), bytes=sum(row['bytes'] for row in rows),
        productionSnapshotSha256=sha(P / 'PRODUCTION-SNAPSHOT.json'), rootPinsSha256=sha(P / 'ROOT-PINS.json'),
        productionWritten=False, metadataWritten=False, runtimeVerified=False, fullReflectionAbiVerified=False,
        crossAppOemFixed=False, newApkBuiltByReviewer=False))
    for row in rows:
        path = P / row['path']
        need(path.stat().st_size == row['bytes'] and sha(path) == row['sha256'], 'Sealed review payload drift')
    need(isinstance(read(P / 'MANIFEST.json'), list), 'Manifest must be a list')
    verify_inputs()
    pins = {name: sha(P / name) for name in ['RESULT.json', 'REVIEW.md', 'MANIFEST.json', 'SEAL.json']}
    save('POST-SEAL.json', dict(status='passed', reviewPins=pins, files=len(rows),
         bytes=sum(row['bytes'] for row in rows), productionUnchanged=True, rootPinsUnchanged=True,
         auditExitCode=0, productionWritten=False, metadataWritten=False, releaseApproved=False,
         newApkBuilt=False, runtimeVerified=False))
    print(json.dumps(dict(status='sealed-and-verified', pins=pins, files=len(rows), bytes=sum(row['bytes'] for row in rows)), flush=True))


if __name__ == '__main__':
    main()
