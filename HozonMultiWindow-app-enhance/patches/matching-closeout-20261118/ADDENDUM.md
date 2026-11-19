# 新鲜车1V223窗口：匹配拒绝与全局空状态门

2026-11-18，Asia/Shanghai。只读取主线已采集的指定目录 `.work/car1-closeout-20261118T212154/`、当前权威代码和已有版本差异；本子任务未执行设备、网络、播放、构建、单测、合成事件、生产或Git写入。

**确认V225仍保留全局任一会话state=null即拒绝自动跟随的覆盖限制；不能把V225的OEM冲突修补当作此路径已经解决。** 该拒绝链在新鲜日志中重复出现，但不等于952次用户可见故障，也不能解释同连接里所有歌词失败。当前显式吒友路线仍完成过匹配，request10/20分别在词库歧义与标题门拒绝。

## 这次输入确实来自哪个版本

主线留存 `BASELINE.json`：2026-11-18 21:23:52+08:00，API30、目标PID10492，实际挂载APK SHA256 `9352c2815f85b91486dd1335511227e11c1056df12e31eeb6ac457d79f9f0481`，主线已精确关联V223。V225及11/16–11/18静态增量均不能计为本窗口已安装。总导出读13,927,685字节，7467事件，input_errors/rejected_or_truncated均0；有界保存、限流与轮转仍限制窗口完整性。

`FOLLOWUP-QUERIES.json`记录主线21:44:28.298938+08:00只读PM查询退出0，当时UID10028对应 `com.netease.cloudmusic.iot`。这是**查询时刻的PM映射**，不证明过去全部952行同一token、历史安装生命周期或session-owner UID；sharedUID/token更替仍不能由该数字排除。21:44:27的配置读取显示当前 selected_key 为吒友，独立管理项为吒友/另一独立音乐应用，OEM成员为网易/蓝牙/QQ。这些当前配置不能反推全天目录历史。

## 两次搜索失败可以精确落在哪一门

| 真实窗口 | 原V223证据 | 与V225的关系 |
| --- | --- | --- |
| 17:24:41，flow9/request10，selection4/connection18 | 检查3项，3项标题/有效/歌手通过，2项时长通过；前两候选为不同id_group，时长差均0且eligible=1，第三项时差80657ms。请求最终candidate_ambiguous | V225只增严格专辑消歧；本证据不能保证它能解开，也不能单凭v6断言它必仍失败，见下文 |
| 18:25:47，flow19/request20，同selection/connection | 3项title_pass全0；诊断独立计算的artist_pass也全0。前两项虽时长差0但album_relation=2、eligible=0；最终title_mismatch | 给定同一源输入与同一搜索回复，V225原标题门仍拒绝，专辑分支不会使标题不符项变成合格项；新包没有修正这类曲名差异 |

该连接还有request12/14/16/18四次match_outcome=3，不能描述成吒友整条媒体/取词路线全部失效。成功请求属于不同flow，亦不能反推某次失败同曲后来自动恢复。

独立读取同目录`health-export/lyric_health.csv`补强了失败后的结果：request10有4条active/connected_cached/metadata ready/PLAYING，状态为inflight1条、failed_held3条，后3条明确candidate_ambiguous，4条均document none/rows zero；request20有3条connected_cached/metadata ready，active2条、sleep1条，PLAYING2条/PAUSED1条，inflight1条、failed_held2条，后2条title_mismatch，3条均document none。request20最后一条root_hidden还区分了窗口隐藏。由此可证这些请求未取得文档，不能描述成“文档已到但歌词渲染消失”；metadata ready仅是字段形状/可读性门，不证明原曲名歌手语义正确，历史提交/绘制累计计数也不证明当前请求有词。

**v6不能冒充v9。** request10前两候选的v6 album_relation均1，但 `SearchCandidateDiagnostics.java:64–68/:79–87` 的历史专辑比较删除标点等字符，且只取album或al的一个对象；V225 `HistoricalLyricsClient.java:183–224` 保留标点/版本字样，并检查所有并列行、双字段和同ID一致性。因此目前只能确定旧规则下二者都与源专辑等价。若新严格归一化后二者仍都精确匹配，则exact_album_ids=2，V225必继续拒绝；若新严格规则恰能唯一且全部完整，则可解。没有原始同次字段或真实v9，不能选择其中一种当事实。

request20的format/control/edge-ZWSP计数均0。没有真实曲名/歌手原值和版本差异依据，不能诊断为影视后缀、隐藏字符或吒友ARTIST词行污染，也不能取消歌手/标题门来凑成功。

## 952条STATE_MISSING能证明什么

`music_follow.csv`共962条，其中952条reason9、detail origin1，均null_source=0、null_known=0、null_uid10028、null_updated1789816337163。detail origin1表示 `read(true)` 的扫描来源，**不是**Owner的intent_origin1“显式选择”。952条的playing前缀为0/1/2各304/531/117条。

