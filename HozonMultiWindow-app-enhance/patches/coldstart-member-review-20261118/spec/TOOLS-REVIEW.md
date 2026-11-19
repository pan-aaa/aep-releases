# 成员恢复 r2 集成工具规格审查

2026-11-18。结论：**接受当前工具用于当前 r2 的静态集成，P1/P2/P3 均为 0。** 此结论不接收未来组合候选，不代表工具已执行通过。本审查未运行 root 工具、生成器、验证器、单测或合成事件，未写生产、Git、metadata 或设备。

输入为 `patches/coldstart-member-mainline-20261118/` 的 PLAN、六个 Python 工具和 TOOL-ADAPTATIONS，以及它们依赖的既有基线、validator、canonical/发行合同代码。摘要固定在 TOOLS-REVIEW.json。

- `apply_candidate.py` 将应用限定为 r2 的唯一 SourceDirectory 后像。它先要求指定 HEAD、无 staged 改动、两轴 r2 候选摘要一致且所有级别零发现、两轴工具接收及其输入摘要仍匹配；逐项检查 14733 条旧生产库存、当前生产前像、旧生成输入/输出、三处无关 dirty 和 reviewed=false。实际写入只有受审 source；release-plan 与 source 前像和 APPLICATION 回执在独占目录保存。
- `prepare_tools.py` 只以独占新文件准备工具。已独立按声明 replacements 重新计算四个派生工具文本：generate/validate 与模板相同，inspect/finalize 恰等于声明替换；四个 templatePins 均匹配。本审查没有再次执行 prepare_tools。
- `generate.py` 调用原 regenerate_features.py --install，保留 stdout/stderr 和单次新报告摘要；拒绝已有本轮执行回执，不执行完整 APK/AEP。源文件固定与旧生成回执检查把输入漂移交给后续门拒绝。
- `inspect_generated.py` 检查 48 源、209 类集合和生成配置/脚本不变；先核每个旧/新类摘要，再核 class/field 与 method set。执行差异必须恰为 SourceDirectory 的 members 与 membership，其他类可仅有原规范器允许的非执行差异。所用 canonical_class 和 normalized保留操作码/寄存器/范围与非调试内容，只有既有严格 const 数值拼写归一化，不跳过失败方法。
- `validate_production.py` 固定真实宿主/SDK/API28 旧 validator 的 SHA，只替换新生成报告路径及摘要。该模板仍读取实际宿主定义和 6270 SDK 定义、检查闭包 ABI、组装所选并集、回读并比较严格 canonical 内容，最后确认宿主在验证期间未变。没有 stub 或模拟宿主替换。
- `finalize_production.py` 要求新生成、差异、5 条命令、209 类、SDK/ABI、DEX 摘要和无回读差异，以及两个生成审查接收。仅允许 plan 的 allowedChanges 和 featureGeneration 发生变化，旧发行身份与 reviewed=false 保留；再执行累计变更、历史保护和完整最终库存/三 dirty 检查。独占接收汇总也须标记 both_generated_reviews_received 才能写 plan。

边界：应用前 14733 条是对已知旧库存逐项核值；完整新增/删除集合检查在 finalize，不能将 apply 单独称为最终生产库存验收。finalize 会先写 plan 再做完整发行合同/库存复核；如后续门失败，必须停在未完成状态，不得把已写 plan 或存在中间回执当作完成。本次工具已经保留 reviewed=false，且 root 是唯一执行/写生产者；该失败边界不构成本轮新增规格阻断。

这些门不证明现场原因、完整出包或实车运行。需要后续两轴对真实生成内容再接收；改变候选、允许方法或组合其他修补均须重新审查和固定新输入。
