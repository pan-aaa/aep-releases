# S 普通采集健康窄修｜261217-health

本批只补普通低频健康中的独立 DriveStore 写入链。最终维护源为 DriveObservation 的健康字段/方法与 DriveStore 的健康快照及必要计数发布接缝；未修改采样、挡位资格、文件格式、分片、队列、轮转、恢复或导出策略。Diagnostic、DiagnosticExport、Gear、Ribbon、其他产品和 target 均未写入。未构建 APK、签名、AEP、ADB、设备、发码、CURRENT 或归集。未新增或运行 unit tests。

- 执行：mcp:288027b1-e17a-47ac-a9e0-d8478df861a2 / local，机器 PAN；主线 mcp:46e40ce0-1316-44e7-b9d0-97bf8261a5d0 / local。
- 项目：33b1cd30-0968-4c5c-a424-d4092511a931；原根 E:/muwindown，产品根 E:/muwindown/s-hunter-fresh-20261207；parent=null/worktree=null。无分支、工作树、副本工程、子代理或旧执行者续派。
- 唯一本批证据：[261217-health](../../../.work/build/drive/261217-health/)。根下不存在字面 fresh 目录，本批没有建立别名。工具实际 UTC 时间为 2026-12-16，261217 为本次指定批号，不据批号改写时间。
- 原始需求第2/6条仅定点读取；旧 final-status 与旧唯一报告摘要最终仍分别为 9EF4954174870F1EFD7D398C7C8A428530E6098152A711752FBA86C458B70341、7B92F3F198CC625F3F6211F35211396027B24E6825954D7A1DE2D0B163F507CF。旧 sealed、binder、24ZIP、edges、rotation 与已释放临时叶均未改写、重跑或重建。

## 最终源与实现

| 源 | 本批 before SHA256 | 最终 SHA256 |
| --- | --- | --- |
| DriveObservation.java | 3E69864AC43DC4CAA454F978EFBF7281ED29FB215ECF8B1F4BA9DEF84459563D | 8E787C584FC91AF470AADB0B9B33E96AEB9D8245A32E1E2E264BA545BED32F86 |
| DriveStore.java | B90FC2C6DBA36889AA287BFFEA20083E7CB02D3C18079CAFFF8824B73B5E240C | 3D28AEBF038945A1304DEB0F2891DBDADB65358F8965C94C0E65ADCFA622BCAB |

精确 before 在证据根 before/；与首次采样的既有 M/D 分开，未回退任何旧改动。两源完整逐源增量见 DriveObservation.diff、DriveStore.diff；本轮首版到最终锁方向修正见 health-lock-r2.diff。increment-mapping.json 绑定最终源、class、smali、DEX及各自 SHA256，仅是本五类局部映射，不代替旧完整产品绑定。

Store 新 healthSnapshot 只获取 COUNTERS，不获取 IO、文件锁或进行磁盘操作。initialize 的原因、offer 的拒绝原因、append 的恢复/轮转/淘汰/写入成功及失败统计由同一 COUNTERS 发布；healthFailure 只在持该短锁时调用。淘汰长度在原 IO 区域读取，再短锁累加，COUNTERS 内无文件 API、flush、wait 或反向获取 IO。文件操作顺序及原有计数语义保持。

store.snapshot_atomic=true 只指 Store 计数/原因在同一锁下取得的一致本地快照。它不是队列、磁盘文件、导出或真实车辆状态的事务快照；队列 execute 与 queued 发布仍沿原顺序，写入可能在入队计数发布前完成，不能据两计数算精确实时队列深度。组合报告 snapshot_atomic=false：设置、挡位、Observation 和 Store 分别观察，无跨层原子性承诺。

