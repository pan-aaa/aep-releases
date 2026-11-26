# 歌词取词退避与纯文本兼容实施计划

> **For agentic workers:** 使用 subagent-driven-development 在独占候选目录实施，root 统一接收、生成与集成。用户已批准上一轮方案，并将普通重试间隔指定为 3/5/8/10/15 秒、15 秒封顶，成功或真实切歌清除次数，不重复请求批准。

**Goal:** 修复 OEM 歌词失败等待跨曲传播，并让已匹配的纯文本歌词成为明确的静态结果。

**Architecture:** 保留原严格同步解析接口，另加经验检索结果解析接口与显式 plain 模式。纯文本不进入同步时钟、逐行高亮或自动滚动，沿当前曲目身份展示有界静态预览并复用缓存。歌曲普通失败计数与真实上游限流保护分开。

**Tech Stack:** Java 8 / Android API 28、原 Java→D8→smali 生成器、固定 JDK17/Python、真实宿主 ABI 与严格 DEX 回读。

**Spec:** 用户 2026-11-20 最新批准；现场与原解析器证据 `docs/media-car2-netease-no-lyrics-20261120.md`、ignored `.work/car2-netease-incident-20261120-115704/a-failure-followup/`。

## 约束和验收口径

- 基线 HEAD `a408675059e501f1da202edaec21b0cd45ce7ce0`、V226 冻结输入；保全三项原无关 dirty。
- 按 app-enhance 领域流程不新增/运行单元测试、不合成媒体/车辆事件。使用真实响应离线检查、全量编译/生成、ABI 和严格回读；运行验收另记。
- 原歌曲匹配、候选唯一性、Session/Track/Ingress/selection/取消/时钟围栏保持；不制造时间戳，不移植未验证接口或凭据。
- `LyricDocument.parse` 仍是严格同步解析，原厂 push window 仍保留索引语义；仅历史经验检索调用 `parseHistorical` 接受显式 plain 结果。
- 无额外网络重试 timer；复用原每秒观察机会和单 worker。普通错误按 3、5、8、10、15 秒、之后 15 秒等待；成功或稳定曲目键变化清零，同曲 Run 重建不清零。
- 429/503、服务有效 Retry-After 独立保护，切歌或普通成功不缩短其有效期限。
- 纯文本显示“文字歌词·暂无法同步”，超出可视区域明确省略；当前 overlay 不支持触摸，不新增手势或控制区。大卡有界多行，小卡按空间预览；此范围不等于全文阅读器。
- 原响应和歌词正文只留 ignored .work。用户明确询问的歌名/歌手可以告知；不公开完整元信息或正文。
- 不安装、导入、重启或控制播放；本轮不自动生成或发布新发行包。生产接收完成后仍需新包与实车验收。

## Task 1: 获取与退避

**Files:** `HistoricalLyricsClient.java`、`HistoricalLyricProvider.java`；候选在 `patches/lyrics-retry-plaintext-20261120/author-fetch/candidate/`。

**Interfaces:** 使用 `LyricDocument.parseHistorical(String)`、`plain()`；提供 `HistoricalLyricsClient.serviceRetryAt()` 和固定 FetchFailure 分类。新增诊断 reason 43–47 由 root 接入。

- [x] 固定原件摘要并检查原匹配、请求、取消和生命周期路径。
- [x] 按稳定曲目键重置普通失败计数，按用户指定表计算下一次允许请求；成功包括缓存命中清零。
- [x] HTTP/业务/内容失败分开；服务等待门跨曲保留并实际阻止联网。
- [x] 取词验证使用 `parseHistorical`，纯文本成功缓存，不反复取同一文字。
- [x] 自审旧 Run 晚到文档与服务限流信号的不同处理，输出前后摘要和 diff。

## Task 2: 纯文本表示与显示

**Files:** `LyricDocument.java`、`McLyricEngine.java`、`ExternalLyrics.java`、`LyricHost.java`、`SmallLyricView.java`。

**Interfaces:** `parseHistorical(String)` 先尝试严格时间轴；只有确认为有界纯文本才构建 `plain=true/timed=false` 文档。原 push window 为 `plain=false/timed=false`。

- [x] 不接受包含不支持/损坏时间轴标记的文档作为普通纯文本，不绕过原资源上界。
- [x] OEM historical 提交和外部经验检索解析显式使用新接口；其他源会话文档继续严格解析。
- [x] 纯文本静态 render 不依赖 indexAt，不声明连续时钟，不触发同步绘制成功回调。
- [x] Host/View 复用原测量区域、身份、隐藏/释放/恢复路径，超出区域标明省略。
- [x] 用保存的真实 A 响应执行离线解析检查，确认原 strict 拒绝而新入口取得 plain 文档；不输出正文。

## Task 3: 诊断、审查与生成集成

**Files:** `OfflineMusicDiagnostics.java`、`scripts/offline_music_export.py`，原生成器及独占集成/验证工具。

- [x] 固定 reason 43–47 为未收录、格式、业务、限流、纯文本，仅在准确的取词 stage 接受，不放宽其他日志格式。
- [x] 对固定候选分别进行独立规格和规范审查，修复全部阻塞发现，锁定摘要后接收。
- [x] 原生产生成器保留全部断言和工具 pin，使用既有 Windows 相对 class argv 适配，先隔离生成，接收后正式 install。
- [x] 验证全部实际宿主/SDK ABI、完整生成类 DEX 严格回读及生成范围，不以编译代替实车结论。
- [x] 更新 release-plan 生成绑定和精确累计变化，`reviewed=false` 撤销旧版批准，版本/发行描述暂不升级。
- [x] 复核原无关修改与生产范围、更新共享工作记录，分别报告静态集成和未运行场景。

