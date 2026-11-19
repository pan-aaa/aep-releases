# 暂停保词：定向静态根因核查

日期：2026-11-19。范围：metadata 暂停的 ingress/Track 重建、五秒关闭分支，以及原厂五秒 UI 定时器。当前结论为 **尚未证明可安全实施的新增业务缺陷**；故障继续开放。此报告不把诊断补丁、静态推理或旧版自然行为称为修复验收。

本轮承接 `patches/v225-pause-runtime-investigation-20261115/CHECKPOINT.md`，没有重扫既有 20 份原日志。当前生产源码已含长期 owner 的 stage58/version10 `pause_boundary`；本轮未再实现诊断，未改生产/Git，未操作设备/网络，未跑单测、模拟、合成事件/日志、APK 构建或编译。后续已只读绑定 root 新取回的车1真实日志，并取得具体暂停窗口结论，见 `RUNTIME-WINDOW.md`。19:05挂载快照为V223；该窗口不能据此验收当前静态候选。

## 1. 已证明的 metadata 行为及边界

1. `OemMetadataSnapshot.Packet` 在真实通知到达时冻结原 `at`、原 `Stamp`、Host、暂停状态和位置。`deliverNative` 先重放实际 OEM `onMediaInfoChanged`，回调通过入口后执行 `McLyricEngine.onNativeIngress`，令 ingress 增一并取消旧 Run 工作。
2. `refreshTrack` 在 metadata tuple 相同但 ingress 不同时仍 `clearTrack(7)`：旧 provider/native/Held、确认和旧 Track 都清除，新 Track 属于新 generation/ingress。随后 `acceptNativeMetadataPause` 验证实际写入的缓存 metadata、精确位置/PAUSED/newPlayState2、原 Host/Stamp 与预期 ingress，确认这个新 Track。`38/ok` 不等于暂停前旧文档一直保留。
3. `Track.sameSong` 只比较 source/id/title/artist/album/duration；它不携带源播放实例、原 ingress、seek 代次或当前 lease。仅用 `sameSong` 跳过 ingress 失效，或把旧 session/Held/文档 owner 挂到新 Track，不能证明是合法同一次暂停，违反现有身份保护。本轮不采用该改法。
4. 新 Track 可以在相同歌曲缓存键命中后，通过新的 Run/session 正常提交相同歌词文本；缓存内容复用和旧 provider 身份复活是两件事。当前缓存键含同一 source 和完整 metadata tuple；本轮未发现必须跨 Track 复活旧 owner 才能保词的静态依据。

关键位置：`OemMetadataSnapshot.java:97–109,171–178`；`MediaStatusManager$5.smali:244–254,641–662`；`McLyricEngine.java:173–176,221–265,371–419`；`LyricProtocol.java:18–31`；`HistoricalLyricProvider.java:109–113,191–200,279–307`。精确内容及 hash 见本目录 `STATIC-EXCERPTS.md`、`INPUTS.json`。

## 2. 排除的“metadata 原时钟回退”假说

待核假说是：原 callback 同步 `mediaInfoChanged→render`，用应用时刻建 Run.last，然后 `acceptNativeMetadataPause` 把 Sample 时刻换回原收件时刻，触发 observe cause8。

真实宿主 `commonbase/utils/ThreadUtils.smali:39–48` 中，无延时 `runOnMainThread(Runnable)` **无条件调用 Handler.post**，没有 main-thread inline 分支。`MediaStatusManager.mediaInfoChanged` 先创建 lambda、加 `guardLegacy`，再调用该方法；原 callback 中 `addMediaInfo` 只失效封面票据并 map.put，`OemCoverGuard.begin/work/notifyCurrent` 没有直接进入 engine render。异步封面 delivery 也只能在当前主线程回调返回后发生。

因此在这条 OEM metadata 主链里，`acceptNativeMetadataPause` 在当前调用栈内先执行：`refreshTrack` 先建新 Track，继而用原 receivedMs 建立确认样本，最后才 `render` 建 Run。排在队列里的 INVALIDATE 和 mediaInfoChanged 此时看到的是已经匹配的新 ingress。`refreshTrack` 本身不启动 Run，health.changed 也不 render。未找到假说要求的“较新应用时刻已经成为 Run.last，随后被改早”的可达顺序。本轮不删除 cause8、不重写原收到时钟，也不制造新鲜心跳。

此排除只覆盖上述实际主链；并未声明所有未来 callback 重入或新接线都不会产生时钟问题。

## 3. 原厂五秒定时器完整下游

`MediaStatusManager.mediaInfoChanged(IZ):760–788` 在 newSong 时安排 `canNewSongRunnable`，延迟 `0x1388`。其实际 lambda:670–683 调用 `MediaManager.setNewSongAudioSource(-1)`；该 wrapper:839–850 再调用 holder setter。

**setter 不能省略：** `DockCardMediaHolder.setNewSongAudioSource:2649–2721` 在旧 source 为 2/5/8、参数为 -1 且大卡时，会将原厂 lyricProgressBar、lyricView、ivSmallCover 置 GONE，并将 mediaCoverView 置 VISIBLE。因此“lambda 只有一个 setter，所以没有 UI 影响”的早期说法不成立。

