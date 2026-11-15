# 吒友循环与收藏：本轮静态结论

2026-11-15，Asia/Shanghai。基线 HEAD `bd8b81a8cb022682099614eaf35b9a4fbb418585`。

本轮未确认违反原获审控制合同的源码缺陷，不提交业务修订，也不改共享 BrowserSession。已完成宿主入口、能力、呈现、点击、请求、回执、可信 metadata、失效及销毁的数据流核对。确认一项**静默恢复覆盖限制 S01**，详见下文；它不是已查明的现场根因，不归属于某一台车。

本轮静态交付完成；循环完整一圈、收藏/取消和待回执切歌的实际闭环仍未验证。V225 继续作为未验收候选，不能凭本报告关闭运行项。两车离线后未连接重试，没有索取当前日志或驻车授权，没有重新打包、安装、重启、控制播放、模拟事件或运行单测。

## 实际执行及证据身份

`audit_static.py` 本次进程实际退出 **0**，原始输出为 `audit-attempt-01.stdout.txt`，stderr为空；机器结果为 `STATIC-RECHECK.json`。本次脚本只写本独占目录。

| 本次新鲜核对 | 结果与边界 |
| --- | --- |
| 当前权威 Java 与实际 V225 生成输入绑定 | 重新计算47份源摘要，全数对应 `.work/feature-generation-ka_x46ao/report.json`，报告 SHA `974eae827d59f789f7bcf9c391d9b2444b3df4573aa54fbace7c23518c3f843f` |
| 与 V223 过审实现比较 | 三份 NetaControl 根 Java 与专用导出器共4文件逐字节相同；共享类10个控制相关方法仅规范化换行后全相同，差异0。见 `REVIEWED-COMPARISON.json` |
| 真实 SDK 与当前完整宿主 ABI | 读取当前11312份宿主定义及真实 android.jar 的6270份 SDK 定义，定点检查14类，254方法/1711调用，错误0、未解析继承成员0。见 `SDK-ACTUAL-HOST-ABI.json` |
| 当前生成文件及既有严格回读产物 | 14份当前生成文件与真实 V225 生成报告摘要一致，并与该轮已汇编DEX的既有回读逐类严格规范化一致。既有DEX摘要 `5b9b5156d9e934f1aeb735f216ef496d86c8db90d4341c05854662ff277ec8e2` 重核相同。见 `READBACK-RECHECK.json` |
| 源端公开协议的本地静态输入 | 重新计算0.0.9/code9 APK摘要 `66079aa6055ff839874141f8b7e3e65f8cae4445e1c219870a328ab45b8a30f7`，重核18个原始方法及类摘要、方法签名和原始行号，全部对应原静态矩阵 |
| 本轮未重新执行的旧工具阶段 | javac、D8、汇编及DEX反汇编未重复运行；其既有命令退出0与输入/产物绑定已重核。这里的“新鲜 ABI/回读核对”不表示重新编译或重新回读DEX |

`INPUTS.json` 固定所读代码、规范、接口、协议方法及门禁文件的绝对路径和摘要，`before/` 只留9份小型当前 Java 前像。未复制APK、日志、大树或生成闭包。未改旧封存、原件、生产 target/scripts/metadata/out 或 Git/index。没有新的0.0.10安装件、自然诊断样本或现场画面。

## 完整入口与数据流

下面源码路径均相对工程 `target/java/com/hozonauto/netahome/dockcard/media/sources/`，行号对应本次固定字节。

```mermaid
flowchart LR
  H[宿主原按钮监听] --> R[SourceRuntime.handleClick]
  R --> B[BrowserSession.netaClick]
  B --> C[NetaControls.click / send]
  C --> P[具名 io.neta.music CONTROL receiver]
  P --> A[RESULT 只作 ACK]
  P --> M[源端 MediaSession metadata]
  M --> N[NetaControls 当前可信快照]
  M --> Q[BrowserSession 已发布快照]
  N --> S[两份控制值相同才呈现]
  Q --> S
  S --> V[SourceCard 原 loop/list 控件]
```

