# 当前完整包的三方精确增量

2026-11-08 18:21 +08:00。按最新用户指令，本候选交主线纳入尚未完成的最新完整功能包。先前“只含＋和诊断”“三方留下一片”的排程已被覆盖。本线不写生产，不生成／签名／安装APK。

## 合入材料

- `DELIVERY.json`：9个变更Java＋2个新增Java，每个原始before、生产绝对路径、原始SHA256、候选SHA256与精确diff。18:21:04全部生产before与本次已完成＋／诊断主线逐字节一致。
- `java/`：完整候选源码；`before/`：最新主线原始字节；`source-diffs/`：与该before的统一diff。请按摘要及精确差异合并，不拿早期封存候选覆盖主线。
- `closure/`：本轮离线编译的冻结依赖。它用于验证，**不是生产覆盖清单**，不能覆盖当前HistoricalLyricsClient／原生歌词／RoadTestLog等。
- `compile-3zfxlo1d/report.json`：最终编译／ABI／组装证据，SHA256 `3f5523b0b3b072d8c06a51261351ba85ae7f3e8a947175813359a6a7205adbc7`。

| Java | 精确职责 |
| --- | --- |
| 新ExternalLyrics | 显式选中真实token的不可变元数据→既有HistoricalLyricsClient→LyricHost；生命周期／请求取消／原始PlaybackState时钟／绘制回执 |
| 新SourceCapabilities | ＋的启动／连接／公开控制／经验歌词四层状态；卡内失败回退原因 |
| BrowserSession | Browser优先；既有系统会话授权下的同包唯一token备选；先记Browser失败再记兼容结果，命令仍按live ACTION |
| SourceAvailability | 提取独立identityRejection；保留主线安装可见性诊断；Browser组件权限与系统会话授权分别检查 |
| SourceRuntime | render前restore、媒体UI后重绘外部词；capabilitySummary委托；新refreshExternalStatus；保留主线＋刷新、代次和日志 |
| SourcePicker | 沿用现有＋管理，逐项显示包身份和四层能力；保留refreshStatus |
| SourceCard | 将“歌词尚未接入”固定字样换成真实经验供词状态，原媒体封面和控制逻辑保留 |
| McLyricEngine | external分支委托ExternalLyrics，不开放匿名OEM；回原生／release取消外部请求；保留所有新主线诊断 |
| LyricHost | 外部大卡使用真实媒体缩略图及卡内区域，避免恢复旧OEM圆盘；原生布局不变 |
| SmallLyricView | 原onDraw最后增加当前epoch绘制回执；保留主线诊断trace和可见性修复 |
| OfflineMusicDiagnostics | 保留v2动态源登记及有界持久队列；只追加3stage／9reason，旧编号不变 |

没有新增／修改宿主smali方法补丁、布局XML、Manifest、权限、签名或四个＋宿主方法。生产受控生成应覆盖以上Java新增闭包，不能把本目录partial DEX当发行DEX；由主线唯一完整入口继续链接、门禁、签名和成品核验。

## 合入前与合入后

合入前固定Python运行本目录 `deliver.py`，核查编译输入与最新生产before；出现摘要漂移时停下逐段合并，不能更新before后假称已验证旧候选。当前交付已实际运行并通过。`rebase_from_main.py` 是本次重基过程脚本，会重建候选基段，**不是最终自动合入脚本，不要在成品候选上重跑**。

合入后运行主线全量Java再生／ABI／资源／发行检查。业务上必须从最终同次包核四层：＋能添加／移除→选中真实应用→Browser或系统会话实际连接→按ACTION控制有真实回执→当前请求非空文档→host_present→view_draw→截图能看见卡内歌词。绘制回执不证明像素对比、视觉边界或长时间稳定。

汽水兼容路线的最小实车关口：现有MEDIA_CONTENT_CONTROL是否已授予、系统是否返回选中包唯一active token。候选不修改授权；失败有明确状态和session_compat诊断，不能把conditional实现写为现场已解决。多token拒绝猜测，启动后最多等10秒，可重新选源重试。

所有新软件仅实际选中后连接／检索；发现或添加不启动检索，也不自动播放。无稳定title／artist／duration、无真实PlaybackState、无匹配或网络失败均回退媒体信息与原因。匹配仍可能命中同名录音的不同版本，不能称严格源端供词；源端LYRIC／LYRICS只识别字段存在，不消费正文。更严格源端合同留独立优化，不阻塞此经验供词候选。
