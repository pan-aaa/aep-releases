网易 active + null 状态的静态溯源报告（2026-11-19）

本轮没有生成桌面修复候选。真实网易 6.2.81 基线 APK 存在已证实的状态发布空档：先激活 MediaSession，再注册不回放状态的观察者；后续带空 IAudioInfo 的回调也不会触发状态发布。这可以解释 active=true 与 state=null 同时出现，但仍不足以唯一确定 19:05 现场的触发路径。静态溯源完成，运行时根因与实车验收尚未闭环。

固定输入与现场事实

| 输入 | 大小 | SHA256 |
|---|---:|---|
| 实际在用 com.netease.cloudmusic.iot 6.2.81 / 6002081 APK | 74,347,825 | c8c533e19f4e3f0481bb19feaf1ce71f2f86a08ce715a49213955d3d9f394121 |
| 实际挂载 V223 桌面对应本地 APK | 207,398,918 | 9352c2815f85b91486dd1335511227e11c1056df12e31eeb6ac457d79f9f0481 |
| 2026-11-19 19:05 媒体会话快照 | 8,596 | d8ddf55062fd1a886a2246015065cb86897c0629b54ece718876ef210e55c894 |

SOURCE-APKS.json 记录网易远端拉取前后 APK 哈希与路径一致。LIVE-SNAPSHOT.json 记录观察时刻 2026-11-19T19:05:21.582379+08:00，桌面挂载路径 /system/priv-app/HozonMultiWindow/HozonMultiWindow.apk；其远端哈希与 out/multiwindow-05.33.33-20261113-034027526.apk 一致。aep.json 是该本地 APK 的映射记录。当前 target/java 源码属于后续静态修订，不作为 V223 运行时行为证据。

该快照中的网易 SessionTag 为 ownerPid=16528、ownerUid=10028、userId=0，active=true、flags=3、ratingType=1、controllers=2、state=null、metadata=null。同次快照 cn.manstep.phonemirrorBox 的 user0 会话发布 state=3（PLAYING），io.neta.music 的 user0 会话发布 state=0。这里的 state=null 是 PlaybackState 对象缺失，不能替换成状态常量 NONE=0，也不能推导已暂停或停止。快照中的 PLAYING 是对外发布状态，未据此声称声音实际来自哪个应用。

真实源码调用链

1. classes2.dex 的 Lvc/g; 是实际会话所有者，日志名 MediaSessionManager_*。C(Context) 在 smali2/vc/g.smali:4605..4618 创建精确 MediaSessionCompat 对象并存入静态字段 c，标签 SessionTag；4821 调用 setActive(true)，4834 才注册 vc/g$f。C 全方法没有初始状态查询或 setPlaybackState。MediaSessionInitTask.init:126 直接调用 C。其 includeProcess 返回整数 1；本轮不把未解析的常量直接命名为某个进程，也未完整证明启动调度器如何处理所有任务构造/装配。

2. 注册链已解析到具体实现：C → ti/h.c → lazy ti/k.b → AudioAgent.addStateObserver → getAudioService → lazy AudioAgent$c.b 新建 wi/j0 → wi/j0.E。wi/j0 是 DEX 中实际 wi/u 实现；E:1485 只做非空检查和 CopyOnWriteArrayList.add，没有当前状态回放、初始查询或投递。

3. wi/j0.V(PlayState):2660 从其当前音频字段 c 创建快照；字段为空时传入的 IAudioInfo 就是 null。主线程依次调用两个观察者方法；非主线程通过 wi/d0 保存这三个参数、run:60 原样调用 wi/j0.a0，再发送同样两个回调。异步包装没有补查，也没有补造音频信息。

4. vc/g$f.onPlayStateChanged:155 只委托 mi/c.i，后者对非空 PlayState 直接返回。WithAudioInfo:167 会记录并缓存 PlayState，但358 的空音频分支跳到527返回，跳过382的 vc/g.X → W。也就是说，即使内部有 PlayState，只收到空音频回调仍不足以对外发布。

