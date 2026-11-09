# 实现路径核查

以下为代码和 DEX 的静态结论，不是应用运行记录。相对路径以候选目录 `E:/muwindown/HozonMultiWindow-app-enhance/patches/search-diagnostics-20261109` 为根，Java 位于 `java/com/hozonauto/netahome/dockcard/media/`。

## finally 与请求归属

`HistoricalLyricsClient.fetch` 58–81 行：资格检查和有界形态计算先完成；形态数组在本次 fetch 的 worker 栈内创建，随后 try/finally 覆盖搜索 GET、JSON/匹配、歌词 GET、解析、取消、截止时间和正常返回。源码只有一个 `search(trace, observation)`；DEX 正常出口和 catchall 各展开一份，两个出口互斥，diagnostic 调用本身不在该 catchall 内。因此同一次 fetch 不会因诊断异常再提交第二次。资格失败不发请求、不发 v4；形态数组分配前的进程致命故障没有交付保证。

`HistoricalLyricProvider.Run.request` 156–220 行：缓存命中在创建 request 和提交 worker 之前返回，因此不会伪造网络检索观察。真正的工作在 166 行捕获 final attempt，177 行向 fetch 传该变量；重试每次重新捕获。超时/取消和旧 delivery 的活性检查保持。队列拒绝或 FutureTask 在进入 call 前被取消时没有 fetch，也没有假 v4。

`ExternalLyrics.Request` 180–243 行：track 和 trace 都是 final，构造时捕获 request，201 行传入 fetch。旧请求即使在切曲后完成，finally 仍写它自己的 trace。关闭、deadline、binding/token/selection 的重检、UI 提交和清理没有被改写。`LyricProtocol.Track` 的字段为 final String/数值；String 不可变，worker 不会读到另一次请求改写的标题。

`OfflineMusicDiagnostics.search` 189–201 行：null trace 或 request <= 0 直接拒绝；因此不会进入 enqueue 的 null→current 回退。接收已捕获旧 trace 不会用新 selection 重新贴标签。同步 request/track 注册和弱引用环形表为既有实现；本次调用不在 finally 内重新调用 track/current/request。

## 快照、隐私、范围和线程

`SearchState` 179–187 行 clone 19 个 int，验证读取 clone，writer 也只保存 clone。局部数组仅被本次 worker 更新，调用方没有将它交给其他 worker；queue 发布后没有后续写入。

新 API 只接受 Trace 和 int[]；metadata、歌词、query、candidate ID、Exception 或其消息均未传递至 writer。writer 新增拼接仅为白名单字段和整数。既有 source/package 来自固定 OEM 键或受注册目录和正则限制的应用包名，仍为诊断身份字段，不是媒体 ID。

长度为 String.length 的 UTF-16 单元数。Cf 与 ISO control 按 code point 计数，允许小于 UTF-16 长度；边缘 U+200B 只计连续首尾，整字段全为 U+200B 时不会重复计数。资格限制三个媒体字段各 <=512；循环、计数和边缘运算均有此上限。UTF-16 未配对代理字符只按原 String 处理，不新增规范化或剥离字符。

范围验证强制正 request、19 项、前 12 项 0..512 且各计数 <=对应字段长度；bucket 为 -1..4，examined 0..3，筛选计数逐级非负递减，outcome 0..3，ambiguous/matched 要求 duration_pass >0。bucket 未解析时 examined 必须为0。整数差值使用 long；两个 duration 都由既有资格检查限制到正 int，差值不会发生 long 溢出。

stage 35 使用专用 search→enqueue(SEARCH_DIAGNOSTIC,OBSERVED,...) 路径；`record` 210–212 行拒绝 >=31，包括新 stage 35。只读计数、shape 和入队发生在 caller；RoadTestLog 计数读取与同步 ssLog 均在 128 项单 worker 队列的 Runnable 内。队列满时 AbortPolicy 被 search 的 Throwable 边界转换为 DROPPED，不能覆盖原搜词结果。新请求 request 不同，不会因同 trace 的250ms抑制互相吞掉；队列丢失、进程退出和日志保留仍可造成缺行。

## 筛选计数与异常含义

| 字段/阶段 | 实际累加条件 |
| --- | --- |
| returned_bucket | 搜索 code 被接受并读取 songs 后，缺失/空列表为0，长度1..3原值，>=4为4；此前出错为-1 |
| examined | 遍历前三个数组位置；非对象也计一次 |
| title_pass | 对象曲名经原 normalize 后精确相等 |
| valid_pass | 已 title_pass，且正 id、正且<=int的 duration、歌手数组存在且1..16；不表示全部后续歌手字段已验证 |
| artist_pass | 通过原单歌手或拼接歌手精确匹配 |
| duration_pass | artist_pass 且原差值<=8000ms |
| match_outcome | 0未完成候选选择；1空/无匹配；2最终等距不同ID歧义；3候选选择成功 |

例如歌手名称超512的原异常会保留此前 valid_pass 和部分计数、outcome=0；不会把部分循环伪装成匹配完成。outcome=3 在歌词 GET 前设置，后续歌词空、无效、超时或取消仍可为3。这表示“候选选中”，导出器 limits 明确不表示歌词可用、当前曲目、歌词正确或可见像素。reason 恒 observed，没有凭空写 ok 或 request_matched。

## 行为与预算

独立脚本精确确认 `failureReason`、`eligible`、`normalize` 和 `get` 整方法与生产前像一致；两个 caller 除 trace 参数外逐字一致。匹配 diff 只加局部计数和 outcome，原 title/artist/duration/歧义分支保持。查询仍 title+空格+artist，URL参数limit=3，最多检查三候选；仅一次search和选中后的至多一次lyric GET，18秒deadline、连接3秒/读取4秒、262144/393216字节、取消、无redirect、空认证头和许可策略保持。未新增自动重试、缓存、接口或放宽身份。

## 导出兼容与已发现问题

`valid_search` 14–32 行要求精确字段集和词元数、v4/stage/reason、source/package、正 request 及形态/筛选范围；额外原文字段不会进入 CSV。v4 合法行在进入旧 rows/groups 前 continue，search 两个输出只用 search_rows，outcome按候选选择解释，不进入旧成功/失败阶段。

无效 v4 分支共享 rejected 的问题为 SPEC-01。全局截断、重复输入文件与文件预算是现有导出规则；本次未执行伪造行来替代真实证据。两个已绑定真实卷独立新旧回放均退出0、1840旧记录、0拒收，四旧文件同时与候选原封存回放字节相同。没有真实 v4，所以导出新路径只有静态审查证据。

## 静态与运行边界

原四源编译、D8与隔离汇编记录、27个class、两个DEX、原smali/readback和工具/依赖树全部重新hash并与固定提交一致后复用。独立新执行两个DEX的RuntimeDex回读，当前11199宿主类加候选overlay、完整SDK的ABI检查，27类完整字段/方法规范化一致。无需对未修改源码重复全部编译/D8/汇编。主线28源组合验证消息没有代替这些检查。

静态门禁不覆盖完整数据流/receiver type/protected receiver/反射/JNI或ART验证。未出包、未装车、未执行设备/网络/单元测试。后续需真实 v4 覆盖正常匹配、空/不匹配/歧义、解析和网络失败、取消与旧请求晚回、重试和缓存不发新检索、控制/Cf/边缘字符、混合格式导出，以及队列/落盘行为；仅在另行授权范围内取证。
