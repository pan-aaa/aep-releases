# B：F1/F10 隔离运行证据接收工具

本目录是离线工具候选，独审待安排。只读调用者明确列出的证据；不调用 writer，不执行包内命令，不收集设备资料，不访问网络，不修改生产源、生成闭包、既有封存或发行。不关闭工单 04。

`CASES.json` 将现有九场景合同固定成清单；每项包含原字节来源摘要、一基行号、适用通道与变体、必需材料、判据和未知边界。`INPUTS.json` 仅固定六份来源，副本在 `inputs/`；两个 Java 摘要与 2026-11-08 真实静态收据完全一致。没有重新验证旧 APK、五类生成闭包或整个生产目录。

`static-reference.evidence.json` 只引用这些真实静态材料。九场景均为 `not_run`，没有运行、故障日志、计时或输入输出样本。它是验收“静态通过不能被误判为运行通过”的回放材料，不是新运行证据。

## 已执行的 CLI 接缝

固定解释器：`E:/WorkBuddy/resources/vendor/python/python.exe -X utf8 -B`。以下可在 PowerShell 运行；CLI 只向 stdout 输出 JSON，`--help` 输出使用说明。它不会写报告文件。

```powershell
& 'E:/WorkBuddy/resources/vendor/python/python.exe' -X utf8 -B 'E:/muwindown/specs/enhancement-roadmap/research/logging-isolation-evidence-next-20261110/verify_logging_evidence.py' --check-definition

& 'E:/WorkBuddy/resources/vendor/python/python.exe' -X utf8 -B 'E:/muwindown/specs/enhancement-roadmap/research/logging-isolation-evidence-next-20261110/verify_logging_evidence.py' --root 'E:/muwindown/specs/enhancement-roadmap/research/logging-isolation-evidence-next-20261110' --manifest 'static-reference.evidence.json' --structure-only

& 'E:/WorkBuddy/resources/vendor/python/python.exe' -X utf8 -B 'E:/muwindown/specs/enhancement-roadmap/research/logging-isolation-evidence-next-20261110/verify_logging_evidence.py' --root 'E:/muwindown/specs/enhancement-roadmap/research/logging-isolation-evidence-next-20261110' --manifest 'static-reference.evidence.json'
```

实际退出依次为 **0、0、3**。第三项是预期的缺证结论。`CLI-ACCEPTANCE.json` 保存首轮真实 argv/退出码/输出摘要；`CLI-ACCEPTANCE-R2.json` 对应当前 verifier。两轮原始 stdout/stderr 均保留。R2 的七个子命令全部完成后，记录器因变量覆盖在汇总处退出 1；已修正并只从原输出恢复汇总，没有重跑子命令。未持久化的每命令开始时间保持 null，未补造。失败及修复见 `SESSION-COMMANDS.json`。

| CLI 退出码 | 含义 |
| --- | --- |
| 0 | 显式请求的定义/结构审阅完成。仍不代表行为或性能通过 |
| 2 | schema、路径、摘要、已声明文件或输入关系无效/拒收 |
| 3 | 证据检查完成，行为未验证；缺材料逐项列明。即使材料齐全仍需独立上下文审阅 |
| 4 | 可机械对照的观测约束有违例；输出 `failed_observation`，不替代根因调查 |

没有能够输出“behavior passed”的路径。常规证据模式不能用退出 0 当发布门禁。`--structure-only` 仍读取和分析已有材料；已观测违例仍返回 4，不能借该参数隐藏。性能阈值与性能结论始终分别为 `unknown`、`unverified`。

## 未来真实证据包

实际隔离运行需未来另行授权；本次没有创建运行环境或注入故障。环境按原合同使用 API30 ARM64 模拟器或专门测试设备、独立应用及其自有目录。原车共享目录权限、其他 ROM、长期行为不由隔离包推导。

按 `evidence.schema.json` 准备完整 UTF-8 JSON 清单。schema 采用 Draft 2020-12 的一个固定子集；CLI 用标准库落实该文件中出现的全部验证关键字，拒绝未支持的 schema 关键字，不下载元 schema、不接受外部 `$ref`。定义只允许直接本地 `$defs` 引用。JSON 拒绝重复键、NaN/Infinity、非法 UTF-8、超预算和额外字段。

