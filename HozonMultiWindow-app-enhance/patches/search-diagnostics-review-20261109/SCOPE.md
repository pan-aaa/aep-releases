# 独立搜词诊断审查范围

授权日期：2026-11-09，Asia/Shanghai。工程 `E:/muwindown/HozonMultiWindow-app-enhance`。

固定主体为提交 `82501942667c848052789f21348b513c4ed88d2b` 的 `patches/search-diagnostics-20261109/`，候选封印 SHA-256 为 `eda9f9287184a5ac9fe97b06bfbe68e7076cabe70c974c88884d4410ec5ea9c4`。宿主证据来自提交 `6e97f1b52b0ce18b910a99719f7a1ce49e667538` 的 `patches/search-diagnostics-host-20261109/REPORT.json` 与 `verify.py`。直接比较候选五文件和其 INPUT.json 所绑定当前生产前像；不以不断前进的 HEAD 代替候选固定点。

读取适用 AGENTS、`specs/enhancement-roadmap/spec.md`、app-enhance 与 code-review 技能。没有发现适用 AGENTS.md、CODING_STANDARDS.md 或 CONTRIBUTING.md。Standards 与 Spec 在本会话内分别审查；用户明确禁止新会话和子代理，覆盖 code-review 技能的双子代理步骤。

规格要求：两条真实经验搜词调用路径传入 caller 捕获的 request Trace；worker finally 每次最多一条 v4、stage 35、reason observed。固定 19 个整数，只记录 title/artist/album 的 UTF-16 长度、Cf/控制/边缘 U+200B 数，以及 returned bucket、examined/title/valid/artist/duration pass 和 match outcome。数组快照、范围验证、request > 0、阶段保留、旧 Trace 不绑定新曲、本地异步有界写入均须保持。禁止记录元数据/歌词/query/歌曲 ID/异常内容。

保持查询、normalize、匹配、最多三候选、18 秒、请求及字节预算、许可、缓存/重试与 UI 行为。导出器单独生成 search_diagnostics.csv 和摘要，不污染旧计数。旧真实两卷 1840 行必须保持四旧输出 byte equal。无真实 v4 样本时只给静态结论，不称 ART 或运行通过。

只写本目录；不写生产、原候选、冻结、现有证据、Git index 或提交；不出包、不操作设备、不联网、不新增或运行单元测试。Python 固定 `E:/WorkBuddy/resources/vendor/python/python.exe -X utf8 -B`。不得重跑会覆写原封印的验证器。发现问题仅报告路径、方法、严重度和最小修复方向，由主线修复后复审。

主线后来告知其组合 staging 已独立执行 compile/D8/assemble/readback，以及 94 旧类加唯一 SearchState 的闭包复核。本审查不将该消息或组合 staging 视为本候选的独审证据，也不审 source-bar 或播放跟随候选。
