# C01+C02 组合集成工具草案

2026-11-18。root 唯一生产/Git 写入者。本目录只交付工具与合同草案，未应用 C02、未执行生成器、检查器或验证器。C01 r2 已由 root 应用；原 `coldstart-member-mainline-20261118` 及全部旧收据必须保留，不再运行 C01 apply/generate。

当前 C02 r1 尚待 OEM 加入声明补正，不能冻结。`CONTRACT-DRAFT.json` 的 frozen=false；工具只读取 root 最终固定的 `CONTRACT.json` 且强制 frozen=true。没有最终合同就会在生产写入前退出。最终合同需固定 C02 seal/五个候选、四份前像、审查输入、精确字段/方法增删及语义变化；不得通过扩大允许类或任意方法绕过生成差异。

1. root 给最终 C02 pins 后完成 CONTRACT.json，独立两轴审候选及工具，结果位于 `patches/coldstart-intent-review-20261118/{standards,spec}`。
2. apply_candidate.py 先核 HEAD、未暂存、原14733全库存；旧库存唯一容许差异为 C01 SourceDirectory=cf6cfb...a14。核 C01 APPLICATION/旧收据、2dmdukg6、三 dirty、最终 C02 前像/候选/两轴 pins，再保存本目录前像并仅应用 C02 五文件。
3. generate.py 沿原生产生成器执行一次，只生成/安装特性 smali，不做完整 APK/AEP。旧2dmdukg6收据及输出只读保留。
4. inspect_generated.py 比较全部48源码/209类：源码差异精确三份 Java；类集合不增删。最终合同逐字段、逐方法限定增删/执行变化，其余字段/方法/类保持完整 canonical 相等；常量归一化只沿原 strict const/4、const/16 规则。不能继续套用 C01 的字段/方法集合完全相等断言，也不能将三个类整体放行。
5. validate_production.py 保留原宿主/6270 SDK/API28联合组装与严格回读，模板只改新生成报告位置和摘要。检查11314真实宿主、209生成类、五条命令、ABI无错误、readback无差异及宿主不变。
6. 收到两轴真实生成回读后，root 写 GENERATED-REVIEW-RECEPTION.json。finalize_production.py 才更新 release-plan 的 featureGeneration/既有累计摘要；保持 reviewed=false、250累计路径、14历史保护、三dirty。完整库存从14733增加新export_selection_intent.py一项，最终精确14734，不把新脚本漏在库存之外。任何最终合同导致数量变化均须先重新审定合同，不能静默接受。

固定审查字段沿 root 合同：RESULT.json 为 acceptedForStaticIntegration/candidateFiles/P1/P2/P3/findings/inputPins；TOOLS-REVIEW.json 为 accepted/findings/P1/P2/P3/inputPins；GENERATED-RECEPTION.json 为 accepted/generationSha256/inputPins，必须覆盖真实报告、DELTA、validation REPORT/ABI/host map/readback。finalize 再核这些 pins 与 root 汇总。

当前待定仅是最终 C02 seal、最终精确符号变化及两轴审查结果；前稿代码/摘要不能转为 accepted。工具以生产原库存、旧生成、旧C01收据及完整五文件新候选分别固定，避免把已应用C01误认为未受审dirty。未新增或运行单测、合成媒体事件、设备操作或网络；静态集成不等于现场根因或运行修复。
