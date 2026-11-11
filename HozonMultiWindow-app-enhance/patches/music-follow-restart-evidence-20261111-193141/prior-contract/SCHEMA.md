# music_follow_missing v1

独立 F10 分类 `music_follow_missing`，不复用 `music_diag`/`lyric_health` 版本。实际消费者为本目录 `offline_missing_state_export.py`，只读显式指定的已有本地 F10 文件，结果以 JSON 输出到标准输出；最多32文件/40,000,000字节，单行8192字节。未知字段、重复字段、非法范围、非完整行及不合法恢复后缀均不导出，不回显原文。

固定字段顺序见导出器 FIELDS（Java writer 一一对应）。`v=1 reason=9` 表示本次扫描观察到 null；`follow_reason` 是现有 music_follow 本条最终原因，OEM 路径可能是冲突或直接使用，不能等同最终 reason9。

- `origin`：read_reconcile / permits_read / accepts_oem。
- `index`：从0开始，read 是去重 present 的状态阶段索引；OEM 是返回列表索引。`visited=index+1` 包含首个 null。read 未继续读取后缀状态，但原有 raw reconciliation 已执行；不能声称只接触了前缀 controller。
- `returned`：既有 getActiveSessions 返回列表大小；`present`：read 已构建去重列表大小，OEM 等于 returned；上限64。`playing_prefix` 仅表示 null 之前已读到的 PLAYING 数，不是最终 PLAYING 数，也不是同包 token 数。
- `package`：read 已缓存的 Watch 包名，验证合法且不超过255字符；非法/未读为 unknown。OEM 没有原有包名读取，固定 unknown。
- `local_pm_uid` / `local_pm_updated_ms`：Watch 构造时缓存的本地 PM app.uid / lastUpdateTime，绝非 session owner/user。OEM 为 -1。没有 Owner、token hash、PendingIntent、extras 或跨用户推断。
- `destroyed` / `replaced`：同次 read 的缓存布尔，0/1；到达 null 前 identity 已通过，因此本位置实际为0。OEM 未知为-1。它们不是销毁历史，也没有新增销毁时间戳。
- `scheduled_at_mono_ms` / `pending_at_mono_ms`：原 follower 字段值；0表示未设置，可能来自更早流程，不能当本次 query 开始/结束。
- `pid` / `mono_ms` / `selection` / `connection`：复用原 FollowDiagnostics writer 原本取得的 PID、日志调用时单调时钟及选择戳。mono 是原日志观察时间，不是 Binder 原子快照时间；没有新增时钟/API调用。没有墙钟、process-start 或 scan UUID，不保证跨PID复用/重建 follower 的全局唯一标识。
- `bridge_seen` / `suppressed` / `queue_dropped`：到达独立 writer 的累计次数/五秒抑制/拒绝或worker异常数，均为该进程内局部诊断；不是全部 null 次数。

诊断对象只保存 String 与 primitive，不保存 controller、token、Watch、Context、元数据或歌词。新增异步队列1 worker/16 waiting/AbortPolicy，按复用的原日志 mono_ms 至少5000ms采样间隔，全局限频，不因包名/选择变化绕过；这不是线程积压后实际磁盘落行的墙钟间隔保证。现有 FollowDiagnostics 自己的5秒 reason 限频与16槽队列仍先行，成功 music_follow sink 后才转交独立 writer。两级队列任何一层丢弃或既有 sink 抛错，独立行都可能缺失。此依赖用于严格避免新增 Android/PM/Binder/时钟 API；不承诺每个 origin 都保留、不承诺故障持续时一定写入。独立日志没有保留文件新预算，复用原有 F10 滚动预算。

无行不代表无故障；队列、抑制、轮转、进程死亡、I/O或部分导出都可缺证。真实正样本与实车恢复未验证，不能凭晚些网易 null 行追溯旧 reason9。
