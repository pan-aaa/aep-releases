# Freeze AST 审查说明

当前 AST-CHANGES.json 绑定原 V224 freeze driver、当前候选、精确 diff 和两个准备 helper 的实际 SHA；各文件完整细节位于 fileAnalyses。25 个顶层 driver 函数的名称保持，原样/变化列表由真实 AST 比较生成，不由人工填数。原始字节副本保存在 source-originals/，未来运行阶段的 sources/ 尚未创建。

本次另有已授权的调度身份迁移：只接受新调度 `01a1de30-b0e5-7c60-a4f1-314b6aa48cb0`；新参数和业务 binding 均精确核对新 ID，approval/freeze 新增 sourceRootThread 字段并在 check_owner_flags 核对。旧代码封存已完整归档并复核，没有改写原 V224 正式封存。唯一 builder 身份、原完整构建入口和业务门禁不变。

本次不是只改常量。integration/review/materialized 路径和 generation/validation/business binding pin 从必填主会话参数加载，SOURCE_COUNT/CLASS_COUNT 来自真实已哈希 generation 数组，交叉核对 validation 和 materialized；review scope 由主会话明确固定。parser/main、verify_business/metadata/review/validate 和 check_owner_flags 的具体变化均在 diff 中。

inventory_paths、inventory、verify_evidence_current、candidate_payloads、verify_candidate、路径/摘要工具以及 final_pin_paths 和 input_digest 的原 AST 保持。所有 decoded/Java/Python/metadata 路径范围、8 reader 上限、每次完整重新摘要、键集二次枚举、原契约调用、可信前像与 method/outsideMethods 检查、唯一 reviewed 转换及五个 root final SHA 参数均保留。没有修改生产 scripts 下的原门禁。

verify_candidate.py 中 V224 的递归 constant-only AST compare 已被新适配说明替换：检查真实原/候选/diff SHA、同一完整函数集合、实际原样/变化函数列表以及两个 helper 的来源/候选/diff SHA；新 loader 负责检查最终实际参数和报告。这是需要独立审查的新校验实现，不冒称 constant-only 证明仍成立。完整变化同时保留在 .diff 中供审查。

新增主参数加载器只读实际文件，两个目录副本必须完全相同。主参数文件和 helper 纳入 validate evidence，materialized 的 rootParameters 与主参数一致，approval/freeze 记录持续带同一参数身份；因此后续模式不能悄然更换另一份参数。旧 metadata 前像仅供 capture/materialize 阶段核对；审批后由完整 final inputs 和原唯一 reviewed 转换约束。

freeze seal.py 的结果仍明确尚缺 final metadata pins、整版 review、批准及 build 启动通知；新增 latest issue closure 条件的文字说明。它的原四个工具函数保持 AST 原样。

AST-CHANGES 中的 assert/require 原样和差异清单是审查索引，不是语义等价或业务通过证明。没有对最终绑定运行任何候选、help、完整 inventory、契约、review、approve、freeze、check、build 或设备操作。当前 CODE-SEAL 只封存代码材料。