最终 health 先在 Observation 锁外取得设置/挡位本地 JSON，再在 Observation 锁中获取 Store 短快照、判状态与组装本地 JSON；退出锁后调用现有 Diagnostic.driveHealth。private helper 只读取 Observation 计数和本地 JSON，不再获取 Ribbon 锁。本轮首版在健康组装中引入潜在 Observation→Ribbon 锁方向，局部检查后已修正；未复现真实死锁。首版虽编译及 fixture 通过，首版 Observation class、dex/ 与 fixture/attempt1 均不是最终候选，保留为历史证据。

## 普通健康合同 S261217

真实链路为既有 callback/finally 或 Gear 现有健康触发 → DriveObservation.health → Diagnostic.driveHealth → write → 异步文件保留 → flushPending → logs 读回。没有新增 D、开关、页面或 deep 门。已有 Gear 配置/轮询及环境回调提供触发；本改没有新增定时线程。缺少这些触发时不承诺凭空产生心跳。

状态 key 是本次设置 options、gear.state、Store reason 变更序号 state_changes。首次/状态变化的下一次现有健康触发发一条；相同状态距上次健康尝试小于30000ms返回，到30000ms允许一条。written、last_success_ms、queued 的正常进度不进入立即 key；同一失败持续增长也不逐帧发，下一心跳带累计。故障后在两次健康触发间恢复时，reason 序号仍变化，下一条可带 failed/recovered 的累计，但不声称每个中间原因均有独立事件。

外层诊断封套沿原 pinned Diagnostic，包含 build/PID/session/seq、wall_ms、elapsed_ms、deep=false 等。固定 Diagnostic.BUILD 本来为 s-hunter-v1.0.0-test-261214-02，本批没有改版本或生成发行包；本次代码身份以源/class/DEX pin 与 health_schema=S261217 关联。原始 DRIVE 帧的 S261216 schema 未改变。

顶层 session 为独立 Store 进程会话；scope=process_cumulative，callbacks/sampled/rejected/queued/workers/worker_failed/capture_failures/capture_cost_ms/last_capture_ms 保留原含义。顶层 queued 是 Observation 持久化 offer 成功数；store.queued 是独立 writer 的累计接受数，二者都不等于 store.written。

store 使用命名字段：queued、written、failed、dropped、recovered、rotations、evicted_bytes、last_success_ms、reason、state_changes、observed_elapsed_ms、scope、snapshot_atomic、last_success_state、last_success_clock。计数是本进程累计，非历史总量、当前帧结果或本次导出数量；recovered 沿原语义包含截尾修复及错误原因恢复，不能直接当独立故障次数。written 表示原 append 路径完成，不新增 fsync 或持久介质保证。observed_elapsed_ms/last_success_ms 以 elapsedRealtime 毫秒计，未观察成功时 last_success_ms=null、last_success_state=unknown；已观察为 observed，clock=elapsed_realtime。原因沿原有限分类/异常类名，初始化为 not_initialized、正常为 none。

为遵守现有含封套1536 Java字符门，state 与 gear 使用下面的0基位置数组；未静默丢弃既有动态值。schema 的固定来源/TTL 常量单列，避免每条重复字符串。

| state 索引 | 原动态字段 | 单位/含义 |
| --- | --- | --- |
| 0,1 | pilot_raw,nnp_raw | 真实既有原始状态值 |
| 2,3 | pilot_event_ms,nnp_event_ms | 事件 elapsedRealtime ms，原值保留 |
| 4,5 | options,enabled | 位图与人工采集开关实际值 |
| 6,7,8 | preference_source,save_result,saved_ms | 设置来源、保存结果、保存 elapsedRealtime ms |
| 9,10 | conflict,page_visibility | 原冲突值、页面可见性；未知为 unknown |
| 11,12 | normalized_pilot,normalized_nnp | 原观察值，当前为 unknown |

S261217 固定 state 合同：pilot_source=DrivingStatusHelper.updatePilotState；nnp_source=DrivingStatusHelper.updateNnpState_or_project；state_ttl=event_driven_no_poll_ttl。它们是来源声明，不证明本 fixture 经真实宿主接线触发。pilot/NNP 事件状态不套用 D 轮询的2200ms TTL。

