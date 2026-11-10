# SR OEM position callbacks：降级法证分析（2026-11-10）

> **forensic hypothesis evidence: checksum anomaly unresolved; dexlib decode only; not independently authenticated; not packaging gate; not actual callback execution**

已取得固定 OEM 来源字节经既有、未修改 `SelectedDex` 工具输出的 `SurfaceView$1.positionChanged(JIIII)V` 与 `positionLost(J)V` 完整方法文本。四个 framework DEX 的原 strict reader 均实际拒绝，SHA1 异常未解决。以下所有方法语义均是对这些 dexlib 文本的条件性解释，不能提升为独立严格认证、当前设备运行事实或打包门禁。

关键结果是：`positionChanged` 先设置 RT 接管标志，再按四边坐标去重；有变化时先改缓存，后进入事务链。因此 **RT 缓存已变不等于事务已提交成功**。下游抛异常后，同值回调不重试是静态可达假说；本资料没有现场异常日志或回调记录，不能称已发生。`positionLost` 存在先清缓存、再因空 Surface 返回的分支，也不能概括为所有返回都清 RT 标志。

## 1. 来源、完整性与工具边界

本目录唯一可写。原采集、前轮封存、生产目录、活动作者目录与工具均保持只读。本轮没有设备、网络、目标执行、运行模拟、单元测试或恢复实现；没有修补 reader、DEX、checksum 或工具，也未使用 AOSP 代码替换 OEM 方法体。

完整来源是原采集的 `framework-retry.jar`，30,458,335 字节，SHA256：

`30a861610bd63e3a38335a5be7e04d0ae12e0169059b31af68a19a7c5078516b`

该摘要与既有车辆采集记录相符，是本轮对既有文件的来源绑定，未重新观察设备。原不完整 `framework.jar`（17,823,616 字节）未作为输入。四个既有提取 DEX 与完整 JAR 中对应成员逐字节一致；ZIP CRC 和 DEX Adler32 均相符，但 **四个内嵌 SHA1 均不符**。

| JAR 成员 | 字节数 | SHA256 |
|---|---:|---|
| classes.dex | 9419916 | `0fd0dd83181cd82d6225a5b92e2df0629825a925e0a80831514fb35271ff270c` |
| classes2.dex | 9676332 | `89e95f91c7d370290a6ddcc269c373a9be38e004eca0ab3a3e593ebf0e5a7072` |
| classes3.dex | 9946556 | `1db6eced8960d2cab2d40a0df40fe379e658248db788549ae0b0f9a827dcb30d` |
| classes4.dex | 1399140 | `196466293025de2465b0dcd5bf628ec16a8a6fdd4e2eb23650aba114deeec4c6` |

目标位于 classes3。其 stored SHA1 为 `8c74efa4713d110b68a6df8c8ad528f679098897`，重新计算为 `fe8951de02aa27be1ac83ea3370b9eca3da57a9e`。来源绑定、CRC/Adler32 相符、dexlib 可解码，均不能消除这项严格失败，也不能判定异常原因。

`SOURCE-PINS.json` 固定 31 个明确来源。活动作者的 CHECKPOINT、SOURCE-PINS 与 fresh-integrity-and-binding 共 3 项只冻结本轮读取快照；作者后续合理更新不算来源漂移。其余 28 项在采集末尾与封存核验时重新哈希。每项快照都由本目录封存清单约束。

原 strict reader SHA256 为 `fdf197e97736ba70c366e6d2ae5f65477ac1c311c8a57bcee4e8c2d125a57d34`。本轮四个真实子进程均 exit 1，停止在 `assert raw[12:32] == hashlib.sha1(raw[32:]).digest()`，未绕过校验进入方法表。`COMMANDS.json` 与 `commands/strict-reject-*` 保留 argv、起止时间、返回码和真实标准输出/错误；“预期拒绝”仍是严格读取失败。

原 `StaticDexSeams` 虽能输出引用偏移，但硬编码输出到旧 `.work`，不符合本轮独占写入边界，故未调用、未修改。复用既有 `SelectedDex` 的原生三参数接口，wanted 文件只有 `Landroid/view/SurfaceView$1;`。它精确选类，整类输出到原生 output 参数；没有重新编译或改动工具。

| 工具组成 | SHA256 |
|---|---|
| SelectedDex.java | `796652dad44a908591f4ebc8490ae42dbaf6727049e4903027b52c17ab4700ef` |
| SelectedDex.class | `6b0305cd767c3a11e87de8eb1ce489dba504f1ed59f62d392b52fa1a5c7f22d4` |
| apktool-2.12.1.jar | `66cf4524a4a45a7f56567d08b2c9b6ec237bcdd78cee69fd4a59c8a0243aeafa` |

