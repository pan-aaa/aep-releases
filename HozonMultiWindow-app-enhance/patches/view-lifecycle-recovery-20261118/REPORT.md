# 歌词视图生命周期恢复定点静态核查

日期：2026-11-18。生产基线：`6d196e80d714affd10e558d8325ba451e59f86a5`。

## 结论与边界

在本报告列明的视图分离、旧 holder 回调、窗口/布局变化、隐藏 rest 和 seek 可达链中，**未确证新增的永久停帧、合法新输入到来后仍不能恢复的清词、或旧 holder 消费新会话内容的业务缺陷**。不提交候选 Java 或 diff；最小代码修订必要性当前为零。此结论只排除下述具体静态假设，不能关闭两车实际偶发故障，也不证明像素平滑或现场恢复已通过。

两车离线。仅阅读当前生产 Java 和真实宿主 smali，记录 SHA 并与指定基线逐字节比较；没有 ADB、设备、网络、播放控制、编译、完整出包、单元测试、合成媒体事件或合成日志。没有修改生产/Git/协调者工作日志。已合主线的 `ExternalLyrics.observe` closed 重建修订只作为现有输入，本轮不重复发现或改写。

直接审查 `SmallLyricView.java`、`LyricHost.java`、`sources/SourceCard.java`；为追踪恢复条件定点读取 `McLyricEngine`、`LyricFrame`、`ExternalLyrics.present/frameDrawn`、`HistoricalLyricProvider.Run`、`SourceRuntime`、`SelectionGuard` 和 `LyricHealth`，以及 `DockCardMediaHolder`、其 `$1/$2/$3/$4`、`MediaManager`、`MediaStatusManager`、`MediaStatusManager$5` 的相关真实方法。18 份输入见 `INPUT-SHA256.json`。本轮没有重新做 afterHostUpdate 入口计数或发行包一致性审计。

以下路径均相对工程 `E:/muwindown/HozonMultiWindow-app-enhance`。Java 路径前缀为 `target/java/com/hozonauto/netahome/dockcard/media/`；宿主 smali 前缀为 `target/decoded/smali_classes3/com/hozonauto/netahome/dockcard/media/`。

## 可达链与正常对照

### 1. cancelMotion、布局与清帧不会留下不可重新提交的视图状态

`SmallLyricView.cancelMotion`（126）取消过渡和延迟回调，但同时置 `geometryChanged=true` 并 `invalidate`。`LyricHost.present`（210–218）在实际边界变化时先 cancel/layout，随后在同次调用中 `setFrame`。`setFrame`（60–98）将 `geometryChanged` 纳入 `layoutChanged`，重建窗口并触发重绘；这一链不依赖新的歌词行或新的播放事件。

`SmallLyricView.onSizeChanged`（268–270）在正尺寸时 cancel/build，在零尺寸时 clear。`clear`（128–141）清除的是视图局部 `document/identity/index/playing`，并对旧 frame 调用 `stopMotion`，没有把仍合法的业务文档永久退休。恢复后 `LyricHost.onPreDraw`（307–311）调用 `McLyricEngine.render`（632–675），后者从当前会话/文档重新 `host.present -> setFrame`。此时 identity/document 已为空，`setFrame` 的 changed 为真，无法因“同一行、同一 epoch”跳过重建。

正常对照是几何未变化的同一合法帧：changed/corrected 都为假时可省略 invalidate；这条优化分支与 clear 后 identity/document 为空、或 cancelMotion 后 geometryChanged 为真的分支不同。未发现取消 Runnable 后没有任何重绘或重投入口的永久停帧链。

### 2. 窗口/宿主隐藏后的重投与数据失效相区分

`SmallLyricView.onWindowVisibilityChanged`（261–266）不可见时 clear，可见时 invalidate；本地 onDraw/run 还有 drawableNow 门槛（245–247、272）。实际根、empty UI 和 play panel 的门槛位于 `LyricHost.present`（127–133）；不合格时 restore/clear，合法后继续布局和 setFrame。根恢复绘制时的 pre-draw 仍调用 render，不需要 clear 自行复活历史 identity。

