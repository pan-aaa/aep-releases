# 新吒友会话歌词：Standards 设计压力核查

2026-11-19。结论：可实施。准入依据是当前合法会话声明的录音文档和原歌手；不要求补造上游 seq，也不把缺 seq 当作经验文档路线的阻断。必须落实下面的本地失效门，才可接受后续候选。当前没有候选实现接收结论。

本记录绑定 root 在本轮确认的修订设计：Identity 与 document 分门、source 曾接收后的同 base hold、extras 被动入口、原 metadata 保留及投影对象复用。已读的 CANDIDATE-DESIGN.md 初稿仍有 ready-only artist、同代文档替换、timer可重搜的旧描述；该初稿仅作为历史输入记录，不是本记录接受的设计。作者须对齐 root 已确认修订后交候选。

## 合同与独立核查事实

- specs/enhancement-roadmap/spec.md:87–90 要求分级接入、可靠回退，防止旧异步覆盖、切源残留、空词、乱序和销毁后更新；117 明确经验会话歌词可先交付，不能混称严格供词完成。docs/music-source-support.md:12 保留经验元数据/状态非原子限制。新路线符合该层次，严格路线仍开放。
- lj8.a:65–169 新建 Bundle，VERSION 为 putLong(1)，其余固定字段 String；先删除旧 LYRIC/ARTIST，再写非 null 值。PlaybackService.s:2886–3051 把当前 MediaItem ID、metadata、服务快照交 kj8；eb2.h:483 确实到 MediaSession.setExtras。
- oy0:2303–2400 从当前 Song 直接取 id、原 Song.c 和仅同 id 的歌词，构成 mj8。kj8:80 将 mj8.c 保留到 v3；ready:523、同 id unavailable:536/550、loading:563 均传原 artist。错 id 的 loading:144 和空 id 的 unavailable:111 清 artist。没有 metadata.artist fallback。
- sw5:2143、2464–2560 的兼容选项可将当前歌词行经 ex5.d1:28746–28984 写入标准 ARTIST。只读 LRC 而不处理该字段会使现有 Song.same 将每句当作曲目变化；歌手修正有独立必要性。
- mj8 只有 id/lrc/artist，lj8 只有 id/state/lrc/artist；不存在可供验证的 seq/revision/发送时钟。双 metadata/header 只能围住被观察到的变化，不能证明原子事务或看不见的 A→B→A。

## 最小接口和两道准入

保留 BrowserSession、ExternalLyrics 的现有接缝。纯解析适配器不持有 controller、Context、handler、token 或控制权，只产生有界不可变的 Identity 和可选 document 输入。不要另建 Owner/Follower、lease、请求链或 LyricProtocol transport。

Identity：只在当前合法 io.neta.music controller、原 stamp/Binding/token/成员/签名 UID/路由门成立时读取；VERSION 必须为实际 Long(1)，MEDIA_ID/STATE/ARTIST 必须实际 String，STATE 仅 ready/loading/unavailable，ID非空有界并完整精确匹配当前稳定 metadata，原 artist 非空且≤既有512字符。两次 header 与 id/title/album/duration稳定，可信原 artist 两次一致。已知污染的 raw ARTIST 可由这个同次原 artist 投影后比较；不能忽略其他字段。

document：Identity 成立后，仍只接 ready + String LRC + LyricDocument 现有限界与解析成功。MAX_CHARS=65536、MAX_LINES=1024、MAX_LINE_CHARS=1024 保持；先长度检查，再相等比较/解析/缓存。源 ready 的131072字符和基本正则不替代本地parser。既有parser可跳过非时间戳行，不夸称新加入逐行严格验证。LRC缺失、错类型、超界、全空或解析失败仅拒绝文档；header失效才清除原 artist 投影。

projection：仅用 MediaMetadata.Builder(raw).putString(ARTIST,original).build() 的当前输出副本，保留全部控制/自定义字段；绝不覆 BrowserSession.metadata/state，不改 delegateSameMetadata、StrictOwner 或 proof。副本还须对应实际将发布的 raw metadata；不能拿现场 A 的 extras 修饰仍缓存 B 的元数据。相同 raw对象+相同合格publication输出复用同一副本，因为 SourceRuntime:606/683/731 会因 metadata对象变化 cancelSeek。memo仅当前 Binding，失效或换 raw/曲目/token/stamp 即丢。

