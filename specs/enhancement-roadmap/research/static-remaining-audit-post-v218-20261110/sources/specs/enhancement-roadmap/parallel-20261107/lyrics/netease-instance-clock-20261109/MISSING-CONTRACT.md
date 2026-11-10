# 严格读取仍缺的最小合同

本轮没有可诚实实现的严格 AtomicReader。已有 NeteaseSnapshotSampler 继续作为有条件接收器；不新增总是成功的reader，不注册生产适配器，不改已发行经验歌词。

所需材料可以是播放器原生播放模块相应源码及头文件，或提供等价保证的正式 ABI/接口文档。仅补同一 APK/AEP、歌词文件或播放器标题截图不能补齐以下语义。

1. `NCMNativeAudioPlayer._setDataSource(Object)V` 对应的 `AndroidAudioPlayer::setDataSource(JNIEnv*,jobject,jobject)` / `CNCMAudioPlayer::SetDataSource(INCMSourceIO*)`：提供实际 native 接受/提交活动源的边界，将原 begin/wrap 捕获的不可变请求 ticket 关联到不可复用 sourceInstance。setDataSource 返回或prepared回调没有这一保证。
2. `CNCMAudioPlayer::doGaplessSource` / `doCrossFadeSource` / `SetContentWithSource`：说明预取到活动源的切换及取消路径，token和ticket如何携带。现有 getSourceId 是歌曲ID，不能复用。
3. 对 `GetState`、`GetPlayingTime`、活动源 identity、seek代次提供同一 native 锁/串行 owner 下的一次性不可变读取。返回 `{process, songId, playerInstance, sourceInstance, playbackGeneration, seekGeneration, observationSequence, observedElapsedMs, state, positionMs, playbackSpeed}`，reader 不接 expected 参数；不能把两次getter与Java锁组合成证明。
4. `Seek` / `doSourceSeekCompleted` 与 `_seekTo(I)V`：给出实际接受seek时的请求号/覆盖规则及原始完成身份；含准备中的内部 seek、两次快速 seek、切歌夹入、stop/reset 后迟到回调。目标位置或完成后当前getter不等于原请求确认。
5. 证明 observedElapsedMs 使用与 Android elapsedRealtime 相同的含休眠时钟基准；明确 stream/试听偏移到全曲LRC时间的换算在同次观察完成；native状态枚举与播放倍率有显式映射。暂停时仍须能取得有身份的有效观察。

实现可新增一个真正返回不可变快照的 native 接口，或从 native 事件创建处携带同等信息，但这两种都需要上述源端合同。当前61条 JNI 注册没有可直接使用的入口。本轮不新增一个只声明native方法却没有SO实现的伪候选。

合法的 user/UID/签名/session token选择、跨进程传输、桌面 EndpointProvider 仍是后续独立条件。现有回调诊断只观察原参数，不能替代这些条件或授予权限。