| 环节 | 真实接线及限制 |
| --- | --- |
| 宿主入口 | `DockCardMediaHolder$5.smali:48–57` 先检查view所属代次，再调用 `SourceRuntime.handleClick`；返回true即消费。`SourceRuntime.java:872–887` 继续检查holder/view lease；原loop交mode，原list交favorite，随后到 `BrowserSession.java:451`。不是仅添加新按钮而未接监听 |
| 建立与释放 | `BrowserSession.java:298–312` attach时先关闭旧adapter，再创建当前controller/stamp/UID/更新时间的独立adapter；`:427–435` close释放它。`NetaControls.java:67–81` 先注册结果receiver、会话列表listener及metadata callback，再取初始快照；`:251–256` 取消pending/timeout并注销自己持有的三类注册 |
| 身份与能力 | `NetaControls.java:83–118` 要求当前stamp、实际加入成员、已核签名/UID/更新时间、code≥9、已有MEDIA_CONTENT_CONTROL授权、当前唯一同包token及匹配receiver。版本号只作保守下限，不能代替端点和协议能力。每次发送重新检查端点；未认证回执没有放行路径 |
| 合同解析 | `NetaControlState.java:31–69` 检查完整Parcelable Bundle包络、键存在、实际Long类型和范围。VERSION只接受1；系统metadata顶层读取，不从controller.extras或回执补状态。包络兼容性仍需实际目标系统观察 |
| 收藏能力 | 要求同一可信快照的有界非空 `provider:id` MEDIA_ID，以及有效FAVORITE或rated HEART USER_RATING；明确FAVORITE无效或与heart冲突时未知。缺失/未评分不当作false；无可用曲目不允许收藏 |
| 模式能力 | 独立repeat 0/1/2与shuffle 0/1须同PLAYBACK_MODE一致；随机不自动推断repeat=all。无歌可保留模式能力，但源端是否在无歌时仍发布完整metadata尚未实测 |
| 呈现 | `NetaControls.java:119–127` 对比adapter与Browser已发布metadata的全部控制值；相等才返回状态。`SourceCard.java:112–125` VERSION未知隐藏两按钮；单项未知则禁用/变暗，不生成乐观状态。`:52–57` 切回OEM前恢复enabled/alpha/描述 |
| 点击与发送 | `NetaControls.java:154–194` 捕获最后呈现快照和本地track代次，再refresh当前controller、再一次live读取、send内再读。不同就拒绝本次点击，不能静默按新歌重算。只发幂等favorite/unfavorite和明确set_mode；模式按off→all→one→shuffle→off，分别写目标repeat/shuffle组合 |
| 关联与等待 | 单pending、随机进程nonce/action，request_id关联selection/connection/binding/track/request；具名package+component发送。首次只读query_mode→query_favorite最多两次，不自动重试修改。3秒是本地截止，主线程排队可能延后实际timeout回调 |
| 回执 | `NetaControls.java:196–240` 校验action/目标包/request_id/command/本地代次/截止/live曲目/字段；completed只记 `reply/ack_only`。修改请求仍等待可信metadata；error可结束等待，但不写入收藏或模式状态。随机关联不等于发送方认证 |
| 确认及失效 | `:129–152` metadata callback忽略可能排队的旧payload，回读绑定controller。只有同本地代次、同曲目、截止内目标值满足才记 `metadata/confirmed`。观察到曲目或协议变化即增代并取消pending；切源、重绑、关闭或身份/token失效使旧adapter失效 |
| 诊断出口 | `NetaControlDiagnostics` 独立数字schema，queue16、每进程最多512条、部分相同事件2秒抑制，沿既有F10落盘；专用导出器未变。诊断丢失、预算耗尽或日志轮转后“没看到行”不能单独证明没发生控制 |

## S01：独立回调时序与静默恢复边界

BrowserSession和NetaControls分别注册自己的metadata callback。前者接受回调payload更新其缓存并publish；后者忽略payload并回读当前controller。这个分工有意用一致性门槛防止旧歌曲文案与新按钮状态混在一起，但不保证任意callback缺失后自动恢复。

| 可观察时序 | UI与后续行为 |
| --- | --- |
| Browser先收到新metadata，adapter尚旧 | `snapshot` 值不一致返回UNKNOWN，控件隐藏；adapter收到回调并读到相同新值后，其按钮专用刷新可恢复显示 |
| adapter先读到新metadata，Browser缓存尚旧 | 同样隐藏；Browser随后发布相同新值才恢复。metadata确认可先退休pending，但控件仍要等呈现一致，不借确认越过门槛 |
| Browser收到排队旧payload，adapter已读到当前新值 | 保持不一致则隐藏，不能推断已恢复；需要后续Browser发布与当前adapter一致的快照 |
| 只有adapter获得新控制字段，Browser控制字段仍旧 | adapter刷新仍因Browser不一致而隐藏。即使只有同一歌曲的收藏/模式变化，也没有自动“只按曲目相同就放行”的路径 |
| 两者都静默，真实控制状态已变而缓存均旧 | 既有旧图标可能继续显示。若点击进入，第一次可信重读会更新adapter，随后旧呈现快照比较失败，拒绝该次修改；之后Browser缓存仍旧时可能隐藏。**拒绝旧点击不等于已恢复UI** |
| adapter暂时关闭，Browser仍存活 | `snapshot` 只返回UNKNOWN，没有重开adapter逻辑；恢复依赖有效Browser重新attach。这是既有获审残留，不宣称任意短暂异常均会自愈 |

