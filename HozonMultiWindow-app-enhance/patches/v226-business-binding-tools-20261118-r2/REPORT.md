# V226 业务绑定 r2 窄修订

2026-11-19。本目录是独立工具审阅候选，修正 v1 消费真实 C02 生成接收摘要时的两处接口错误。原目录 `patches/v226-business-binding-tools-20261118/` 保留；本目录 `history/v1-current/` 逐字保存取得的全部 11 份 v1 文件，包括旧报告、旧观察、旧清单和旧静态检查。旧接收不作为 r2 接收。

v1 的 root 汇总校验只要求 status，并且只在存在旧 `generation` 字段时校验该字段；实际 C02 `common.generated_reviews()` 要求完整对象精确相等。v1 随后读取不存在的 `integration.generatedReviewPins`；实际 `finalize_production.py` 输出 `generatedReviewReception`，其值是完整摘要。这两处差异通过源码、JSON 和字节读取确认，没有运行候选或生产工具。

r2 只替换 `finalize_business.py` 的上述两个代码块。`INPUTS.json` 固定两个替换的完整前后文本和 v1 原始摘要；`candidate.diff` 提供精确差异。摘要必须同时满足：

```text
status = both_generated_reviews_received
generationSha256 = 当前 execution.sha256
contractSha256 = 当前 CONTRACT 实际 SHA256
reviews = [standards 接收, spec 接收]
每份接收 = {path: 实际项目相对路径, sha256: 实际文件摘要, bytes: 实际文件字节数}
root 汇总 == 上述完整对象
integration.generatedReviewReception == 同一完整对象
```

没有可选旧 generation 校验或 generatedReviewPins 回退；reviews 不从请求可选 bytes 推导，不合成任何审查接收。候选继续以自身目录解析 schema、历史目录和保护清单。`REQUEST.schema.json`、`HISTORICAL-EVIDENCE.json`、`PROTECTED-PREPARATION.json`、`PREFIX-CHANGES.md` 均逐字沿用 v1；设计说明和使用说明仅补充 r2 接口及历史观察边界，未来 CLI 路径指向本目录。

`inspect_r2.py` 是独立静态检查器，仅使用标准库读取字节、解析 JSON/AST 并写本目录 `STATIC-INSPECTION.json`。它核对候选恰为记录的两块替换、diff、实际 C02 生产者 AST、全部 11 份 v1 与其快照、4 份原样资源、45 份准备文件、52 份历史文档及输入摘要。它不导入或执行候选，不运行生产库存、发行合同、生成、验证器或测试。

静态检查使用 `C:\Users\W\AppData\Local\Programs\Python\Python314\python.exe -B patches/v226-business-binding-tools-20261118-r2/inspect_r2.py`，工作目录为项目根；退出 0，结果见 `STATIC-INSPECTION.json`。检查器首次运行将推导变量的 Store AST 上下文与读取表达式的 Load 上下文比较而拒绝，已仅修正检查器变量名检查后重新完整检查；候选未因此改动。候选摘要为 `1df2bc7ddaa9c13a8e01dfda203de3fd23f2e989f87a78898a0a7c12e0e56966`，25956 字节；diff 摘要为 `24bdb1efe9d88ca71759ca930d8038c27b049599252fdbb4d7a2e03a8e5cf4dd`。独立静态检查通过只证明该窄修订及字节保全，不表示新工具双轴接收、真实最终输入已绑定或整版已批准。

本作者未改生产、metadata、原准备工具、v1、共享日志；未执行 Git、ADB、构建、网络或设备操作。root 后续须按本 r2 实际摘要完成新两轴工具审查，再由 root 按当前真实输入决定执行。旧文档中的“16 角色未到位”属于 v1 历史观察，不是本轮最终输入状态；本轮没有代填最终收据或宣称运行验证。