`SourceCard.clear`（35–50）没有给增强视图设置永久 hidden 标志。外部源恢复路径是 `SourceRuntime.render`（837–847）先 `beforeHostUpdate` 还原覆盖，再 `SourceCard.external`（60 起）恢复 empty/panel/metadata 等宿主状态，最后 `refreshExternal`。OEM 合法媒体路径在 `DockCardMediaHolder.updateMediaView`（2981–3000）将 empty 设 GONE、panel 设 VISIBLE，并在其返回分支重新 afterHostUpdate。`beforeHostUpdate -> restore`（McLyricEngine 133–135；LyricHost 265–273）也使宿主的新可见性决定不会被旧覆盖记录留住。

正常对照是宿主真实仍隐藏、空 UI、布局不足或外部播放时钟已无效：重投继续被拒绝。`ExternalLyrics.present`（346–373）仍要求 current Binding/Request/文档和合法播放时钟；这属于数据/宿主准入，不能仅凭清帧推断为视图恢复缺陷。

### 3. detach/reattach 先退休旧业务，再创建新宿主

根 detach 实际到 `LyricHost.onViewDetachedFromWindow`（314）再到 `McLyricEngine.release(target,true)`（722–725）。release 首先核 `host==target`，随后停止外部歌词、clearTrack、清空全局 host、dispose。dispose（294–304）移除旧 overlay 和监听、清 holder 弱引用，并给根添加一次性 Rebind（316–324）。根 reattach 时 Rebind 删除自己，再经 `McLyricEngine.bind(owner)` 创建新 LyricHost；新构造器注册 overlay/pre-draw/attach 监听（45–69）。

真实构造入口在 `DockCardMediaHolder.<init>`（124–202）：prepareCard/prepareHelper 建立当前租约，末尾 McLyricEngine.bind 和 SourceRuntime.bind。`SourceRuntime` 的持久 attach 监听在 reattach 时重新 attachCard（328–354），恢复真实卡片、观察者和显示；Rebind 的调用再次经过 holderLeaseCurrent。新 holder 已接管时，旧根上的 Rebind 会在 bind 的当前租约门槛（McLyricEngine 119；SourceRuntime 95–105）返回。旧 LyricHost 的迟到 detach 也因 release 的 target 比较无法释放新 host。

正常对照是同一仍属当前租约的 holder 重新 attach：允许建立新 host。跨 holder 或 desktop/card epoch 的旧对象则拒绝。未发现旧宿主可通过 Rebind 夺回当前会话的链。

### 4. 旧宿主回调与 seek 终态不能绕过当前归属

大小/媒体真实入口分别在 `DockCardMediaHolder.onMusicCardSizeChanged`（2414）和 updateMediaView（2832）先核 holderMediaReady/holderLeaseCurrent；旧 ContentObserver `$2/$3` 各捕获 ObserverLease，并在 onChange 首先核 observerLeaseCurrent。detach 释放注册并增加 observerEpoch；reattach 重新注册（SourceRuntime 193–229、333–354）。旧字体 `$1` 回调只持有并修改其旧 binding 子视图，不调用全局歌词准入或新 host。

`updateLyric` 本体没有单独的 holderLeaseCurrent，但本轮追到的真实调用 `MediaManager.lyricChanged`（473–490）在执行时读取单一当前 mMediaHolder；它不是携带旧 holder 的排队 lambda。Binder 歌词入口 `MediaStatusManager$5.onLyricChanged`（191–231）使用 queueNativeLyric。应用队列核 ingress、selection、5 秒年龄并核 track identity（McLyricEngine 50–75）；afterHostUpdate 最终 bind 也保留当前租约门槛。仅观察 updateLyric 局部少一条校验，不足以构成可达的旧 holder 污染新会话证据。

