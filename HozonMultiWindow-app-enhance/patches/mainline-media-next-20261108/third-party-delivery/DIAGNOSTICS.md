# 本次链路的诊断覆盖

先核目标环节是否有日志；没有则补诊断再验。旧17:52窗口不再推断根因。本次复用主线 `OfflineMusicDiagnostics` 后台128有界队列和RoadTestLog双卷，不增新日志通道，不存曲名、歌词正文、URL、token或异常消息。主线v2动态第三方登记保留，源、process、selection、connection、flow、request均可关联。

| 链路 | 固定stage／reason |
| --- | --- |
| 显式Browser | 原browser_connect：permission／identity／signer／service／refused／suspended／timeout等保持 |
| 已授权系统会话备选 | 新session_compat(28)：observed、ok、permission、timeout、session_missing；Browser原失败另行保留 |
| 真实元数据准入 | 新external_metadata(29)：ok、metadata_changed、metadata_missing、failed；ok用捕获Track生成的同一请求trace |
| 真实原始时钟准入 | 新external_playback(30)：ok、playback_missing；不把getter或网络返回写成播放观测 |
| 请求／无匹配 | 既有request_started／request_matched／request_failed，新增candidate_mismatch／candidate_ambiguous／network／queue_busy；无词用lyrics_unavailable |
| 取消／迟到 | clear＋cancelled；callback_drop＋stale；旧Request无法获取新绑定或新Track |
| 文档 | document_accepted／document_rejected，解析失败不present |
| 卡内布局 | 沿用host_present／host_hidden／host_geometry／host_no_document，并保留Track trace |
| 实际绘制入口 | SmallLyricView.onDraw尾部回执当前epoch，view_draw；此后才在＋标“卡内已显示（经验匹配）” |

追加reason值17—25：metadata_changed、metadata_missing、playback_missing、candidate_mismatch、candidate_ambiguous、network、queue_busy、session_ambiguous、session_missing。旧0—16不改。stage追加28—30，旧0—27不改。session_ambiguous为保留明确原因槽；当前唯一会话检查失败的UI写明无唯一会话，但缺少／多会话共同进入等待，不据此编造精确数量。

同次包验收先按source＋selection＋connection看browser_connect与session_compat，再按flow/request查准入→request→document→host→draw。缺stage先修日志覆盖；持续ADAS/SR行不能当音乐链正常证据。候选离线验证只证明编译和ABI，没有运行上述业务路径或持久写入，不报运行通过。