真实调用 exit 0，stdout 为 `selected_classes=1`。这只证明工具解码成功。source 的三参数 `DexBackedDexFile` 构造路径与已有 javap 证据不提供独立 SHA1 验证；原工具没有 code_item 或逐指令偏移输出。因此本目录所有此类偏移明确为 null；smali 标签、文本行号、`.line` 调试注解均未冒充 DEX 偏移。`analyze_emitted_text.py` 只索引已经输出的文本，不是新增 DEX reader。

## 2. 完整内层与外层桥接

整类输出：`dexlib-decode-only/android/view/SurfaceView$1.smali`，SHA256 `e64ed4f3a9eb548990cffb83e40036f3d513df8e9f8e65ebeb3cfcc745b136eb`。

| 方法 | 整类文本行 | 完整摘录 | 摘录 SHA256 |
|---|---|---|---|
| positionChanged(JIIII)V | 39–179 | methods/positionChanged.smali（141 行） | `9f353b4330e319de78811e15770e10280e4c691829d9722d216d024a143ab33e` |
| positionLost(J)V | 181–413 | methods/positionLost.smali（233 行） | `02bfe4ed7e1a0c91c9adc4cb57574336a679fb3f1dd6042503f882a4a34149be` |

外层复用原完整 `SurfaceView.smali`，SHA256 `ee2539439af0fad957b84d61abccc15999477da3824ae0dbfdad3225d2c767c0`；同样是有 SHA1 异常背景的 dexlib 文本。本轮从它提取 15 个完整方法，并保留全文、原行映射及参考行，见 `evidence/OUTER-METHODS.json`、`TEXT-REFERENCES.json`、`OUTER-LINE-EVIDENCE.txt`。以下外层行号均指 `inputs/SurfaceView.smali`；内层行号均指对应方法摘录。

构造器分别创建 `mScreenRect`（278–282）和 `mRTLastReportedPosition`（457–461），初始化两个 RT 布尔标志为 false（317、320），创建 `$1` 并于 482 向 `mRenderNode` 注册监听。accessors 已核完整方法：

| accessor | 外层行 | 实际对应 |
|---|---:|---|
| access$002 | 494–503 | 500 写 mRtHandlingPositionUpdates |
| access$100 | 505–513 | 510 返回 mRTLastReportedPosition 对象 |
| access$200 | 515–525 | 522 调 setParentSpaceRectangle(Rect,J) |
| access$300 | 527–535 | 532 返回 mRtTransaction |
| access$400 | 537–545 | 542 读 mRtReleaseSurfaces |
| access$402 | 547–556 | 553 写 mRtReleaseSurfaces |

注册和可达调用关系只是静态关系，未证明历史目标实例实际收到任一次通知。

## 3. positionChanged 的精确顺序

1. 摘录 10–17 读取外层 mSurfaceControl；null 则立即返回，不设置 RT 标志。
2. 21–38 进入 mSurfaceControlLock，通过 access$002 将 **mRtHandlingPositionUpdates=true**，随后解锁。
3. 41–85 依次比较 mRTLastReportedPosition 的 left/top/right/bottom 与 p3/p4/p5/p6。四边同值便返回，**没有事务调用，RT 标志已为 true**。frameNumber 不参与去重，因此换一帧也不自动重发同值 Rect。
4. 至少一边变化才进入 89–109 的 try 块。**96 的 Rect.set 先改缓存；107 的 access$200 才将该缓存对象和 frameNumber 送往外层。** 它没有从 View 重新计算坐标，也未读取或更新 mScreenRect。
5. 该块 catch java.lang.Exception（不是所有 Throwable），124 只 Log.e `Exception from repositionChild`，随后返回。显示的方法中没有回滚 Rect、失效缓存或重置 RT 标志。同步锁异常的 catchall 只负责解锁再抛出。

因此 mRTLastReportedPosition 是“最后报告/写入的 RT Rect”，不能当成 SF 已确认的位置，也不能用 RT 标志 true 推断位置事务成功。若缓存已写、后续发生所捕获的异常，再次收到相同四边便会在步骤 3 早退。这是静态条件推导；本目录没有实际异常日志，不能认定现场走过此路径。

外层 access$200 → setParentSpaceRectangle（1324–1385）取 ViewRootImpl，按 isDrawingToBLASTTransaction 选择 BLASTSyncTransaction（1344）或 mRtTransaction（1352），将传入 Rect 原样交给 applySurfaceTransforms（1369），再调用 applyChildSurfaceTransaction_renderWorker（1374），非 BLAST 才在 1380 apply。这里未见 root 的 null 防护；不能假定 root 永远存在，亦未观察到实际异常。

