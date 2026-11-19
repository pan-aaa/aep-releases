# 曲名、歌手与“不唯一”收尾审查

2026-11-18，Asia/Shanghai。基线 main `0bcf341563d84ad79a576a89b377c23f198d4e15`。只审查本地权威 Java、生成 smali、指定历史证据和 V225 发行记录；没有设备、网络、播放、构建、单测、合成事件或 Git 写入。仅写本目录。已读 app-enhance SKILL/SOP；祖先及项目根没有 AGENTS.md。

结论：**不能把“歌名/歌手不符、音源不唯一”整体记为已解决。V225 已交付严格专辑并列消歧这一有限修订，以及合法公共路线的跨源显示优先级修订；原曲名/歌手拒绝、真实多 token/多 PLAYING 仲裁和严格源端供词仍未闭环。** 当前指定范围没有发现新的、证据足以支持生产改动的静态缺陷。

## 必须区分的现象

| 现象 | 目前可证明的行为 | 收尾状态 |
| --- | --- | --- |
| 卡片歌名/歌手本身错误，或已接受歌词却属于别首 | 外部卡片直接显示源 metadata TITLE/ARTIST；取词是经验匹配，双 metadata 围栏只排除观察到的变化，无法证明源端原子身份或字段语义正确 | 未证明根因已修；需要真实同窗口输入与画面，不能由拒绝日志代替 |
| 曲名/歌手匹配拒绝后没有歌词 | 原精确归一化匹配仍在。失败发生于选定目录 ID、下载 LRC 之前；拒绝是在避免误配，并非成功率问题已解决 | 继续开放；不能把“保守拒绝”计为已修复 |
| 词库候选多个不同 ID 并列 | V225 仅对通过原门槛且最小时长差相同的多 ID，使用完整、严格一致、恰好一个 ID 精确匹配的专辑消歧 | 代码与成包完成；自然正样本 0，实际效果待验；其余歧义继续拒绝 |
| 同包多个系统 session token | Browser/Follower 均继续拒绝或交回；不挑第一项、不凭 PLAYING 随意缩小同包 token 集合 | 安全边界保持，没有自动消歧实现；与词库候选无关 |
| 多个播放器都 PLAYING，或未加入音源目录 | Follower 继续 MULTI_PLAYING / NOT_JOINED 拒绝 | 没有一般音频焦点仲裁；未加入独立应用需用户通过既有管理入口主动加入 |
| 合法唯一公共会话被旧 OEM 冲突阻塞 | V225 只拒绝本次矛盾 OEM 通知，不再全局撤销独立公共路线；公共路径仍自行满足身份、成员、唯一会话等门槛 | 静态修订及成包已完成，A→B→A 自然验收仍开放 |

## 当前精确代码与生成接线

路径均相对工程根，行号为本次现存文本。

- `target/java/com/hozonauto/netahome/dockcard/media/HistoricalLyricsClient.java:63–70`：标题+歌手搜索，limit=3；先 `match` 得到目录 ID，再请求 LRC。`:123–151`：前三项、归一化曲名相等、有效 ID/时长、候选歌手或其拼接相等、时差≤8000ms、最小时差。`:160–172`：只有不同 ID 的最小差并列才进入专辑；曲名/有效字段/歌手/时长分别拒绝，仍歧义则抛 `ambiguous_candidate`。`:183–217`：全部并列行专辑完整，同 ID 行一致，album/al 同时出现须一致，恰一不同 ID 与源专辑相等才接受。`:220–224` 保留专辑标点及版本字样。
- 对应 `target/decoded/smali_classes3/com/hozonauto/netahome/dockcard/media/HistoricalLyricsClient.smali:982` 为 match；`:36` 为 albumChoice；`:263` 为 candidateAlbum；`:1864` 是最终 ambiguous_candidate 拒绝；`:1961/:2009` 为两套归一化。当前 Java 和该生成 smali 相对 V225 源提交 `4e07e165…` 的 Git 差异均为空。
- `ExternalLyrics.java:65–74`：歌曲身份含 id/title/artist/album/duration；`:113–121` 双 metadata 围栏明确不是源端原子事务；`:124–156` 变化/回放取消旧请求并重新准入；`:224–243` 交付前再核当前 binding、request、token 与真实 metadata/state。`:291–305` 的曲名/歌手未匹配/候选不唯一文字是失败回退提示，不能当作卡片实际显示了错误歌名的证据。
- `SourceCard.java:60–70` 直接把 metadata TITLE/ARTIST 写入标题/副标题，未从歌词搜索结果改写真实歌手。吒友若源端把歌词行写入 ARTIST，桌面仍可能显示该值；这不能由改 matcher 安全解决。
- `sources/BrowserSession.java:359–371`：只允许所选包的一个不同 token；`:167–180` continuationSeed 也要求同包唯一；`:304` attach、`:416` command 再核公共路线唯一性。对应 `BrowserSession.smali:2107/:2204` 为 unique/uniqueToken。Browser 优先的直接服务 token 与公共 fallback 是不同路线，不能声称所有 Browser 都按全局唯一 PLAYING 仲裁。
- `sources/PlaybackSourceFollower.java:223–250`：完整已读集合计 PLAYING，>1 在`:237` 拒绝；同包 token !=1 在`:240` 拒绝；目录/external/joined 在`:246–249` 拒绝。`:227` STATE_MISSING 可提前返回，旧 playing 数是遍历前缀，不能反推完整候选数或 token 唯一性。对应 `PlaybackSourceFollower.smali:582` 的 read(ZZ)。该 Java/生成基础 smali 相对 V225 差异为空。
- `PlaybackSourceFollower.java:163–167`：OEM 冲突只拒绝当前 OEM 接收，保留独立 public 事实。`SourceRuntime.java:583–610`：成员、permits、原 token 与选择意图门仍在，实际 `followSelection → connectObserved`；`:537–544` 非唯一等失败时退役自动路线。对应 `PlaybackSourceFollower.smali:1988` acceptsOem、`SourceRuntime.smali:3921` followPublic。

