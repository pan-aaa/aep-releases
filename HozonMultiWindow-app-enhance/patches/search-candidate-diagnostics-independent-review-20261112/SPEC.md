# Spec（规格）

来源为 `DELEGATION-SOURCE.json` 中主线的原始委托及补充自查点。固定原候选为 `patches/search-candidate-diagnostics-20261112`，MANIFEST/SEAL/RESULT 的三个外部摘要全部匹配。

## F1 — P2：在调用方保护完整诊断调用，保留原搜词返回及异常

要求原句：“诊断不可改变搜词返回/异常/截止时间/权限。”

位置：`candidate/target/java/com/hozonauto/netahome/dockcard/media/HistoricalLyricsClient.java:157`；相关失败回报位于 `SearchCandidateDiagnostics.java:73`。

`match` 在成功返回和异常退出时都从 finally 直接调用新增类的静态方法。该类的 HEAD/ROW 静态数组需要初始化；在进入 `record` 方法前发生的类初始化或链接失败，无法被 record 内部的 catch 捕获。生成的 HistoricalLyricsClient.smali:1269 位于 return-wide 之前，:1321 位于原异常 throw 之前，这两个 invoke-static 都不受调用方 catch 保护。SearchCandidateDiagnostics.smali:19 起可见实际 `<clinit>`；:923 的 captureFailure 调用也在 record 的 catchall 区域之外。若诊断类初始化失败，或捕获失败后的回报再次抛出 Throwable，新增 finally 会阻断原成功返回，或覆盖原待抛异常。文本去除钩子后与前像一致不能证明这条新增路径无干扰。

最小修订：在已有 HistoricalLyricsClient 的 finally 内，以 `try/catch(Throwable)` 包住整个诊断调用及参数取值。该 catch 应直接结束，或对其中任何失败回报再做独立保护；同时将 record 内的 captureFailure 回报二层保护。不可通过改选歌、吞业务异常、变更 deadline 或新增重试处理。重新生成并核对成功返回及异常重抛两条 smali 路径的保护区。

等级依据：明确违反强制隔离合同，需在集成前修订；触发依赖异常的诊断加载/回报失败，尚无实际触发证据，不升级 P1，也不归因为已发生的歌词故障。

## F2 — P2：跳过完整超长 v6 行时额外吞掉下一条有效旧日志

要求原句：“v1-v5及恢复后缀兼容、新v6畸形/截断/预算边界。”

位置：`candidate/scripts/offline_music_export.py:216-218`，具体为第 217 行新增 while 条件。

静态可确定的触发条件：`readline(65537)` 返回可识别为 v6 的一行/尾段，其长度正好 65537 且已经以换行结束。虽然当前行完整，`len(line)>65536` 仍使新 while 再读取下一条日志。下一条若为普通完整 v1-v5/music_follow 等行，while 随即结束，外层 continue 又直接跳过它，使旧版导出少一条有效记录。即使此行尚未到达换行，也可能在后续恰长 65537 的已终止尾段出现相同问题。

最小修订：与专用 `search_candidate_export.py:82` 对齐，续读条件只保留 `while line and not line.endswith('\n')`。已经读到换行的完整超长行只丢弃自身；未终止的长行只消费至本行结束。保留专用 v6 的截断统计和旧版分流规则。本结论基于实际源码的分支和读指针分析，未生成日志事件或测试夹具。

## 其余规格检查

- 首三项候选的正 ID 相等关系只用方法局部的 long[3] 比较，日志只带请求内编号；未输出原始 ID、曲名、歌手、专辑名、歌词或账户内容。请求关联仍包含 process/source/selection/connection/flow/request。
- 歌名、字段、歌手门槛和确切时长差与现有比较规则对照过；专辑只输出缺失/同/异，不参与选歌。空/null 候选保留全 -1；双方时长范围限制为正 int，差值不会溢出 int。
- 投影结束后仅克隆 int[28] 入原有单工作线程、128 槽队列；闭包未保留 songs/JSONObject/track；原有 health 预留 8 槽、失败/里程碑预算与 4×1,000,000 字节日志槽不变。
- 原匹配四处接线逆向移除后与前像文本完全一致；网络调用、18,000ms deadline、取消检查、超时/响应大小和权限的源码没有另改。投影在原搜索工作线程同步计算，新增耗时未测量；不能据此保证实时耗时完全不变。
- v6 独立解析采用精确字段集合、重复/未知字段拒绝、规范十进制和字段 long/int 范围、请求/flow 正数、28 值约束、时长差和 eligible 一致性检查。恢复后缀为固定结构，行/文件/输入大小/输出行数有界。仅通过静态源码检查这些新分支；没有真实 v6 输入，也未用伪造事件验证这些分支。
- 两份保留的真实车2日志的摘要相符。12 份继承的旧版基线/候选输出已重新逐字节比较，完全一致；现有样本不覆盖 F2 的超长 v6 情况。
- 初次 generation 的 WinError 206 与其失败状态保留；成功 r2 生成器相对生产只增加独立导入路径、拒绝 install 和独立输入目录，较初次生成器只缩短工作目录。导出准备锚点断言失败由委托历史说明，原脚本和后续准备脚本保留；本次未重新执行该失败入口，也未独立重现其错误输出。

计数：规格问题 2，最高等级 P2；F1、F2 均需修订后重新独审。该候选不准直接集成。
