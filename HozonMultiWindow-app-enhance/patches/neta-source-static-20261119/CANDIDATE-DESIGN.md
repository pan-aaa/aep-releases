# 受限的吒友会话歌词文档候选设计

状态：root 已同意制作隔离候选；先完成事实与此设计，再写 candidate 并用真实工具编译/验证。生产、metadata、Git、设备均由 root 独占，本子代理不写。

当前源码修订 r2：r1 原像与封存材料保留在 `revisions/r1/`。按两轴审查，纯投影往返语义只适用于本次/前次合格身份头或同 base 的已接收 source marker；普通从未有合格头的经验路线保留既有 artist 变化确认与预算。新增投影公开入口自己的现场资格读取抛 RuntimeException 时清投影并返回 raw，不扩大 BrowserSession 原 valid 门的 catch。真正 base 改变/replay 清 projection publication memo；通用 cancel 不为同 raw 的 seek 确认制造 metadata 对象变化。

## 目标和明确语义

对当前合法的 `io.neta.music` controller 提供的 V1 ready 整篇 LRC，在既有 `ExternalLyrics` 文档路线中优先显示“音源歌词”；同时用已证来自原 Song.c 的 artist，恢复本地曲目身份和卡片 metadata 副本的歌手。身份头和文档拆成两道门：有界、类型正确、同媒体 ID 的 ready/loading/unavailable 身份头可恢复 artist；文档还必须 ready 且通过既有解析器。此路线不提交 `LyricProtocol`，不声称源端原子采样、播放代次、逐事件原生身份或原平台原词。

没有 revision 本身不否决整篇文档。A→B→A 的当前同 ID 文档可以作为源会话此刻声明的录音文档，仍必须新建本地 Track/Request 代次，不复用上次 A 的缓存、frame 或回调。未观察到 B 的切换无法被当前接口证明，必须如实保留该限制。

## 最小修改范围

1. 新增一个 package 内小 helper `NetaSessionLyrics.java`：只负责五个固定键的严格类型/version/state/ID/边界检查、完整快照相等与 metadata ARTIST 副本；不持有 controller、Context、handler、token、Owner 或 transport，不注册、不搜索、不联网。
2. `ExternalLyrics.java`：在同一 Binding/Request/Track/frame/present 路线中增加一个 source-document 分支；在真实双 metadata/双相关 extras 的现场采样中验证原 artist/LRC，优先显示合格文档。记录本地文档 origin，状态用“音源歌词”，直接文档不伪装成发起网络 request。
3. `BrowserSession.java`：增加最小 `onExtrasChanged` 事件触发（忽略其 payload）；输出到卡片和 SourceCapabilities 的 metadata 可用合格快照构造副本。保存的原始 `metadata` 字段、delegate 对账输入、控制器、控制字段和所有现有 route/valid 门均不改变。
4. `SourceCapabilities.java`：root 追加批准的最小 origin 接缝。保留原 `lyrics(stamp, reason)` 的“经验匹配”行为，增加显式 `sessionLyrics(stamp, reason)` 入口；两者共用同一 facts、lyricGeneration 与 refresh 规则，不按 reason 内容猜来源。

候选复制每个生产文件时固定原像 bytes+SHA-256，所有差异只落 `candidate/`；root 仅按已审 delta 集成，禁止全文件覆主线。

## 身份头准入门（全部必须满足）

- 调用来自现有 BrowserSession 合法选中路线；stamp/current Binding/token/package 与原有身份门仍有效。helper 额外只接受 exact package `io.neta.music`。
- 现场 metadata 的 MEDIA_ID 非空、受既有 512 字符边界限制，且与快照 MEDIA_ID 完整 String 精确相等；无标题/歌手猜配。
- V1 必须是实际 `Long(1)`；MEDIA_ID、STATE、ARTIST 必须为实际 String，不做 coercion。STATE 只接受 exact `ready`、`loading`、`unavailable`。ID 和原 artist 先做 512 字符非空及控制字符边界检查，再比较或存入局部状态。
- 两次相关 extras 身份头一致，两次现场 metadata 在恢复同一原 artist 后的 id/title/artist/album/duration 一致。每次 getter 后立即复制并读取对应 Bundle。它们只是观测变化围栏，不称原子事务，不证明 ABA 或源端播放代次。
- 现有 validState、原播放时钟、duration/speed、awaitCommand 确认门完整保留。extras 不能把 NONE/null/STOPPED/BUFFERING 变成播放，不能提前清 awaitCommand。

## 文档准入门（在身份头门上增加）

