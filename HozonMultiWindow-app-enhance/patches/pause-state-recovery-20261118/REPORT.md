# 暂停退休与恢复定点静态追踪

日期：2026-11-18。固定主线 `6d196e80d714affd10e558d8325ba451e59f86a5`。本目录只写有限输入快照、SHA 与报告；root 保持唯一生产/Git写者。

**结论：本轮没有找到新的、可从真实入口静态证明的业务缺陷；不制作 Java 修复候选或业务 diff。** 正常 Held 恢复、同曲缓存回投和进度时钟重置均存在完整可达链。已存在的同位置/真实暂停/新 Track 身份门禁不能据此放宽。两车故障的实际入口、事件顺序和画面仍未验证。

使用 `app-enhance`（含 SOP）及 `systematic-debugging`；工程无适用 AGENTS.md。工程规格与明确任务边界优先：不新增或运行单元测试，不编译/生成，不读设备、不使用 ADB/网络、不构建 APK/AEP、不生成媒体事件或合成日志。本轮没有重复新增 v10/stage58 诊断，也没有重复 ExternalLyrics.observe 的 current.closed 修复。

## 1. 真实入口及退休后的恢复

原厂布尔通知：`MediaStatusManager$5.smali:768–782` 的 `onPlayStateChanged(IZ)` 经 `SourceRuntime.allowOemMetadata(source)` 后调用 `McLyricEngine.onPlaybackState`。

1. `McLyricEngine.java:360–368` 捕获当前 Track 与收到事件时的 `positionNow()`，经 PendingState 入 MAIN。
2. `APPLY_STATE:82–115` 核 revision/Stamp/OEM路由，`refreshTrack()` 后仅应用原 Track 对象。新鲜暂停通知设置 `explicitPlayback`、`setPosition(..., false)`、原 receipt 的 Sample 与 `confirmedPause`。
3. `HistoricalLyricProvider.java:121–145` 读取被捕获样本。样本超过 5000ms 时，只有同 `last`、已 `documentSent`、PAUSED 才调用退休；`McLyricEngine:523–555` 再核 host/Track/ingress、同位置、真实暂停确认、15秒原租期及 timed 文档资格。
4. `McLyricEngine:514–519` 捕获独立 PausedDisplay，包括已有文档和 `documentPositionNow()`，关闭旧 Session、清活动 provider 字段。`HistoricalLyricProvider:134–139` 随即将 Run.session 置 null；`Run.close:268–275` 仍取消任务，因没有 Session 不会真实 disconnect 清 Held。
5. `retainedPause:591–602` 没有 5000ms/15000ms 的展示 TTL。`render:645–658` 的15秒租期处理只作用于活动 Session；Held 由 `displayDocument:604–608` 选取。
6. 同一真实 `onPlayStateChanged(source,true)` 到来时，`APPLY_STATE` 先失效 Held，`setPosition:429–435` 清暂停确认并恢复时钟，然后 `captureHistorical` 创建新的 PLAYING Sample，最后 render。
7. `ensureHistoricalProvider:701–708` 此时不再被 retainedPause 阻挡；退休 Run 已不 live。`start → Run.open:109–114 → connect` 获取当前 Track/ingress 的新 Session。`observe` 先送新 POSITION，再 `request:191–199` 命中仍在 provider 实例内的合法 cache 并提交 DOCUMENT；cache 未命中则沿既有有界请求路线。

这是恢复链存在的静态证明，不能证明车辆上一定收到了真实播放状态通知、cache 一定命中或网络一定返回。若只有 progress、没有播放状态/新 metadata，代码不会自行把 PAUSED 改成 PLAYING；该输入不具有状态身份，不能据此认定缺少自动恢复补丁。

## 2. 同曲 metadata、清除与回投

真实 metadata：`MediaStatusManager$5.onMediaInfoChanged` (`:236–254`) → `SourceRuntime.dispatchOemInfo` → `OemMetadataSnapshot.dispatchNative:70–95` 构造 Packet → MAIN `deliverNative:97–109` → 重放原通知 → 唯一 `onNativeIngress()` → OEM CardMediaInfo 更新 → `MediaManager.mediaInfoChanged:496–582` → `McLyricEngine.onMetadataChanged`/Holder刷新。

`onNativeIngress:173–177` 增加 ingress 并取消旧 Run 工作；`refreshTrack:371–397` 在内容不同 **或 ingress 不同** 时执行 clearTrack 并重建 Track。`Track.sameSong:27–31` 仅比较 source/id/title/artist/album/duration，不包括真实源端播放实例/seek代次；不能用 sameSong 跳过 ingress 或把旧文档改绑到新 Track。新 Track 仍可通过 provider 持有的同曲 cache 回投；cacheKey 包括上述曲目信息与 source/duration (`HistoricalLyricProvider:278–282`)，缓存不保存 Session/Track 对象。

真实 metadata 暂停的 Packet 先冻结通知字段；`acceptNativeMetadataPause:220–267` 只有原 host/Stamp、exact expectedIngress、同曲、精确 progress 与当前 PAUSED 均相符才建立新确认。它不跨新 Track 移交旧歌词。新 Track 尚未取得 timed 文档时无法退休，是已记录能力/身份边界；不能把 `38/ok` 等同于旧文档保持，也不能静态归因为两车故障。

