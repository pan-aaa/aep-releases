# 独审增量：绑定 root 的真实生成接收汇总

2026-11-18。规格审查指出，原 common.generated_reviews 只检查 root 汇总的 status，没有把该汇总绑定本轮生成、冻结合同及两轴实际收据。这是工具接收门的缺口；本次只修正这一点，候选、CONTRACT.json、生成差异符号范围和所有历史前像均不改。

common.generated_reviews 仍先核对两个独审 GENERATED-RECEPTION.json 的 accepted、generationSha256 和必需输入pins，按 standards、spec 顺序实际计算两份收据的 path/sha256/bytes。随后严格比较 root GENERATED-REVIEW-RECEPTION.json 完整对象与四字段对象：status=both_generated_reviews_received、generationSha256=当前execution摘要、contractSha256=当前CONTRACT摘要、reviews=刚计算的两个pin。任何缺字段、多字段、旧生成、旧合同、收据内容/次序差异均不能通过。

函数返回已经核验的完整summary，finalize直接使用该返回并将其写入INTEGRATION.json的generatedReviewReception。它没有在summary检查后重读未绑定的替代文件，也没有在写release-plan后重跑contract。没有降低任何生成、宿主/SDK/API28、严格回读、历史保护或完整库存门槛。

修改前 common.py 与 finalize_production.py 分别逐字保存在 history/pre-review-summary-binding/。原 TOOL-DRAFT-PINS.json、CONTRACT-DRAFT.json、首份 TOOL-FINAL-PINS.json 和 STATIC-TOOL-CHECK.json 保持字节不变，用于记录此前可审版本；最新工具清单由 TOOL-FINAL-PINS-R2.json 固定，静态检查另记 STATIC-TOOL-CHECK-R2.json。所有运行入口仍未执行，尚不声称独审接受或实际集成通过。