真实 seek `$4.onStartTrackingTouch/onStopTrackingTouch`（77–122）先核当前 holder，再到 beginSeekFor/finishSeekFor。前者捕获 cardLease/view/selection；后者核同 lease、同 view、同 holder、viewOriginCurrent 和 selection（SourceRuntime 890–921）。不匹配的旧 stop 被消费，不会取消一个新 lease 的 seek 或发出旧控制。正常 OEM stop 才返回到 MediaStatusManager.controlMediaPosition；该方法实际调 McLyricEngine.onSeek，后者失效旧 ingress、旧文档和过渡，等待后续真实 progress（305–315、335–355）。没有将 seek 目标伪装成新观察，也没有留下拒绝之后无法再次接受真实进度的锁死状态。

### 5. hidden-rest 的两条不同结果都可从状态机解释

已经成功退休到 `PausedDisplay` 的记录与视图局部状态分开保存（McLyricEngine 514–518、750–765）。`retainedPause`（591–601）核同 host/track/ingress、attached 和暂停证据，不要求当前视图仍持有 identity，也没有 root.isShown 门槛。短暂隐藏造成 view.clear 后，只要这些业务条件仍成立，重新显示的 render -> displayDocument -> host.present 会重投 held.document（604–607、652–671）。这是已成立保词记录的正常恢复对照。

另一条确实可达的拒绝链是：尚未退休的 timed rest 在隐藏时 clear；超过 5 秒后 HistoricalLyricProvider.Run.observe（121–139）尝试退休；`pauseDocumentAvailable`（578–582）没有 providerDocumentPresented/nativeWindow 时，需要 `host.retainsRestDocument`。后者明确要求 root/panel 可见且视图仍提交同 identity/rest（LyricHost 233–238；SmallLyricView 46–51），因此隐藏/已清帧拒绝，Run close 解除 Session 后清文档（HistoricalLyricProvider 268–274；McLyricEngine 491–495）。

这条链不作为新增缺陷：它与现有注释“已清除、隐藏、替换帧不能取得 rest 资格”一致；没有证明现场属于此链，也没有合同依据允许扩大保留。它亦非合法新输入后永久不能恢复：后续真实 onProgress 清 historicalAwaitProgress、setPosition/captureHistorical，产生新 sample.sequence，render 的 ensureHistoricalProvider 不再被旧 historicalAttempt 阻挡（McLyricEngine 335–355、693–708），可沿既有缓存/请求路径重建。没有真实新样本时继续空白是本轮保留的现场判断边界，不能通过伪造 observation 或放宽身份门槛来关闭。

## 为什么没有候选修订

上述每个“丢失局部帧/取消回调”点都有可达重投，或对应明确业务失效与等待真实新证据；当前租约/identity 的拒绝也都有同一 owner 正常路径作为对照。未找到需要修改 SmallLyricView/LyricHost/SourceCard 的最小根因。加入额外 timer、在 clear 中保留旧 identity、让旧 Rebind 跳过租约、或放宽 hidden-rest 资格，都会改变已有合同，不能作为没有现场证据时的修补。

仍需后续真实复发日志或事件区间判断：隐藏发生于暂停退休之前还是之后；同 holder reattach 还是新 holder 接管；root/window/empty/panel/geometry 是否恢复；当时 current track/selection/clock 是否仍合法；恢复后是否收到新 progress；提交与实际 draw 的对应关系。现有 frame 52–56 和 health 记录有预算/机会采样限制，缺行不等于没有事件。像素平滑继续需要真实画面，本报告不作推断。

## 交付与复核

`capture_inputs.py --capture` 首次写入 18 份直接输入的大小、SHA-256、基线 SHA 与基线相等标志；之后不覆盖 manifest。无参数运行只重核输入和 HEAD，并把 manifest/report/script 摘要写入 `VERIFY.json`。该脚本只做文件摘要和 git show 读取，未执行应用代码、测试、编译或生成。

阅读期全局 git status 曾因历史超长路径产生警告；后续限定本轮核心路径的 `git status --short --untracked-files=no` 返回空。最终固定输入逐字节对指定基线核对，以 `VERIFY.json` 的实际结果为准，不以全局历史工作区噪声替代生产保全证据。