## Task 4: 上游结论

- [x] 只读对照已固定官方吒友源代码和真实网易 APK 原生歌词接口。
- [x] 区分“当前匿名接口当前候选缺时间轴”与“全部上游都无时间轴”，不从局部响应推定全库。
- [x] 向用户说明其他纯文本曲目会同样受影响，本地可避免空白/跨曲阻塞，无法凭空生成真实同步时间轴。

## 用户追加：源端优先与有界多接口补取

2026-11-20 用户要求“考虑不同播放器使用不同接口，或多接口尝试，不要轻易判定拒绝为失败”。这是当前实施范围，不另行重复请求批准。

- 保持原厂 native push、吒友完整 session LRC 与外部源端会话的既有优先级和各自身份协议；经验检索不得跨源认领这些结果。
- 同一次经验检索只搜索并严格匹配一次，后续取词共用同一个合格 catalog ID。先请求原 GET 并增加 rv/yv 字段，必要时再匿名请求已核实的 WeAPI 歌词端点，最多两个取词请求。
- 每路优先有效同步 LRC；存在可验证 YRC 时仅取其真实行起点转换 LRC。单路无词、未收录、普通 HTTP/业务/格式失败或纯文本不立即宣判全曲失败；纯文本暂存至备用路线也没有同步结果后才静态展示。
- 两路共用原总请求截止、取消、单 worker、内容上界和服务等待门。真实 429/503、有效 Retry-After、取消或总截止终止当前请求链；不以切换接口绕过它们。
- 不使用账号凭据、随机 IP、其他用户身份、未核实的原生鉴权接口或第三方中转。公开协议常量仅用于匿名 WeAPI 请求。
- 服务有效 Retry-After 用安全算术保存，不提前截成一天。普通重试依然遵循用户的 3/5/8/10/15 秒序列。
- 纯文本进入原暂停保留流程时须已在当前身份提交，保留其余全部真实暂停与身份围栏。未支持的 XML/HTML 时间轴不得误画成普通歌词。
- 每个端点的拒绝仅是该路线结果，最终成功/失败在有界路线完成后决定。真实 A 两端点响应和新解析器的离线数值摘要留 ignored `.work`；原文不进入公开记录。

## 静态接收结果与后续验收

2026-11-20，r3 已实际接收主线工作区。固定清单 SHA-256 `8ec0481ee1262c2dbec08ec9ae51ea4cef262fbca11bbc4658b8560f640353f3`；10 项源码/导出文件，正式生成 224 类与已验候选逐字节相同。候选全部生成类的实际宿主/SDK ABI 和严格 API28 DEX 回读已通过；r3 相对已验 r2 只增加 Python 公共 reason 枚举。实际旧日志的 20 份输出字节相同，1480 条健康行拒绝 0；没有合成新 reason 行。

正式生成报告 `.work/feature-generation-jvnjhokc/report.json` SHA-256 `f8c934fc94b7edf032e034a9cb3c1ead61cbcf4a0d4355ed62770a6881489a82`。最终 `patches/lyrics-retry-plaintext-20261120/INTEGRATION-RECEPTION.json` SHA-256 `a313bb17d482f25fcfc92734498fcce598b2378b5652036770bd4d2a887031b7`；收据 metadata 语义更正与原文留存见同目录 `RECEIPT-METADATA-CORRECTION.json`。完整当前 decoded 输入扫描 14655 项、43 个生成变化；累计 267 项允许变化及 14 个历史保护合同通过。三处无关修改保持；release-plan 仅变更 allowedChanges、featureGeneration、reviewed，最终 `reviewed=false`。

本轮 OEM 普通失败使用 3/5/8/10/15 秒序列，ExternalLyrics 原有 15/60 秒最多两次瞬态重试预算保持。多接口不是绕过真实服务等待或源身份；当前匿名两接口查 A 均有文字但无同步时间轴，不能据此推断网易全部原生接口。

- [x] 新 APK/AEP 的完整构建与最终成品验证。用户随后授权“出包吧”，V2.0.27 已完成唯一完整入口及最终核验，均退出 0；交付记录见 `docs/media-v227-local-release.md`。
- [ ] 新代码实车验证：普通失败渐退、真实 A→B、晚到取消、两接口补取、文字布局、暂停恢复和各源原生输出。本轮无安装、重启或播放控制。

共享调查与实施记录为 `docs/media-car2-netease-no-lyrics-20261120.md`、`docs/app-enhance-work-log.md`。静态完成项不用于关闭上述运行验收。

## V2.0.27 出包结果

2026-11-20 用户另行授权“出包吧”。发行增量双轴审查无发现后，批准 reviewed=true 并冻结当前工作区；构建及最终成品核验均退出 0，新包已具备以上静态修复。完整交付与未运行边界见 `docs/media-v227-local-release.md`，最终收据 `patches/v227-local-release-20261120/FINAL-RECEPTION.json`。前述“本轮不出包”为实施阶段范围，已由此次后续授权推进；实车验收复选框继续开放。