| gear 索引 | 原动态字段 | 单位/含义 |
| --- | --- | --- |
| 0,1,2,3,4 | property_id,expected_area,area,property_status,type | 原属性与观测资格 |
| 5,6 | raw,state | 原始挡位及原状态字符串 |
| 7,8 | read_ms,age_ms | elapsedRealtime ms、年龄ms；未知年龄 null |
| 9,10,11 | mapping,connection,fresh_drive | 原映射、连接、原新鲜D判断 |

gear.mapping 沿 0x11400400:raw8=D；本批未修此资格或把多字段观察变原子。既有新鲜判断、2200ms及其未验边界保持。

store_interval 的顺序为 [elapsed_ms, queued, written, failed, dropped, recovered, rotations, evicted_bytes]，scope 由 interval_scope=since_previous_health_attempt 指定；首次八项全部 null，之后为两次发起健康尝试间同一进程累计差值。基线在调用 Diagnostic 前推进，Diagnostic 可能拒绝/丢弃，故不称 since_success 或 since_last_retained。直接 healthSnapshot（例如导出摘要）提供当前累计，不推进普通健康 interval 基线。

## 实际验证与生成

原入口仍为 scripts/local_feature_build.py run --work-dir <本批槽>，未运行 prepare 全源、implementation_offline 生产或会写 target 的 prepare-dex。每条完整 argv、工具 pins、sourcepath、环境和锁都在 freeze/invocation 中，原生 probe 逐项核回。运行前明确新隔离 TEMP/TMP/TMPDIR 存在可写，核 pin、空间、相关命令行进程和输出碰撞。native stderr/stdout 用 capture.py 的二进制 subprocess 捕获，真实 child 与 capture/PS 分开记录。

- 首 Java：产品根 .work/build/s/261217-health/java/freeze.json，SHA A458C18F165A5A1A6965ECA3C5B231342259A75D8DDF91B19D20586F9000F08C；两源、--release8、-implicit:none、空 sourcepath，17个按旧接收 pin 复制的 Diagnostic/Gear/Ribbon class，android36。工具为原冻 JDK17.0.18.8、Python3.11.9、D8 36.1.0、apktool2.12.1，不动态编其他活动源。
- 最终 Java：产品根 .work/build/s/261217-health/java-r2/freeze.json，SHA B2B13299345908552C3635A9BBDD4460313F610116AE6C5D8138F9BD1B9E968C；只重编健康锁范围变化的 Observation 单源。实际 compile.lock 各自来自入口 batch/compile.lock 的 O_EXCL|O_CREAT，原入口 finally 已释放。javac/probe/driver/capture/PS 均0。
- 最终 fixture：fixture/observe-r2-freeze.json，复用首轮已编 ObserveHealth/Context class。classpath 顺序为 java-r2/classes → fixture/classes → java/classes → java/deps → 本轮已 pin Android 桩 → 固定 org.json jar → android36；不含旧释放 tmp/empty。真实 child/probe/capture/PS0，独占 phase.lock 已释放。Android 桩与反射只用于受控 setup，未伪造实车。
- 最终 DEX：dex-r2/freeze.json，SHA 22AC077E58DA8D365AE038C23AA6B3661415F82CB3B8B588F1805388AE5C178E；--min-api28、android36、只5个有效class。RuntimeDex 工具单class按旧已冻 pin 复制读复用，未重编工具。D8/extract/probe/capture/PS0，独占 dex-r2/phase.lock 已释放。输出 DEX SHA 7CA5A607DDE61BDCFF3B4827515BBC08519CEF927FA9581197A0BD0FD2A20BF3。
- 五个直接类为 DriveObservation、DriveObservation$ObservedWorker（java-r2）及 DriveStore、DriveStore$1、DriveStore$2（原有效 java）。最终 smali 各5类，实际额外 D8 synthetic 为0；映射独立列 direct/derived，不假定所有 javac 与 D8 集合永远强等。
- 有限检查只覆盖本次健康方法、计数保护接缝和这些生成类/描述符。最终 health 的 Ribbon.observation 调用在 Obs monitor-enter 前，Diagnostic.driveHealth 在 monitor-exit 后；Store健康快照中无 IO 引用。未做泛审或扩大静态检查。

