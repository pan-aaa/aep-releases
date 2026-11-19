# C01 + C02 组合工具规格轴审查

2026-11-18。**接收 root 固定的最终 R2 工具，`accepted=true`，P1=0、P2=0、P3=0。** 最新清单 `TOOL-FINAL-PINS-R2.json` SHA-256 为 `7c221b0b9d550d82dcf339db7f0f2015cab3d2082923c481e41e34601d5fdf7d`，20 项文件摘要/大小已独立复核。合同 SHA-256 为 `52c80ad389ce7b53d6507703680a83f20357eebe64aa8bf80dbd23352db5ddcf`。精确输入见 `TOOLS-REVIEW.json`。

## 最终门槛核对

已完整读取六个 Python 文件、最终 CONTRACT、两次修订说明、来源/历史清单和 C01 回执 pin。静态核对 10 个 fixedInputPins 与 11 个 C01 receipt pins 均匹配当前字节；C02 目录固定为 r2，seal、五候选和四覆盖前像与 root 固定对象一致。草案和首份 final pins 保持历史用途，没有作为最终接收替代物。没有执行任何工具、生成、校验、测试、合成事件、生产/Git/设备/构建操作。

- common 要求真实 frozen CONTRACT，八项必需工具审查输入包括 C01-RECEIPT-PINS；两轴 RESULT 必须接受精确五候选且零发现，TOOLS 必须覆盖这八项。C02 seal 不只逐项核摘要，也要求封存树完整相等，新增/删除均拒绝。
- apply 在写生产前核 root HEAD、无暂存、完整旧 14733 库存及唯一 C01 SourceDirectory 漂移、旧 APPLICATION/2dmdukg6、48 源码/209 已安装生成类、三 unrelated dirty、四前像和五候选。只覆盖四旧文件并新增一个 exporter，保存独立前像与 APPLICATION；不重跑旧 C01 apply。
- generate 保留原生产生成器、--install、单次执行与真实报告收据；旧生成只读保留。没有完整包构建。inspect 对全部 209 类、48 源码与原配置/生成脚本作比较；三变更类也仅允许最终合同列明的字段 block、方法增删和共有方法执行变化，其他类无变化，不能整体放行类。strict const/4、const/16 归一化沿原实现。
- validate 保留固定真实宿主/SDK/API28 driver，仅替换 generation 路径和摘要，且拒绝已有 validation-candidate。收尾继续要求 11314 宿主、6270 SDK、209 类、五成功命令、无 ABI 错误、无 readback 差异和真实 DEX 摘要。
- finalize 在实际组合生成及两轴生成回读后才写 metadata，只更新原 250 路径的相关摘要和 featureGeneration，保持 reviewed=false 与 14 项历史保护。完整库存明确由 14733 增为 14734，新增 export_selection_intent 一项、无删除；所有实际差异必须精确等于候选五文件、生成差异和 release-plan。既有版本/累计/生成/历史校验与三 dirty 检查保留。

## 草案发现关闭

草案 common.generated_reviews 只核 root 汇总 status，未绑定本轮 generation、合同和两轴实际收据。本轮先行反馈后，root 要求修正；最终 common SHA `924e4116c2104c7d67ddcafa008e39ee62208aaf63496ccc15477e2f70b608d6` 已逐项构造并比较完整四字段对象：status、当前 generationSha256、当前 CONTRACT SHA、按 standards/spec 顺序新算的两份 receipt path/SHA/bytes。缺字段、多字段、旧代际/合同或不同收据均不能通过。

最终函数直接返回已核验 summary；finalize SHA `59ca6e57a5459cbba8c97982425ee87d2c41250fbdffe2ef3bc8ffa1b3610f94` 直接将该对象记为 generatedReviewReception，没有再读取未绑定替代文件。独立从保存的修改前两脚本按声明的精确替换重算，结果与最终两脚本全文一致。该草案缺口在本次最终接收中关闭，开放 findings 为空。

本结论是工具静态接收，未声称这些运行门已经执行或通过。新 generation、DELTA、validation REPORT/ABI/actual host/readback、两轴 GENERATED-RECEPTION 和 root 实际汇总仍须另行产生、复核。固定合同若再变化，应重新审查，不能沿用本次摘要接收。