## 已有真实事实与已入包版本

1. 留存车1 2026-11-12 07:31 窗口有两次 `title_pass=0`，没有该窗口的 artist_mismatch 或词库歧义样本；不能把后来另一 flow 的成功当作同曲恢复。`patches/neta-selected-observation-research-20261112/REPORT.md` 的“五种问题分别看”及 `patches/neta-public-metadata-followup-20261112/REPORT.md:119–121`保留此边界。后者`:7–11/:83–95`静态证实**所研究吒友0.0.4/code4**可把当前歌词行公开为 ARTIST，但没证明故障现场开关状态，也不能解释 title_pass=0，更不能直接外推现车版本。
2. 留存车2 2026-11-12 request72：3项中2项通过标题/有效/歌手/时长门槛，最小差不同ID并列；取 LRC 前失败。原具体候选专辑/版本缺证，不能用新在线搜索补签旧响应。见 `patches/search-ambiguity-root-receipt-20261112/REPORT.md:3–9`。V222 的 v6 只是诊断，V223/V224 未关闭歧义。
3. **V225** (`multiwindow-05.33.33-20261115-191709351`) 已含专辑严格消歧、公共/OEM优先级修订、首次身份/anchor恢复、委托静默对账和临时失败对象15/60秒两次定时重试；`docs/media-v225-local-release.md` 与 `patches/v225-final-reception-root-20261115/FINAL-RECEPTION.json`记录唯一完整入口/终验/冻结前后均0，runtimeVerified=false。APK SHA256 `426ff64b4f2a937b48844d91c761a3cf6a0ad78c8a9ad96bd0359da7614b76b3`。本轮未重打包或重新终验；当前 Java/生成接线对照现存发行证据，并未冒称当前所有源码已经进该包。
4. **尚未进入新APK**：11/16 v10暂停边界诊断、11/18 `current.closed` 绑定重建、异步 Browser attach 补 seed、closed NetaControls 回调重建。`ExternalLyrics.java:41`、`BrowserSession.java:310–320`、`SourceRuntime.java:790–796`可见恢复修补；它们不放宽 matcher，也没有针对 title_mismatch 或同包多token引入新匹配能力。详情指定两份11/18静态记录。已有静态链不能认作现场根因关闭。

## 最小自然验收窗口

所有窗口先核实际挂载 APK SHA、播放器版本、设备/时区、前后 PID、精确操作时间，覆盖前后至少10秒；原始曲名/歌词/token只留 ignored `.work`。本会话不执行或索取设备操作。

- **歌名/歌手“显示错”**：同一源真实播放器画面、公开 TITLE/ARTIST/MEDIA_ID/ALBUM/DURATION、卡片画面与同 token/selection/connection 时间边界。先判究竟源字段错误、桌面旧回调、还是只出现匹配失败提示。若是吒友 ARTIST 被词行替换，必须先确认实际版本和当时设置/公开字段，不能删歌手门或把歌词行当身份。
- **拒绝无词**：同 flow/request 的 v4筛选计数、v6前三候选投影、request_failed，加真实源 metadata；要优化别名或版本匹配仍需同次真实候选字段/版本依据。title_pass=0 只证明门槛未过，不证明具体后缀/零宽字符/源字段根因。
- **专辑消歧**：V225或后续新包自然产生多ID最小差并列；同 request v9 `decision=2` 必须 tie_ids≥2、source_album=1、tie_albums_complete=1、exact_album_ids=1，并随后 matched→document→frame/实际可见正确词。decision=3 属仍拒绝，不能算问题已解决。源/候选专辑缺失、冲突或多匹配继续保守回退是预期边界。当前真实v9正样本0。
- **同包多token/跨源**：现有已加入A/B的自然A→B→A，关联 music_follow `reason/sessions/playing/tokens`、music_route、metadata与画面；需要委托补发布时另用 `export_delegate.py`。多PLAYING/同包多token应明确保持拒绝，不能宣称自动音频焦点仲裁完成；若期望选择其中一个，先取得源端会话角色或系统音频焦点的可用权威合同再设计。

## 可交主线的收尾结论

可把“V225有限专辑消歧与合法公共路线优先级代码/成品交付”记为已完成；可在后续整版中一并交付已独审但尚未成包的11/16–11/18诊断/恢复修补。不得把这解释为“歌名歌手不符、所有不唯一均根治”。本轮未找到需新增生产补丁的可证缺陷，建议保持现有门槛，只在对应真实窗口具备后针对实际原因修订。
