# Required final actual production review contract for accepted r3 tools

本文件只规定未来独立生产审查的机器回执合同，不是一次已通过的生产审查，不提供可拿去批准的合成回执。候选固定为 `719d0431c268c32579210371339fd9fc1adc0f98c2cf871000fbdea498f988ab`，工具目录为 `patches/sr-routing-release-tools-preparation-r3-20261111/`。

主线接收工具并实际顺序执行 apply → 中央完整生成 → 组合 ABI/汇编 → finalize 后，才存在可供最终独审的真实生产。每步非零即停，已有部分 execution 不可覆盖。最终独审继续只读，不用本次工具候选审查替代实际生产审查。

## 回执精确字段

最终独立生产回执为工程相对 POSIX 路径下的 JSON，其必须字段为：

| 字段 | 必需值/来源 |
| --- | --- |
| status | 字符串 `passed`，仅在真实最终独审三轴均通过时写入 |
| finalReleaseReview | 布尔 `true`；本次工具候选 REVIEW 不能使用它来冒充实际生产审查 |
| revision | 字符串 `V2.0.19` |
| standards | 对象，status=`passed`，findingCount=整数0，findings=空数组 |
| spec | 同上 |
| tools | 同上 |
| inputs | 与本次 execution/production-verification.json 的 inputs 完全相同的路径→SHA256映射，也须逐项等于当时真实 production inventory；批准前 release-plan.reviewed=false |
| productionVerificationSha256 | 本次 execution/production-verification.json 原字节 SHA256 |
| artifacts | 非空路径→SHA256映射，必须包含下面完整 core 集合且每项原摘要一致，可再加入独审自己的固定证据 |

附带的 JSON Schema 规定结构；动态路径和摘要相等约束如下，必须额外核对。所有路径为工程相对 POSIX 路径，禁止绝对路径、反斜杠、冒号、空/`.`/`..`片段、逃逸或链接。SHA256 为 64 个小写十六进制字符。artifacts 不能与 inputs 的任一路径重叠。

## mandatory core artifacts

设 `T=patches/sr-routing-release-tools-preparation-r3-20261111`，`R=T/execution`，`P` 为真实 `R/production-verification.json`，`G` 为 P.featureGeneration 所指真实报告，`C` 为 P.combinedVerification 所指真实报告。

| artifacts 路径 | 必须匹配的固定原摘要 |
| --- | --- |
| `R/production-verification.json` | productionVerificationSha256；独审读取并固定的 P 原摘要 |
| `R/RECEPTION.json` | P.receptionSha256 |
| `T/SHA256.json` | P.candidateToolManifestSha256，必须等于 `719d0431c268c32579210371339fd9fc1adc0f98c2cf871000fbdea498f988ab` |
| P.featureGeneration.report | P.featureGeneration.sha256 |
| P.combinedVerification.report | P.combinedVerification.sha256 |
| P.combinedPointer.report，精确为 `R/verification.json` | P.combinedPointer.sha256 |
| G.dex 中每项 path，数量取真实完整生成结果 | 同项 sha256 |
| C 报告所在目录下的 `combined.dex` | C.assembledDexSha256 |

core 的实际路径集合由真实报告决定，不从“最新目录”挑选。相同路径不同摘要一律失败，不能用当前重新计算的 sha 覆盖以上原断言。真实 final-review artifacts 必须覆盖全部 core，只有一份 generation DEX 时通常至少8项；不能假定永远一份 DEX或把数量代替集合检查。

## 实际生产独审至少核对

- 按固定候选验封，重核 RECEPTION 与精确八份已审准备字节。逐项重核 4 宿主中 9 个选中方法、12 个助手和114个未选方法，以及不可变历史 beforeFile/previousRecord，不能只接收 report.status。
- 实际完整中央生成必须为36 Java/144类，source/generated/descriptor/逐项摘要等于被审预期；21类变化族=9不变+4更新+8新。实际 generation/work 副本、全部生成 DEX 的原摘要和描述符、stub 隔离、81 OEM保护、跨smali根声明唯一及实际生成/组合 ABI 结果分别核对。最终 APK 全DEX仍留给完整发行/最终包验收。
- generation 与 combined report/pointer 的原摘要、指向、generation绑定、真实命令退出、静态错误/继承成员、实际 inputs 和实际 DEX产物必须同时相符。生成工具/配置/宿主合同及旧release_contract检查保留。报告通过不代表 Android 或实车恢复。
- 实际生产变化限 8 direct、完整生成安装和两元数据；删除/额外变更不可放行。finalize 前后变化与固定 baseline 对账，历史 previousRecord 仍为 November6真实发行，已有 beforeFile不刷新。正常收尾后仍reviewed=false。
- 将真实独审自有证据固定在不可变路径，将上述 core 全部列入 artifacts；完整 inputs 与 P.inputs及实际生产一致。三轴有任何开放问题时不得生成 passed最终回执或运行批准。

## 批准后的预期状态

主线只有在接收真实最终独审后才可顺序运行 approve、freeze、--check。approve 唯一生产改动是把 release-plan.reviewed 从 false 改为 true，并将批准后的库存另存 REVIEW-RECEIPT.inputs。最终独审和 P.inputs继续保留批准前的库存；不要刷新这两份历史输入来“匹配”批准后的reviewed=true。

REVIEW-RECEIPT 固定 coreArtifacts、真实独审路径/摘要及嵌入副本；freeze/check必须重核相同core、独审、批准库存和必需evidence。FREEZE写入前固定原核心摘要，--check重新走完整核心链，不只校验冻结快照自洽。只读最终独审可以独立提供后续校验命令，但本次工具审查不执行批准/冻结/--check。

上述离线通过仍不等于最终APK/AEP、签名、多DEX或SR恢复通过；实车救机仍需真实运行证据。