5. 真实发布器 vc/g.W(PlayState,IAudioInfo,Boolean):3424 存在。它构造 PlaybackStateCompat，并在3636调用 setPlaybackState。枚举映射 BUFFERING→6、PREPARED→8、PLAY→3、PAUSED→2、STOP→1；其它分支只有真正执行 W 才会发布0。W 自身先发布状态，再在3767按空音频决定是否继续处理元数据；阻断发生在观察者调用方。W 捕获 IllegalStateException/Throwable 后日志记录，没有重试，现场是否发生异常未知。W 未设置 actions，不据此认定空状态根因。

6. onPause 在源内部已经 PAUSED 时可显式重发 PAUSED；onClearPlaylist 也显式调用 W(PAUSED,null)。updateMusicInfoState 在缓存 n==null 时只发布/复用元数据；缓存 PLAY 且 h==null 的路径仍被上述观察者拦下。这些真实发布路径排除了“源码从不发布状态”的说法，也说明不能用假造 NONE 代替条件分析。

SDK30 的继承与对象边界

实际车机 SDK30，MediaSessionCompat 构造选择 Api29，继承 Api29→Api28→Api22→Api21。Api29 创建 framework MediaSession(Context,String,Bundle)，Api28 处理控制器身份，Api22 处理评分。Api21 构造没有状态种子，setActive 只委托 framework setActive；setPlaybackState 则在被调用时转换并委托 framework setPlaybackState。不能把其它兼容版本或继承方法想象成自动补发状态。本轮未检查该车机 framework 服务端实现，结论限定为 APK 中的调用与兼容层。

全量 3 DEX 指令引用扫描覆盖 26,102 类、173,470 方法、2,206,463 指令。Lvc/g; 的会话字段 c 在基线 DEX 只见 C 写入；d() 的可见调用方是 vc/g$b.onCommand，实际会话参数随后进入 yc/p；F/q 也进入同一个分发器。yc/p.a 用直接字符串分支与 new-instance 选处理器。本轮逐一检查31个 yc/a 具体子类的 b(MediaSessionCompat,String,Bundle)：26个在任何分支前仅非空检查便覆盖参数；g0/i/m/s0/y 五个在原参数仍存活时只调用 sendSessionEvent，没有把会话保存到字段、包装成 Object 转交、反射或 JNI 参数。实际 Intrinsics.checkNotNullParameter 对非空对象直接返回。SESSION-PARAMETER-REVIEW.json 给出每个方法与行号；广义别名诊断 session-parameter-flow.txt 只作复核辅助，不当作完备数据流分析器。

以上排除了已追踪业务对象流中的隐藏发布/释放委托，不等于证明运行时绝无其它路径。基线 APK 的 Application 走 PatchApplication/Tinker，存在 loadDex 路径与本地库；未读取运行时热修复目录、实际已加载代码或 JNI 行为。泛型反射在 APK 其它部分存在，不能用一次字符串未命中作全局不存在的证明。通用 compat 库支持 null setter 也不能证明业务代码实际调用过 null setter。

启动、服务与退出的区分

PlayService.onCreate/onDestroy 只增删其自己的音频监听器。onStartCommand 处理通知、trigger_play 与启动业务；所读方法没有会话创建/初始状态发布/释放。Manifest 的 stopWithTask=true 不能独立证明用户关界面时整个进程或会话消失。

AutomotiveService.onCreate 在 owner 已初始化时取 g.B() 并 setSessionToken，否则由 onMediaSessionCreated 回调设置同一 token。它是同一会话的浏览入口，不是新鲜的独立播放事实；其 onDestroy 清除弱引用，未在所读路径释放 owner。

实际 IotPlayControlProcessor 即 xc/g。b(String,Map) 的 exit 分支调用 d(false)，exitActivity 调用 d(true)；d:307 先发送 FINISH_ACTIVITY，只有 false 路径在349执行 killProcess(myPid)。因此关闭 Activity 与退出进程是不同路径。未证明现场点击的具体按钮最终进入哪个命令，也未把所有关闭动作统一解释成 release。DEX 中未见业务 setActive(false)/release 以及 AudioAgent.destroy 的普通直接调用，不外推到动态代码。

