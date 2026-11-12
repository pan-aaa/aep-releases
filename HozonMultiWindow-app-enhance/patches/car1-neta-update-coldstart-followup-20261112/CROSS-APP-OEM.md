# 独立网易云应用 ↔ 吒友：单独的跟随问题

用户已明确：切换网易是打开独立 `com.netease.cloudmusic.iot` 应用，之后切回 `io.neta.music`；并非吒友内切频道。此事实作为分析前提。以下窗口全部是 2026-11-12、UTC+8。升级锚点问题不能吞并这条跨 app/OEM 路由。

## F10 已证实的断点

保留两份 F10 源文件前缀的483行中，22:02以后378行：STATE_MISSING147、NO_PLAYING205、CONFIRMING17、NOT_JOINED8、IDENTITY1；没有 PUBLIC_BOUND12、OEM_BOUND13 或其它OEM接受记录。无日志证明发生过成功切源提交；同时无日志不能直接证明 OEM 没实现或回调从未发生。

| 可见窗口 | 事实与不能跨越的推断 |
|---|---|
| 22:02–22:16 | 频繁 STATE_MISSING，null_uid10028/null_known0；全局公共会话扫描在状态可读门槛拒绝 |
| 22:16–22:28 | 主要 NO_PLAYING；22:28:23.218 CONFIRMING，source=-2001，sessions2/playing1/tokens1 |
| 22:36:10、22:37:23、22:40:01、22:44:40、22:49:15、22:51:56 | 同一负数源重复 CONFIRMING，selection12/connection39保持，没有 PUBLIC_BOUND |
| **22:53:52.791、22:53:59.637** | **STATE_MISSING，sessions3/已扫描playing1，null_index2/null_uid10028**；PM UID表确认10028是独立网易云应用。这是可定位到网易的公共扫描实际拒绝点 |
| **22:54:04.924–22:54:47.016** | 8行 NOT_JOINED，sessions3/playing1/tokens1/source0；公共扫描已达到单PLAYING/单同包token，但未满足已加入的外部catalog源条件。该版本未记所选候选包/UID，不能把这8行唯一命名为网易 |
| **22:54:51.561** | CONFIRMING source=-2001回来；selection12/connection39仍不变，之后22:57至23:19仍反复NO_PLAYING/CONFIRMING，无接受行 |

原始行371–465和后续尾部见 inputs/car1/f10-music-follow.txt；全部行与分桶见 analysis/f10-rows.json、f10-summary.json。-2001 是进程内动态 handle；缺该进程实际目录/偏好映射，不能仅凭时间把它硬映射为 io.neta.music。NO_PLAYING 的205行及 reason9中的playing计数都不能被改写为整车“没有播放”；reason9只代表扫描到首个不可读state时的部分计数。

独立网易是原厂 id8 路径，非已加入的外部 app catalog 路径。公共会话 NOT_JOINED 不能替代真实 OEM source 通知。不得为追随它而跳过 null state、放宽 NOT_JOINED、把公共session等同原厂路由。SelectedObservationOwner 的 identity 拒绝也不会直接停止独立全局 Follower。

## 实际 OEM 调用链已经读回

先从 original.apk 直接读回：MediaStatusManager.bindAudioServer 绑定 `of.mediaserver.hz/of.mediaserver.hz.service.MediaService`；$2.onServiceConnected 获得 IAudioSourceInfoInterface 并 of_registerAudioSourceCCIIListener 注册 $5（$5 是 IAudioSourceInfoCallbackInterface.Stub）。

原厂 source 链：$5.onMediaSourceChanged → main thread → SoundIconViewHelper.setCurrentSource → 仅已在 iconList 的源移到首位/showIconView → OnAudioSourceSelect.onPageSelect(source,source) → Holder lambda$new$0 → MediaManager.setCurrentMode、缓存/空CardMediaInfo、updateMediaView。from==to 时 pauseAndPlaySource 直接返回，不会因自动通知重启播放器。

原厂 metadata 链：$5.onMediaInfoChanged(HzMediaInfo) 从完整信息读 source 和 playstate，更新源缓存 → MediaStatusManager.mediaInfoChanged(main) → MediaManager.mediaInfoChanged → live Holder.updateMediaView。Holder还有第二条自动路径：异源且未播放则返回，异源正在播放则 showCurIcon/setCurrentMode。**原厂独立 onPlayStateChanged(int,boolean) 是空方法**，不能宣称此回调单独驱动卡片。

原厂关键行：bytecode/original/.../MediaStatusManager.smali 521、647、760；$2.smali 38；$5.smali 46、260、747、765；voiceanim/SoundIconViewHelper.smali 1084、1177；bytecode/original-extra/.../DockCardMediaHolder.smali 140、2333、2792、2860。

追加从同一实际 V221 APK 读回33个 OEM/宿主类（bytecode/read-v221-oem.receipt.json）。实际 V221 `$5.smali` **onMediaSourceChanged 793行起、803行调用 SourceRuntime.onOemSourceChanged(controller,sink,id)**，旧 lambda 内50行另有 allowOemSource；metadata入口243行起，251行先 dispatchOemInfo，260行再 allowOemInfo。MediaManager.smali510行还有 allowOemMetadata。说明“实际V221没有接入原厂通知”不成立。

## OEM 侧目前能定位到哪里

V221 SourceRuntime.onOemSourceChanged 已接线，并进入 pendingOem→deliverPendingOem。交付要通过 freshness/root、followerActive、catalog id及joined、latestOem、acceptsOem、followOem，然后才记 OEM_BOUND 并请求 metadata snapshot。acceptsOem 对外部源当前被选中时要求公共事实可读，任一已知 PLAYING 会引发OEM_CONFLICT；OEM→OEM保留原厂直接路径。

现有F10只证明公共扫描在网易 null state 和随后 NOT_JOINED 处拒绝，没有 OEM_BOUND。缺少入口到投递的成对标识，**无法将OEM实际运行断点进一步唯一定位为 Binder未收到、pending过期、follower/租约不当前、joined失败或acceptsOem拒绝**。public-media-logcat.txt只有91字节头，不能作为真实OEM回调记录。此处保留未闭环结论，不把 NOT_JOINED8行硬说成同一OEM通知的拒绝。

最小后续诊断只需：

1. OEM Binder入口和投递各记一个关联序号、id、mono/pid、explicit/selection/connection、root/holder/follower/current/joined布尔位；每个拒绝分支记固定数字原因。沿 actual V221 `$5.onMediaSourceChanged`→onOemSourceChanged→deliverPendingOem 验证是否真正到达、在哪里退回，不记录歌曲字段。
2. acceptsOem输出同次决策的 reason、sessions、playing、externalSelected；与通知序号绑定。继续保持原厂与全局冲突合同。
3. NOT_JOINED输出同次候选 uid/已知source、catalogHit/external/joined；用已有UID表可命名网易，不靠 source0 猜包名。固定数字且异步有界限流。
4. 对已接受OEM通知，仅记 HzMediaInfo source/playstate/seq及 allowOemInfo/allowOemMetadata/Holder租约接收或拒绝，核对通知→元数据→Holder。若入口始终没有到达，再检查 MediaService 绑定/注册/断连和上游源报告；不要先改放行策略。

以上仅为下一轮最小取证边界，本候选没有实施这些OEM诊断，也没有改变原厂合同。当前合法更新时间候选只新增 music_identity，用于另一个已明确的包变化恢复缺口。
