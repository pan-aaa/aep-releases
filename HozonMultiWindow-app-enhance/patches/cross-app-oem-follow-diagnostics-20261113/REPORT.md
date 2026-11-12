# 跨应用/OEM跟随：最小诊断候选

已完成隔离诊断候选，等待root独立审查；不是跨应用行为修复或发行批准。只在本目录写入，未改受审生产。计划先于实施保存于PLAN.md。

## 依赖和交付

冻结生产367项，以root Car2 45 Java /197类为起点，经SHA确认叠加旧合法包更新候选五个期望后像，形成明确依赖。生产→依赖的五文件patch单列FROZEN-TO-DEPENDENCY.patch，本增量→DEPENDENCY-TO-DIAGNOSTICS.patch严格只含四文件：FollowDiagnostics、SourceRuntime、PlaybackSourceFollower、OemMetadataSnapshot。CHANGES.json是四文件前后SHA，INTEGRATION.json给root融合约束。没有宿主smali改动；不交旧整树覆盖主线。

旧合法更新候选SEAL：`0d99259cdb5b5b5e0e1ed7ab44959474d7c774dc3bc9a2c831759a1bf5d0583a`（2322文件本次均复核）。r2 exporter SEAL：`56f777b03398ce16b6afd53b1d2230b9fd4b2357c6b5a5720b3c0f4b14deed79`（18文件均复核）。两目录保持封存，未追加本任务记录。F10 helper逐字节复制r2，SHA `dcc642bc2f4d40a4ba76040fa13573b6cd7da3bbb377f2a3bc286e0c93c0745b`。

## 新诊断

独立 `music_route v1`，33个固定数字字段。真实OEM notice进程序号跟随入口/pending、过期/显式世代/root/follower/catalog/joined/latest/仲裁拒绝、followOem返回；仲裁携带当次reason/sessions/playing/externalSelected，不重扫。NOT_JOINED只带同轮实际Watch UID与短路求值事实；public follow每个实际返回门槛有固定原因码。

native metadata独立seq、parent0；snapshot记录精确notice parent；同步真实callback上下文可关联info/holder gate，异步路径不推定因果。callback returned和followOem true只表示相应调用返回，不表示元数据/Holder/像素成功。字段、全部原因码、未知值和可观测盲区见MUSIC-ROUTE-SCHEMA.md。

预算为固定数组、同event/reason5秒1行、全局24行/10秒、payload1024字符、共享单线程16队列；序号和分类计数饱和，无按seq增长的生产Map。离线导出沿用r2文件/实际字节/物理行/行长/行表/拒绝详情/最终4MB限制，追加摘要最多32组*16阶段，0/饱和seq不关联，禁止跨输入文件推定同进程。

## 业务控制流保留核对

| 修改位置 | 等价性和边界 |
| --- | --- |
| deliverPendingOem | 原remaining<=0、!fresh、hadRoot&&root变化顺序改为同顺序短路原因分类；仍仅一次相同root取值。pending锁、清除、等待调度相同。catalog→followJoined→latestOem→acceptsOem→followOem依原短路顺序各一次；原成功分支后的snapshot请求位置保持 |
| acceptsOem | 两参保留委托新带notice重载；原权限/上限/遍历全部state/已知PLAYING冲突/历史冲突/externalSelected拒绝/原生OEM直达规则不变。只在原返回处记录已有标量；inactive字段已修正为follower0 |
| public read | 只将entry==null || !entry.external() || !followJoined(entry)拆为相同短路、相同次数和顺序的三个标量；其它身份、all-state、PLAYING、token数量和后续identity门槛不变。Sample仅NOT_JOINED分配诊断序号/捕获stamp |
| followPublic | 原复合followerActive/followJoined/permits拆成原顺序拒绝。matchesToken的查询次数和原复用返回值保持；selectedIntent仍cardWaiting并false。新bind/异常/closed返回保持 |
| metadata | 只把原null/stamp/metadata/age/revision拒绝分开记录；原worker队列、deadline、revision、身份/binder、snapshotCurrent门槛和返回值保持。invokeTraced实际调用原invokeCallback一次，finally恢复新增标量上下文；原invokeCallback整段相等 |
| holder/info gate | 原externalSelected/emptySelected、holderLease/owner以及allowOemMetadata调用顺序相同；不新增host入口或放宽lease；OEM透传仍return false |

14个整段相等的方法记录在validation/whole-method-invariants.json；关键包括leaseCurrent、followerActive、followJoined、snapshotCurrent、followOem、followSelection、allowOemMetadata、permits、recoverSelected和invokeCallback。四文件中StrictAppSelectionOwner调用表达式/顺序相同。StrictAppSelectionOwner、SelectionGuard、SelectedObservationOwner、BrowserSession、SourceAvailability、SourceCatalog、OfflineMusicDiagnostics与依赖文件字节相同。静态不变证据不能替代运行验收。

## CONFIRMING专项

CONFIRMING-PATH-REVIEW.md已复核同选intent、恢复和current browser。真实窗口17次CONFIRMING都为selection/connection12/39，无PUBLIC_BOUND/OEM_BOUND；缺token和followPublic返回原因。确定的是selectedIntent命中会直接返回false，恢复/owner接续另一路成功也不写PUBLIC_BOUND；尚不能确认特定delegated/browser状态导致实际失跟，更不能据此放宽门槛。此候选只补诊断，未为凑修复包猜改。

## 已执行验证

- 冻结依赖全45源生成197类，回执SHA `f260e54900f514060de059df79e6b8dd98f57e8071b232bd3647ed46f1fe0df4`。
- 最终全45源生成197类，回执SHA `486fddcf7772ea893b8ea0bb7faa3fcaf1bc69f91c16abad1df5213d908f920d`。真实android.jar javac、D8 min28、8个显式宿主合同、闭包/静态检查、API28 Opcodes反汇编9条命令均exit0；inputsUnchanged=true、stubInDex=false。隔离安装后197类摘要一致，81保留宿主文件不变；相对依赖仅23个类摘要变化，均属于四个修改类族。
- 最终导出器运行已有真实F10+events.log：exit0，music_route0条/拒绝0条，1333字节。483条原tag music_follow通过同helper envelope，拒绝0。真实CONFIRMING数字分析与原文件SHA核对通过。
- 检查驱动曾两次退出1：一次声明前缀未去annotation，一次误把已声明五文件依赖后像与生产前像比较。修正驱动的声明匹配和比较基线后重跑通过，未为通过检查修改业务源码或移除不变断言；记录保留在validation/inventory-first-attempt.json。

未执行独立完整SDK成员/继承审查、全量实际宿主反射ABI、独立API28 strict汇编/严格回读、预算压力、新tag正例和F10恢复后缀正例、实车、应用执行、单元测试、合成行、完整APK。详细限制见VALIDATION-BOUNDARIES.md。root独审与当前树重新生成仍为接收前步骤，本候选没有生产或发行授权结论。
