# V219 验证工具 gate 静态独审

固定候选 SHA256.json：20a3a4f291338185a386642ebc36bad215466c392d42d69ca8d92fe3784368d2。这里只读分析精确源码和真实已有证据，不构造批准/冻结，不动态执行 validate_v219。

## 精确选择与修改范围

validate 只有在 freeze_path 精确等于 patches/verify-const16-v219-20261111/FREEZE.json 时分派新函数。调用方 located 拒绝非法相对路径、逃逸、符号链接及 junction；调用接口保持 old_audit/freeze_path/plan_path，config/receipt 来自原公共前置读取。独立 AST 去除新 route/function 后完全等于旧 reverify_release.py；旧 V212/V213/V218 路径和公共 run 都未变。

新 gate 钉死 V219 原应用 FREEZE 的原摘要、revision、sourceCommit、inputSetSha256 和唯一 buildOwnerThread，原审计目录和 buildId 也固定。实际 current 必须精确等于新 receipt.inputs，且其紧凑排序 JSON 摘要一致；相对原冻结的 changed-set 和 receipt.changes 必须恰为 verify_release.py/reverify_release.py 两文件，before/after 来自精确原冻结和实际 current。

## 候选 → 独审 → 冻结绑定

candidateManifest.path 精确钉死候选 SHA256.json，原字节摘要由新冻结及独审共同绑定。manifest 固定的 CANDIDATE 原摘要须等于真实 CANDIDATE，changes 须等于冻结；候选 before 等于原冻结值，候选 proposed 等于实际 current。原 build-baseline.json 继续等于原冻结，不更新历史 normalizedSource。

独审文件原字节摘要必须匹配 receipt.independentReview；回执必须是 passed、verificationOnlyReview=true、V2.0.19，其 inputs/baseFreeze/buildId/changes/candidateManifest 全部与实际 current 或新 receipt 一致。standards/spec/tools 均要求 passed、findingCount=0、findings=[]。

本次独审在生产未应用时给出的 inputs 是完整原库存仅替换两份候选摘要后的虚拟值。这个值适合正式应用后被 gate 与 actual current 比较；独审另外保留 ACTUAL-UNAPPLIED-INPUTS.json 和状态证据，明确从未动态应用或批准。无须事后改写 REVIEW.inputs 来匹配生产。

review.artifacts 和 receipt.evidence 均须非空并不与 current 生产输入重叠。review.artifacts 必须至少精确绑定五项：候选 SHA256.json、CANDIDATE.json、完整 FROZEN-METHOD-COMPARISON.json、原 FAILED-SHA256.json、原 FAILED-RELEASE-RECEIPT.json。候选全部 manifest payload 逐项校验大小和摘要，并纳入保护。独立正式审查先校验精确候选文件集合；正式接收方须固定独审 seal 和 manifest，不以自报 status 代替接收验封。

## 原失败、四产物与前后保护

原失败清单和回执原摘要固定，原 exitCodes 要求 build0/final1/entry1/driver1，releaseAccepted=false。原审计路径下实际全部文件集合必须精确等于固定失败清单对应子树，逐文件大小与摘要校验，再计算 receipt.originalAuditTree；还拒绝在原审计出现 final-verification.json。原 invocation/entry/build 的 buildId、失败退出和 releasePlan 路径/原摘要均重新绑定。

四件原产物名称、路径父目录、唯一集合、固定大小和 SHA256 都硬编码核验；receipt.artifacts 须逐项等于原 build-result 的完整列表。旧 protectedHashes 中只有两份工具允许从 before 更新为已审 after，其他旧保护摘要保持。新的 original evidence、receipt evidence、review artifacts、mandatory proofs 和全部候选载荷合并时同路径摘要冲突立即失败；相同路径相同摘要可合并。

新的 freeze、原 base freeze 和独审原文件也纳入 protected；返回前再次重算 current，拒绝 gate 期间生产漂移。公共 run 实际保留的控制流是：前置 validate → 新建独立 reverify 审计和重映射环境 → 调用完整 verify_release.py → 后置 validate → out 历史 size/mtime 与旧 protected 全部摘要复核 → entry-result 记录真实退出。后置异常转为失败。没有向原失败审计回填成功结果，没有构建/签名分支。

## const/16 拒绝路径

新增处理位于原历史规则和 const/4 包装之后，只有 canonical 后的整行 const/16 可进入。裸 const/16 或以 const/16 开头但不符合精确 opcode/寄存器/整数字面语法的行在数值使用前抛 ValueError；合法词法后解析整数，范围不在 -32768..32767 立即失败，再仅用同值十进制重写字面。没有掩码、截断、取模、未知输入兜底、删除断言或提前成功。

新分支不改变 opcode、寄存器、行顺序、分支/异常目标或其他行，也不合并 const/4/const/high16/const-wide/16。静态控制流和准确 AST 的拒绝证明，与真实 184 类/1631 方法 corpus 重算共同提供工具范围证据。没有运行单元/合成样本或伪造审批动态 gate，正式发行和设备行为仍待真实执行。
