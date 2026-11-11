# 吒友清理重启：19:31 补证分析

2026-11-11（北京时间）。本轮只分析主线已有本地采集，不改已封存缺 state 候选或生产，不连接设备、不要求用户复现、不新增控制适配。本目录是原任务的补证记录，不是新工程或修复候选。

**新证据支持：保留下来的483次日志处于“该次可见会话列表为空”的分支；它们没有经过 null PlaybackState 阻断。它不能解释用户故障窗口，也不能证明车上实际没有播放。**

## 原始采集核对与纠正

来源 `.work/car1-follow-restart-readonly-20261111T193141/` 的 FOLLOW-SUMMARY、FILTER-CAPTURE、LOG-CAPTURE、COMMANDS及对应原输出，26项来源已记路径/摘要；媒体原文不复制入本目录。FOLLOW-ROWS.json只保存数值白名单与日志时间/文件名，SESSION-STRUCTURE.json只保存会话包名、服务端已打印的身份/active/state及原行号，没有歌曲、歌词、账户、token文本。

- 483条均 reason4、PID14055、selection7/connection22；source/sessions/playing/tokens/dropped均0。首条 `2026-11-11 18:45:17.374`，末条 `19:33:31.004`；mono跨度2,894,155ms，间隔6000–6060ms、中位6004ms；相邻reason4计数均增加3，19132→20578。与原2秒轮询、5秒reason限频兼容，但不能据计数重造被抑制的每条事实或认定所有中间调用相同。
- **过滤请求涉及两卷，不等于成功读到了两卷。** 原输出第1行是 `mutwindown-20261111-1757.log: No such file or directory`；其余483行全部来自 `mutwindown-20261111-1845.log`。FILTER-CAPTURE的整体exitCode=0不消除该行读取失败。前面的目录索引曾列出两卷，但不能证明为何稍后前一卷消失；轮转是可能性，未观察实际删除过程。LOG-CAPTURE记录两份整卷都timeout，没有完整历史。
- COMMANDS记 sessions 命令开始于 `19:31:42.175546`；time输出设备时间 `19:31:47 CST`；过滤采集记 `19:35:00.069110`。**会话快照是独立步骤，早于最后保留日志行，不能笼统称为全部483行之后的快照。** 命令时间与设备行时间不是一次原子采样，F10墙钟是在异步writer落行时取得，也不是Binder读取时刻。未补造命令结束/进程UID等未采字段。
- sessions输出3979字节、命令退出0，3条结构记录：global电信 user0 inactive/state=null；USB user0 inactive/state0；爱奇艺 user10 active/state0。全文没有 `io.neta.music`。服务dump含inactive和不同user记录，不能当作桌面getActiveSessions的实际返回列表。inactive电信的null也不能当旧reason9罪魁。

## reason4 的源码语义

本轮固定了现行 PlaybackSourceFollower、FollowDiagnostics、SourceRuntime、BrowserSession、SelectionGuard；全部字节等于既有候选的baseline快照（SOURCE-BOUNDARIES.json）。本轮没有重新提取运行V218的DEX，以下是与该已核对实现一致时的静态解释。

`PlaybackSourceFollower.read` 先检查权限，再取得manager和getActiveSessions(null)列表；构建去重present、逐项identity/getPlaybackState后，在playing=0且没有匹配boundToken的Watch时返回NO_PLAYING（source/PlaybackSourceFollower.java:135–198，重点146–182）。如果有正常暂停的已绑定token，会继续包/成员/身份检查，最终也可返回reason4，但count不为0，且有only/entry/token数。因此 **reason4单独不是“空会话”的同义词**。

此处组合是 `reason4 sessions=0 playing=0 tokens=0 source=0`：count来自present.size，raw中任何有效项都会加入present；无效controller、token、包名会提前返回reason2；新Watch在permits读中会提前reason10。按当前实现，这一组合对应成功返回非null的空raw列表，present为空，没有执行任何Watch identity或getPlaybackState，因而同次没有首null、PLAYING遍历或目标joined校验。

