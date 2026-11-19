# Neta Music fixed upstream contract audit — 2026-11-19

审计固定于官方仓库 `neta-is-ok/neta-car-music` 的 **`4b7c9d7aba59d4d3596b95babd1fc4b08e6f1d2f`**。官方 API 的 author/committer 时间均为 **2026-11-19 14:23:31 UTC / 北京时间 22:23:31**，提交说明为修订 README 与 0.0.14 实际一致。这里的“当前”仅表示本次查询时的这个固定点，不声称以后的 main 不再变化。网页 main 与 raw/main 曾返回不同缓存版本，因此不以未固定 main 的内容作结论。

一手证据是 [固定提交](https://github.com/neta-is-ok/neta-car-music/commit/4b7c9d7aba59d4d3596b95babd1fc4b08e6f1d2f)、本目录保存的官方 HEAD/tree API，以及父代理取得的固定源码 archive。archive SHA256 为 `a6ecad12e2bec9a72bcb5243830ece0f115100f622c5f2cc6f00740e4962738f`；978 个文件的 Git blob SHA1 与官方固定 tree 对应，SHA256 与父代理 snapshot 对应。脚本和结果见 `pin_snapshot_evidence.py` / `INPUTS.json`。没有执行上游代码。

## 对外发布合同和实际实现

[README 50–66](https://github.com/neta-is-ok/neta-car-music/blob/4b7c9d7aba59d4d3596b95babd1fc4b08e6f1d2f/README.md#L50-L66) 明确发布在 **MediaSession.sessionExtras**，不是广播、文件、主动歌词查询接口，也不是仅存在 MediaMetadata.extras 的正文。必需字段为 Long `VERSION=1`、String 完整 `MEDIA_ID`、String `STATE`（loading/ready/unavailable）；`ARTIST` 是已知时提供的原歌曲歌手；`android.media.metadata.LYRIC` 是 ready 时的整首带时间戳 LRC。

[Models.kt 43–65](https://github.com/neta-is-ok/neta-car-music/blob/4b7c9d7aba59d4d3596b95babd1fc4b08e6f1d2f/app/src/main/java/io/neta/music/data/Models.kt#L43-L65) 定义 `Song.key="$source:$id"`，artist 默认空。 [MusicViewModel.kt 357–366](https://github.com/neta-is-ok/neta-car-music/blob/4b7c9d7aba59d4d3596b95babd1fc4b08e6f1d2f/app/src/main/java/io/neta/music/ui/MusicViewModel.kt#L357-L366) 从当前 Song 导出 ID 和原 artist，仅当 `lyricsKey==song.key` 才附正文，否则正文 null。因此切歌尚未取得歌词不把上一首正文挂到下一首。

[SessionLyrics.kt 34–70](https://github.com/neta-is-ok/neta-car-music/blob/4b7c9d7aba59d4d3596b95babd1fc4b08e6f1d2f/app/src/main/java/io/neta/music/playback/SessionLyrics.kt#L34-L70) 的状态机为：

| 条件 | 实际发布 |
|---|---|
| 当前 mediaId 空白 | unavailable，无正文，无 artist |
| snapshot.id 尚未追上当前 mediaId | loading，无正文，无 artist |
| 同 ID、snapshot.lyrics null | loading，携带 snapshot.artist（可为空） |
| 同 ID、有正文但过 131072 UTF-16 单元或无其支持的时间标签 | unavailable，无正文，保留 snapshot.artist |
| 同 ID、有效完整正文 | ready、完整普通逐行 LRC、snapshot.artist（可为空） |

[SessionLyrics.kt 80–87](https://github.com/neta-is-ok/neta-car-music/blob/4b7c9d7aba59d4d3596b95babd1fc4b08e6f1d2f/app/src/main/java/io/neta/music/playback/SessionLyrics.kt#L80-L87) 每次先移除旧正文和旧 artist，再按本 publication 写入；artist 只判 null，不判空。故“空 artist ready”是源码可达的正式形态，不能把 ARTIST 非空当作接收整份文档的前置条件。这里只证明静态路径，不声称已在实车捕获这一事件。

[PlaybackService.kt 218–222](https://github.com/neta-is-ok/neta-car-music/blob/4b7c9d7aba59d4d3596b95babd1fc4b08e6f1d2f/app/src/main/java/io/neta/music/playback/PlaybackService.kt#L218-L222) 常驻收集 snapshot；[261–266](https://github.com/neta-is-ok/neta-car-music/blob/4b7c9d7aba59d4d3596b95babd1fc4b08e6f1d2f/app/src/main/java/io/neta/music/playback/PlaybackService.kt#L261-L266) 在媒体项/metadata/timeline 改变时发布；[295–321](https://github.com/neta-is-ok/neta-car-music/blob/4b7c9d7aba59d4d3596b95babd1fc4b08e6f1d2f/app/src/main/java/io/neta/music/playback/PlaybackService.kt#L295-L321) 交叉淡化更换 session player 后继续发布，完全相同 publication 去重。没有逐进度发送整首正文。

协议没有 revision、publication sequence、sentElapsed、来源提供器或正文内容哈希。两次 metadata/extras 读取可剔除已观察到的变动，不能据此宣称原子快照；同 ID 内文本和 artist 变动仍只能按当前观察保守处理。

## 通知歌词开关与原歌手

[LyricsSettingsScreen.kt 257–265](https://github.com/neta-is-ok/neta-car-music/blob/4b7c9d7aba59d4d3596b95babd1fc4b08e6f1d2f/app/src/main/java/io/neta/music/ui/settings/LyricsSettingsScreen.kt#L257-L265) 的“显示当前歌词”开关明确替换系统媒体条第二行歌手。[MusicViewModel.kt 4312–4355](https://github.com/neta-is-ok/neta-car-music/blob/4b7c9d7aba59d4d3596b95babd1fc4b08e6f1d2f/app/src/main/java/io/neta/music/ui/MusicViewModel.kt#L4312-L4355) 在关时恢复 `song.artist`，开时按 100ms 本地时钟选当前行并替换 MediaItem.artist，原 ID/地址不变；HLS/DASH 等不支持仅 metadata 替换的源保持原歌手。通知行缓存同时检查歌词 key、设置和原文变化，支持同曲晚到正文。

对外 SessionLyricsSnapshot.artist 直接来自 Song，不来自通知 metadata.artist；[SessionLyrics.kt 48–64](https://github.com/neta-is-ok/neta-car-music/blob/4b7c9d7aba59d4d3596b95babd1fc4b08e6f1d2f/app/src/main/java/io/neta/music/playback/SessionLyrics.kt#L48-L64) 补缺失 ar 时也使用它。因此完整 ID 合格后才能投影原 artist；头失效时不能沿用旧 artist，更不能把当前 raw 歌词行当作在线搜索歌手。

## 获取顺序、缓存与取消

[MusicViewModel.kt 4277–4305](https://github.com/neta-is-ok/neta-car-music/blob/4b7c9d7aba59d4d3596b95babd1fc4b08e6f1d2f/app/src/main/java/io/neta/music/ui/MusicViewModel.kt#L4277-L4305) 先取消旧 lyricsJob；先取本地库原流程或当前平台歌词，保留非空原文，再执行统一在线兜底，最后回填同一个 `lyrics/lyricsKey`。挂起后重读 base，取消异常向外传播，完成前检查 isActive。

| 层次 | 固定源码中的顺序与边界 |
|---|---|
| 原平台 | [MusicRepository.kt 55–56](https://github.com/neta-is-ok/neta-car-music/blob/4b7c9d7aba59d4d3596b95babd1fc4b08e6f1d2f/app/src/main/java/io/neta/music/data/MusicRepository.kt#L55-L56) 直接委托歌曲原 provider，不承担跨平台兜底。 |
| 本地歌词 | [LocalLibrary.kt 811–864](https://github.com/neta-is-ok/neta-car-music/blob/4b7c9d7aba59d4d3596b95babd1fc4b08e6f1d2f/app/src/main/java/io/neta/music/data/local/LocalLibrary.kt#L811-L864)：同名 LRC 优先开关开时先 sidecar，再匹配平台；关时先匹配平台再 sidecar；最后网易云盘副本的匹配歌词。WebDAV 需依赖匹配。 |
| 同名文件 | [LocalLrc.kt 12–50](https://github.com/neta-is-ok/neta-car-music/blob/4b7c9d7aba59d4d3596b95babd1fc4b08e6f1d2f/app/src/main/java/io/neta/music/data/local/LocalLrc.kt#L12-L50) 大小写不敏感同 basename、最大读 512 KiB，支持 BOM/UTF-8 和 GB18030 回退，只检查存在时间标签，不校验 ti/ar 身份。 |
| 内嵌歌词 | 本固定点没有发现本地音频 USLT/SYLT/embeddedLyrics 读取路径。[LocalMetadata.kt 12–58](https://github.com/neta-is-ok/neta-car-music/blob/4b7c9d7aba59d4d3596b95babd1fc4b08e6f1d2f/app/src/main/java/io/neta/music/data/local/LocalMetadata.kt#L12-L58) 读取的是标签、技术参数和内嵌封面；不能把“内嵌封面支持”写成“内嵌歌词支持”。全 main 源码关键词搜索亦无对应命中。 |
| 指纹 | [LocalMatcher.kt 132–171](https://github.com/neta-is-ok/neta-car-music/blob/4b7c9d7aba59d4d3596b95babd1fc4b08e6f1d2f/app/src/main/java/io/neta/music/data/local/LocalMatcher.kt#L132-L171) 取本地音频样本、算网易指纹、识曲并按时长挑结果，用于本地曲目匹配；不表示每次歌词查询都重新录音或算指纹。 |
| 在线兜底 | [LyricsFallback.kt 25–64](https://github.com/neta-is-ok/neta-car-music/blob/4b7c9d7aba59d4d3596b95babd1fc4b08e6f1d2f/app/src/main/java/io/neta/music/data/lyrics/LyricsFallback.kt#L25-L64) 原文已有有效同步歌词/直播/缺真实歌名时跳过；先内存、后磁盘、再按 provider 顺序逐源联网，命中即止，未命中返回原文而不清空纯文本。 |
| 来源顺序/筛选 | [OnlineLyricsSources.kt 20–43](https://github.com/neta-is-ok/neta-car-music/blob/4b7c9d7aba59d4d3596b95babd1fc4b08e6f1d2f/app/src/main/java/io/neta/music/data/lyrics/OnlineLyricsSources.kt#L20-L43) QQ/酷狗/酷我/汽水各有优先顺序，其余默认网易→QQ→酷狗 PC→移动→酷我→LrcLib；[330–375](https://github.com/neta-is-ok/neta-car-music/blob/4b7c9d7aba59d4d3596b95babd1fc4b08e6f1d2f/app/src/main/java/io/neta/music/data/lyrics/OnlineLyricsSources.kt#L330-L375) 按版本、标题、歌手、时长评分，再检查明显相反的正文 ti/ar。没有要求消费者复制该评分算法。 |
| 缓存/来源标记 | [LyricsFallback.kt 67–113](https://github.com/neta-is-ok/neta-car-music/blob/4b7c9d7aba59d4d3596b95babd1fc4b08e6f1d2f/app/src/main/java/io/neta/music/data/lyrics/LyricsFallback.kt#L67-L113) identity 包含原 source/id/name/artist/album/duration；成功结果进入内存和 `cacheDir/online-lyrics` 的 AtomicFile JSON，带 v/identity/source/text；读盘重验身份和正文；失败不持久负缓存。source 字段用于缓存/日志，SessionLyrics v1 不对外提供独立来源字段，不能伪称原平台歌词或可靠推断具体兜底提供器。 |
| 预算/取消 | [OnlineLyricsSources.kt 404–412](https://github.com/neta-is-ok/neta-car-music/blob/4b7c9d7aba59d4d3596b95babd1fc4b08e6f1d2f/app/src/main/java/io/neta/music/data/lyrics/OnlineLyricsSources.kt#L404-L412) 每 HTTP 4 秒；[LyricsFallback.kt 40–56、111–113](https://github.com/neta-is-ok/neta-car-music/blob/4b7c9d7aba59d4d3596b95babd1fc4b08e6f1d2f/app/src/main/java/io/neta/music/data/lyrics/LyricsFallback.kt#L40-L56) 整体 24 秒；[NativeHttp.kt 236–253](https://github.com/neta-is-ok/neta-car-music/blob/4b7c9d7aba59d4d3596b95babd1fc4b08e6f1d2f/app/src/main/java/io/neta/music/data/native/NativeHttp.kt#L236-L253) coroutine 取消传递到 OkHttp Call.cancel。此预算属于上游内部，不应直接改动桌面既有经验搜索预算。 |

## 当前桌面适配矩阵与结论

此列“当前”是 `INPUTS.json` 记录的生产读取快照，即已集成 r2，尚不含本次隔离候选。三入口为 NetaSessionLyrics、ExternalLyrics、BrowserSession；LyricDocument 仅作只读解析边界检查。

| 项目 | r2 行为 | 结论 / 最小适配 |
|---|---|---|
| 包身份、会话 token、选择 stamp、UID/签名 | 保留严格门；完整 ID 双观察与 metadata 对齐；extras 回调重新读取真实控制器，忽略 payload | 合适，继续保留；双读只证明观测一致，不证明上游原子性。 |
| 可选/空 ARTIST | read 把 ARTIST String 且非空 bounded 当作整个头的必需条件 | **真实兼容缺陷**：同 ID 有效 ready 也被拒。把必需头与可选 artist 分开，未知只限制投影/经验检索。 |
| 原 artist 恢复 | 同头下使用原 artist，metadata copy，不覆盖 raw | 保留；只有当前稳定合格原 artist 才投影，不把空投影到 metadata。 |
| 首次 loading | 普通刷新可立即并行走桌面经验搜索 | README 的“有界等待，建议最多 2 秒”是接入策略，非原子保证；零等待不是状态字段类型违约，但不符合用户要求的原来源优先策略。固定同 base 首次 loading 的 2 秒期限，重复回调/artist 变化/state 往返不能续期。 |
| 已接收源词后同 base 失效 | sourceBase 标记阻止该 base 所有后续桌面 fallback，直至 base/replay 改变 | README 说“可回退”，并非强制消费者必须检索；故不能称字段合同违约。但永久 hold 会削弱已有兜底，是本次兼容范围应改的策略缺口。只有当前合格头和原 artist 才按原预算回退；头失效/artist 未知继续 hold。 |
| ready 到达 | source 优先，退休旧请求，新本地 epoch，直接传完整文档 | 保留，不必在桌面重新执行上游平台/指纹/多源管线。 |
| LRC ti/ar 现有冲突 | LyricDocument 跳过非时间行，完全不看 ti/ar/length | **真实接收缺口**：上游 [SessionLyrics.kt 48](https://github.com/neta-is-ok/neta-car-music/blob/4b7c9d7aba59d4d3596b95babd1fc4b08e6f1d2f/app/src/main/java/io/neta/music/playback/SessionLyrics.kt#L48) 明说保留不匹配标签供消费端拒绝。原平台/sidecar 结果不必经过 OnlineLyricsSources.accepts；只需一个带时间行但 ti 明显为别首的同名 sidecar，即可静态走到 ready。新增有界明确矛盾拒绝边界，拒正文时保原 artist，不搬模糊评分。这里证明可达输入，不声称已观察实车串词。 |
| 正文上限 | 桌面 65536 字符、1024 行、1024 行长，比上游 131072 更严格 | 属消费端安全容量边界，不要求放宽；超出走无文档路径。 |
| unavailable / 不支持时间轴 / 过界 / 畸形 | 可识别合法头，但正文不可用；当前已接收后永久 hold | 保留正文拒绝；按以上当前头和原 artist 门决定能否经验兜底。 |
| extras 被动性、重试/命令等待/播放时钟/lease | extras 不发搜索/重试，既有状态和时间门在前 | 全部保留。被动回调也不能通过不停重排 timer 让等待永远不能到期。 |
| 来源/缓存/取消 | 上游内部 source 缓存标记不等于对外原子身份或来源承诺 | 不新增虚构协议字段，不扫描其他应用缓存，不复制 HTTP 或指纹管线，不执行上游代码。 |

## 候选范围和验证含义

父代理后续明确授权制作隔离候选，路径为 `patches/neta-upstream-compat-20261119/author/`。设计和输入 SHA 已先行落盘，再修改隔离 source closure，只有 NetaSessionLyrics.java 与 ExternalLyrics.java 两份源码不同。新增 ti/ar/length 是源文档拒绝边界，不能称为沿用或放宽历史经验匹配门。BrowserSession、历史客户端、LyricDocument 和生产生成物不在此次作者写范围。

该候选使用真实固定工具生成、实际 SDK/宿主成员 ABI 检查和 API 28 严格回读；无 `--install`，无完整 APK，无单测/合成事件，无设备操作。具体结果以候选目录的 SOURCE-SEAL、生成 report 和 validation/REPORT 为准。静态闭包通过不证明设备行为，亦不把 README 建议、同 ID 绑定或两次观测变成原子播放事件协议。
