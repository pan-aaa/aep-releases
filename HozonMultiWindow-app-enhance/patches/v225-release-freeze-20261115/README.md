# V225 freeze driver 脚本候选

2026-11-15，Asia/Shanghai。当前只准备代码和静态审查材料；本目录尚未运行 verify_candidate、seal 或 driver 的任一模式，尚无正式准备证据、批准或冻结。

后续只接受新唯一调度 `01a1de30-b0e5-7c60-a4f1-314b6aa48cb0`（主线推进与调度接续）的最终 binding 和发行启动通知，原唯一 builder 保持。迁移前完整代码封存已按原字节保存到 `history/code-before-dispatch-succession-20261115/`，新代码清单也固定该历史副本。原 V224 源文件和正式封存未改动。

三个 V224 原脚本的原始字节保存于 source-originals/，精确统一差异为各同名 .diff，来源与候选实际 SHA 见 SOURCE-ORIGINS.json。INVENTORY-EQUIVALENCE.md 是 V224 原说明的逐字节副本。AST-CHANGES.json 记录当前 driver 的 25 个顶层函数、全部真实变更和 helper pin；AST-EXPLANATION.md 说明取代旧 constant-only 检查的原因。

新增 _v225_inputs.py 与元数据准备目录副本完全相同。参数严格 schema、真实文件角色、旧 plan 前置状态、路径/摘要规则及未确定项，见相邻 `../v225-release-preparation-20261115/ROOT-BINDING-CONTRACT.md`。后续所有阶段必须提供同一份 `--root-parameters` 与 `--expected-root-parameters-sha256`；不能继续使用 V224 固定 generation/validation SHA 或旧 46/205/宿主数量。

本次只产生 STATIC-CHECK.json 与 CODE-MANIFEST/CODE-SEAL，它们固定当前代码快照，不能作为未来 driver 要求的 MANIFEST/SEAL 或 FREEZE 使用。未来 verify_candidate 会在明确授权、真实 materialized 候选存在后独立写 sources/、ORIGINS、PREPARATION-CHECK 及真实 --help 输出。因此当前静态来源副本特意使用 source-originals/，避免与后续独占创建冲突。

driver 的 approve/freeze/check 模式均未执行。原五项 final pin、真实整版 review、完整库存复读、唯一 reviewed 标志转换和唯一 builder 身份保留；不存在从本目录自动启动 build 的入口。即使后续冻结成功，仍等待主会话单独通知唯一构建。

用户最新发行约束：除偶发歌词空白外，其余已列问题全部处理闭环后才安排出包。Python 语法检查、编译或静态契约通过都不代表业务验收。本候选继续声明 runtimeVerified=false，不宣称任何跨应用、歌词或布局问题恢复。
