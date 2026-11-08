# 网易源端状态／进度接缝表

2026-11-08，接续工单10及 `7504338`。对象固定为 `com.netease.cloudmusic.iot` 6.2.81/6002081，APK SHA-256 `c8c533e19f4e3f0481bb19feaf1ce71f2f86a08ce715a49213955d3d9f394121`。

本表判断的是“是否足以生成严格播放快照”，不判断原播放器是否能播放。M 编号指向本切片 [METHOD-INDEX.md](METHOD-INDEX.md) 中的原方法摘录、完整签名、原文件行号和摘要。11个类从原APK的classes2.dex重新定点提取；已有10类与此前取证文件逐字节相同，补充的 `af.d` 接口直接绑定此次提取。共63个方法。表中的“不能”均限定于已见 Java/DEX 合同，不能替代对 native 内部实现的证明。

| 入口及证据 | 实际身份与观察边界 | 可成立的用途 | 不能作为可信采样的具体原因／所需补齐 |
| --- | --- | --- | --- |
| 播放意图 `j0.h0(IAudioInfo,IAudioInfo,ZI)`，M26；既有 bridge `begin` 补丁 | bridge 在入口创建歌词请求代次；原方法随后更新 `j0.c`、建 datasource、设置 nextMusicMeta，最后 `w.q→w.I`。源码中的 realStart 是日志，不是 native 确认 | 在命令开始时失效旧歌词请求；捕获本次意图的 songId、播放代次 | 不能证明 native 已切源或已停止旧实例。失败、延迟准备、同歌重播、预取兑现仍须独立 native 源实例确认。bridge 请求代次不能直接用作“已播放”证明 |
| `w.q / I / Q / T`，M48/39/40/41 | `Q` 可先更新 Java 当前 datasource；`T` 在播放器对象可复用时执行 `n0→reset`，并非每首歌新建 NCMAudioPlayer。`I` 随后 setDataSource、prepareAsync | 识别 Java 请求路径及复用对象的边界 | `NCMAudioPlayer` 对象引用仅标识播放器实例，不能区分该实例上的两次播放；不能因经过 reset 就推定旧 native 回调已排空 |
| `NCMAudioPlayer.setDataSource(IBaseDataSource)`，M11；native声明M18 | 先写 `mDataSource`，再 `_setDataSource(Object)`；没有返回源实例 token、状态或位置 | 最早在提交操作前登记“待切换”，使旧快照不再可用；保存本次请求的 immutable ticket | getter 首尾读到同一 Java datasource 也不能证明 native 中间未切换。必须在 native 接纳/提交源时绑定并返回独立 sourceInstance；失败保持未确认 |
| `setPreloadDataSource / setContentWithSourceCustom`，M12/10/17 | 前者以 flag=1 调后者；后者先写 `mPreloadDataSource`，再 `_setContentWithSourceCustom(Object,int)` | 登记预取候选，不把它当活动源；预取可以取消或被替换 | 三DEX直接调用扫描仅发现前者调用后者，未发现外部对 setPreloadDataSource 的直接调用，不能宣称它在当前播放链必然使用。动态/反射/native调用不在此排除范围。另有 M26 的 nextMusicMeta 路径，不能假定所有预取切换都经过该 setter。真正成为活动源的提交点必须由源端返回 token |
| native事件入口→第一层队列，M13/20/21 | native入口收到 weak player、what、arg1、arg2、obj；listener把四参数原样放入 Handler Message。没有显式播放/seek代次、源观察时间或观察序号 | 能保存已存在的原始参数；未来可转发**在 native 创建时已带身份**的不可变包 | 在 listener 入队时读取 Java current 仍太晚；旧源事件此时可能才到。Java加锁只能锁住 Java 字段，不能证明与 native 切源共用同一锁 |
| prepared：M21 `what=1/:cond_343` → M52/M42 → M33 | EventHandler 调 `af.d.a(player)`；`w.X` 不校验传入播放器与当前播放器相等，转发 `onPrepared()`。j0回调依据当前字段、焦点及 playWhenPrepared 决定 seek/start/pause | 原厂准备完成控制路径已接通；PREPARED 与 PLAYING 必须分开 | 回调没有数据源 token 或请求号；不能把无参 prepared 当作当前代次的确认。还可能触发内部 seek，不能只记录用户手动 seek |
| 原始状态：M21 `what=300/:cond_38b`；w状态 M44 → M32/36/37 → M25 | raw事件只把 arg1 写 `NCMAudioPlayer.mStatus`。另一路 w状态通知非主线程时以 `{int state, j0 owner}` 入队；随后 `j0.V` 才 snapshot 当前 IAudioInfo 并通知观察者 | 已核实 w层映射：5→PLAY、6→PAUSED、8→STOP，10/INT_MIN→BUFFERING；可作为未来映射核对依据 | 两路状态不可混同：未证明 native raw数值与w层枚举一致。`IAudioInfo.snapshot()`发生在原状态入队之后，不能补回源身份。既没有同次位置，也没有源时间/代次 |
| 周期位置：M21 `what=2000/:cond_a7` → M53 → M24/M31/M23/M28 | EventHandler把 arg1 作为位置 long，另一个 long固定0；`w$b.c(player,JJ)`再从**当前** `w.e`读取 musicInfoId/bitrate，读取 isPlaying/isBuffering，最后 D→j0.N。t0消息只存 arg1 | 证实位置送达/去重通路；能够指出 ID 的实际来源 | 进度上携带的 ID 是消费时补的，非 native 原子身份。N中的hash/码率检查不能区分同歌重播，也不能恢复已经丢失的代次；不能据有ID认定可信。暂停时这条分支也不提供连续可信采样 |
| seek命令：M50 → M09/M16；完成：M21 `what=4/:cond_2af` → M55/M43/M45/M51 → M34/M30 | 请求只传 int 目标位置，w会按试听偏移调整；准备中可能只保存j/k。完成回调只传 player，`w.b0`随后重新调用当前 getter，转发一个int。没有 seek请求号 | 在每次实际 seek请求前阻止旧观察继续使用；记录请求顺序及目标，但目标不是已达位置 | 两次快速seek、内部seek或切歌夹在中间时，完成事件无法归属；不能凭目标相等或getter接近目标确认。需要 native 在接受seek时记 seekGeneration，并在完成及之后快照回传 |
| 位置/状态 getter：M01/02/03/14/15/19；试听位置M46/50 | 位置和播放态分别调用native；datasource来自Java字段。NCMNativeAudioPlayer的另一个同步 getPlayState只锁一次读取并检查release，NCMAudioPlayer实际上直接调 `_getPlayState`。w层可能加试听起点，底层是stream位置 | 单独值可用于原播放器；可确定必须说明歌词位置的时间基准 | 两次getter不构成一份原子快照；Java synchronized/前后ID复核不能覆盖native内部切源。直接把stream位置交给全曲LRC还可能错位。必须一次性返回身份、state、position、速度及同一时间基准 |
| `getPlayedTime(J)` / `getPlayedTimeWithSpeed(J)`，M04/05 | Java把long参数转String再传native，返回int | 确认存在带参数的读取入口 | 参数不是已证明的播放/seek实例号，也不返回实际source身份、state、观察时间；不能用期待的ID传参后把返回值标为已确认 |
| stop/reset/release：M27/29/49/47/08/07 | 7504338在j0 stop/reset入口清理请求；NCMAudioPlayer.reset调用 `_reset` 后仅显式 `removeMessages(4)`。release调用native release，未在该方法建立本协议终态 | 清掉自己持有的请求、快照、未完成采样；不接受旧代次恢复 | 没有可见合同证明native旧prepared/status/position回调均已停止；移除当前队列的seek消息不等于排除将来晚到的事件。需native退役源token及未完成seek，旧包始终保留原token |
| track-change：M21 `what=1000/:cond_c1` → M54/M38/M35 | obj.toString解析为long，传onTrackChanged；w只把j置-1并转发，j0$b实现为空 | 识别存在track-change通知 | 未说明long是否歌曲ID、源实例还是别的值，且没有同次状态/位置/seek代次；不能把它升级成已验证token。当前上层还直接忽略该通知 |

## 两个具体竞态，而非抽象担忧

1. A 的位置事件已经生成、尚在队列；Java开始 B并更新datasource；旧事件出队后 `w$b.c`取到B的ID并与A的位置组合。即使前后读Java ID都为B，也无法排除该组合。此处给的是源码允许的时序，未声称已在车端复现。
2. seek1完成事件尚未交付，seek2已发出；无编号的完成事件经 `w.b0`读到当时的当前位置。事后递增seekGeneration只会给这次到达重新编号，不能证明它完成的是seek2。清队列也不能给native尚未入队的事件补身份。

因此本轮不新增 `Sampler`、默认 `EndpointProvider` 或宿主hook。可成立的源码增量限定为 [不可变源快照合同](java/com/netamade/lyrics/source/NeteasePlaybackSnapshot.java)，它保存已捕获数据并校验字段形状，不会把匿名getter变为可信数据。真正原子观察及身份来源仍按 [最小源端合同](SNAPSHOT-CONTRACT.md)交给播放器/native提供方。
