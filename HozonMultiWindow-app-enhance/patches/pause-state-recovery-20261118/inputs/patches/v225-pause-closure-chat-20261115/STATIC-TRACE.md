# 暂停歌词消失：本轮静态结论

2026-11-15。本会话是暂停问题的持续 owner。用户最新要求继续离线分析，并直接准备最小诊断候选；两车均可能出现这些问题，不能按车名推断根因。V225 仍是未验收候选。本目录记录源码事实、身份合同、有界诊断候选和下一次复发所需的最小证据；没有安装、连接重试、重启、播放控制、完整重包、单测、模拟或生产/Git写入。

**未确证新的业务缺陷，因此本轮没有业务修复候选。** 已读并实核短期追踪 CHECKPOINT/18 个输入，不重扫旧20份日志。新增核查重点是 sameSong 与 ingress 的关系、外部暂停的上游会话延续、退休后 frame 更换的正常 closed，以及现有诊断到底能回答什么。`SOURCE-FACTS.json` 给出当前实际行号、全部选定字段写点、定时入口和四个宿主类的调用点；它是文本清单，不能当路径执行或实车证明。

## 三条暂停入口及完整去向

| 入口 | 数据流 | 暂停后文档的实际归属 |
| --- | --- | --- |
| 原厂布尔回调 | `MediaStatusManager$5.onPlayStateChanged` → `onPlaybackState` → PendingState 捕获原Track/ingress/positionNow → APPLY_STATE当前身份/真实收件时钟 → confirmedPause及Sample → Historical Run.observe | 可沿原 Session 继续保留provider文档；观察超过5秒，只有同last、已交文档、真实PAUSED及退休全部资格满足才转Held。 |
| 原厂metadata通知 | `OemMetadataSnapshot.Packet`先capture暂停事实 → deliverNative核Stamp/revision/3秒时限 → 重放原始onMediaInfoChanged → onNativeIngress → MediaManager更新 → refreshTrack因ingress重建并clearTrack(7) → acceptNativeMetadataPause核对新Track/原始通知并建立confirmedPause | **原文档在确认前已清除。** 新Track须cache命中或真实请求重新取得合格timed文档并实际提交/呈现，才有退休资格；38/ok不证明暂停前文档延续。 |
| 独立播放器公共会话 | BrowserSession真实metadata/playback callback或已绑定同token的被动对账 → publish → ExternalLyrics.observe → Binding.refresh双读metadata、合法PlaybackState → Request/document → present → LyricHost → SmallLyricView | 同Stamp/token/metadata和合法PAUSED下保持原request/document，按原始position冻结；validState没有PAUSED sample age>5秒的拒绝条件。1秒refresh是重新校验，不是5秒显示寿命。 |

三条最终都由 `LyricHost.present → SmallLyricView.setFrame/onDraw` 消费。当前相关代码没有名为 LyricDisplayHooks 的接线。

## metadata重建与同曲合同

`LyricProtocol.Track.sameSong`比较source/id/title/artist/album/duration。它不比较generation或ingress，也没有源端播放实例、seek代次或原子时钟。`refreshTrack`显式使用 `!sameSong || trackIngress != revision` 重建；同名同ID甚至全部metadata相同仍不能证明是原播放实例。

原Session的提交还要求 `identity == track`、sender为当前Session、sender.track为当前Track、sender.ingress等于当前INGRESS、递增事件序号和原始时间戳新鲜。`onNativeIngress`同时取消旧Run；排队的原生歌词、播放事件、progress Runnable各自以旧Track/ingress被拒绝。它承担匿名OEM回调的隔离，不仅是一次可省略的刷新。

因此，凭sameSong跳过onNativeIngress、跨新Track复活旧Held或把旧providerDocument换绑新Track，都改变了现有防串词合同。当前静态事实只能证明metadata路线会重建和重新取词，不能证明用户所述约5秒投诉走这条路线，也没有足够身份依据安全移交旧文档。没有实施上述改动。

布尔回调的PendingState使用回调收件时的positionNow，后续onProgress可能带不同位置。onProgress不建立新的confirmedPause；退休仍要求confirmedPause.positionMs等于当前Sample.positionMs。这能拒绝真实seek，也可能涉及暂停时最后一次位置修正。当前没有真实前后位置对，因此不能把差值一概叫故障，也不能新增容差或将getter重戳成真实确认。

## 文档与界面清除入口