当前 `BrowserSession.java:233–240` 的 `delegateSameMetadata` 仅比较MEDIA_ID/title/artist/album/duration；`:279–289` 两次样本这些字段相同、playback也相同就返回0，不publish。吒友FAVORITE/USER_RATING/repeat/shuffle/mode不参与对等，也不通过该路径调用adapter refresh。因此S01可由代码直接证明；只补字段比较仍不能自动让adapter在自身callback静默时更新，不能用一行比较变化冒充完整修复。

S01归类为**已确认覆盖限制，现场因果未证**，本轮无需新增修复：原 `neta-mode-favorite-adaptation-20261112/DESIGN.md` 明确“后续事件驱动回读，不轮询”；原独审 `RESULT.json` 已披露关闭adapter需Browser重绑。`selected-source-observation-20261112.md` 的原增量则在控制适配尚未授权时将其排除；后续控制实施和本轮静态授权没有增加“全部控制字段静默恢复”的新合同。主线2026-11-15明确本轮保留此限制，不自动加轮询或改BrowserSession。

本次没有发现必须修复的控制合同错误，没有可审业务差异，故没有candidate补丁、共享方法hunk或新生成输入。后续真实复发若落入S01，再由主线依据新窗口及需求判断是否纳入既有被动对账；不能自动增加查询或控制广播。此结论不等于所有设备环境下无故障。

## 源端非原子与ABA边界

code9的18方法静态链重新核对到 receiver→校验/解析→协程→执行器，以及源端metadata构造→legacy顶层发布。收藏执行器先await取得Song，再await取得controller，随后用捕获的Song执行；公开请求没有expected-song/epoch compare-and-set。桌面发送前的多次重读仅缩短窗口，不能保证接收端执行时仍是点击时那一首。

桌面的trackGeneration仅随**实际观察到的**MEDIA_ID或协议变化递增，不是源端播放epoch。未观察的X→Y→X、重复MEDIA_ID、同歌重播、源端await期间切歌、发送与执行之间切歌仍有风险。即使同曲目标metadata达到，也只证明可信目标状态被观察，不证明本请求因果、只作用于特定播放实例、接收端原子性或云端同步。ACK-only和本地confirmed均不能关闭这些边界。

## 留待用户后续自然复发的最小证据

本节是保留的分析条件，不是索取当前日志、连接设备或要求制造场景。用户下次提供事件区间后，由主线集中取证。

| 要回答的问题 | 最小相关窗口 |
| --- | --- |
| 新版是否实际具备协议 | 当时桌面实际APK身份、io.neta.music versionName/code和公开安装APK摘要；合法公共MediaSession的包/token唯一性及metadata键/实际类型。现有code9静态输入不能代替未取得的0.0.10实现 |
| 循环/收藏正常闭环 | 真实稳定所选吒友，点击前后各约10秒，覆盖request→ACK（若可见）→目标metadata及卡片/播放器画面。完整一圈分别等待off/all/one/shuffle/off目标值；收藏再取消须各自同曲、同selection/connection/binding/track/request。原文和token仅ignored `.work` |
| S01是否实际发生 | 同一时间窗中Browser metadata发布、adapter metadata观察、控件显示变化、实际公共metadata及点击拒绝/恢复；若现有日志不能区分哪个callback缺失，就只判证据不足，不由通用成功/零行倒推根因 |
| 待回执切歌/切源失效 | 用户自然发生的请求pending窗口及随后真实身份变化、失效/超时/迟回执、实际新曲UI；未观察ABA或源端原子性不能靠该窗口证明不存在 |

有效neta_control自然链仍为0的既有结论没有新增反证；本轮没有重新扫描原始日志或生成任何运行样例。无需为本项单独出包；运行验收继续开放。
