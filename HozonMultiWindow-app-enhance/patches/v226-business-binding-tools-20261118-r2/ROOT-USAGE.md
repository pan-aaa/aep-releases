# r2使用边界（2026-11-19）

本轮接手仅修生成接收接口，尚未执行候选。未来请求toolReviews必须覆盖本r2目录工具/schema/历史/保护清单；v1工具审查不能替代r2接收。下面“作者本轮检查时16角色未到位”等句保留的是v1观察，原OBSERVED-INPUTS仅在history/v1-current，不代表现在状态。root已告知组合应用/生成/inspect完成、validation进行中；本r2作者不据该通知生成或代填任何最终收据。最终仍由入口实读16角色与精确summary。

root GENERATED-REVIEW-RECEPTION及INTEGRATION.generatedReviewReception必须均等于：status=both_generated_reviews_received、generationSha256=当前execution SHA、contractSha256=当前CONTRACT SHA、reviews=按standards/spec顺序实算两份GENERATED-RECEPTION的path/sha256/bytes。没有旧generatedReviewPins或可选generation兼容回退。

# root审阅与未来使用说明

当前不要执行候选。先审本入口/schema/历史目录/只读准备清单，再等待组合真实应用、生成、五命令验证和最终两轴接收。新入口不修改已获两轴接收的发行准备工具，也不自动执行其捕获、材料化、批准或冻结。

## 实际已到位与仍缺输入

已实际读取的最终CONTRACT SHA为 `52c80ad389ce7b53d6507703680a83f20357eebe64aa8bf80dbd23352db5ddcf`，其pendingDecisions为空且C02 r2 seal固定为 `d5a6348b81a64d69662dc9039a903eb27a44ada1e206e56ce3faf71d47dcf676`。这只证明合同已固定，不能替代工具审查、应用或生成。

作者本轮检查时，以下16个最终角色文件均未到位；具体存在性和真实已读摘要见OBSERVED-INPUTS.json。未来不得用同名模板、旧生成报告或旧阶段收据替代：

| 请求finalInputs角色 | 固定项目路径 |
| --- | --- |
| application | patches/coldstart-intent-mainline-20261118/APPLICATION.json |
| generationExecution | patches/coldstart-intent-mainline-20261118/PRODUCTION-GENERATION-EXECUTION.json |
| generatedDeltas | patches/coldstart-intent-mainline-20261118/GENERATED-DELTAS.json |
| validation | patches/coldstart-intent-mainline-20261118/validation-candidate/REPORT.json |
| actualHostInputs | patches/coldstart-intent-mainline-20261118/validation-candidate/ACTUAL-HOST-INPUTS.json |
| abi | patches/coldstart-intent-mainline-20261118/validation-candidate/SDK-ACTUAL-HOST-ABI.json |
| readbackMismatches | patches/coldstart-intent-mainline-20261118/validation-candidate/READBACK-MISMATCHES.json |
| integration | patches/coldstart-intent-mainline-20261118/INTEGRATION.json |
| productionInputs | patches/coldstart-intent-mainline-20261118/PRODUCTION-INPUTS-FINAL.json |
| generatedReception | patches/coldstart-intent-mainline-20261118/GENERATED-REVIEW-RECEPTION.json |
| sourceStandards / sourceSpec | patches/coldstart-intent-review-20261118/{standards,spec}/RESULT.json |
| toolsStandards / toolsSpec | patches/coldstart-intent-review-20261118/{standards,spec}/TOOLS-REVIEW.json |
| generatedStandards / generatedSpec | patches/coldstart-intent-review-20261118/{standards,spec}/GENERATED-RECEPTION.json |

未来generation实际路径不由作者预填；入口只从受root摘要固定的实际PRODUCTION-GENERATION-EXECUTION读取report及SHA，再读报告和全闭包。CONTRACT中的14734/48/209/250是已读合同约束，必须与所有实际结果相等才可生成绑定，不能据它们伪造结果。

另外还缺root最终descriptionPrefix、最终独审目录选择、本聚合工具两轴接收及root最终请求。sourceCommit不是这个阶段输入，不填root旧HEAD当最终源码commit。

## root请求结构

请求是root自己固定的新JSON，建议放在integration的 `BUSINESS-BINDING-REQUEST.json`。schema是说明兼校验合同；入口自行校验核心字段，无第三方schema依赖。每个pin须实际读文件计算SHA，采用项目相对POSIX路径，不能有null、空摘要或猜值。

- scope=`v226-final-business-binding-request`，sourceThreadId=`01a1de30-b0e5-7c60-a4f1-314b6aa48cb0`，revision=`V2.0.26`。
- contract为当前真实固定CONTRACT的path/SHA；若合同发生有意修订，先完成新修订审查，不静默套用本轮观察SHA。
- descriptionPrefix为root另行定稿的UTF-8/LF文件path/SHA，建议integration的 `AEP-DESCRIPTION-PREFIX.txt`。不得指向旧预览或已接收准备目录。
- reviewDirectory为未来V226最终生产+metadata整版独审目录，例如root确定的 `patches/v226-production-independent-review-20261118`；该目录不能等于三个工作目录之一。
- finalInputs按上表16角色分别填真实path/SHA，可附bytes。
- toolReviews为本聚合工具审查的standards/spec两个真实结果pin，结果字段见下段。
- additionalEvidence必须非空，固定root最终comparison/说明、实际shipping诊断schema等必要材料；不得直接把两份可变生产metadata加入不可变evidence。metadata前像由工具从真实完整库存另行固定。

本工具自身两个审查结果的最小格式：`axis`分别为standards/spec、`acceptedForBusinessBindingTools=true`、P1/P2/P3均0、findings=[]、inputPins包含本目录 `finalize_business.py`、`HISTORICAL-EVIDENCE.json`、`PROTECTED-PREPARATION.json`、`REQUEST.schema.json` 的真实摘要。该结果是工具审查，不得标成最终整版批准或运行验收。root若实际审查输出采用不同schema，应先对这个明确适配点作窄修订并复审，不制造虚假接收文件迎合脚本。

## 未来单次执行

所有最终材料和本工具两轴接收均到位后，root从工程根运行以下候选。此处命令未由作者执行：

```powershell
$taskRequest = 'patches/coldstart-intent-mainline-20261118/BUSINESS-BINDING-REQUEST.json'
$taskRequestSha = (Get-FileHash -LiteralPath $taskRequest -Algorithm SHA256).Hash.ToLowerInvariant()
& 'E:/WorkBuddy/resources/vendor/python/python.exe' -X utf8 -B 'E:/muwindown/HozonMultiWindow-app-enhance/patches/v226-business-binding-tools-20261118-r2/finalize_business.py' --request $taskRequest --expected-request-sha256 $taskRequestSha
```

任何缺件、摘要漂移、接受标志缺失、审查未覆盖、合同/实际数量不一致或生产变化都会失败，不写四份绑定输出。若发生写入阶段I/O中断可能保留部分输出；排他创建会阻止重跑覆盖，保留材料由root定点处理。

成功也只表示“实际最终业务输入已绑定、metadata未应用、reviewed仍false”。之后才由root按已接收准备工具，用新ROOT-PARAMETERS真实SHA执行捕获/材料化。`_v226_inputs.py`将按原严格schema再次读取绑定、真实generation/validation及snapshot。不要调用旧V225 finalize_business，不改旧冻结。

metadata应用、整版独审及五个最终批准pins、精确Git提交、新冻结、原唯一builder完整入口和自然装车验收均仍由主线后续完成。本聚合receipt不能替代其中任何一步。
