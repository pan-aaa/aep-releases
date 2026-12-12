# L 歌词多源与诊断维护说明（2026-12-08）

本批覆盖当前 1.2.1/1.3.1 的 full 和 music。维护源为 HistoricalLyricsClient、ExternalLyrics、HistoricalLyricProvider、OfflineMusicDiagnostics、LyricFrame，沿 scripts/offline_music_export.py 导出。固定输入、生成目标和真实命令在 .work/lyrics-multisource-20261208-r1/build-freeze.json。旧发行记录、旧 profile 选择器和旧 map 不回写。

已完成局部 Java 编译、D8、反汇编、原静态检查及四消费者精确字节 ABI 核验。未执行完整 APK/AEP 构建、Android 运行、接口取词成功验证或车验；公开接口形状探针不能替代这些结果。

## 词源合同

| 源 | 本批接入及本地证据 | 输入、单位与限制 | 失败与后继 |
| --- | --- | --- | --- |
| 汽水 | 已实现匿名搜索、匹配后分享页 sentences 转 LRC；可信 URI 可先 PC/SEO。探针 HTTP200、0 bytes、JSONDecodeError，仅证明此次空响应格式失败 | result_groups/data/entity/track，最多20候选、16 groups；track.duration/startMs 毫秒；搜索256KiB、PC/SEO384KiB、分享页1MiB | 空体/缺结构 FORMAT；空 sentences NO_LYRICS；不推断用户根因或平台普遍不可用；继续网易等源 |
| 网易 | 原有搜索→两取词端点保留，扩过程诊断 | 前3候选；duration/dt 毫秒、正整数 id；搜索256KiB、取词384KiB；保留 YRC→LRC | 业务/格式/未收录/无词/网络/服务保护分记；继续后继 |
| QQ | 新增公共搜索和 base64 词接口；搜索实测 HTTP200、5958bytes、6候选可解析；取词未实测 | data.song.list，songmid、interval 秒×1000、singer数组、albumname；前6候选；搜索256KiB、词384KiB | 只用本次已匹配 songmid；缺列表 FORMAT，code非0分业务/服务；继续后继 |
| 酷狗 | 新增 lyrics search/download；搜索实测 HTTP200、9874bytes、20候选可解析；取词未实测 | candidates，duration毫秒、id/accesskey；最多20候选；搜索256KiB、词384KiB | accesskey仅来自本次匹配结果、不留日志；同分缺专辑证据拒绝；继续后继 |
| 酷我 | unsupported，显式 unavailable 终态，跳过网络 | 只读探针 HTTP200、143bytes，单引号JS式对象、空abslist，未证可信duration合同 | 不eval、不改HTTP、不伪造rid/时长，不占网络预算；继续后继 |
| LRCLIB | 原 /api/search 保留，补逐候选拒绝/消歧 | 前20候选；duration秒×1000，拒非有限值；id正整数；响应1MiB | 500ms间隔/单活跃请求；429/503及Retry-After保护；作为最后兜底 |

QQ、酷狗是对用户指定多平台路线新增的公共词源；酷我仅评估与显式不可用。汽水是其平台优先源，其他平台不额外尝试汽水。

通用上限：LyricDocument.MAX_CHARS=65536、MAX_LINES=1024；新源base64字段350000字符、解码后最多MAX_CHARS×4字节；逐行1024字符。歌名/歌手/专辑各512字符，多歌手最多16项。HTTP固定HTTPS主机、关闭重定向/缓存，Cookie/Authorization为空；无登录、签名器、播放器或音频请求。

## 身份与匹配

汽水直取仅 source=-1001、完整URI严格符合 https://www.qishui.com/share/track?track_id=[0-9]{6,24}。拒端口、userinfo、fragment、额外/重复query及其他scheme/host/path。普通MEDIA_ID、未知数字、本地session-metadata合成ID不当平台曲ID。PC/SEO还核返回ID和标题/歌手/时长，否则独立元数据搜索；分享页仅用该次已匹配候选ID。

跨源仍为规范化精确标题/歌手、时差≤8000ms、最接近时长、并列专辑唯一消歧。保留Live/remix等版本意义，不模糊打分或同分首项。NFKC清理格式字符（含零宽/方向控制）；多歌手仅对确证分隔符“、 , ， ; ； / &”的完整集合相等放行，不按空格拆艺名。网易原单歌手/串联匹配兼容保留。

## 时间、重试与缓存

原生Session完整词优先。第三方原始元数据稳定750ms后查询；缺字段、播放状态无效、来源/字段不一致分别诊断；字段更新取消旧请求。请求deadline=30000ms，最终保留750ms交付，每个尚未尝试后继源预留2000ms。汽水上限8000ms、网易7000ms、其余5000ms；实际窗口=min(上限,剩余总时长−后继预留−750ms)。酷我立即跳过释放预留。窗口≤0时发 start/terminal refused，detail_d=1表示skip_budget，不能称网络失败/无词。