- 当前 `PlaybackSourceFollower.java:223–240`依次检查每个Watch：先身份，再直接getPlaybackState；`:227–228`遇null立即返回STATE_MISSING。它尚未完成后续全局PLAYING与同包token计数，所以playing只是已遍历前缀，tokens=0表示未计数，不是实际无token。
- **117条前缀已为2，已观察到至少两个不同Watch/token为PLAYING。** 即使空状态源后来提供真实非播放状态，这些扫描仍不能满足唯一PLAYING，不能把它们计为“只要处理null就会成功”。其余835条的完整总数未知，不能当作唯一源的正向证据。
- null_source0/null_known0只表示没有输出external目录映射。`SourceCatalog.java:54–60`的OEM项本来不绑定包名，`PlaybackSourceFollower.java:371–372`也只输出external映射；它不证明该会话非音乐、不可信或可忽略。当前PM映射指向原厂网易更不支持按“无关应用”白名单绕过。
- 同一UID/更新时间不证明952条均为同一token；日志没有公开原始token，不能用目前会话快照补签历史token身份。

## 从空state到UI退役及恢复的当前调用链

1. `PlaybackSourceFollower.run:87–89 → reject:112–115`在reason9时调用`SourceRuntime.followUnavailable`并记诊断；`:110`仍安排2000ms兜底，Watch真实playback/list变化也会请求150ms后扫描（`:68–70/:294–301`）。所以现有代码不是遇null后停止重试；上游恢复可被自然重新观察。
2. `SourceRuntime.java:537–544`只退役 `followedBinding && followedToken!=null` 的**自动**路线，先交还观察权，再关闭Browser、刷新connection并清显示。显式Browser不因这条全局扫描失败就被此方法清空。
3. 自动Browser自身发布/控制还会经 `BrowserSession.java:382–386 → SourceRuntime.followTokenValid:526–528 → Follower.permits:118–126 → read(false)`重新检查同一全局门，故旧自动token不能仅凭曾经成功继续冒认当前唯一。
4. 交还Owner也不能绕过：`SelectedObservationOwner.java:308–319`可先找回已验证所选token并订阅观察，但`offer:358–379`的proof valid会再执行`read(!explicitPublic,verifiedToken)`。非显式公共权限为global=true，`:434–438`任一state=null仍拒绝；新token建立的`:324–338`也要求完整全局门及两次真实PLAYING确认。`SourceRuntime.acceptObservation:743–750`还经seedContinued/permits做最终检查。
5. 已有的合法例外是**同进程真实显式选源的公共路线**：Owner仅在`origin==EXPLICIT && seed.explicitPublic`（`:172–174`）建立explicitPublic；这时所选包读仍核身份、权限和同包唯一token，新token仍须PLAYING。另 `Follower.recoverSelected:265–285`在全局计数前尝试原显式同包恢复，但`SourceRuntime.selectedRecoveryStamp:646–652`要求原显式锚点、版本/UID、成员、非自动路线及可恢复Browser。它不能把自动/恢复历史选择升级成显式授权。

新Owner日志392条中391条属于自动manstep选择selection3（connections10–16），吒友仅有selection4/connection17的一条intent_origin1 observed。全局reason9有765条发生后来的selection4/connection18，而该连接仍完成了4次匹配；这是“全局新自动跟随受限”与“当前显式吒友可用”并存的证据。不能把自动manstep反复handoff拒绝直接套为吒友本次取词故障。

## V225与11/18修订能否覆盖

V223→当前的忽略行尾差异Git对照显示：Follower的null立即返回、同包唯一token和多PLAYING门未改；V225去掉旧OEM冲突对独立公共路线的全局否决，并补首次身份读取重试。Owner增initial anchor补全/委托对账，但global=true的null门不变。11/18的closed Binding重建、attach补seed及NetaControls重建亦不改变这些门。因此：

- **全局空state对自动跟随的可用性限制在V225和当前源码仍在。** 不能保证只更新V225即可恢复此次所有自动切源；也不能将这个既有明确安全合同直接定性成新编码缺陷。
- 11/18补seed只补合法凭据遗漏，不授权接受空状态或跨包新token；不能以它已完成为由关闭该限制。
- request20标题拒绝没有新匹配修订覆盖；request10是否获严格专辑唯一性仍缺足够字段或真实v9。

## 不放宽身份/唯一性门的修复可能性

目前没有证据支持一个能在未知状态持续存在时仍安全选中新自动音源的宿主补丁。null并非NONE，不能略过未知会话、按包名排除原厂网易、采用“上一条非空状态”冒充现在状态、自动升级为explicitPublic，或猜测音频焦点。

可继续的方向有明确边界：

1. **源端真实状态/生命周期修复。** 对确切阻断token核实源应用为何发布活跃session却返回null；若能证明源端遗漏真实PlaybackState发布或会话未按实际生命周期注销，修复权威源端后，现有事件/2秒重读即可自然重新准入。必须由源端真实语义支持，不能在桌面生成NONE充数。当前PM映射尚未达到该根因证明。
2. **沿用已有显式所选源恢复权限。** 真正的显式公共选择可以不要求所有无关包的state，但仍保留所选包UID/签名/版本、同包唯一token和新token PLAYING门。当前已存在这条路径；新日志的显式吒友可用说明不能笼统再造同类修复，也不得把自动路线静默转成显式路线。
3. **诊断可补全，不冒称修复。** 若未来需区别“唯一性已否决”与“仅完整性未知”，可在保留原STATE_MISSING拒绝结果的前提下另收有界完整扫描事实，标出已知PLAYING下界及unknown数量。它只能减少“前缀计数”误读，不能令缺证的自动选择通过。本次不实施，当前117条已有足够边界证据。

本次可以关闭的是“缺少新鲜现车版本与拒绝分支证据”的调查缺口；不能关闭自动跨源、全部匹配成功率或严格源端供词。没有新增生产候选；后续应按主线当前真实窗口及源端合同定点推进。
