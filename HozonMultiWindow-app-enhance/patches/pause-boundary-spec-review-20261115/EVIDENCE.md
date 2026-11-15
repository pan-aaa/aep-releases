# Spec证据（报告附件）

候选根目录 `patches/v225-pause-closure-chat-20261115/`；源码锚点以下均在该目录的 `candidate/project/` 内。固定HEAD为 `bd8b81a8cb022682099614eaf35b9a4fbb418585`。使用明确before/candidate逐路径diff；没有以Git空diff代替候选审查。未修改Git或生产。

冻结seal `91d91de35bf62dba0946b3ae8e31410744d0e3e661c8674159952a9dd0f557c7`；manifest `1c3a2ee448c3743b22a40bb32e24295f9673476463d80c8db6917f356d782336`。先实际执行原 `verify_frozen.py --production`，exit0；本轴helper又按原字节重核1918文件/54178638B及178生产基线。结束前再次只读复核seal、manifest摘要保持。输入列表的role区分语义阅读与依赖完整性散列；宿主库存散列不代表全仓语义重审。

| 需求原句及来源 | 实现与证据 | 结论 |
| --- | --- | --- |
| DESIGN-REVIEW.md:6「必须保留原条件顺序及短路，getter只在原本应执行时求值一次；旧39过滤和成功/失败结果保持。」 | HistoricalLyricProvider.java:121、148；McLyricEngine.java:502、523。按原13/31叶逐字规范空白后比较，分组内仍为短路OR，组间立即返回；observe前置仍在playback.read之前，read仍仅一调用点。phase2反向三条件else-if与原AND顺序对应。原39过滤、失败return、成功对象创建/closed/清理/render尾逐字相同，send/live未改。详见STATIC-EVIDENCE.json原叶清单和SOURCE-DIFFS.txt。 | 无缺失或错误实现；无额外源getter。 |
| SCHEMA.md:18「三者均满足则调用原retire，由phase3记录结果，不额外记录phase2成功行。」 | HistoricalLyricProvider.java:130-139，仅sample非last、无documentSent、非PAUSED各记录一次；全通过进入原retire。 | 满足。 |
| STATUS.md:40「不能按sameSong跳过ingress或把旧文档换绑新Track」 | McLyricEngine的业务变更只涉及退休判定拆组与观察；六源diff无sameSong捷径或Track/ingress/doc重绑。原sender.track、sender.ingress、INGRESS.get、confirmedPause与selection保护保持。 | 无范围蔓延。 |
| DESIGN-REVIEW.md:5「仅新增pause_phase/pause_cause两枚举，沿用已有Trace和writer预算」 | PauseBoundaryDiagnostics.java:6-13固定phase/cause域；OfflineMusicDiagnostics.java:245-261沿用Trace，复制只设置内部origin；453-493沿用原队列/准入/序列化，旧pause=null主体剔除新增两处后逐字相同，399-404原128队列及线程定义保持。 | 满足；新stage58/observed/v10，无内容、token、控制、取词或新线程。 |
| DESIGN-REVIEW.md:7「必须接受这些已有合法0值，count仍须为正，不能制造request补足字段。」 | pause_boundary_export.py:32-83严格字段/规范非负long域，count单独非零检查，无flow/request非零检查。Run:107捕获原Trace；缓存hit:193-199不创建request。退休Trace捕获使用sender.track或当前track，并位于诊断try内。 | 满足。 |
| DESIGN-REVIEW.md:8「phase/cause仅影响新stage58抑制身份，不改旧stage的sameTrace、计数或输出。」及「须明确它不是单独cause的次数」 | OfflineMusicDiagnostics.java:249-255只复制Trace；sameTrace/isFailure/observeFailure/retain/track/request逐字保持；计数仍按source/stage/reason在准入前累加，phase/cause无独立计数槽。SCHEMA.md:44及exporter boundary明确说明。 | 满足；新增负载仍共享预算，不宣称零开销。 |
| SCHEMA.md:42「Trace捕获及诊断均在异常保护内，不改变原39日志过滤、原因和成功/失败行为。」 | OfflineMusicDiagnostics.java:245-256；真实生成smali:3205-3349，valid、Trace构造、enqueue及track捕获均有catchall，诊断自身异常累计原DROPPED；旧39尾相同。 | 满足。 |
| SCHEMA.md:48「复用现有album导出器的严格envelope/数字/目录展开与f10_contract有界读取逻辑」及「所有旧文件保持原字节语义」 | 专用exporter字段集合、重复字段、版本/stage/reason、timestamp、process/source/package、枚举组合和恢复后缀严格校验；目录展开与album对应块逐字相同。共享f10_contract保持32参数/16文件/40MB/200000行/4096行字节/4096结果/4MB输出等限制；缺失/裁剪明确partial。聚合只增加import、专用行路由、export调用三处；移除这三处后与旧文件逐字相同。 | 满足。 |
| DESIGN-REVIEW.md:9「当前无真实v10样本，不生成样本凑覆盖；旧真实日志输出兼容及真实SDK/ABI/严格回读用于确认候选静态接入。」 | 两份保留真实日志原pin重核，既有4次export均exit0；38份before/after输出按实际字节重比，v10结果均0行/0拒绝。不生成行或事件。 | 仅兼容证据；不能证明v10运行、根因或像素。 |
| PLAN.md:8「复用现有真实SDK/OEM ABI和API28组装/严格回读工具；不改原门禁。」 | 生成器与生产脚本哈希相同；48实际源与编译副本逐字节绑定。GENERATION-ARGUMENTS九命令顺序及参数等价独立复核，420参数仅cwd内长绝对路径变等价相对路径，原环境/工具/谓词不变。validate.py五处替换仅候选根与报告pin，重建adapted hash `395462d4763241dd9384051b968a59dc9b064c58057e1ee89599a5434fa36bba`，原断言保留。CandidateAssembler和RuntimeDex均API28；既有SDK/宿主ABI零errors/零unresolvedInheritedMembers。209生成类与回读严格规范化逐类重比。 | 满足；未重跑编译、完整包、单测或设备。 |