顺序：汽水3→1→4→5→6→2；QQ4→1→5→6→2；酷狗5→1→4→6→2；酷我6→1→4→5→2；其他1→4→5→6→2。连接最多3000ms、读取4000ms，按剩余窗口截短，连接后再次检查期限。Android DNS/网络栈硬中断时效待运行验证；归属/截止检查仍阻止过期提交。

外部同曲上下文由Binding原始Song字段及replay定义，最多3次（首次+2次瞬态重试），退避15/60秒；暂停/取消不重置attempt。确定失败保持，输入变化/重播重建；新Binding为新连接/选择上下文。成功文档仅当前Binding同曲保留供暂停恢复；字段变化/重播/关闭清除。取消不当网络失败。冷却跨曲按provider保存：网易默认60秒，LRCLIB503默认1秒加抖动，其他默认60秒，Retry-After优先。业务4xx/结构错误不自动重试，5xx/超时/传输可重试。

OEM HistoricalLyricProvider原无限退避、cache key、30分钟TTL、16项/524288字符LRU、切歌/输入更新恢复保持，只加诊断。共享client单请求deadline更新为30秒；外部3轮预算未套OEM状态机。

## 诊断和导出

v12沿既有OfflineMusicDiagnostics单writer/128队列及MWEnhance/music_diag通道，为旧事件预留8槽。不含歌词、元数据正文、平台ID、accesskey或凭据。关联build/profile/package_profile/process/source/selection/connection/track_epoch/request/attempt/provider/event_seq。build身份从每件真实assets/lyrics-build.json读取，unknown不算绑定；实际出包须按真实buildId写入并纳入输入摘要。

provider：route=0、netease=1、lrclib=2、soda=3、qq=4、kugou=5、kuwo=6、session=7。

| phase | detail_a/b/c/d及覆盖 |
| --- | --- |
| start | 本源可用毫秒/顺序下标/0/0 |
| terminal | 耗时/HTTP或同步词标志/业务码/冷却毫秒；skip_budget另以d=1标识 |
| candidates | 拒绝：下标/时差/0/0；摘要：返回数/检查数/并列数/时差。网易c编码title/valid/artist/duration四计数，并保留v4/v6/v9细节；LRCLIB逐候选拒绝 |
| http | HTTP/耗时/已读字节/0；业务层格式由随后terminal说明，HTTP200不代表取词成功 |
| cooldown | 剩余/新增毫秒、HTTP、业务码、0 |
| retry | 瞬态标志/等待毫秒/次数/上限；OEM上限0表示原机制 |
| cache/metadata | 命中/重用、稳定/缺失/不一致、规范化计数，具体调用见源 |
| delivery | 接受/拒绝/取消/过期/关闭；文档serial或提交标志、状态及缓存/忙碌数值 |
| display | 文档serial/stage/cause/宿主kind；沿原v8分记文档、提交、draw调用、隐藏 |
| sink | a=前一事件seq，b=实际API接收1/拒绝0，c/d=累计接收/拒绝；只观测前条，自身送达未知 |

每实际provider有开始/终态；早期成功后未试源不能写成无词。新full宿主反射调用原ssSystemLog布尔API；旧music缺ABI时sink_api=compat，v12在同公开通道/单writer，以2950字符整行上限、128条/秒与256KiB/秒限制调用Android Log.println，记录真实返回。旧host counters缺失保持unavailable、不伪造0、不改全局宿主。

queue_dropped/recovered_drops、legacy_queue_dropped、store计数及api_accepted/rejected分辨队列/线程/API拒绝。durable恒0；API接收、文档接受、提交、draw、最终可见是不同观察。

原导出新增lyrics_sources.csv和lyrics_sources_summary.json。原始系统日志按pid/session/seq及part/offset/end有界重组：每文件32个未完成记录、4片/4096字符；拒重复/不连续/非ASCII/转义异常，尾部未完成与孤片有累计。缺日志不能推断未请求；沿既有公共日志输入预算，不新增采集框架。

## 待运行验收与来源

实际包核资产buildId/profile、v12身份关联；汽水与后继源分别记录搜索→匹配→取词→接受→提交→draw/隐藏。真实歌曲覆盖字段迟到、多歌手、Live/remix、空词/未收录、超时/429、同分专辑、切歌/重播/关闭/暂停恢复、日志饱和与恢复。保存raw及APK/AEP摘要；静态通过不称接口当前可用或车端可见。

参考neta-is-ok/neta-car-music固定commit 7cd0d4c0bfbbaf28c9d143a89d622dfde83bc1d5的OnlineLyricsSources.kt、LyricsFallback.kt、SodaProvider.kt公开端点/数据结构。Java严格选择/预算/诊断按本工程实现，未用上游宽松打分/并列首项。上游LICENSE为AGPL-3.0，全文置docs/licenses/neta-car-music-7cd0d4c-LICENSE.txt；精确来源及SHA见证据source-notice.json。发布接续保留来源说明、许可和本批修改源。
