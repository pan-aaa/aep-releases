# V218 → V219 实际签名成品比较工具候选

本目录在 const/16 校验器候选完成封存及实际只读验封之后建立。前一候选固定清单为 `20a3a4f291338185a386642ebc36bad215466c392d42d69ca8d92fe3784368d2`，seal 为 `11a8bec06f17f4c35daec98a37d0e592d35bc8c073574d72293382e40ef8c287`；184 类/1,631 方法比较和前后状态检查已完成，但没有应用生产工具或运行完整同成品复验。

本轮只准备比较脚本、来源快照、统一 diff、AST/控制流核对、固定封存及实际只读验封。不得执行 compare_signed.py 的比较入口、伪造成功审计/批准材料、改原失败 compare_v218.py、改生产、运行完整验包/构建/解码/单元测试、操作 Git 或设备。原失败目录和前一候选封存均保持不变。

## 输入与执行门禁

未来运行必须显式传入新成功 `.work/reverify-*` 审计、修正验证冻结及固定 SHA-256、独立执行回执及固定 SHA-256、本工具候选清单固定 SHA-256 和全新的比较输出目录。审计不得是原失败审计或 V218 审计。修正冻结仍必须是 `patches/verify-const16-v219-20261111/FREEZE.json`，绑定原应用冻结、原失败、前一候选精确两工具变化和同四成品。

未来执行回执是主线在完整续验进程正常退出后产生的独立事实记录，不在本轮生成：`schemaVersion=1, scope="completed-same-artifact-reverification", status="passed", revision="V2.0.19"`，包含 `buildId`、`successfulAudit`、`verificationFreeze={path,sha256}`、`originalAudit`、`originalAuditTree={sha256,files}`、`artifacts`、完整新审计 `auditFiles` 映射及 `auditTree`。文件映射的 key 为工程根相对路径，值为 `{sha256,sizeBytes}`；tree 摘要为去除审计前缀后的相对路径→SHA-256，排序紧凑 JSON 的 SHA-256。

回执 `driver` 必须记录 `exitCode=0, fullEntryExitCode=0, finalVerificationExitCode=0, postFreezeExitCode=0, fullBuildInvocations=0, sameArtifactContinuationInvocations=1, exactlyOneNewAudit=true, originalFailurePreserved=true, originalFourArtifactsUnchanged=true, allOutSizesMtimesUnchanged=true, newBuildStarted=false`。回执 `comparisonToolReview={path,sha256}` 指向独立通过的本工具审查；审查必须包含 `status="passed",scope="signed-comparison-tool-candidate",candidateManifest={path,sha256},comparisonScriptSha256`，以及 standards/spec/tools 各 `status="passed",findingCount=0,findings=[]`。正式评审应确认此 schema 与主线实际执行回执适配；本轮没有填造回执。

新审计内 invocation、entry-result、final-verification 必须全部位于该新审计，完整入口和最终验包 exit0、无 postFreezeError、未重建、原 build0/entry1 保留，invocation 的 resumedVerification 命令必须等于固定 Python 执行当前已批准的完整 verify_release.py 并传入该新审计。原失败审计完整文件集与固定失败清单逐项一致，且不得出现 final-verification.json。新审计完整文件集合和每项摘要必须与执行回执一致。原失败记录不能冒充成功材料。

新 `final-extracted` DEX 必须与同一 V219 实际签名 APK 每项逐字节相等，摘要/类计数与完整验包报告和发行记录一致，smali 全部位于新审计且不得链接到原失败审计；两侧全部类的提取字节都绑定各自封存。新完整 verifier 的固定源码、调用命令、独立成功回执、新审计封存和完整提取集合共同记录重新提取的来源。静态工具不能单靠相同字节判断进程历史，因此独立执行回执是必需证据，不能由比较脚本自己生成成功事实。

## 比较范围

V218 依据为固定 d2e7 清单（全 SHA-256 见 CONTRACT.json），直接包含 `.work/reverify-20261110T225333-tmjg3s16` 全部 11,242 类，含 cache。全部既有类都做整类规范比较，包括字节相同 DEX 内的类；不使用历史传递证明补缺。仍读取并绑定原 V217-DELTA 的 26 项历史证明和 V216-COVERAGE-PROOFS，仅保留历史证明链。

逐项比较全部 ZIP 条目，拒绝重复/增删条目；允许的字节差异仅为三项 DEX 和既有三项签名条目。Manifest、所有资源和 assets、10 个 SO 等全部其他条目必须原样一致。独立从 DEX class_defs 枚举 owner，拒绝类删除、DEX 移位、重复 owner、遗漏或额外提取文件。

比较工具从本目录已固定的 helper 源码仅提取函数 AST；从固定 const16 verifier 仅提取 `_const4_literal`、`_const16_literal`、`canonical_class`、`normalized`，历史 normalizedSource 从原基线提取定义。不得执行 verifier 顶层，不调用编译器/反汇编器或完整验包入口。

真实变更授权来自 V218 封存验证冻结与 V219 原应用冻结的完整输入差异，不能来自失败比较的猜测或旧 OEM 前次版本。每个改动或新增 smali owner 同时绑定准确输入路径/摘要、各自封存的源快照及实际签名包中的整类规范结果；方法集合、方法正文、字段/类元信息变化必须等于这些冻结源快照的实际差异。新增 owner 集合必须精确匹配输入新增集合，不从缺失 smali 推断新增。

稳定身份比较包括 target、原 APK、作者公钥指纹、增强 ID、VIN 模式、作者资料/平台配置/公钥摘要、APK 证书，以及两侧独立 AEP structure metadata 的兼容条件、包名、作者、hostMinVersionCode。四件 V219 成品、两侧实际 APK、完整成功审计、原失败审计和所有实际消费证据前后再次校验摘要及相关 out size/mtime；输出写入新的 `.work/v219-v218-comparison-*`，不写任何输入或既有封存。

## 本轮验证边界

只运行 prepare_sources.py、inspect_source.py、seal_tool.py、verify_tool_seal.py 的来源/结构/封存检查，不运行 compare_signed.py，连伪造输入的试跑也不做。AST 报告证明顶层仅定义、固定 helpers AST 提取与门禁结构可检查；不能声称新输入通过拒绝/通过路径动态验证。主线独审及正式批准后，只有真实新成功审计齐备才执行比较。本轮 comparisonRun=false、releaseAccepted=false、runtimeVerified=false。
