# 最小源端原子快照合同

状态：本地候选接口，外部提供方未实现，未接入生产。不是现存网易API说明，也不是修改原厂SO的授权。对应 [接缝表](SEAMS.md)，沿用7504338的严格身份和失败关闭原则。

## 已实现的有限部分

新增 `com.netamade.lyrics.source.NeteasePlaybackSnapshot`：不可变 `Identity`、不可变快照及 `AtomicReader.read()` 接口，1份Java、3个类。字段只从构造参数保存，不读取播放器、歌曲getter、MediaSession或当前宿主。`read()`没有expected参数，避免接口设计鼓励提供方把期望身份贴到结果。构造检查仅验证字段形状，**不证明调用者可信或数据原子性**。

没有AtomicReader实现、native方法声明、默认返回值、成功心跳、传输编码、宿主补丁或adapter注册。本切片的候选代码不能自行采集、供词或改善实车显示。

## 原子观察的精确定义

一份快照的全部字段必须来自native中同一个活动播放实例的同一次观察：在拥有数据源切换权的串行执行点，或覆盖切源/seek提交/状态/位置读取的同一锁内取值。之后构造不可变包并入队。只在Java入口加锁、分别读getter、读取完成后再取current身份，均不满足该合同。

| 字段 | 提供与约束 |
| --- | --- |
| process | 必须与既有NeteaseLyricBridge进程UUID一致；它区分重启，不是认证凭据。现有字段私有，本轮未添加“回调时读当前身份”的getter。后续应在begin创建请求身份时向源操作携带不可变ticket |
| playerInstance | 每个native播放器实例一个不复用的正long；Java对象hash及可复用地址不算实例号。计数耗尽停止输出，不能回绕 |
| sourceInstance | 每次活动源出现一个不复用的正long；同歌重播、预取兑现也必须区别。必须在真正提交活动源时绑定，不能取songId/hash作代替 |
| songId、playbackGeneration | 从源操作创建时捕获的ticket随数据源传入，活动源提交时核对；与7504338歌词请求身份一致。不能在快照/回调接收时读当前歌曲补值 |
| seekGeneration | 初始可为0；每次实际seek被源端接纳时绑定单调代次，内部seek同样覆盖。SEEKING期间不发可用于歌词的成功采样；完成/失败须关联准确请求及源token |
| observationSequence | 对同一process/player单调递增正long，跨源/seek不倒退；每次**新观察**递增。返回缓存保留原序号，不能借重发续租 |
| observedElapsedMs | 源观察发生时的设备elapsed-realtime毫秒，必须证明与桌面SystemClock.elapsedRealtime同基准，包含挂起期间时间；不能使用入队/出队/桌面到达时间重新盖章 |
| state | 显式的合同状态：UNKNOWN、PREPARING、READY、PLAYING、PAUSED、BUFFERING、SEEKING、STOPPED、ERROR。候选常量是新合同编号，**不是**native或7504338的枚举值；需提供方依据真实状态机建立映射 |
| positionMs | 与歌词全曲时间轴一致的毫秒位置；须与同次活动源及试听起点一起取值。既有stream位置不能不加说明直接转交；负数、超int范围、未确定时间轴均返回不可用 |
| playbackSpeed | 同次源观察中的媒体时间速率，正有限数。旧binding按1倍速外推；接入旧binding前只允许已确认1.0倍速，其他速度先保持不可用，不把误差归咎于歌词 |

底层不知道身份、seek归属、状态映射、位置基准或源时钟时 `read()` 返回null，不凑一份UNKNOWN+0作为健康心跳。暂态可以作为来源诊断，但不能直接提交给旧binding的三个状态枚举。

## 每个命令的确认与失效顺序

| 边界 | 必须发生的动作 | 何时重新允许成功观察 |
| --- | --- | --- |
| setDataSource | 在提交新命令前关闭旧实例使用权限；带不可变ticket登记候选；失败保持不可用 | native提交新活动源并回传sourceInstance及同次身份/状态/位置 |
| 预加载 | 分配独立候选token；保持当前活动源与候选源分开；覆盖/取消不沿用候选确认 | native实际切换时兑现为新活动源，关联唯一播放ticket；若发生内部nextMusicMeta切换也须走同一确认 |
| prepared | 事件携带发生时的player/source/playback标识，不从接收时current补齐 | 源仍匹配且明确是READY；只有独立PLAYING/PAUSED原子观察才能按相应状态使用，不能把自动播放意愿当播放事实 |
| 状态/进度队列 | 在进入第一层队列前已经带完整身份、序号、时间及同次状态/位置；包不可变 | 出队只验证并转交，不改身份/时间；重复、过期、旧代次拒绝 |
| seek | 接纳命令时绑定源token和新seekGeneration；马上阻止旧位置外推；记录取消/失败 | 精确对应的seek完成确认和其后的同代次快照；完成前的目标位置不是实际位置 |
| stop/reset/release/错误 | 源token退役，未完成采样/seek作废；后到事件仍携带旧token | 新源通过完整提交与观察重新建立；同歌不会复活上一代次 |
| 暂停/重附着 | 暂停不能靠旧PLAYING进度推测；重附着不猜当前实例 | 源端在不控制播放的情况下可读出带身份PAUSED或PLAYING新观察；缓存仍保留旧时间，不能伪造新鲜性 |

## 与7504338接收端的连接边界

未来映射层先取得实际源端快照，再核对宿主当前Track、源选择、进程、播放和seek代次及player/source绑定。只有全部相符才构造旧 `NeteaseNativeAdapterBinding.Snapshot`；既有要求其identity对象与endpoint相同，所以对象复用只能发生在字段核对之后，不能把expected对象当成证据贴给匿名结果。

必须显式映射新合同状态到旧LyricProtocol.PLAYING/PAUSED/STOPPED；禁止直接传int。UNKNOWN/PREPARING/READY/BUFFERING/SEEKING/ERROR不冒充暂停或播放，当前严格binding应关闭/待重新获取可信端点。继续遵守旧接收端的5秒有效期、递增序号及4秒采样要求；相同序号的缓存不能用来满足新采样。

`7504338` 的Session接收、签名/用户/选择检查、缓存重发和50类检查报告均保持。此处不新增命令或放宽访问权；已授权的MediaSession通道或播放器接口需要另行实现此快照的传输，且须明确所选用户/token与源实例的关系。

## 必须由外部配合的最小交付

1. 播放器/native维护者给出源提交、预取兑现、所有seek、停止/重置的身份绑定和退役实现；或者提供已经满足相同保证的、可检查的源端API。仅补Java getter或字段不能完成这一项。
2. 实现无expected输入的原子读取/源端事件，说明source token唯一性、线程/锁边界、暂停可读性、状态枚举、位置时间基准、速度和时钟。提供同歌重播、旧回调晚到及两次seek顺序的证据。
3. 将现有歌词请求ticket在创建时传到源操作，导出经正常授权的user/session/进程/源实例选择信息；确认候选部署后系统可见签名仍满足现有固定签名检查。

只有这些输入成立后才实施EndpointProvider/Sampler和生产接线，随后进行被明确授权的运行验收。本轮没有修改SO、安装、发送媒体命令或声明严格端到端可用。

QQ现有缺口仅保留：正常授权、user/token到音源映射、同实例状态/进度Sampler；本切片未重查QQ包，也不把QQ审批作为网易合同落盘的前提。