顶层字段为 `version`、`kind`、`description`、`performance_threshold`、`artifacts`、`cases`。`kind` 可为 `static_reference` 或 `isolation_run`；静态包禁止声称包含运行记录。九个 case id 必须各出现一次。`state=not_run` 只能配空 runs；`captured` 必须有 runs。运行记录的每个变体必须来自 CASES，且适用于该通道。这里的变体覆盖只统计采集者声明，不能证明场景已实际执行。

每个 artifact 明确 `id/path/sha256/size_bytes/role`。角色区分静态合同、静态收据、实际 Java/DEX、生成来源、环境、命令 stdout/stderr、清单、完整文件/哨兵、输入/输出记录、结构化观察、原始轨迹、原始计时、恢复及审阅说明。不能把 `static_receipt` 接到运行来源或恢复材料的字段。摘要证明接收字节与声明一致，不证明真实性或运行归属。

每个 run 记录通道、变体、实际条件、环境、运行来源、命令及退出码、前后清单、观察、计时和所需恢复材料：

- 环境包括原始材料 id、系统、环境类型、API、ABI、文件系统、存储介质、应用 id、独立目录和隔离说明。模拟器偏离 API30 ARM64 时列为缺契约材料。
- `runtime_origin` 引用实际两个 Java、实际 DEX、构建/生成来源；只换隔离目录的构建必须另给 path_diff 审阅材料。Java 摘要不等于固定权威源时明确未验证，必须独审来源等价性，不能自称原车版本。DEX 只核摘要和 `dex` 魔数前缀，不做 DEX 语义、ART 或完整包验证。
- 每个命令包含原始 argv、exit_code、purpose、真实 stdout/stderr artifact id。工具只记录，不执行命令。非零命令可能正是预期故障材料，不能统一改成 0。
- 完整清单包含采集命令 id、墙钟、complete 声明及每项名称/类型/规范子项声明/完整大小/mtime/摘要/完整捕获 id/哨兵标记。普通文件缺完整字节或摘要就缺证；元数据摘要必须与实际完整捕获一致。mtime 来自原始清单，不偷换成复制到本机后的 mtime。complete、canonical_child 和捕获归属仍是需要独审的原始观测声明。
- `observations` 引用原始操作轨迹，记录真实是否追加、开关、非 null 消息、落盘/跳过/失败/未知、墙钟、选卷、记录长度、创建尝试、删除原因与时间、记录和宿主异常观测。两个生产入口均可吞异常并正常返回；不得仅凭调用返回填 `outcome=written`，必须有实际字节/轨迹支持。
- 输出记录按 artifact 单独捕获，`kind=record` 是完整单条；F10 `header` 单独计，input_id 可为空；`partial_failed_record` 只接受失败追加，保留“部分末行可能不完整”的边界。完整输入允许空消息，但不能捏造输入。截断及恢复摘要预期必须来自真实条件。
- 原始轨迹及恢复材料必须非空；工具不自动解析它们来证明锁持有、计数对账、异常归属、诊断无递归、替换时序或进程代次。这些仍由独立审阅者核对原材料。

缺 run 或缺必需 artifact 引用时，结构可以有效，材料仍是不完整、行为未验证；声明了 artifact 但实体不存在或摘要不符时为输入无效，仍不会输出运行通过。通过 schema 和摘要不等于通过真实运行。

## 机械对照与边界

