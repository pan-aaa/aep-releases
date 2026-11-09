# Spec（规格）

结论：通过，0 项新发现，0 项未关闭规格问题。原 SPEC-01 / P2 静态闭环。

审查对象为原候选四 Java，加修复目录的唯一导出器 `scripts/offline_music_export.py`，SHA-256 `5d89f941dd1fcf7ef03d02eabfa51b6d2aa264f67b4f0f5012c3c7fcec1bd26b`。没有把旧导出器当作此组合的生效文件。

## SPEC-01 闭环

原要求：“导出器单独search_diagnostics.csv和summary，不污染旧计数”。

- `main():57` 新建本次导出局部 `search_rejected=0`。
- `main():87–90` 可识别 v=4 的行先经过原 `valid_search`；失败在89行仅递增 `search_rejected`，分支随后 continue。整个 v4 AST 子树不读取或写入 `rejected`，也不触达旧 rows/availability_rows。
- `main():122/130` 两个旧摘要仍逐字使用原 `rejected`；其字典表达式未改。
- `main():135` 新摘要独立 `rejected_or_truncated=search_rejected`；137行终端输出将 search_rejected 和 rejected 分开。
- 原全局行长/缺换行截断分支 AST 及其 shared rejected 口径未改，limits 明确该新字段只统计可识别 v4 校验拒收。此项符合原最小修复方向和本次派单，不将无法归类的截断强行算成 v4。

证据为 STATIC-RECHECK.json：全文件五项逆变换精确恢复旧候选，随附 diff 与新计算 diff 一致；验证函数及所有非 main 顶层逻辑保持；v4 拒收只有一个增量点，三个摘要和终端的计数目的地独立。该检查只解析源码 AST，不执行人工行或 parser 单元测试。

REPLAY-RECHECK.json 记录独立新旧两导出器回放同两真实卷退出0；1840旧行，0拒收；四旧输出同时与修复、原候选和前次独审七份对应文件逐字节相同。新搜词记录与拒收均0，摘要与修复方封存结果一致。没有真实 v4，这项回放不被用作无效 v4 运行复现。

原四 Java 的请求 finally、Trace、并发快照、隐私范围、19整数边界、筛选含义和网络/缓存预算结论由不可变第一次审查继承；全部源和绑定证据重新核对。修复没有更动这些路径，原 Spec 除 SPEC-01 外无待闭问题。

本组合可批准进入主线受控集成与后续发行门禁。实际生产组合和最终成品仍须其对应门禁；真实 v4 的正常/异常/旧请求/缓存/混合导出、ART与落盘行为等运行项沿原边界保留，不作为本次静态复审的阻碍或已验证项。