| 要区分的情况 | 该组日志能说明什么 | 仍不能说明什么 |
|---|---|---|
| 显式无权限 | checkSelfPermission未授权、SecurityException走reason1，当前保留行不是该分支 | 权限在其他时刻、不同用户的能力、ROM是否静默过滤；不是所有权限问题都能由客户端reason4排除 |
| 服务/调用读取失败 | manager=null、raw=null、RuntimeException走reason2，当前保留行不是这些错误分支 | 服务返回空列表的原因；成功空返回不等于整个系统无会话 |
| 可见会话均未PLAYING | reason4单独可表示有会话但无PLAYING；此处sessions0进一步限定为空列表 | 并未读取吒友state，不能声称吒友暂停/停止或没有实际发声 |
| 用户/可见范围 | 客户端默认getActiveSessions(null)调用路径可定位 | 行中没有caller UID/user、服务器实参或返回包名；不能断言查错用户，也不能用dump user10、PM UID或前台用户代替调用范围 |
| 首null拦截 | 本组保留调用按源码没有遍历任何state，不是reason9路径 | 缺失卷、抑制、其他时间是否reason9，旧reason9来自哪个包 |
| follower销毁后未运行 | 每条reason4需要run/read或permits/read路径执行，入口均检查active；不支持“整个保留观察区间从未有follower执行” | 旧格式没有origin/follower实例ID；不能区分read(true)轮询或read(false)校验，不能证明故障时/两行之间一直active，不能证明新token曾被发现或Browser已重建 |
| 吒友实际成员/连接 | source=0是本条facts.entry为空，selection7/connection22是代次 | source0不是用户选择了0，不是io.neta.music句柄；不证明joined=false、browser.closed、lyrics失败或未发生点击 |

已有scope分析以固定AOSP源码说明默认API的预期用户范围是调用进程用户，null参数不是USER_ALL；该分析同时明确ROM实现未核实。本轮只引用该已有结论（source/previous-scope-analysis.md），不新增Owner研究、不做跨用户归因。服务端dump的真实ownerUid仅属于该dump记录，不能映射成桌面调用进程或历史session owner。

`run`与`permits`都可能将reason4送入同一FollowDiagnostics，旧行不含origin。FollowDiagnostics将count在限频前增加，并以5秒/原因抑制后异步入队（source/FollowDiagnostics.java:25–37）。dropped=0只表示该次捕获的本地诊断拒绝/worker异常计数，没有覆盖采集错误、滚动删除、所有sink失败或其他进程。selection/connection相同只表示这些观察保存相同戳，不能补成完整连接生命周期。

## 对重启问题改变了什么

新增了一个与原reason9不同的现场分支：这些保留调用没有可见session，独立follower至少曾通过active守卫执行读取。旧“BrowserSession.close会关监听”的静态事实仍成立，但它没有调用stopFollower，独立轮询链仍可运行；因此不能只凭“点击open能重连”断言缺失自动重连实现。io.neta.music不在独立dump中，与那一快照没有该包记录相容，不能倒推清理重开失败时也没有session。

仍缺用户故障的精确时间/点击位置、是否与本段相交、当时桌面调用用户、实际getActiveSessions集合、io.neta.music新token/状态与joined、follower active和Browser/ExternalLyrics断开—重建的同刻关联。当前没有可审根因闭环，不交生命周期修复，不改fail-closed。

## 已封存缺 state 候选的覆盖边界

固定候选seal仍为 `b3304e86c35cc319a1fc4ad981c884906075549cbe0df28a2b27ba17a25606ba`，本轮保持不变。其music_follow_missing v1在read首null以及OEM原扫描首null时才capture；空列表没有capture对象，原reason4日志仍照常，**该候选不会为此483个空列表调用新增missing行，也不能解释为什么列表为空**。

候选能补未来同次首null的origin/index/returned/visited/package/local_pm_uid及原有时间/destroyed/replaced事实；不能覆盖空列表的用户/可见范围、完整destroyed→newtoken→rebind链、实际播放/歌词恢复。local_pm_uid不是owner；identity提前失败也不会产生首null行。两级限频/队列/F10滚动仍可缺证，无missing行不排除故障。这组reason4既不否定此前reason9观察，也不把原候选升级为吒友生命周期修复。

## 可执行的下一步

1. 主线可立即执行本目录只读核验：固定Python `-X utf8 -B verify.py verify --expected <本补证seal摘要> --sources`。它核对本目录载荷及原采集/代码摘要；原始媒体仍只保存在原采集目录。本轮实际执行结果见交付消息。
2. 对原候选执行其原只读验封入口，再沿既定独审队列审查固定Java/schema/导出器/SDK证据。主线已通过的是两项验证工具审查，不等于本业务候选独审/集成/出包授权；不改原seal。
3. 下一次若主线已有或自然获得、且另行获准的资料提供故障时间、进程UID/user、包生命周期，先做本地关联，分清成功空列表/查询范围与首null两类分支。不让用户重演故障，不在本轮补采设备。若没有同刻资料，保留未定位；任何空列表/生命周期新诊断只能另经范围确认后设计，不把增加远程API、跨用户查询或猜测重连改动混进原候选。

本目录工具只复算既有资料与固定输入。没有测试/编译/完整构建、Git、设备、业务变更或子代理；验证器修正的主线进度与这里的业务结论分开记录。