但是当前增强歌词的消费者不是原厂 lyricView：`LyricHost` 从 `mDockCardItemMediaBinding.getRoot()` 取根，并 `root.getOverlay().add(SmallLyricView)`。它不是 lyricView、mediaCoverView、coverContainer 或 ivSmallCover 的子级。该 setter 不设置 root、play panel、empty、overlay 或 SmallLyricView 可见性，不调用 engine.clear/render，也不改变 metadata/Track/provider/Held。paired XML 中 cover 高度固定、play panel/progress 锚定根；增强大卡呈现本就强制 cover/coverContainer VISIBLE，同时将原厂 lyric/spinner 设 INVISIBLE。原厂 view 类也没有 visibility callback 回调 engine 或隐藏根的接线。

`LyricHost.onPreDraw` 会重新 render，原厂孩子 GONE 后的下次绘制会重新检查真正 root/panel/empty/几何资格，再重新提交 overlay。当前 `SmallLyricView.drawableNow` 只检查本地/窗口附着可见性；host 对真实根和 panel 的 `isShown` 检查独立存在，不能把原厂 lyricView 的 GONE 当成 overlay 的隐藏。

所以已证明此定时器可以隐藏原厂歌词，但尚未得到它在**当前增强 overlay 合格且 identity 不变时**清掉增强歌词的静态链。不能删除原厂五秒业务或给该 setter 增加无证据保活。实际像素/尺寸仍须真实现场确认。

## 4. 真正五秒边界与可保留的合法暂停

原厂布尔暂停 `onPlayStateChanged→onPlaybackState` 不增加 ingress。没有同时切歌、seek、Host/Stamp/ingress 变化且真实暂停样本合法时，APPLY_STATE 保留当前文档，只把 playing 置 false、记录原收到时钟、建立 confirmedPause；SmallLyricView.active=false 取消动画而保留 document/index。

Run 每秒检查上次真实 Sample；严格超过 5000ms 才进入旧样本分支。只有同一个 last、已 documentSent、PAUSED 时才进入 retirement。成功 retirement 把同一 timed 文档转入独立 PausedDisplay，关闭活动 session，Run.session 置 null；随后的普通 Run.close 不会再 disconnect 这个 Held owner。Held 无五秒或十五秒 TTL，仍必须满足同 Host/Track/ingress/Stamp、精确位置、真实暂停确认、无 seek 等资格。当前十五秒活动 lease 分支只处理活动 session，成功转存后 session 为 null。

这说明当前代码在上述完整资格下有静态保词路径，并非“所有暂停五秒后必清”。但尚无真实故障窗口证明用户消失时这些资格全部成立，因此不能把边界拒绝本身认定为错误。

stage58 已覆盖 observe phase1 的首个不合格样本、phase2 的非原last/无documentSent/非PAUSED，以及 phase3 的原 retirement 0/1..17。`39/refused` 原有过滤并不穷尽这些出口；旧 38/39/40 都为0的证据不足以锁定原因。

## 5. 仍缺的最小因果证据

- 先绑定真实安装版本/hash、process、路线与故障时间。root 已确认车1目前挂载 V223，不能把当前源码的 stage58 存在推定到该进程。
- 在同一暂停窗口中确定入口是 bool state、真实 metadata 还是外部 session；若 metadata 同到，是否发生 track/ingress/document 更换，以及新的文档是否提交/呈现。
- 第一处五秒退出属于 phase1/2/3哪一组；V223 若缺 stage58，须只用实际已有 route/health/repair/frame 数据缩小范围，不能补造缺失行。
- 若拒绝涉及确认位置与最后 progress，不同位置究竟来自真实 seek 还是正常尾部 progress 修正，目前缺同一 source 事实。不能先加容差或用 getter重确认。
- 若39成功，须关联随后同一 document 新 frame 的 HOST/SUBMIT/DRAW 与第一处 clear；旧 frame 的 closed 在 owner 从 session 转 Held 时是预期行为，单独一行不能证明丢词。

本轮已经排除了两个具体的过早根因推断，修正了原厂五秒 setter 的下游描述。它仍是定向静态调查结果，不是业务修复；当前没有 per-method candidate，因此没有对新修复进行编译或 ABI 验证。后续最小改动门槛见 `REPAIR-DESIGN.md`。

## 6. 本轮新增真实窗口结论

新取回两卷真实日志（共18,101,527 bytes）中选中了2026-11-19 18:20:00暂停、18:44:55恢复窗口，身份为process2794-36421452530796/外部io.neta.music/sel2/conn10/flow15/req16/doc12。暂停后1261ms第一处HOST hidden同时有health `sleep/window/root_hidden`，仍`document=external last_clear=none`；24分56.666秒后同doc12在原position171711、原row35、仍speed0时重新SUBMIT/DRAW，样本age1496811ms。18:45:07.631的最终closed跟随恢复播放后的metadata_changed/clear边界。

该具体窗口支持“外部暂停文档保留，宿主休眠时隐藏，恢复后原文档重现”，不支持“五秒清除”的因果推断。全部选中观测都有原文行号；health解析114行、reject/truncated/over-budget均0。它不经过OEM历史退休，当前stage58实际行数仍0。详见 `RUNTIME-WINDOW.md`、`RUNTIME-WINDOW.json`、`RUNTIME-INPUTS.json`。新增业务修复仍未证明，不创建无证据候选。