生成report pin为 `8bec57d239ccd94b1dafac6a61839e713e332f5bf7a6dc4a09e6d9260ab692fc`；真实宿主/SDK/API28验证report pin为 `dc13d7b510ec76bf0714857c1d4ce2c95a70040918df203c90d21d2731ec92c6`；209类联合DEX为 `f19808b63f10b1df95fe2b799a2766fb2058099534aeb9976c63e51cda35a42f`。真实宿主11312项输入pin已重核；6270 SDK定义来自已固定的ABI driver回执，未重新组装。

19个raw增量中13项只规范化调试位置/标签/字段顺序/既有允许的常量拼写。六个canonical变化为Run、McLyricEngine、writer匿名$2、OfflineMusicDiagnostics、两个新增PauseState/PauseBoundaryDiagnostics。CANONICAL-DELTAS.json逐类列变更方法；CANONICAL-DIFFS.txt保留规范化方法diff。方法变化对应源码：observe/判定helper、retire/判定helper、writer多一个pause参数与版本/字段分支、stage表初始化及两个新类，未出现无关业务方法变化。

# Tooling（追加短审）

只读审查 `patches/pause-boundary-mainline-20261115/` 四脚本及直接门禁依赖；未运行四工具。精确hash见TOOLING-EVIDENCE.json。

- integrate.py:35-49固定seal和V225库存、旧reviewed=true与各before/after；61-67绑定准备合同及审查回执；78-88先仅将reviewed改false后复制六源码/脚本和一份SCHEMA。prepare合同的七路径与CHANGES+SCHEMA独立重算一致。
- generate.py:10-25要求APPLICATION、reviewed=false与无旧执行回执；只有一次原生产regenerate_features.py --install子进程，记录新报告/exit，原生成器固定Python/工具pin及全部断言继续执行。
- validate_production.py:15-35在原driver固定hash上只替换本次生产生成报告路径与SHA；额外比较源码/209生成类与候选字节相等。原真实宿主+SDK ABI、参数word、API28组装和逐类严格回读未被删减。
- finalize_production.py:24-55重核本次生成、五命令、SDK/ABI/回读/DEX、源与生成类安装hash；60-87保留reviewed=false，仅绑定featureGeneration及generated路径累计allowlist；90-103调用原check_changes/check_feature_generation/check_historical_hosts，要求相对旧freeze精确delta且无删除。docs未列入原inventory域，七路径合同单独核SCHEMA，未误报其为库存遗漏。

四工具P1/P2/P3均0，允许按固定pins串行静态应用。该结论不声称工具已经运行或生产已经应用；不赋予发布批准，不关闭根因、像素或实车验收。