## 必需压力表

| 场景 | 必需结果与最小处理 |
|---|---|
| wrong app、签名/UID/成员变化、非唯一token、过期stamp/路由 | 沿原门拒绝/关闭；extras不能恢复权力、另选controller或延长lease。 |
| metadata A、header B；双metadata或双header不一致 | 当次Identity和文档无效，清当次投影；不能按标题或到达顺序猜配。 |
| VERSION 为Integer/字符串、未知state、ID/ARTIST错类型或过界 | header拒绝，退休旧source文档和投影；不coerce、不沿用旧artist。 |
| 同ID loading/unavailable且header合法 | 可保留本次原artist投影；立即退休旧source文档/frame，显示媒体信息；不能只看request!=null继续旧词。 |
| ready但LYRIC缺失/错类型/超界/本地parse失败 | doc-only拒绝；本次合法Identity仍可修正歌手，旧source文档必须清。 |
| 合法ready替换已接受的同ID文档 | 先close旧Request/frame，再新Request/本地Track代次；不是上游seq，不复用旧绘制回执。 |
| 重复相同payload、相同本地代次 | 不重复parse、不重建Request/frame/Track、不增加请求/重试；副本复用，避免无谓cancelSeek。 |
| source文档优先于已在途网络请求 | 先取消旧网络Request；原异步回调在refresh前后live()与Request对象检查均保留，晚到不能覆盖source。 |
| source失效后马上旧网络结果到达 | 被关闭Request不可复活；清文档、delivery、frame，再刷新status清屏；不恢复上次网络document。 |
| source本代曾接受，后失效或ready重新到达 | 同base只保留一个抑制重搜标记，丢文档/artist/LRC/frame；媒体信息hold，ready恢复用新代次。标记不构造Track、不放行await/时钟。 |
| 同base ARTIST歌词行抖动、ready/loading交替 | 不重置retriesForSong、不因投影/raw切换当作物理新曲；真实id/title/album/duration或replay/Binding改变才清局部hold。 |
| extras callback首次loading或无效header | 丢弃callback载荷，只在valid后现场重读；必须显式被动/no-search入口。当前publish→observe→refresh原本会start搜索，不能只新增publish()就宣称零search。 |
| extras callback风暴或getter/Bundle异常 | 不额外poll、不recoverNetaControls、不触发广播/网络/重试；本次native失效并清旧native，异常不冒泡打断Browser发布。 |
| next/previous/seek awaiting、null/NONE/STOPPED/BUFFERING、无效clock/speed/duration | 原awaitUpdate/validState门保持；source不能清等待或制造PLAYING，必须撤词；原artist投影不赋播放事实。 |
| 已观察A→B→A、replay/seek回退 | 首个变化就退休A，最后A新Request/epoch；不能复用同ID缓存。 |
| 未观察到B的A→B→A、同ID换了源端歌词内容但无seq | 不能声称严格识别；当前合格文档仅是会话此刻对该录音ID的声明。保留此已知限制，不用本地epoch冒充源端代次。 |
| source/stamp/token换、session死亡、关闭、detach | remove原callbacks/timer/cancel/retire/清投影和hold；旧callback不能写回，Owner/Follower和回退原路径保持。 |
| health、绘制和日志 | origin区分音源文档与经验搜索；不把直接文档记网络fetch；诊断不写歌词/曲名/歌手原文；drawn回执绑定当前frame+本地epoch，编译不等于实车通过。 |

## 可实施结论与后续门

无独立合同阻碍。原artist的可追溯性足够支持三合法state下的Identity投影；整词准入依旧更严。最小实现为一个纯helper、ExternalLyrics当前Binding/Request内source分支、BrowserSession被动事件/输出副本。其余SourceRuntime、Owner/Follower、lease、严格协议与网络预算不变。

候选落盘后逐行核对以上场景及精确差分，再给P级实现结论。本记录没有执行候选、单测、合成事件、设备、Git、生成器或完整构建，也没有写生产或metadata。静态事实不解释旧0.0.10窗口或今日具体匹配失败原因。
