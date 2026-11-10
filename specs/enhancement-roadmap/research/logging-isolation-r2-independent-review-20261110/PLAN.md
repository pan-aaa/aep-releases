# 日志隔离 r2 独立审查

本次仅审固定候选 `logging-isolation-evidence-r2-20261110`，不改候选、生产、既有封存或工单。全新独审目录独占保存结果。主线已确认 V217 封存，本任务不启动任何新构建。

- 候选 seal：`7886526900da7da66f5725f1aae759fb2f961aed5d5d8acea45202c4b598e712`，42 payload / 279655 B。
- 工具：`53e76ea16b1dcbfa43806a9b1082cca1d221393e373baf0e8fc89e681f55b7b6`。
- 旧失败 REVIEW：`0362f90bb73134bc8af411226efaee3ba5a5b706f6cf30be62470a5b7d6f62d9`。
- 固定比较点为候选 `before/verify_logging_evidence.py` 与当前工具的精确字节 diff；本轮禁止 Git。

规范和规格由两个新上下文代理独立检查，仅分别写本目录 standards/、spec/。主审核对固定输入、精确 diff/AST、九场景与六来源、CLI 记录真实输出及只读运行；合并结论前逐项回读证据。

实际只执行定义检查、既有 not_run 静态证据和真实无效控制元数据 CLI。保存实际 argv、起止时间、退出码、原 stdout/stderr、大小与摘要；失败材料全部保留。不执行或构造 isolation_run、writer、故障日志、计时样本或单元测试，不做设备、网络、生产修改或发行。

检查 B-SPEC-001 的 before 完整有效捕获门控、stdout/stderr 角色与实体摘要、受管候选完整性；after 不替代 before，也不阻断已可独立判断项。其他独立约束必须保持。缺动态样本时仅给静态修复结论，行为与性能仍未验证，性能阈值 unknown。

结束时独立重核候选封存，封存本次审查并实际执行只读复核，将精确回执交还主线。
