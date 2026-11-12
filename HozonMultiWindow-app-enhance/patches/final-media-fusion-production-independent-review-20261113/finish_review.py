"""Write the final manual conclusion only after a completed, successful real audit."""
from pathlib import Path
import hashlib,json
P=Path(__file__).resolve().parent
read=lambda name:json.loads((P/name).read_bytes())
sha=lambda path:hashlib.sha256(path.read_bytes()).hexdigest()
def save(name,value):(P/name).write_text(json.dumps(value,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')

audit=read('AUDIT.json');metadata=read('METADATA-STATE.json');freeze=read('FREEZE-DRIVER-REVIEW.json')
assert audit['status']=='passed' and audit['productionUnchangedDuringAudit'] is True
assert audit['unexpectedProductionDeltas']==0 and metadata['cumulativeWhitelist']==238
assert freeze['status']=='passed-static-semantics-and-origin-review'
assert not (P/'SEAL.json').exists()
save('AUDIT-RUNS.json',{'runs':[
 {'sessionOrChunk':'221d13','exitCode':1,'category':'reviewer-format-mapping',
  'cause':'Car2 prior review has dict MANIFEST.files; later reviews use list. Added exact dict-row adaptation, retained SHA and byte checks.'},
 {'sessionOrChunk':'66105','exitCode':1,'category':'reviewer-newline-mapping',
  'cause':'Metadata exact diff preserves old CRLF bytes. Changed independent diff reconstruction to raw UTF8 decoding, matching the pinned materialization driver.'},
 {'sessionOrChunk':'49322','exitCode':0,'category':'full-static-independent-final-audit',
  'cause':'Complete final audit passed, including production inventory reread and all final pins.'}],
 'productionFailureInTheseMappingErrors':False,'failedAssertionsRetained':'AUDIT-FAILURES.json',
 'compilerAssemblerOrExportersReexecuted':False})
result={'schemaVersion':1,'date':'2026-11-13','timezone':'Asia/Shanghai',
 'scope':'final-media-fusion-production-and-v223-metadata-independent-review',
 'status':'accepted-final-production-and-v223-metadata-may-root-approve-freeze',
 'standards':{'openFindings':0},'spec':{'openFindings':0},'findings':[],
 'independentAuditExitCode':0,'manualReviewComplete':True,'freezeDriverReviewed':True,
 'mainMayReceiveAndCommitThisIntegration':True,'mainMayApproveNewFreeze':True,
 'rootPinsSha256':sha(P/'ROOT-PINS.json'),'productionInputs':14714,
 'productionChangesFromAcceptedCar2':41,'productionAdditionsFromAcceptedCar2':3,
 'productionRemovalsFromAcceptedCar2':0,'unexpectedProductionDeltas':0,
 'rootProductionSnapshotFiles':247,'javaSources':45,'generatedClasses':197,
 'directFinalJavaPayloads':6,'directFinalPythonPayloads':3,
 'sdkDefinitions':6270,'actualHostDefinitions':11302,'abiErrors':0,'unresolvedInheritedMembers':0,
 'strictClassesIndependentlyCompared':197,'generationCommandsExitZero':9,'validationCommandsExitZero':5,
 'assembledDexSha256':'e8b77b167703df7ccb348a4987588090e56d885ce85aaca8841943950986c545',
 'specificReflectionStaticClasses':11,'specificReflectionStaticDeclarations':23,
 'cumulativeWhitelist':238,'original1857SmaliOverlays':39,'cumulativeNewSmaliClasses':197,
 'methodOverlayRowsIndependentlyRecomputed':303,'unchangedCumulativeResourceOverlays':2,
 'legacyV222DescriptionTailPreserved':True,'metadataReviewedAtAudit':False,
 'realLogInputs':8,'byteIdenticalLegacyOutputs':40,'diagnosticExportersByteEqual':2,
 'positiveNewDiagnosticRows':0,'freezeCandidatePayloads':17,'freezeCandidateBytes':177543,
 'freezeInventoryStaticEquivalenceReviewed':True,'freezeInventoryRuntimeEquivalenceExecuted':False,
 'productionUnchangedDuringAudit':True,'productionWritten':False,'metadataWritten':False,
 'gitUsed':False,'deviceUsed':False,'networkUsed':False,'applicationExecuted':False,'unitTestsRun':False,
 'compilerOrAssemblerRun':False,'syntheticInputsUsed':False,'runtimeVerified':False,
 'crossAppOemFixed':False,'fullReflectionAbiVerified':False,'newApkBuiltByReviewer':False,
 'releaseApprovedByReviewer':False,'finalArtifactsApproved':False,'finalArtifactComparisonComplete':False,
 'acceptanceConditions':[
  'Root must receive the exact four review pins and unchanged final production inputs, then use the reviewed driver with all five final SHA arguments.',
  'Only root may perform the exact reviewed=false to true transition, commit the intended work and create the new freeze.',
  'The existing single builder must check the new freeze before and after its one full build; no old APK substitution.',
  'New APK/AEP need real final artifact checks and adjacent V223/V222 comparison before delivery.',
  'No static or old-log result proves runtime recovery, complete reflection ABI or independent Netease to Neta cross-app switching.'
 ]}
save('RESULT.json',result)
review='''# 最终媒体组合、V223 元数据及冻结工具独立审查

2026-11-13，单 reviewer，Standards / Spec 双轴。接受固定生产组合及 V223 元数据进入 root 正式批准和新冻结流程；两轴开放问题均为 0。审查本身不批准发行、不构建 APK/AEP、不写生产。

| 轴线 | 结论 | 关键证据 |
| --- | --- | --- |
| Standards | 0 开放问题 | 已审源串行融合、真实前像及 diff 精确重建；完整输入没有意外变动；生成、宿主和工具源均固定；诊断有界且未扩展播放控制 |
| Spec | 0 开放问题 | Car2 歌词空行/过渡保留；合法包更新恢复与 r2 导出器共同接收；route R1/R2 后像精确安装；238 项原始 1857 累计合同完整重算；冻结驱动绑定本次整版审 |

`ROOT-PINS.json` 为 root FINAL-REVIEW-PINS 原字节副本，SHA256 e26bb3cb2359495ad2738785002891812c97e9e3205e33e8ef9bfc7f315922c3。固定 19 份入口，包含实际元数据应用收据、完整发行库存、247 项业务快照、物化元数据和新冻结 driver/MANIFEST/SEAL。审计前后完整生产库存相等，14,714 项；与正式 Car2 14,711 项基线相比 41 变更、3 新增、0 删除、0 意外。

六 Java 与三 Python 最终直接源均等于已审作者封存后像。core 7 项与 route 5 项串行应用逐项核对原字节、前后摘要及重建 diff，未覆盖旧 194 类或旧 metadata。其余 Car2、严格 Owner、日志、资源、权限、Manifest、SO 及非列出脚本由完整输入相等证明保留。三份既有审封的 16/14/19 载荷均重新校验。

最终 generation 为 .work/feature-generation-qko0s5l6/report.json，SHA256 206a192a607f9082039ce5260bdf8f3c3292bde0c48b6d27275cd0f97d4c1ea8。实际 45 源复制、197 class、编译/D8 输入集合、197 生成与安装后像、DEX 校验和与类集合逐一核对；9 条生成命令实际退出 0，8 合同与 81 保留宿主符合原配置。没有重新编译或汇编。

最终实际宿主完整集合 11,302 与本次 validator 输入逐项一致，真实 Android SDK 定义 6,270；静态 ABI errors / unresolvedInheritedMembers 均空。5 条既有真实命令退出 0，独立静态 canonical 对比 197 类严格回读一致，candidate-host.dex SHA256 e8b77b167703df7ccb348a4987588090e56d885ce85aaca8841943950986c545。validator 仅替换固定 generation 绑定，原模板摘要与适配后的脚本摘要均核对。

反射边界明确保留：六 Java 反射调用与成员字符串的完整有序行相对 Car2 前像不变；11 实际宿主类、23 直接涉及声明存在且保持基线字节，公开查找目标具备 public 声明。这只能证明指定静态合同保留，不能证明动态 receiver、访问策略、Binder、JNI、ART 或完整反射 ABI。fullReflectionAbiVerified / runtimeVerified 均为 false。

8 份真实旧日志、40 个完整事件/健康输出集合与获审输出逐字节一致；实际安装 identity 1129B、route 1333B 输出均与获审 r2 相同，argv、原日志和 stderr 一并核对。旧日志中没有新 identity / route 正向行；没有构造事件、歌词、样本、日志或单测。独立网易应用 com.netease.cloudmusic.iot → 再回吒友 io.neta.music 的切换故障仍未闭环，不能以吒友内部频道替代该场景，不能把新增 route 诊断称为修复。

元数据应用实际只改变 release-plan.json 与 aep.json。release-plan 保持 reviewed=false、V1.3.1 产品版本和原 1857 previousRecord；只更新增强修订、allowedChanges、featureGeneration。累计完整差异精确为 238 项：39 既存 smali 的可信原始前像、303 条方法覆盖及所有 outsideMethods 摘要独立重算；197 新类；2 项原已批准 XML 差异保持。AEP 仅 description 改变，新前缀符合实际本轮范围，第 3 行起完整 V222 旧描述尾部保留。身份、VIN、作者/签名、版本及非 description 字段精确不变。紧邻成品比较基线仍是 V222 multiwindow-05.33.33-20261112-184419814，不能替换 1857 累计合同。

冻结候选 17 载荷 / 177,543B 与 root 固定 driver e2127a1b…、MANIFEST 2f58234f…、SEAL aa95a9db… 一致，6 原脚本副本与生产精确相等。八线程库存范围、排除规则、键与当前字节 SHA 定义和原函数一致；无 mtime / 缓存摘要捷径，逐文件路径校验、重复键拒绝、键重枚举、异常传播及前后全量 hash 均保留。approve 需五个实际 SHA，核对真实 list 审封、双轴结果、freezeDriverReviewed、完整生产及元数据证据后，只允许 reviewed false→true；freeze/check 每次重新核对合同、库存与证据，固定唯一 builder。没有 build / 设备命令，Git 仅 freeze 读 HEAD。未执行候选任何发行模式，也未声称实测并行全库存等价或文件系统事务隔离。

实际独立 audit 最终退出 0。前两次失败均为审计自身适配：Car2 旧 MANIFEST 是 dict.files；元数据 diff 需保留原 CRLF。失败记录与真实最终退出码一并保留，未作生产故障或隐藏。最终完整库存及全部 root pins 再次相等。

root 可接收本封审后按既有授权批准、提交并创建新冻结；原唯一 builder 需在构建前后实际 --check，并完成新 APK/AEP 的完整真实验证及 V223/V222 逐版比较。当前没有新成品验收、装车或行为修复结论。
'''
(P/'REVIEW.md').write_text(review,encoding='utf-8')
print(json.dumps({'status':result['status'],'standards':0,'spec':0,'freezeDriverReviewed':True},ensure_ascii=False))
