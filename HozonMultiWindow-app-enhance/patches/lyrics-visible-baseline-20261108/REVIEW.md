# 最小歌词绘制修复的主线复核

固定点：`92b6767`。生产范围仅两个Java、两个由权威源受控生成的smali、两份发行元数据；候选与证据只在本目录。执行 `git diff 92b6767 -- target/java target/decoded metadata` 时应从工程根目录使用对应完整路径。本记录是主线双轴复核，独立线结论另存，不混称已完成独立审查。

## Standards（规范）

0项阻塞。原生成工具、历史快照、允许清单检查和最终APK核验流程保持；两处原isShown换为同一私有drawableNow，不覆盖OEM宿主。真实Java/D8/平台成员ABI及隔离smali汇编通过，主工程62生成类重新生成通过。1540冻结输入14540项中仅6项变化，其他14534项摘要保持。SmallLyricView源文件换行规范为LF，代码含义差异按本目录单独diff审阅；其他源码未格式化。

窗口可见、View自身可见与附着条件均保留；真正的卡片root可见、empty/panel和区域限制继续由LyricHost检查。清空和detach移除回调、旧文字清理均未改。view_draw复用固定5秒限频/计数饱和，不含正文或身份字段，不新增持久日志通道。

## Spec（规格）

0项本次增量阻塞。当前目标是卡片内可见歌词，本修复解决Overlay内错误父链判断的绘制退出；未新增跨卡片窗口。供词策略、生命周期、空词回退、卡片测量、采集通道和车辆逻辑保持。

原经验接线已存在：网易由HistoricalLyricsClient搜歌后取完整LRC，经HistoricalLyricProvider和McLyricEngine定位当前行；QQ由原MediaStatusManager$5.onLyricChanged经queueNativeLyric进入原生窗口路径。文档明确QQ缓存破译已经被AIDL直采取代，未将该私有缓存路径引入本轮。此次原生网易实证有request_matched和host_present，QQ当前版本未完成同窗口运行验收。

仍未验证：新V2.0.9最终APK/AEP、ART运行、真实onDraw及卡内像素、持续供词与大小卡/暂停/切换场景。`host_no_document`存在多个可能分支，本修复不声称消灭全部空档；第三方完整歌词、＋管理、严格源身份、盲区实际告警仍分别保留。
