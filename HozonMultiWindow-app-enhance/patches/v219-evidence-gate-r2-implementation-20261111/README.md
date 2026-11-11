# V219 evidence gate r2：具体候选

本目录接续已接受的最小方案，生产仍是 r1。具体候选位于 `candidate/scripts/reverify_release.py`，SHA-256 `c78a6621d5aca8cb0c38d5b96bf9f70aa617c477493f345f691bedf4b7feb0c5`；完整 verifier 沿用 c67，字节不变。相对已应用 r1 仅 reverify 一文件变化，相对原应用冻结仍精确两工具。

新增 r2 route、`resolve_v219_historical_evidence` 和 `validate_v219_r2`，删除这些新增节点后的 AST 与 r1 完全一致；旧 routes/functions/public run 不变。新 gate 继续完整执行原输入、固定候选、独审、旧失败树、四成品、保护证据、后置 inventory 等所有门禁，另绑定旧 r1 冻结及其真实前检失败。

历史解析仅把 `baseFreeze.evidence['scripts/reverify_release.py']` 的 before 证明指向已固定 d20 候选中的 before 快照，逻辑条目及摘要保留。其他 1,252 行物理路径不变，8 个同值输入交集仍核对；current reverify after 在原生产路径被 exact changes、inventory 和 protectedHashes 独立保护。新冻结和独审均必须精确包含 CANDIDATE.historicalEvidenceBindings。

`ACTUAL-MAP-VALIDATION.json` 来自已执行的候选解析函数定义，输入为真实原冻结 1,253 项、实际 r1 maps/invocation、固定 witness 和具体候选字节导出的拟议 current 映射，没有制作批准冻结或执行完整 gate。原失败表达式使用真实生产 r1 字节重现 false；原 raw protected 冲突1，解析后0，完整现有 evidence/protected 交集14、protected条目14,648。新独审/新冻结的未来证据尚不存在，正式前检仍必须核查它们。

完整验证器 c67、70条 assert、const4/const16 及历史 normalizedSource 未变，复用固定 d20 的184类/1631方法比较（本地 FROZEN-METHOD-COMPARISON 字节完全相同）；没有重跑方法比较，也未把它当完整复验结果。

映射命令 session94152 后来因会话重载已无法恢复终端句柄，但完整 ACTUAL-MAP-VALIDATION/PROPOSED-INPUTS 已保存，恢复时只读取，没有重复执行。读取确认 chunk c7317e。最终候选封存会单独实际只读验封，以新终态输出为准；不虚构94152终态退出码。

拟议输入摘要 `9dc2dba71ff9df7f3daa4222cc5bd9ad3167d39edd627a9cbc8c1b868971140b` 仅由真实 r1 固定输入映射替换具体候选 reverify 摘要计算；`PROPOSED-INPUTS.json` 明确不是批准冻结，也没有声明当前生产库存已经变成 r2。

未来正式冻结路径为 `patches/verify-const16-v219-r2-20261111/FREEZE.json`。独审/正式应用/新冻结/实际完整前检0及明确启动前不运行完整入口。比较器合同和driver另建 r2 目录，旧封存及原失败/四成品不改。