最终原始普通健康在 fixture/attempt2/device-stub/files/desktop-diagnostic/，最小实际读回为 fixture/attempt2/ordinary-health.jsonl，SHA FCC2C99290F1F04D01556FC54009D0340305C6C7A7422F532DFD65F0214AE668；steps.json SHA 380B1F60FB890341FD6C96B5CAABFE96BA7E0162528DA078623C8FB5B49F521D。observations.json、health-readback.json 与 capture/raw/PS记录同槽保留。

| 实际场景 | 已保留健康累计条数/观察 |
| --- | --- |
| deep0/off未初始化 → 初始化off | 1 → 2；首次lastSuccess/interval未知 |
| 100次稳定回调 | 仍2 |
| 开关开/非D → D且allowed=false隐藏支路 | 3 → 4 |
| 正常5次实际写入，written由1到6 | 仍4，没有逐写立即健康 |
| 距前次29999ms → 30000ms | 4 → 5 |
| 另一线程持Store.IO、off callback | 第6条实际保留，queued7/written6；本次调用181300ns |
| 实际缺目录append失败 → 同故障重复 | 第7条failed1/NoSuchFileException → 仍7 |
| 实际文件写恢复 | 第8条written8/recovered1/reason none |
| 超1MiB预算拒绝 → 重复同拒绝 → 再写恢复 | 第9条dropped1 → 仍9 → 第10条recovered2 |

最终10条均deep=false，最大1182 UTF16字符；Diagnostic.oversizedTotal=0，未扩大原1536 body.length字符门。25项实际读回判据通过。IO持锁181300ns只是一轮桩环境观察，不推断设备性能或所有并发调度。first版对应0.302ms/10条保留为历史，最终结论使用 attempt2。

## 失败与边界

原始失败不覆盖，完整位置见证据根 read-failures.json 和本会话工具记录：字面fresh路径非终止错误PS0的受影响读取无效；Select-String括号正则PS1；两次准备helper JS/patch拒绝均未落盘或启动child，主线批准一次仅chr(10)定点修正后prepare child/capture/PS0；若干命令文本JS引号/格式在执行前拒绝；fixture多余java selector导致PS1/null，发生freeze/child/锁前，删除该多余行后恢复。均不归产品或builder失败。

新局部 finalize 第一次真实child1/capture0/PS1，因其描述符正则错误要求无修饰符.class额外空格，未生成完整映射。原 finalize.py 前像、四件partial、失败raw/退出均保存；只修两处第一行descriptor解析，新 finalize-r2 child/probe/capture/PS0，完成5类/0派生映射和25项读回。它不修、不续、不复制旧final-bind链。

尚未验证：实车、真实Car/HW回调、真实Gear/settings一致性与资格、Android平台行为、线程压力/队列满、所有未来字段长度/最大计数、轮转/截尾/淘汰的运行回归、导出全链/24ZIP、最终包集成、OEM字段/元数据、完整源/类/DEX/宿主绑定和Unity最终显示。轮转统计只检查本次保护接缝，运行值在本fixture为0，不以旧验证冒充本次。旧完整绑定等缺口继续未完成。本批只闭普通健康写入链的本地实现和所列离线观察缺口。

最终进程/锁/精确消费者状态见证据根 release.json；产品两源、本槽及此小记录写窗在最终实际交件消息中显式释放。最小保留为源前后像/差异、全部freeze/argv/工具和provider pins、有效class/DEX/smali与映射、fixture源/class、attempt2原始JSONL/steps/observations、原始raw/退出及失败材料。临时目录和本会话provider消费结束项按 release.json 精确叶交治理核对，不删除文件、不永久保护整个父树，也不替其他消费者释放旧provider。
