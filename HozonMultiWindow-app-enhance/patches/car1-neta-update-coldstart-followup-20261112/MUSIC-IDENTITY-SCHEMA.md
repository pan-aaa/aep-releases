# music_identity v1

此候选新增独立 F10 tag `music_identity`，不使用 OfflineMusicDiagnostics 的 stage/reason 空间；Owner v7 的 47–51、Car2 v8 的 52–56 均不受影响。

每行只包含十进制整数。固定字段：`v pid mono_ms kind source desktop observation selection connection expected_uid actual_uid expected_updated actual_updated expected_installed actual_installed signer count dropped`。

- `v=1`；`pid` 为写入时桌面进程，`mono_ms` 为决策观察时 elapsedRealtime。跨进程不比较 mono。
- `source` 为本进程外部源 uiId，不是持久包名映射；不得靠另一进程的相同负数反推包名。
- `desktop/observation/selection/connection` 为当前责任与连接世代。
- `expected_*` 为既有选择的 UID、lastUpdateTime、firstInstallTime；`actual_*` 为本轮 PM 观察。不可读取为 -1。
- `signer=-1` 表示尚未检查，0 表示固定 catalog 单签名检查失败，1 表示通过。不会记录签名原文或修改 catalog。
- `count` 为该 kind 在当前进程累计调用次数，饱和于 Long.MAX_VALUE；每个 kind 至少间隔 5 秒才排队输出。它不是此次升级的独立次数。
- `dropped` 与原 music_follow 共用丢弃计数和容量 16 的单线程有界队列。落盘时间可能晚于 mono 对应的决策时间。

| kind | 含义 |
|---|---|
| 0 | 收到所选包变更后，首次观察到合格的新时戳，等待至少 150ms 后复核 |
| 1 | 第二次合格同版本观察完成；旧证明已撤销，准备只推进 lastUpdateTime |
| 2 | 所选包身份仍合格且更新时戳未变化，清除复核标记 |
| 3 | UID 与既有选择锚点不同，拒绝 |
| 4 | 固定 catalog 单签名检查失败，拒绝 |
| 5 | firstInstallTime 变化或 lastUpdateTime 回退，拒绝 |
| 6 | 包缺失、停用、PM 异常、缺少原锚点或责任不再当前，拒绝 |

kind 1 只表示身份锚点推进，不表示已找到会话、卡片已接收、QQ 供应者已绑定或已恢复播放。kind 1 的 expected_updated 仍为提交前旧值；observation 已在 invalidate 中推进。

离线导出：用固定 Python 运行 `export_music_identity.py <现有F10文件...>`，JSON 写到 stdout。导出器严格检查字段全集、重复键、整数范围、成功行身份与版本关系；异常行仅输出文件索引、行号、错误类型，不复制原文。无设备命令，无歌曲/歌词内容。输入按文件保留出处，不自动合并去重。

从已有 F10 收集链路取得原文件后直接使用此导出器；此候选没有修改 capture 或 offline exporter 的生产脚本，后续整合应保留这个独立导出入口。
