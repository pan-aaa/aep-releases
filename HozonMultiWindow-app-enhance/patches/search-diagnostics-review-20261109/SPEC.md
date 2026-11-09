# Spec（规格）

结论：1 项 P2，需修复后复审。

## SPEC-01 / P2：无效 v4 记录污染两个旧摘要的拒收计数

- 路径：`E:/muwindown/HozonMultiWindow-app-enhance/patches/search-diagnostics-20261109/scripts/offline_music_export.py`。
- 方法：`main()`；v4 分派 87–90 行，具体增量在 89 行；旧 `result` 在 122 行、`availability_result` 在 130 行读取同一变量；新 `search_result` 在 135 行。
- 规格原句（本次授权）：**“导出器单独search_diagnostics.csv和summary，不污染旧计数”**。
- 触发及影响：当一条带 v=4 的 music_diag 行因字段缺失、字段重复/额外、范围错误、request=0、stage/reason 不匹配等原因未通过 `valid_search` 时，`else: rejected+=1` 会把它计入共享 `rejected`。随后旧 `summary.json` 和 `netease_availability_summary.json` 的 `rejected_or_truncated` 同时增加。新搜词摘要没有自己的拒收计数，因此不能从新摘要单独识别搜词数据的拒收情况。正常 v4 行已正确与旧请求成功/失败分组隔离，这个缺口位于拒收分支。
- 证据：`EXPORT-STATIC-REVIEW.json` 静态 AST 确认了分支增量和两处消费；未执行 parser 函数、构造设备行或编写单元测试。两个真实历史卷没有 v4；1840 行四旧输出 byte equal 证明旧格式回放兼容，不能覆盖该 v4 分支。
- 最小修复方向：为可识别的 v4 解析拒收保留独立计数并放入 `search_diagnostics_summary.json`；不要让它递增两个旧摘要消费的拒收变量。无法识别格式的全局截断/输入故障应明确保留其现有文件级口径。无需修改 Java、查询、匹配或网络策略。
- 验收边界：主线形成新不可变候选后，复核两条拒收计数路径与摘要绑定，再回放同两真实卷验证四旧输出；真实 v4 和混合日志行为仍待获准运行数据验证。本审查不直接修改候选。

其余生命周期、Trace、快照、隐私、19 整数范围、筛选语义、网络/缓存约束未发现需要整改的问题，详细路径与条件见 SOURCE-REVIEW.md。
