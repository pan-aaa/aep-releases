# SR-TOOLS-001 r2 静态路径核对

本文件记录作者对返修源码的静态路径核对，供独审复查。不是独立审查通过、动态故障证明或批准入口执行结果。未构造最终独审回执，未运行 apply/finalize/approve/freeze/--check。

正式问题来源：changes_required 清单 d98bbb42ec9c6c039656e8ba0709e5a9d1447bc09f5c4dc4a365cdfaca98aee2、REVIEW 51f92014175f4d104e7864a89c032ec4ab02b22b8fe699386e334f6a2a9318c5，原候选264cc9ee...，唯一SR-TOOLS-001/P2。inputs/failed-review/为其原字节小快照，PINS固定实际原路径。

## 源码路径

| 要求 | r2实际实现 |
| --- | --- |
| finalize固定pointer原摘要 | finalize_production.main 创建generation_reference、combined_reference、pointer_reference；写入前再次check_combined_reports，回执新增combinedPointer |
| generation/combined使用收尾原sha | common.bound_report 对一次读取的原字节先digest==reference.sha256，再json解析；check_combined_reports读取两个固定报告和固定pointer |
| pointer指向和generation绑定 | check_combined_reports要求pointer路径为本次execution/verification.json，内容report/sha等于combined引用，combined.featureReport/featureReportSha256等于generation引用 |
| 实际inputs与产物 | check_combined_reports重核combined.inputs的每个实际文件、固定combined.dex及generation.dex数组；freeze公共路径另调用check_generation和原check_feature_generation、check_changes、check_historical_hosts |
| approve/freeze/check都贯穿 | freeze_inputs.main的--check分支先验冻结库存/evidence，但不return；三模式随后统一production_core_artifacts→check_combined_reports→check_generation→既有release_contract链。只有完成统一链和批准/独审固定绑定后，--check才返回 |
| 非空并覆盖核心artifacts | final_review先require字典非空，再set(core)<=set(artifacts)，合并core和artifacts时拒绝冲突，最后重核实际文件 |
| 核心证据固定 | production_core_artifacts从真实回执取得generation/combined/pointer原sha、RECEPTION原sha、候选清单sha；加入production-verification本身及固定报告内实际DEX原sha。approve保存coreArtifacts，freeze/check与其完整相等 |
| --check保留原核心绑定 | --check重验批准回执、实际固定独审与其嵌入副本相等、最终独审必须集合、FREEZE.coreArtifacts、independentReviewReceipt和evidence完整覆盖；不会只信冻结时再采快照 |
| 同路径摘要冲突拒绝 | common.merge_evidence在写值前require路径未存在或旧值==新值；freeze没有dict.update合并，固定core/独审/批准锚点先加入，扫描当前值仅能确认或补充 |

AST实际函数定位和调用集合、三份源精确摘要及相对r1差异保存在validation/STATIC-PATHS.json和三个.diff文件。它仅解析源码，不调用这些门禁函数。

## 真实已有schema核对

读取生产实际V218的production-verification.json引用、generation报告、combined报告和verification.json指针。脚本检查generation/combined原sha、pointer内容、combined→generation原sha、实际完整生成DEX与combined.dex摘要，退出0（c7a9c9）。组合报告实际inputs映射有290项。本次仅记录其真实字段和值的身份；未把V218对象改写成V219通过回执，也未用新门禁执行它。

真实字段：generation报告有sources/generated/generatedPath、configuration、compileOnlyStubs、hostContracts、commands、dex（path/sha256/classes）、driver/tools/generatorScripts；combined报告有featureReport/featureReportSha256、staticChecks、commands、inputs、assembledDexSha256；pointer有status/report/sha256。r2据此增加持久combinedPointer引用，未设计另一套运行框架。

未执行：任何合成场景、变更报告实验、审批/冻结/检查入口、Java生成、编译、汇编、单元测试、Git或设备命令。静态路径记录不能证明全部动态行为；r2整套工具仍待原53de会话复审。