实际 V223 桌面与 OEM 接线

实际挂载 APK 的三 DEX 扫描覆盖11,303类、73,415方法、934,970指令。其 PlaybackSourceFollower.read 在读取 getPlaybackState 后遇空值直接返回 reason=9（STATE_MISSING），之后才有 PLAYING 与候选数量门槛。此次没有放宽该门槛。

MediaStatusManager$5.onMediaInfoChanged:251 已首先调用 SourceRuntime.dispatchOemInfo；未被分流消费时继续 allowOemInfo。onPlayStateChanged:816 先做 allowOemMetadata，然后只交给歌词状态处理。SourceRuntime.deliverPendingOem 已检查时效、显式选择代次、目录根、来源资格与 latestOem，再调用 acceptsOem，成功后 followOem 并请求 OemMetadataSnapshot。故未找到“桌面漏接了现存 OEM 信息回调”的证据。

MediaStatusManager 连接 OEM 服务后已有 getMediaInfo(0,currentSource) 读取，并转入同一 onMediaInfoChanged。实际 HzMediaInfo 有 packageName、sourceType、playState、newPlayState、id/title 与 extra Bundle，但声明中没有显式 MediaSession.Token、UID、会话代次或生产端时间戳；extra 的现场内容与服务端新鲜度语义未被证明。AIDL 的 getMediaSourceState(II) 返回整数，也没有给出同 token 的 PlaybackState 刷新承诺。不能把这类 OEM 缓存/来源字段当成同会话完整状态，亦不能证明它能纠正全局冲突。

V223 acceptsOem:1831 会读完整活动会话列表，保留缺失/异常原因，并累计已知 state=3。发现任何已知 PLAYING 就拒绝并保持冲突；此前冲突也不能靠缺失状态解除。19:05 快照的 manstep PLAYING 因此不能被网易缺失状态或 OEM 包名覆盖。当前源码的后续修订同样不作为本次 V223 实车验证依据。

证据等级、缺口与交付边界

| 事项 | 本轮结论 |
|---|---|
| active=true 与 state=null 的同时观测 | 固定现场快照已证实 |
| 激活无初始发布、注册不回放、空音频跳过发布 | 固定网易基线 APK 已证实 |
| 19:05 正好由上述哪条路径造成 | 候选解释，尚未证实 |
| 桌面缺少安全的现有接线 | 未找到证据；不生成候选 |
| V223 修复/实车验收 | 未执行、未宣称通过 |
| 11/18 的每个历史事件属于当前同一 token | 未建立，不回填、不映射 |

要闭合运行时因果，仍缺同一会话的创建/激活时序、观察者实际收到的 PlayState 与 audioInfo 是否为空、W 成功/异常日志、加载热修复身份及每个历史事件的 token/user/UID 对应证据。单次快照不能区分“从未发布”“回调未到”“只到空音频”“发布异常”或未检查的动态行为，也不能给 token 定年。

全局唯一性、token/UID/user/package 身份、权限、同包多 token、未知/异常状态和已知 PLAYING 冲突门槛均保持原状。没有把 null 写成 NONE/PAUSED/STOPPED，没有用当前 token 覆盖11/18所有行。没有设备访问、网络访问、Git 操作、生产代码/共享日志修改、构建、单元测试或合成事件；仅在两个指定目录内写入分析工具和证据报告。

INPUTS.json 固定真实输入、已读 smali、查询产物、工具与脚本；ROOT-CAUSE.json 给出机器可读结论与证据等级；SOURCE-CHAIN.txt、COMPAT-CHAIN.txt、DESKTOP-OEM-CHAIN.txt 是带原始行号的可执行指令摘录。VERIFICATION.json 与 OUTPUTS.json 记录最后一次文件核对和交付哈希。此处校验只证明固定证据与报告的一致性，不证明运行时问题已修复。
