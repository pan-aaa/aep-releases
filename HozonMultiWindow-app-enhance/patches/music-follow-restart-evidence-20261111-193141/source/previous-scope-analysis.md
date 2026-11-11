# 会话用户范围与 reason 9 只读诊断方案（2026-11-11）

建议保持现有判决，先设计“同一跟随 pass 的首个缺状态者”诊断。后续快照已观察到网易 active=true/state=null；它支持当前故障形态的一种解释，但不能确定它就是 23:59–00:01 窗口中触发 reason=9 的会话。本目录没有实施候选或修改生产。

## 证据范围

新材料来自 `.work/car1-v218-session-state-20261111/`。COMMANDS 只给四个命令顺序与 exit=0：state → pid → device-time → media-sessions。pid 输出 14055，device-time 输出 **2026-11-11T00:28:26+0800**；没有逐命令起止时间，不能把整份 dump 说成精确在 00:28:26 产生，也没有与旧 read() 同拍的返回列表。

上一观察明确 PID 的根窗口止于 00:01:45.313；本次是后续顺序快照。PID 数字相同不补齐其间每次调用的内容。以下表格记录原始 dump 的会话字段，列“行号”为 state 原行：

| 范围 | package | userId | active | state | 行号 |
|---|---|---:|---|---|---:|
| global_priority | com.android.server.telecom | 0 | false | null | 14 |
| full_user_stack | io.neta.music | 0 | true | 1 | 39 |
| full_user_stack | of.mediaserver.hz | 0 | false | 0 | 53 |
| full_user_stack | com.android.bluetooth | 0 | false | 7 | 67 |
| full_user_stack | com.neta.isulewtools | 0 | false | 1 | 81 |
| full_user_stack | com.netease.cloudmusic.iot | 0 | true | null | 95 |
| full_user_stack | com.arcvideo.car.iqy.video | 10 | true | 0 | 109 |
| full_user_stack | com.tencent.qqmusiccar | 10 | true | 0 | 123 |
| full_user_stack | com.tencent.qqmusiccar | 0 | true | 0 | 137 |
| full_user_stack | com.arcvideo.car.iqy.video | 0 | true | 0 | 151 |

full_user=0/profile_user=10 的栈共有9项，其中 active/user0有4项，active/user10有2项。全局优先会话电信 state=null，但 active=false，不能仅凭 null 就当成 getActiveSessions 返回的阻断者。四项 user0 active 为 io.neta.music、网易、QQ车机版、爱奇艺车机版；这份 dump 中网易是这四项里唯一 state=null 的记录，其余已知 state 没有 PLAYING=3。这里没有播放因果、实际跟随返回顺序或旧窗口缺状态身份的证明。

## getActiveSessions(null) 的用户范围

一手参照固定在 AOSP **android-10.0.0_r47**，源码归档于 inputs/aosp/，URL和SHA在 WEB-SOURCES.json。公开 Android API 文档用于核对参数用途；车端 ROM 尚未与该源码比对，因此以下为框架参照，不冒充车端实现已证。

MediaSessionManager 的默认入口把通知监听器 component 与 **调用进程的 UserHandle.myUserId()** 一起传给 getActiveSessionsForUser，再将 userId 送入服务。null 是 notificationListener 参数；它不会把用户范围改成 USER_ALL，也不是自动采用前台切换用户。MEDIA_CONTENT_CONTROL 解决可访问性，不会把默认 user 参数改成全部用户。监听器的默认用户路径也使用调用进程用户。

MediaSessionService 在 getSessions 中验证调用权限/用户范围后，调用 getActiveSessionsLocked(userId)。MediaSessionStack 的 priority list 先筛具体 userId，再保留 active 的会话。full_user 栈里可同时包含 profile_user 会话，dump 的九项并不等于默认 API 的返回九项。服务另有 active 的 global-priority 会话前插路径；这次电信记录 inactive，不能据此假定它进入返回列表。

若车端默认路径与该 AOSP 版本一致、桌面查询用户为0，按这个后续 dump 可推导出“四项 user0 active”的候选集合；这只是条件推导，**不是已抓取 getActiveSessions(null) 结果**。上一 activity 证据记录 PID14055/uid1000，本次没有同次采集应用 Context 的用户/UID 或服务端 getSessions 实参。应保留 expected-scope 与 observed-scope 的区别，不能把前台用户、profile分组或 PM 查询结果替代真实调用范围。

对应精确行见 CITATIONS.json：API-USER、API-REMOTE、SERVICE-GET、SERVICE-USER、STACK-FILTER、STACK-ACTIVE。所有参照均为固定标签的一手源码；没有用第三方文章解释用户过滤。

## Watch.identity() 是否拦掉跨用户

**不能据当前代码作此保证。** V218 冻结匹配的 PlaybackSourceFollower.java:216–232 中，Watch 构造通过 application Context 的 PackageManager 按包名取得 app.uid 和 lastUpdateTime；identity() 检查 destroyed/replaced、这些缓存是否有效、本地 app.uid 是否相等、app.enabled 和更新时间是否不变。

它没有读取 MediaController 对应会话真实 ownerUid/userId，也不将会话 owner 与进程用户对比。假设一个 user10 的同包会话进入列表，而本地 user0 也安装同包，Watch 可以记录并复核 user0 的本地 PM 数据；这段检查本身不构成排除 user10 的证明。这个反例是静态能力界限，不是本车已经发生跨用户泄漏的证据。