| 层次 | 全部相关清除入口与边界 | 观察及限制 |
| --- | --- | --- |
| OEM Track | clearTrack由ingress失配、切源、metadata移除/不可读/缺失、新Track、显式seek、外部路线、release/Host替换触发；同时清native/provider/Held/Sample/确认、取消Run和排队任务 | health.last_clear 1/3/4/5/6/7/8/9/10区分这些类别；event23本身reason固定observed，不携带清除细分。 |
| 活动provider | connect替换原Session；submit(CLEAR/STOPPED)；disconnect；render的15秒lease到期；成功退休时活动字段清空并转Held | 成功退休的字段清空不是丢文档。lease age是最近协议提交age，不等于health.sample_age。 |
| 历史Run | observe身份/时钟/状态/位置不合格、样本过5秒、request超时、delivery过期/拒绝、显式stop/cancel均最终close；普通close的Session.close进入disconnect | 成功退休将Run.session置null，所以普通close不会再断开Held。documentSent=false或sample!=last等前置失败不调用retire函数。 |
| Held | setPosition真实播放/位置改变、submit新事件、connect/disconnect、clearTrack，或render发现host/Track/ingress/Stamp/暂停Sample/位置/awaitProgress失效 | 无5秒或15秒显示TTL；40的10/16/17是宽类别，不能唯一定位条件。 |
| nativeWindow | clearTrack；onProgress或协议POSITION的回退/大跳；STOPPED；最后native事件30秒后到期 | 独立30秒合同；native优先显示但不是完整provider文档，不能混入五秒provider退休判断。 |
| 外部document | Binding重新建立/关闭；metadata双读不稳定；真实换曲/replay；invalid state/clock/awaitUpdate；请求关闭/换重试；Browser路由失效 | health playback_gate、event29/30及Browser21/22帮助区分；Request.close本身统一event23/cancelled，不穷尽给出调用原因。 |
| LyricHost | 退休/失效frame；root未附着/不可见、empty/panel状态；缺doc/越界index；几何无效或异常；dispose | frame HOST与SUBMIT cause、health.display可区分；health与frame均有预算和机会采样限制。 |
| SmallLyricView | clear/status替换；draw时隐藏或身份失效；detach、window不可见、尺寸无效、run时不可见 | active=false取消动画及32ms回调，保留doc/index。不存在暂停五秒clear timer。 |

独立会话还检查了上游：PlaybackSourceFollower在NO_PLAYING且boundToken仍存在时延续；permits接受OK或NO_PLAYING。SelectedObservationOwner也只让已证明token暂停延续；新token发现仍要求PLAYING。Browser attach后移除10秒连接timer，该timer仅controller尚未建立时执行；同token被动对账没有PAUSED age超时。它们不能证明播放器一定保持token/metadata，但静态上没有一个“原token/元数据等全部不变、仅过五秒必关闭”的路径。

## 39成功与frame closed的正常并存

成功退休捕获providerDocument及冻结位置，owner从Session换为PausedDisplay。`LyricHost.frame`以document、owner、Track对象三者匹配；owner变化会retire旧frame并创建新frame。旧frame发DOCUMENT/CLOSED，新frame可对同一document.serial发DOCUMENT/ACCEPTED，再提交冻结行。

所以 `39/ok → 旧frame closed → 同document_seq新accepted/submit` 是可达正常移交；一条closed不能直接证明保词失败。39并不等于像素通过；新frame仍须通过Host/View可见、几何与身份检查。若原nativeWindow仍有优先权，切换到Held文档也可能延后到native到期。

## 可观测边界及修订决定

39/refused不是穷尽审计：Run.observe的同last/documentSent/PAUSED前置失败没有39；retire函数内部拒绝又有 `confirmedPauseSelection!=null && sender==session && sender.track==track && sample==historicalSample` 日志门槛。缺确认本身甚至可能无39。即使有refused，host、lease、sample、确认、位置、selection、document资格也折叠为同一reason7。

现有health不输出ingress、confirmedPause/Sample两份精确位置或同对象关系。frame有raw/projected position，但不能回推出confirmedPause原始值；route seq可关联metadata投递，不能代替engine ingress计数。38/39/40全0只能说明这些行未留存。frame_budget/共享每秒限额、event节流、store预算和轮转都可能造成缺行。

这些是确定的诊断分辨率限制，不能据此宣称业务根因。按主线最新授权，已先发布`SCHEMA.md`再实现stage58/v10候选：仅两个数字phase/cause，区分observe首个拒绝组、过期样本未进入退休的前置，以及退休首个失败组或资格通过。精确位置/age正文不输出，位置相等和age门槛已由原失败组表达。合法flow/request可为0，count是source/stage/reason累计，不能当作当前cause次数。保留原短路次序，不追加源getter、取词、控制或身份放宽。候选仅位于本目录，交主线独审后决定集成；本轮不为诊断完整重包。

## 核验与状态

使用 app-enhance/SOP/smali、systematic-debugging 和 verification-before-completion。无适用AGENTS；源文件及独占输出的路径检查写在INPUTS审计范围中。固定Python执行源码摘要、文本清单、隔离编译/ABI/严格回读及真实旧日志解析兼容。`audit_static.py --check`可重算上游18输入、当前绑定及本目录文件。未执行应用或日志事件回放。`SOURCE-CONTRACT.json`绑定原31枚退休叶条件/17组和13枚observe叶条件/8组的顺序，旧39过滤及退休变更尾段、旧sameTrace/failure/retain、pause为空时旧writer正文逐字一致；这是词法核对，不是业务执行或单测。

六个目标文件的诊断增量、隔离生成与真实SDK/ABI/API28严格回读以本目录新报告为准，不引用旧包结论代替新验证。首次生成在javap启动时命令行过长，保留失败报告；`generate.py`只将超长命令中工作目录内绝对路径转成等价相对路径，原生成器及门禁无修改。两份真实旧窗口的38份原导出文件逐字节相等，新v10均0真实行/0拒绝，不构成v10运行验证。暂停故障、metadata重建后的可见连续性、所有自然暂停/恢复行为继续open，等用户下次复发日志或时间区间后接续。