实际移除：`MediaManager.removeMediaInfo:658–673` 先调用 `onMetadataRemoved`，再 `HashMap.remove`。`McLyricEngine:300–302` 对当前 source 清 Track 并 render。`clearTrack:400–420` 先清 native/provider/Held/Sample/确认、先置活动 session=null，之后才 `HISTORICAL.stop()`。旧 Run.close → Session.close 不能匹配已移除的 engine session，因而不会重入恢复旧词。末尾 render 不调用 refreshTrack，不能在 map 真删除前重新捕获旧 metadata。后续 progress/Holder bind 的 refreshTrack 看到空 map 时仍无 Track。

## 3. 时钟重置没有重复叠加 age

`onProgress` 的真实入口为 `MediaStatusManager$5.onProgressChanged:785–820` → `guardProgressTask`（捕获原 Track/ingress/收件时钟）→ OEM 原 lambda → `MediaManager.mediaProgressChanged:588–602` → `McLyricEngine.onProgress:335–357`。身份失配不运行旧 task；当前 task 在同步原 Runnable 范围内设置并 finally 清除 `historicalProgressReceiptMs`。

- `onProgress` 更新 engine 基准为 raw position 加真实排队 age（仅 PLAYING），同时 Sample 保存 raw position 与原 receipt。
- `HistoricalLyricProvider.send:165–178` 按 Sample 重算 `sample.position + (sendNow - sample.observed)`，`McLyricEngine.submit:480` 用该绝对值替换基准；它没有再把年龄累加到 engine 已经投影过的位置。
- `positionNow:422–427` 随后仅增加上次 `setPosition` 后的 elapsed。代数上等于 `sample.position + (later - sample.observed)`，DOCUMENT 与 POSITION 重投不会累计两次 age。
- 同一 Sample 的重复 poll 在 `observe:141` 直接返回，没有重复发送 POSITION/重戳 receipt。DOCUMENT 回投再次重置同一个绝对基准，不会产生额外时钟推进。
- PAUSED 从不增加 age；`setPosition(...,false)` 后位置冻结。历史 +500ms 只在 `documentPositionNow:711–716` 加到歌词取行位置，未写回播放进度。退休在旧历史 Session 仍存在时捕获此值；Held render 使用捕获的 held.positionMs，Session 置空不会丢掉 +500ms 或再加一次。
- 恢复 PLAYING 本应取消暂停确认、切回活动时钟并在新 Session 下重新取行。`clearTrack` 重置 progress/positionAt、native行基准等，旧时钟不能跨 Track 延续。

以上是代码和公式推导，没有执行合成样本或应用事件。

## 4. 已排除的新缺陷与既有保守合同

| 检查点 | 结论 |
| --- | --- |
| 正常合格暂停超过5/15秒后自动清 Held | 未发现这样的 timer；Held 无这两项 TTL，身份/位置/host 仍须有效。 |
| 退休 Run 的普通 close 误 disconnect Held | 已由 Run.session=null 解除；不重复修。显式拥有者 close 则应失效 Held。 |
| Held 令真实 resume 永远无法重新取词 | 显式 active=true 先清 Held，再建新 Sample/start；无此阻断。 |
| 同曲 cache 返回旧 Session 身份 | cache 仅存 LRC 字符串，接收者是当前新 Session/Track，身份门禁仍在。 |
| 重投 timed DOCUMENT 令进度重复叠加年龄 | 使用绝对 Sample投影并替换基准，没有叠加。 |
| 暂停后 final progress 修正导致保留被拒 | confirmedPause 与新 Sample 必须精确同位置，是 r2 独审和 11/15 STATIC-TRACE 已明确的保守合同；没有真实位置对，不能新增容差或假称新缺陷。 |
| prelude/未显示文档无法退休 | `providerDocumentPresented`、native遮挡、真实 rest资格属于原文档保留合同；没有取得/提交合格 timed 文档不能发明展示后继。 |
| native窗口30秒到期 | 原独立 native lease；可回退已合格 Held timed文档，不能把匿名窗口无限续期。 |
| metadata同曲仍清文档 | ingress表示新的匿名事件世代；sameSong 不等于同源播放实例，跨代搬词无身份依据。 |
| seek等待真实progress | onSeek 不把目标位置当完成事件；等待期间 metadata getter不能伪造新进度。未放宽。 |

## 5. 剩余必须由真实证据回答的点

两车复发时究竟为布尔暂停、metadata重建、外部公共会话还是UI隐藏/几何路径，当前无法静态断言。还不能确认：最后真实 progress 是否改变暂停确认位置；metadata是否完整/同世代；新Track是否cache命中/成功取得timed歌词；是否真实进入退休；恢复播放通知是否到达；Holder/selection/token是否变化；词是否实际提交和画面显示。

现有 v10/stage58 用于区分已知拒绝边界；本轮不重复新增诊断，也不拿旧日志缺行作业务证明。本结论仅为所列源码与宿主接线的有限静态追踪；不是功能通过、实车根因关闭或发布结论。

`INPUTS.json` 绑定有限输入路径、字节数、SHA-256与快照；`SOURCE-CHECK.json` 记录快照后重读一致性，防止并行主线变动被误当作本轮输入。无生产修改。
