# 卡片内歌词可用性检查点

2026-11-08，北京时间；初次落盘时生产未改，后续状态见以下增量。

## 后续实际进展

- 协调已在1540续验与后置检查结束后明确解锁SmallLyricView、必要诊断及生成物/发行元数据。
- 原生网易同窗取证已落 `netease-controlled/`：实际出现request_matched及host_present，两个有效画面卡内空白；也存在host_no_document空档。定位SmallLyricView在Overlay内错误使用自身isShown而提前结束绘制；平台依据和范围见ROOT-CAUSE.md。
- 两Java候选真实编译、D8、平台ABI及隔离smali汇编通过；已合主工程并统一预留V2.0.9，62生成类受控重新生成通过。production-verification.json确认相对1540仅2Java、2生成类、2发行元数据变化，14534其余生产文件保持。scripts未改，尚未启动新完整构建。
- 原生切回短审已交付，未发现sources选择态卡住网易/QQ的确证；没有为此更改sources。

## 已经核实

1. 车1运行中的桌面 APK 是1540 V2.0.8：系统路径、PID7842命名空间及映射 inode 的字节摘要均为 `031058233bef1979f1464cce3d05a3d1798d209c50ace45b6b05a220e907159e`。不能把无歌词解释为仍运行旧版本。
2. 16:36有效截图中的卡片选择汽水，并显示“媒体服务拒绝连接”。`BrowserSession.onConnectionFailed` 关闭连接并发布空 metadata/state；`SourceRuntime` 仍保留所选外部源。此状态下媒体信息不可用与歌词接口缺失是两层问题。
3. 当前增强 `McLyricEngine.render/refreshTrack` 在 externalSelected 为真时清空歌词并退出，日志 `external_route` 与该分支一致。`SourceCard.external` 只渲染媒体快照，隐藏原歌词控件。因而该汽水状态没有卡片供词通路；这不能解释另一次原生网易无词。
4. 16:40窗口证据确认独立 `APPLICATION_OVERLAY` 属于 `com.fenghuolun.audio.player`，UID10083，frame `[192,312][898,980]`。桌面是另一 `BASE_APPLICATION`，frame `[6,6][588,1080]`。`LyricHost` 使用卡片 binding.root 的 ViewOverlay；不把风火轮独立窗误改成卡片越界问题。不将16:40窗口位置或16:38媒体状态反写为16:36现场状态。
5. 原生经验供词已经接入生产，但 `HistoricalLyricsClient.eligible` 还要求非空曲目 ID、标题、歌手及合法时长；provider 又要求近期真实捕获的播放样本。16:38网易 MediaSession 的歌手为空，只能作为该会话快照的事实，不能直接当成桌面 OEM CardMediaInfo 的值。
6. 同成品续验于16:44:09结束：`.work/reverify-20261108T163443-da7p36nl/entry-result.json` 的 finalVerificationExitCode、exitCode 均为0，postFreezeError 为null，runtimeVerified 为false；原失败入口1保留。此结果证明离线核验通过，不证明车端歌词可见。

## 下一步

沿原生选中源、CardMediaInfo、进度/播放回调、provider准入、请求、document接收、host present追踪。先读取现存方法及同时间证据；若不足，仅准备固定原因码的最小诊断候选，不靠取消身份/几何门禁猜修。＋音源管理继续后置。当前生产冻结未自行解除，未启动第二次构建或续验。

实车原始证据统一位于 `specs/enhancement-roadmap/parallel-20261107/verification/car1-imported-parked-20261108/`。独立线独占设备，本线未连接、点击、控播放、关闭浮窗、重启或安装。

## 转弯分支的当前边界

另一个问题“分支路径能正常执行吗”对应工单13：静态 LCA 路径条件可达，实际转弯仍缺订阅、属性事件、当时显示门控、切卡及消费者证据。完整 APK 核验或歌词链路结论不替代该运行闭环。见 `specs/enhancement-roadmap/research/14-turn-blindspot-paths.md`。
