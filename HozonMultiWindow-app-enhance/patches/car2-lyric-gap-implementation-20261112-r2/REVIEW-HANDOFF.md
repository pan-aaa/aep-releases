# 给53de与主线的r2复核入口

作者与53de共享审查材料已经获得本轮主线明确授权。旧候选未接收，旧封存全部保留；本目录为全新r2，不替换任何旧审查记录。

先读 REPORT.md、RESULT.json、ROOT-CAUSE.md、F1-BEFORE.json、F1-AFTER.json。REVISION-CHANGESET.json及revision-deltas只列相对旧候选3个Java的最小修订；CHANGESET.json及deltas列相对固定Owner生产基线的完整交付。新验证以 verification-final/REPORT.json、evidence-final/REPORT.json 为准，不能用旧候选的成功收据替代。

F1复核重点：

1. Host.present对rest仍返回false，ExternalLyrics.frameDrawn真实当前唱词确认未增加rest路径。
2. pauseDocumentAvailable原文档非空/timed及原presented/nativeWindow分支保留，新增资格限于当前session未关闭、同Track/ingress、当前Host。
3. Host新增查询只有只读检查：未disposed、root attached/shown、panel shown、empty隐藏，frame的doc/实际session/Track/当前Stamp一致；按原documentPositionNow投影的index交给View。
4. View新增查询要求当前相同identity/document、未retired、timed/rest/原空索引一致，本地/window可见、attached、尺寸有效；clear/status/替换/退场不能利用历史true值。
5. 原retireHistoricalPause、pausedDocumentAt、retainedPause和session/sample/holder/时钟/selection/position/lease条件逐字不变。新增资格只让合法rest参与原退休保留；不延长sample、刷新lease、恢复会话或新增保留缓存。
6. 原退休后由PausedDisplay持有同一文档，后续原retainedPause继续校验。sample超过5秒、nativeWindow为空的自然暂停画面仍未验，不把静态路径核对当实车通过。

生产集成仍由主线唯一负责，独审接收后最小串行合入、统一生成、另冻；本目录没有完整APK/AEP、生产写入、Git或设备/网络操作。
