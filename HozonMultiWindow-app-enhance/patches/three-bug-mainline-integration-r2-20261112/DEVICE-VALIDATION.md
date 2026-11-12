# 驻车验证与诊断回收

本文件是待执行清单，未证明本包已装车或功能通过。车1地址10.66.40.10:35555；只有核实新包最终检查通过、当前安全驻车后才启用，不先解除旧增强。

## 三项一起验

1. A播放→B播放→A播放，观察图标、歌名、播放状态、歌词是否跟随。记录实际播放器和时间，不靠应用前台推断播放。
2. 明确选吒友爱听一次，正常播放后由用户按原方式清理、重开并播放；不点卡片。观察能否自动恢复。重开后仅暂停或状态不完整时，等待可靠播放会话属于当前边界。
3. 网易云已有歌词后暂停，分别观察超过5、15、30秒；再恢复播放、拖动及切曲切源，确认停留画面与清除旧词。无完整歌词、只有匿名原车短词时不能承诺无限保留。

## 可回收材料

- 公共滚动日志：`/storage/emulated/0/Download/zq-log/Mutwindown/mutwindown-*.log`。
- 歌词独立保留事件：同根`lyrics/lyric-events-0.log`、`lyric-events-1.log`。
- 歌词健康：同根`lyrics/lyric-health-0.log`、`lyric-health-1.log`。
- 新music_diag固定阶段：manual_veto_retired、selected_recovery、native_pause_receipt、pause_document_retire、pause_display_invalidated。用process/selection/connection/flow及时间关联；新connection的ok仅说明恢复绑定存活，不代表已获得歌词或可见像素。
- music_follow记录全局跟随拒绝与首null定位。公共采集脚本本轮改为同时保存music_diag和music_follow的原始输出；不能只看控制台摘要判断完整日志是否存在。

本地使用固定Python调用`scripts/capture_music_monitor.py --adb <ADB绝对路径> --serial 10.66.40.10:35555 --out <全新本地目录> --samples 2 --interval 5`进行只读短采样。每个sample原始stdout/stderr和离线导出目录均保留。

若回收独立保留日志，`scripts/offline_music_export.py <lyric-events-0.log本地绝对路径> <lyric-events-1.log本地绝对路径> --out <全新目录>`须显式传事件文件，不能仅给lyrics目录后误以为已导出其全部内容。健康日志使用`scripts/export_lyric_health.py <已回收lyrics目录> --out <全新目录>`，具体参数沿该脚本帮助。

先确认新阶段真实行能落盘与导出，再做异常归因。日志缺行可能是限流、预算、I/O、轮转、进程退出或缺采集窗口，不能据此声称分支未执行；上报时保留原始文件与导出统计。