| 项目 | 工具检查 | 仍需独审/未知 |
| --- | --- | --- |
| 容量/旧卷 | 使用权威源完整白名单；成功落盘且声明完整清单后，每卷 10,000,000 B，F10≤2、F1≤5；分类与目录总字节分别报告 | 不能由成功返回推断落盘；失败/外部写者/中断不套成功预算 |
| F10旧固定名 | `mutwindown_1.log`、`mutwindown_2.log` 不计受管预算，前后摘要和字节数保持 | 旧固定名留存额外占空间，不能宣称整个目录≤20MB |
| F1旧匹配卷 | 所有匹配 `sr_full_log_[0-9_-]+.txt` 的普通规范子项计入五卷；sentinel 标记不能豁免 | 名字匹配但重定向/非普通文件的路径原材料须单独审查 |
| 选卷 | 按 mtime/文件名，先排除过期/超大、裁受管数量，再模拟 F10从新到旧任一容纳卷、F1仅最新卷；F10空卷含卷头开销 | 原始轨迹需确认单次追加、时点及无外部替换；无法判断的归属不报通过 |
| 年龄 | `reason=age` 仅允许 F1开启/非null追加、严格 `now-mtime >259200000`；F10、等于、未来mtime不得因年龄删除；过期前卷幸存时需要删除/同名重建归属 | 容量/超大删除是其他原因，未来mtime并非绝对不可删；未获锁或失败不保证完成清理 |
| UTF-8 | 完整单条严格可解码，仅末尾一个LF，无CR；时间戳/标签；F10≤32768B、F1≤262144B；截断标志/恢复摘要；声明长度与捕获核对 | Java孤立代理项可替换；不保证全文保真；F10卷头另计但包含在整卷大小中 |
| 冲突 | 创建尝试数≤32；记录全部原始尝试名称 | 耗尽归属、诊断和停止/排序时序需核原始轨迹，不据文件名推导事件时间单调 |
| 锁/失败/路径/生命周期 | 核所需环境、命令、前后清单/字节、计时、恢复与轨迹；已观测宿主日志异常传播列违例 | 不自动判锁无写、计数正确、无递归、TOCTOU消除、无阻塞或断电持久性；无显式fsync保证 |
| I/O | 读取真实原始JSONL，分组计算n/p50/p95/p99/max；缺入口等待/F1诊断计时列缺证 | 性能阈值unknown，不能输出不卡顿或性能通过 |

摘要不相等或哨兵消失表示观测约束违例，不自动归因为 writer；真实性、完整性声明、操作归属和控制时钟仍需独审。工具自身拒绝当前已存在的重解析/越界路径；这也不承诺抵抗读取期间的恶意路径更换或证明生产 writer 消灭 TOCTOU。

## 原始计时格式

`role=timing_raw` 是逐行 UTF-8 JSON；没有内置样本或默认样本。每行按 `$defs/timing_sample`：

- `sample_id` 唯一，`operation_id` 绑定原始操作；`group` 是 normal/contention/failure；实际 `thread` 与 `clock_domain` 必填。
- `scope=entry_total` 从调用前开始，包含进程内等待直到 close/诊断返回；`scope=stage` 单独记录阶段。`stage` 写实际阶段，不能把阶段分布冒充端到端分布。
- `start_ns/end_ns` 是同一单调时钟域内的原始整数纳秒，结束不能早于开始；不跨域相减、不用文件 mtime 当耗时。
- `includes_wait`、`includes_f10_diagnostics` 保留观测范围。F1入口样本漏计其F10诊断链、任一入口漏计等待均缺证。I/O场景要求 wait/lock/scan/encode/cleanup/write/diagnostics/close 阶段和声明分组的真实样本；无法观测或跳过时据实缺证，不能为填字段生成零耗时样本。

按 group/thread/clock_domain/scope/stage 分组，分位数采用 nearest-rank：第 `ceil(p*n)` 个升序整数耗时。报告引用原始文件摘要、样本数和分组；原始分布仍保留在原JSONL，不合成替代样本。本次没有可回放计时，样本数为0；计时解析/分位计算仅做语法和结构审阅，未得到真实运行验证。

## 路径、输入预算和封存

`--root` 必须是显式本地绝对目录，拒绝 UNC。manifest/artifact 只能是该根内的可移植正斜杠相对路径；拒绝绝对路径、`..`/`.`、空段、反斜杠、ADS/非法或设备名、尾空格/点、符号链接及重解析组件。不会递归发现或补找包外材料。artifact id 不能重复、路径不能按不区分大小写重复；引用角色也要符合用途。

JSON文件≤4MiB、每artifact≤64MiB、显式artifact总量≤256MiB、累计artifact读取≤1GiB；最多512个artifact、每case最多64个run；每run计时≤200000条、每计时行≤16KiB。超过预算明确拒收，不静默跳过。运行材料若超过范围，应先按明确运行批次分包，不能声称有界尾片是完整文件。

所有artifact在使用时重核摘要，结束时再核显式artifact及manifest。报告只声称最终摘要与初始相符，不证明活动写入期间没有短暂变化。采集者应先固定只读证据快照。

`capture_sources.py`、`define_evidence.py`、`record_cli_acceptance.py` 为本次作者侧生成/记录脚本，不属于取证或运行驱动。封存后不重跑生成器、不补写该目录。只读复核 `verify_seal.py`；seal 摘要由主线接收消息提供。独审另安排，04 保持 open。