applySurfaceTransforms（590–677）在 frameNumber>0、root 非空且非 drawingToBLAST 时对传入 transaction 做 deferTransactionUntil（623）。之后取传入 Rect 的 left/top、width/mSurfaceWidth 和 height/mSurfaceHeight，调用 onSetSurfacePositionAndScaleRT（664），mViewVisibility 为 true 时 show（672）。后者显示实现（3021–3054）以传入 left/top 调 setPosition（3035），再以两个缩放和两个 0 交叉项调 setMatrix（3050）。这些链路说明传入 Rect 怎样进入事务；事务被排入、apply 被调用与合成结果已生效仍是不同事实。相关 invoke-virtual 的实际运行时分派同样未观察。

## 4. positionLost 的完整顺序及例外

1. 摘录 6–31 获取 root；useBLAST 仅在 root 非空且 isDrawingToBLASTTransaction 为 true 时成立。
2. **40 先将 mRTLastReportedPosition.setEmpty()**。45–50 再检查 mSurfaceControl；若 null，直接返回，**此分支没有清 mRtHandlingPositionUpdates，也不 hide 或 apply**。
3. 非空 Surface 路径选择事务 t：BLAST 时取 root 的 BLASTSyncTransaction，否则取 access$300/mRtTransaction（55–89）。文本保留了 BLAST 分支中的 root-null fallback；按前面 useBLAST 的局部计算，它不能用于宣称现场有该情况。
4. 87–91 获取 mSurfaceControlLock 并加锁。frameNumber>0、root 非空、非 BLAST 且 root.mSurface.isValid 时，131 将 **mRtTransaction** 对当前 SurfaceControl defer 至 root render SurfaceControl 对应帧。
5. **139 对选中的 t.hide 当前 SurfaceControl**。这是清 RT 标志之前的动作。
6. 若 access$400/mRtReleaseSurfaces 为 true，153 将其清 false；166、179 使用 **mRtTransaction** 分别 remove SurfaceControl/background；186、191 将两个字段置 null。BLAST 的 hide 使用 t，remove 仍使用 mRtTransaction，不能把它们合并描述成同一事务已完成提交。
7. 正常非空 Surface 路径 **197 清 mRtHandlingPositionUpdates=false**，200 退出锁。非 BLAST或 root 为空才在 **217 apply mRtTransaction**；BLAST/root 非空分支在本方法没有该 apply，需留给外部同步机制，本文未核其运行完成。
8. 锁内 catchall（224–232）解锁再抛出；若中途抛出，不能保证到达 197。因此不能说 positionLost 的所有退出都会清标志或完整清理。

对应外层 releaseSurfaces（1169–1258）先在锁内 release mSurface（1186）；若 mRtHandlingPositionUpdates 为 true，1196 置 mRtReleaseSurfaces=true 并返回，把后续控制清理留待回调路径。否则用 mTmpTransaction remove 控制并在 1241 apply。onDetachedFromWindow（2837–2927）令 requestedVisible=false，2900 调 updateSurface，2903 调 releaseSurfaces；这里并未直接调用 positionLost，不能由 detach 方法返回推断 lost 已回调或其事务已生效。

## 5. 与 UI 路径及 stale Rect 假说的关系

updateSurface（3796 起）存在 frame/root/有效根 Surface 的早退。4024 获取 getLocationInSurface，计算 positionChanged 与 layoutSizeChanged；4098–4117 的创建、格式、尺寸、显隐、适用的 alpha、窗口显隐、位置及布局尺寸门槛均未触发时，不进入更新块。进入后 4123 才 getLocationInWindow；4167/4174/4187/4200 写 mScreenRect 四边，含 View 宽高，再经可选兼容转换（4208）和 surfaceInsets offset（4226）。不能省略这些变换，把该缓存直接等同某个标准层级屏幕坐标。

即使进入更新块并刷新 mScreenRect，**surface 尺寸未变、非创建且 mRtHandlingPositionUpdates=true** 时，4570–4576 跳过 UI 的直接位置提交；layout/position/visibility 变化而 useBLAST 时只请求 setUseBLASTSyncTransaction（4605）。尺寸变化、创建或 RT 标志 false 则走 4623–4677，用 mScreenRect 生成位置和缩放；mTmpTransaction 在 4741 apply。因此普通布局请求或 UI 缓存刷新都不能单独证明合成位置已更新。

