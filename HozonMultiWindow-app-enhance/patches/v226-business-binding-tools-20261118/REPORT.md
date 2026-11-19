# V226业务绑定聚合工具审阅草案

2026-11-18，Asia/Shanghai。已准备单入口 `finalize_business.py`、请求schema、必要历史证据清单、loader对应设计、root使用说明及最小改文建议。**候选入口未执行；没有生成最终BUSINESS-BINDING、PRODUCTION-SNAPSHOT或ROOT-PARAMETERS。** 最终输入未齐，不能用当前草案或旧生成替代。

所有本轮写入仅在 `patches/v226-business-binding-tools-20261118/`。已获两轴接收的 `patches/v226-release-preparation-20261118/` 全45文件按实际字节固定并再次核对，路径集合、大小和SHA全部不变。未写生产、metadata、Git、旧冻结或共享日志，未运行候选、材料化、批准、冻结、生成器、APK/AEP、单元测试、模拟事件、设备或网络，也未新开会话/子代理。

## 已交付

| 文件 | 用途 |
| --- | --- |
| finalize_business.py | root未来执行的单次证据聚合入口；只排他新建integration的四份证据，不写生产metadata |
| REQUEST.schema.json | 无null兜底的严格请求结构、16个最终角色与两轴工具接收要求 |
| HISTORICAL-EVIDENCE.json | 52份实际历史资料，含v10、11/18两轮、已应用C01及发行准备范围接收，保留原接受边界 |
| PROTECTED-PREPARATION.json | 本轮开始的原准备目录45份实际文件摘要；未来入口拒绝该树变化 |
| OBSERVED-INPUTS.json | 63份本轮实际已读文件及检查时16个最终角色缺失情况；不是最终生产库存 |
| STATIC-INSPECTION.json | 真实AST/字段/文件摘要检查范围，明确candidateExecuted=false |
| DESIGN.md | 输入、输出、不可变证据与生产snapshot边界、原loader逐项对应 |
| ROOT-USAGE.md | 明确缺口、16角色路径、root请求字段、未来单次命令与后续门禁 |
| PREFIX-CHANGES.md | root新prefix的窄改建议；不改旧预览或历史tail，不抹去运行未决事项 |

实际候选入口SHA256为 `b389562f81fcd5ff2864b3f88319de629427a60f331258b91c6c1ad068b588ce`。这只是当前审阅源码身份，不是工具已独审或已执行的收据。

## 实际读取的关键输入

- 已接收准备的root RECEPTION为preparation_only_reviews_received，Standards60 / Spec71 pins，仅准备范围，finalCombinationAccepted/releaseApproved/runtimeVerified均false。候选不把它当整版批准。
- 实际 `coldstart-intent-mainline-20261118/CONTRACT.json` SHA为 `52c80ad389ce7b53d6507703680a83f20357eebe64aa8bf80dbd23352db5ddcf`，frozen=true、pendingDecisions=[]，候选目录固定C02 r2。草案CONTRACT-DRAFT不是可用最终输入。
- C02 r2 seal实算为 `d5a6348b81a64d69662dc9039a903eb27a44ada1e206e56ce3faf71d47dcf676`；其43个封存载荷均实际读出并核对大小/SHA，没有执行检查脚本或业务代码。
- 已读C01 APPLICATION只代表其r2源码应用，不代表单独生成接收；聚合入口要求C01与最终C02 APPLICATION承接同一beforeGeneration，并等待最终组合真实生成及两轴生成接收。
- v10、ExternalLyrics首轮、Browser/Neta第二轮的实际APPLICATION、INTEGRATION、两轴源/工具/生成接收按原状态固定。历史live inputPins不冒充当前生产pins，原审查不冒充新整版审查。

CONTRACT内的14734库存、48源、209类、250累计、14历史保护等是实际读取的**约束**；候选会与真实报告、plan、原合同及实际完整库存交叉核对，不能据约束合成结果。生成路径/SHA只从未来root固定的实际PRODUCTION-GENERATION-EXECUTION读出，不回退2dmdukg6。

## root仍需提供的真实材料

检查时16个最终角色全部未到位：组合APPLICATION、PRODUCTION-GENERATION-EXECUTION、GENERATED-DELTAS、validation REPORT/ACTUAL-HOST-INPUTS/SDK-ACTUAL-HOST-ABI/READBACK-MISMATCHES、INTEGRATION、PRODUCTION-INPUTS-FINAL、GENERATED-REVIEW-RECEPTION，以及Standards/Spec各自源、工具、生成三份结果。路径逐项列于ROOT-USAGE，当前存在性记录于OBSERVED-INPUTS。缺失角色不是可接受的空材料。

另需root最终descriptionPrefix、最终整版review目录、本聚合工具的真实Standards/Spec接收，以及包含全部真实摘要的新请求。本轮没有为缺件填null模板或旧报告，不替root生成工具接收。工具审查最小字段和明确适配点已给出；若审查输出schema不同，应窄适配并复审，不能伪造结果迎合工具。

SOURCECOMMIT不在这个阶段猜填。候选receipt写sourceCommitAssigned=false；root后续精确提交后由原新冻结driver实际读取commit。

## 后续候选行为与保留门禁

未来root执行时，入口先核两轴工具接收、只读准备树、历史资料、固定r2合同和封存、实际应用与一次生产生成、完整精确生成合同、源/工具/生成两轴覆盖、五项真实验证、ABI/严格回读及实际DEX。然后调用原只读发行合同，核完整生产库存前后不变、精确累计方法/outside摘要、Pan1857、历史保护、三处无关dirty和相对原库存的精确变更集合。

通过后才排他写组合integration中的PRODUCTION-SNAPSHOT、V226-METADATA-BINDING、ROOT-PARAMETERS与聚合receipt。业务已绑定标志只表示文件输入固定；productionReviewed、runtimeVerified、business/incidentRootCauseConfirmed、crossAppOemFixed、releaseApproved、fullBuildStarted继续false。此处不写两份生产metadata、不设置reviewed=true、不材料化、不启动build。

snapshot仅收生产库存路径，全部shipping Python（包括export_selection_intent及独立export_delegate）和metadata都覆盖。文档schema放evidence，不混入生产snapshot。两份可变生产metadata通过snapshot和metadataPreimages绑定，禁止进入不可变evidence，以保留后续合法应用/唯一reviewed转换。

ROOT-PARAMETERS精确字段集合已静态对照现有loader；六角色输出严格为path/sha256；validation与host/ABI/readback来自同一固定integration/validation-candidate；delegate两个角色都指向真实shipping exporter。prefix来自root新文件，产品/增强身份和历史tail由原材料化工具继续保持。

本草案只提供上述聚合，不改既有build、loader或已接收准备目录，也不把旧finalize_business作版本替换。聚合后的metadata应用、最终整版接收、五个真实审批pin、精确提交、新冻结、唯一builder完整入口与自然装车验收仍是后续独立门禁。

## 本轮静态检查范围

只用独立的一次性只读资料检查脚本解析候选AST、读取其参数构造字段，未导入或运行候选。AST语法可解析；ROOT-PARAMETERS构造字段与现有loader精确一致；无subprocess/socket/urllib/requests/os导入。45份原准备文件、52份历史材料及43份C02封存载荷实际重哈希一致。没有运行完整生产inventory、原合同、SDK、生成器或功能事件，不能把这些静态检查称为候选运行验证。

候选输出阶段未来发生I/O中断可能留下部分排他文件；未承诺跨四文件原子性，未设计删除/覆盖失败现场。完整输入缺失或校验失败发生在任何四份绑定输出写入之前。当前本目录也没有四份正式业务输出。