- STATE 必须 ready，LYRIC 必须是实际 String，且先限制在既有 `LyricDocument.MAX_CHARS`（65536 UTF-16 字符）内，再做相等比较、解析或局部 memo。两次歌词观察必须相同。
- 使用既有 `LyricDocument.parse`，不修改 1024 行、每行 1024 字符、时间秒值与有效文本等现有规则。解析器可忽略非定时行，不能概称任一坏时间戳都导致整篇拒绝。
- 缺失、错误类型、超长、两次不同或解析拒绝只撤下文档，不否决其他条件合格的原 artist 身份头；拒绝 memo 不保存超界 LRC。
- 同一 Binding 的同一当前本地代次内复用完全相同 payload 的解析结果，包括拒绝结果；不每秒重新 parse。不设 token/track 以外缓存、不新增轮询、不制造 seq、时间或 revision。

## ARTIST 修正的必要性和边界

源端 `lyriconProviderEnabled` 把当前歌词行写进标准 ARTIST；只增加 LRC 消费会让既有 Song.same 每行取消，且卡片仍显示歌词当歌手。因此修正是这次源协议适配的一部分。

只在身份头门通过后采用快照原 artist，文档是否 ready/可解析不影响这道独立身份门。恢复只用 `new MediaMetadata.Builder(raw).putString(ARTIST, originalArtist).build()` 形式的副本；保留 MEDIA_ID、TITLE、ALBUM、DURATION、HeartRating、全部 `io.neta.music.metadata.*` 及其他字段。身份头未通过时返回原 metadata，不猜歌手、不解析标准 ARTIST 文本、不改源端 metadata。

卡片修正和 ExternalLyrics 稳定身份使用同一份当前已验证身份头，避免两套检查或重复 parse。原始 BrowserSession.metadata 留给 delegate 对账。卡片副本还必须与实际待发布 raw metadata 的 id/title/album/duration 完整匹配，不能用 A 的 extras 修正缓存的 B。Binding 内 memo 仅绑定同一 raw 对象及当前完整合格 publication：重复发布返回同一个副本对象，避免 SourceRuntime 把无意义的新对象当作 metadata 更换而取消 seek。身份头、受界 payload 或资格失效时清 memo，不跨 binding/token/stamp 缓存。

## 更新、优先级和清除

- 合格 source ready 文档优先于同代次搜索文档；切换时退役旧 frame/Request，并让旧网络晚到回调因既有 live 检查失效。
- 相同 payload、同本地代次重复 callback 不重新解析、不新建代次、不发搜索。源文档丢失、替换或重新 ready 时退役旧 Request/frame；每次重新接收文档使用新的本地 epoch，不能复活旧 frame。
- 缺失/不符/非 ready/解析拒绝立即撤下源文档。某 base song（id/title/album/duration）已接收源文档后，源失效便保持媒体信息，直至源恢复或实际 base/replay 改变；只存有界 base marker，不保留旧 artist/LRC，防止下一次旧 timer 用污染 ARTIST 发起搜索。
- extras 专属 callback 忽略传入 payload，只重读现场文档与输出，绝不搜索、重试或调用 recoverNetaControls。尚未接收源文档的普通曲目仍可由原有 metadata/state/timer 入口按既有预算搜索。纯 artist 投影/原文往返不重置 retry 预算，不作为播放命令确认。
- source切换、stamp/token变化、session死亡、metadata变化、replay、invalid playback、awaitCommand、关闭都执行既有 Request/frame 取消与解析 memo 清空，不跨代次复用文档或 frame。artist 投影仅凭当前两次严格身份头及 metadata 围栏资格；头失效或 Binding 关闭即清除。
- extras/header/parser 异常要撤销当前源投影/文档并继续 raw publication，不得使 BrowserSession 整条发布中断。
- 局部状态分别标注“音源歌词／等待卡内显示”“卡内已显示（音源歌词）”；经验搜索原状态不变。诊断不写歌名/歌手/歌词原文，不将直接文档记录为网络 fetch。

## 验证与审查交付

只在本目录与对应 `.work/neta-source-static-20261119/` 输出：生产前像清单、候选源码、精确 diff、修改与证据映射、真实 javac 编译、D8/ABI/类入口回读、完整 class 闭包/逐类 smali 摘要和所有工具/产物 hash。使用本轮原真实工具与现有 Android classpath，不做完整 APK 构建、单元测试、合成事件、网络请求、播放操作或设备写入。候选生成如实报告 installed=false；不放宽旧宿主校验的 installed 断言。候选专用检查如绑定候选源路径，逐项说明绑定差异；root 正式生成后可沿原模板验证。若发现 ABI、接口门或 reviewer 指出的具体问题，先修候选再交 root。