在标准 AOSP 参照中，用户范围主要由 API/服务端筛选保证，不能把该保障归功于 Watch.identity()。后续 SourceAvailability.identityRejection 是另外的候选门，本方案没有把它描述成真实 session owner-user 的验证。最小诊断中的 local_pm_uid 必须明确标为本地查询值；不能用它、PendingIntent creator UID 或应用自报 extras 冒充会话真实 owner。

## 单个 state=null 全局阻断的取舍

这里的“全局”仅指默认查询返回集合中的公开会话发现/再验证。read() 先校验每个 Watch 并读取播放状态，遇 null 就返回 STATE_MISSING=9，尚未做最终唯一 PLAYING 或同包 token 计数。permits() 也调用 read(false)，所以已有自动绑定的发布/控制再验证也可能失败。reject() 可触发 followUnavailable，但 SourceRuntime.java:251–257 仅在已有自动 followedBinding 和 followedToken 时撤销这条自动绑定，不能说所有手选路径都被清掉。

OEM 路径也有独立规则：acceptsOem 会继续扫描缺状态后的其他项，已知 PLAYING 冲突仍拒绝；OEM→OEM 在特定无已知冲突条件下可以继续。这并不是所有媒体路径共享一条绝对的 null 全局禁令。诊断 origin 应区分 read_reconcile、permits_read 和 accepts_oem。

若合同要求“整个返回集合可证明只有一个播放者”，一个未知状态就让唯一性证明失败，当前拒绝符合该合同。代价也明确：无关播放器可长期 active/null，使另一播放器已明确 PLAYING 时仍无法自动跟随。active 标记不等于存在可读 PlaybackState，更不等于正在播放；本次网易快照正说明这两种事实不能合并。

所以当前结论为：**安全取舍可解释，可用性可能过于保守，尚不据此改判。** 还缺实际同 pass 的阻断者、真实返回范围和来源。后续 dump 中网易 null 与旧 reason9 结构相容，仅是待证假设；不得标成根因已经关闭或要求提供 Owner。

| 方案 | 收益 | 代价与判断 |
|---|---|---|
| A：保持判决，只记录同 pass 首个实际缺状态者 | 先识别真实阻断点；不改变绑定语义 | 自动跟随仍可能等待。建议先做此诊断设计 |
| B：跳过 null/未加入软件，选唯一已知 PLAYING | 表面上更容易跟随 | 未知竞争者仍可能播放，破坏原全局唯一性证据。当前不建议 |
| C：改为明确选中源/受限权威范围的跟随合同 | 可把保留已选源与新发现分开处理 | 改变产品语义，需要实际用户范围和权威依据；属于后续单独决策 |

等待一段时间不能把 null 自动转为停止/暂停；包名黑白名单也不补齐其播放状态。按 userId 过滤只有在真实 userId 来源已证时才有意义，不能拿 Watch 的本地 UID 做第二次假过滤。

## 最小只读诊断设计（未实施）

在现有 read() 的 null 返回点记录已有事实，不额外调用 getActiveSessions/getPlaybackState/PackageManager，不在返回后继续扫完整列表。建议字段：

1. process、单调递增 pass_seq、origin、selection/connection、已有单调时间；把先后读取称为 pass，不能声称原子快照。
2. query_scope=caller_process_user；调用进程 UID 仅在无需额外远程读取时记录。真实 session owner user 若未证明则明确 unknown。
3. returned_count、visited_count、first_missing_index、该 controller 已读包名、Watch 本地 PM UID（显式命名 local_pm_uid）、本次 identity 布尔、destroyed/replaced、截至此处的 playing_prefix。若已有候选 token 比较结果可记录布尔，不输出 token.toString/hash 冒充稳定身份。
4. 沿用现有最多64项、只记首个阻断者、固定 reason/origin、同类五秒日志抑制和有界写队列；把聚合 count 与落盘行数分开。没有日志不能当没有故障。

这套记录足以回答“实际 reason9 当次卡在哪个包、哪个入口”，但不声称已扫描未访问项。若未来要评估放宽全局门，还需要另行设计完整且有界的观测与新的唯一性合同；不得在诊断补丁里顺带跳过未知状态。

## 后续接收与验收条件

主线在原音源跟随上下文接收本方案，不重派新聊天/代理。先从既有 ROM/framework 归档核对默认 API 实现；若现存材料不足，保留 ROM范围未证，不执行新设备动作。只有后续另行授权，才制作隔离的“仅加诊断、判决不变”候选。

DIAGNOSTIC-PLAN.json 列出未运行的验收用例：null 在已知 PLAYING 前后、多个 PLAYING、同包跨 user0/10、包替换/销毁、read(false) 的 CHANGED10、全状态已知但无播放、显式选择/OEM→OEM，以及日志限流/队列满。必须验证绑定和控制判决与原先一致，不能用日志落盘代替跟随功能验收。

本次没有候选实现、设备命令、编译/测试、消费者、Git、生产/媒体服务/旧封存改动。原始四份快照字节保留，新报告独立封存。Owner 研究继续暂停，第三方循环/收藏仍只研究。