OEM requestUpdateSurfacePositionAndScale（3086–3151）只用已有 mScreenRect，经同一 onSet…入口与 mTmpTransaction.apply 重发；不重新 getLocation、不清 RT cache、不清 RT 标志、无合成确认。本轮没有调用或提出增加该入口。getSurfaceRenderPosition（2340–2347）直接返回 mRTLastReportedPosition 对象，是缓存别名，不是 SF readback。

| 条件性假说 | 本轮静态支持 | 缺失的现场证据 |
|---|---|---|
| H1：RT 仍报告旧 Rect，四边与 RT 缓存相同，Java 几何已经复位；非创建、surface 尺寸未变 | RT 同值早退，加上 RT 标志 true 时 UI 跳过位置，允许旧位置未重发 | 历史回调 Rect、两缓存/标志取值、真实提交顺序 |
| H2：RT 缓存已更新，但下游抛异常或合成状态没有对应更新 | 缓存先写；catch 不回滚；同值不重试 | 现场异常、提交结果、SF 同时刻状态；未提交不能仅由缓存推断 |
| H3：UI 重发后，又有携带旧位置的**变化** RT Rect 和更晚生效的事务 | RT 路径能按传入 Rect 生成事务 | 实际后续回调、事务先后及生效情况。与缓存相同的 Rect 明确早退，不能称其覆盖 UI |

原观察只复用前轮报告：PID 27122 的相邻顺序 View/SF 采集，并非同一原子时刻；本地 bounds `[0,0,582,648]`，标准属性推导 screen bounds `[6,6,588,654]`，SF 裁剪前 bounds `[-576,6,6,654]`，X 差 -582，可见区空。它与以上机制相容，未证明某一假说发生。差值等于卡宽不能倒推出历史页面、真实 RT Rect 或故障触发点。本文没有解释 RenderNode/native 怎样生成 callback 实参，也未证明渲染场景内容正常。

## 6. 与观察 r2 的证据接口

依据主线 2026-11-10 补充委派，对齐 r2 能读取 mRTLastReportedPosition/mScreenRect 的能力边界；本目录没有修改、重跑、验收观察 r2，也没有接管其返修。字段可读性不等于已取得本案运行证据。

| r2 若实际导出的内容 | 可支持的事实 | 仍不能证明 |
|---|---|---|
| mRTLastReportedPosition 四边 | 该次读取所见 RT Java 缓存；若复制四边，也只固定该次读取结果 | 回调发生时间/频率、历史实参、Rect 写后事务成功、SF 位置 |
| mScreenRect 四边 | UI 缓存该次读取值；坐标含上述转换/insets 语义 | 本次刚刚重新计算、一定等于标准层级屏幕 bounds、已重发并合成 |
| 两缓存及 RT 标志的先后读取 | 各字段实际读取结果；可辅助比较候选状态 | 跨线程原子快照、事件顺序、RT 接管正常结束、lost 的执行 |
| 与 View/SF 相邻采集进行关联 | 有明确时间窗口的多来源关联 | 原子同帧一致性、缓存与 SF 差异的唯一原因 |

单次看到 RT/UI 缓存相同，也不能排除 H2；单次看到不同，也不能直接证明 H1 或 RT 覆盖。需要以实际采集时序和结果解释，不能把本目录静态路径充当 observer 日志。此处仅限定证据含义，没有新增强刷补救、生产入口或诊断实现。

## 7. 交付与只读复核

`METHODS.json` 提供两个目标摘录及整类位置，`FINDINGS.json` 提供条件性判断与 H1/H2/H3；`COMMANDS.json` 保留四次严格失败和一次 dexlib 解码。文本索引命令的真实结果另见 `commands/text-analysis.json`。`PRESEAL-VERIFICATION.json` 记录封存前实际检查；`SHA256.json` 与 `SEAL.json` 固定本目录，封存后不再写入。

只读核验命令（仅检查交付物一致性及固定来源，**不是 Android 运行测试或 packaging gate**）：

```powershell
& 'E:/WorkBuddy/resources/vendor/python/python.exe' -X utf8 -B 'E:/muwindown/HozonMultiWindow-app-enhance/patches/sr-oem-callback-forensic-20261110/verify_evidence.py'
```

该 verifier 不会重跑 decoder/reader，不执行目标代码、不修补 checksum、不写报告或日志。主线可另传 `--expected-seal <交接的 SHA256.json 摘要>` 以外部固定清单摘要。核验一致只证明封存/摘录/来源没有漂移；严格认证仍失败，异常原因及 SR 历史故障原因未证明，未产出恢复修复或运行验收结论。
