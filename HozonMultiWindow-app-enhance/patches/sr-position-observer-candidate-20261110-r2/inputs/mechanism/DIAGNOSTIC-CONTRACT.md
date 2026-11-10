# 最小位置诊断与补救边界

这是供主线评审的诊断设计，**尚未实现、编译、调用或上车**。目标只回答：同一次卡片布局结束后，Java 坐标、UI 缓存、RT 报告、最终提交在哪一级分离。沿用原专项资料，不要求本轮重采 encodedviews。

## 现有诊断已能提供的部分

固定候选的 `sr_display v1` 已有 process/seq/mono_ns、弱 owner/epoch，page_request、三处 page_field_write、page_method_return、page_attach/detach、Surface setVisibility 参数及返回、wrapper/player pause/resume 返回和 focus 参数。可复用这些原记录作上下文；回调没有请求号，不能按相邻时间强行绑定。owner 不是 native 实例或 Surface layer ID。

已有记录**没有** onLayout/offset 结果、fling 结束算页、真实 View/Surface 几何、mScreenRect、mRTLastReportedPosition、RT 接管、positionChanged/frame/事务顺序。它不能区分“UI 缓存旧”“RenderNode 报告旧”“正确位置未成为最终事务”。V217 接收资料中的诊断也不等于本车 V215 已带这些记录；本报告不认证其安装状态。

固定候选原预算为 4 次/秒、突发 16、4096 入队尝试/进程、16 个弱 owner 槽，复用原 64 项 worker 队列与 F10。日志缺失仍可能来自预算、槽、队列、写盘或轮转，不能当作没执行。

## 第一层：最小应用侧只读候选

拟新增 `com.hozonauto.sr.util.SrSurfacePositionDiagnostics`，只保存诊断状态，不对业务 View/Surface/页码赋值。它不是本轮生产代码。可复用现有 TurnDiagnostics writer 接口，但需要新的显式 stage/schema，不能悄悄塞进旧 param 字段。不得为取样重走 requestLayout、invalidate、resume、显隐切换或创建 SurfaceControl.Transaction。

| 入口 / 原方法 | 取样用途与时点 |
|---|---|
| `CardScrollLayout.setOverridePage(IZ)` | 通过原门控、确实写入页码时标记一次布局操作；保留 force 及原 owner，不从页码固定解释为某种页面 |
| `CardScrollLayout$FlingRunnable.run()` terminal 分支，原 requestLayout 之后 | 标记 fling 收尾；不在每个 run/触摸帧输出 |
| `CardScrollLayout.onLayout(ZIIII)` 正常返回 | 记录本次 layout 序号、override 消费前/后的值、currentPage、首个非 GONE 子 View left、Unity frame 的最终 bounds |
| `tryOffsetChildrenLeftAndRight(I)` | 在已武装窗口内只累加 offset 次数、delta 和最后一次结果；布局/下一 preDraw 统一取样，不逐帧入队 |
| `ThemeConstraintLayout.animteChangeSize()`、`$9/$11.onAnimationEnd` | 开始与结束；$8/$10 更新回调只累计次数，不逐帧打印；原动画本来已请求 Surface 布局 |
| `ThemeConstraintLayout$7.onAnimationEnd` / `$1.run` | 捕获已有整体布局提交边界，且仅在已武装窗口中计数；$1 不是凭类名判定车型 |
| `UnityViewHelper.showSurfaceView()` 正常返回 | 作为另一种稀疏触发源；标记 setter 返回，不把它当实际显示成功 |
| 目标 SurfaceView 的临时 `OnPreDrawListener` | 一次操作最多两个 preDraw 回调，确认 Java 几何是否保持；两个读数也不能证明整个渲染管线已经静止 |
| 目标 holder 的附加观察型 `SurfaceHolder.Callback` | 仅在武装窗口记录已有 surfaceCreated/Changed/Destroyed；不替换 Unity 原 callback，不触发重建，detach 后移除 |

应用侧最小字段按顺序在 UI 线程读取；记录 capture_start_ns/end_ns 和 `snapshot=sequential`，不声称原子。

- **身份与坐标域**：process、原 helper/page owner、独立操作序号 op、View 进入代次、原 stage、UI 线程标志；若实际 ABI/访问许可支持，才读 Surface 的 getGenerationId，否则 unknown。该值仅标识该 Java Surface 的代次，不能替代 SurfaceFlinger layer 身份。取样对象在窗口结束后释放，不能跨代自动关联。
- **布局结果**：currentPage、overridePage、isMoving、Scroller.isFinished、Card 与 fl_unity_frame/SurfaceView 的 bounds、SurfaceView getLocationInWindow/getLocationOnScreen、getWidth/getHeight、isLayoutRequested/isAttachedToWindow/visibility/windowVisibility；字段 unavailable 与合法 0 分开编码。
- **转换与裁剪**：沿已知父链至根最多 12 层的 left/top、scroll、translation/scale/rotation、公开 getMatrix 的 9 值及 getClipToOutline/clipBounds；记录实际祖先总数及 truncated。公开 View matrix 不能代替未导出的 RenderNode animationMatrix。window/root、compatibility translator、surfaceInsets 的坐标换算资料取得前，不能直接把屏幕坐标与 parent-space Rect 相减。
- **Surface 状态**：holder SurfaceFrame、isValid、上述 generation；valid 与有 buffer 不证明完整场景、也不证明进入 output layer。所有 native_show_hide/native_camera/rendered 仍为 unknown。

`isMoving/currentPage/overridePage/Scroller` 来自原 app 类内只读捕获或最小包内 helper，不靠反射扫私有 app 对象。Surface 对象只读调用需要先验证实际 SDK/宿主 ABI；本轮不作运行可用性保证。不要重用原 listener 对象、修改其 Rect 或改变回调顺序。

## 第二层：机制闭环不可缺的 framework 字段

第一层可确认 Java 布局与生命周期，但独自不能定位 RT 与 UI 缓存谁错。要完成机制闭环，至少还要下列记录；缺任何访问能力时必须输出 unavailable/unsupported，不能补 0 或据此关闭问题。

| 必需内容 | 实际类/回调与获取边界 |
|---|---|
| UI position cache | 同一 SurfaceView 的 `mWindowSpaceLeft/Top`、**复制的** `mScreenRect`、mSurfaceWidth/Height；最好在 `updateSurface()` 算完缓存后记录 |
| UI 决策 | `mHaveFrame`、creating/sizeChanged/positionChanged/layoutSizeChanged、mRtHandlingPositionUpdates、mRtReleaseSurfaces、root.useBLAST / isDrawingToBLASTTransaction；记录是否 early return / skip UI position |
| 最近 RT 坐标 | 复制的 mRTLastReportedPosition，加读取起止时间；实际存在 blacklist `getSurfaceRenderPosition()` 只返回内部可变 Rect，不能持有原引用或写它，也不带 frame/新鲜度证明 |
| 新旧 RT 事件 | `android.view.SurfaceView$1.positionChanged(JIIII)V` 的 frame/Rect、`positionLost(J)V`，以及 ownership 改变前后；只有已存在 TSV 声明，没有实际 OEM 内层方法体，必须先补合规可验证定义才能设计插入点 |
| 实际事务顺序 | `setParentSpaceRectangle(Rect,J)` / `applySurfaceTransforms` / UI `onSetSurfacePositionAndScaleRT` 的调用源、Rect、frame、SurfaceControl 本地代次、父 Surface 标识、BLAST/defer/apply 分支；提交返回只证明 Java 边界，不证明 latch |
| 不在标准 View 树的变换 | 同代 RenderNode 的最终 parent-space 位置或 animationMatrix；没有实际定义/可访问读取入口，不能用公开 getMatrix 假装覆盖 |

这些字段多数不是应用公开 API。优先使用**现有受支持、只读的平台诊断能力**；本轮没有证明这样的接口已经可用。最小应用候选只能将受支持访问探测结果和取到的字段上报：不启用 hidden API exemption、不写私有字段、不替换 PositionUpdateListener、不修改 framework、不因反射失败反复尝试。需要的 getter 或字段若被拒绝，单条 capability 记录保留 exception 类别与字段枚举，之后不重试。仅凭 public/blacklist 声明不得新增直接调用。此时仍需受权的平台侧诊断支持，不能把第一层包装成完整根因证据。

`requestUpdateSurfacePositionAndScale()` **不是诊断 getter**，本候选禁止调用它；读取缓存与主动提交事务必须分开。

## 明确上限

下列是新候选的额外上限，**不是已运行测得的开销**，也不是新增周期轮询。

- 每进程最多 16 次武装操作；同时最多 1 次，重叠事件仅计数并记最后边界，字段 `coalesced=true`；每弱 owner 最多 2 次。只能在上述业务事件触发，复用已有 weak owner，不扩原 16 槽。
- 每次最多 8 个阶段快照：trigger、layout_return、第一次 preDraw、第二次 preDraw、已有动画结束/Surface 生命周期变化、最多 2 条有能力获取的 RT/事务快照、terminal。若某阶段不发生则为空，不补造。每个快照最多 256 个 scalar slot；先保留身份/核心 View/UI/RT 字段，再装父链，坐标数组长度固定，父链最多 12 层或剩余 slot 容量，超限标 truncated。
- 新候选预留一个固定内存槽，最多 8×256 个 long 槽（16 KiB payload）及固定计数，不保存任意消息/JSON/异常堆栈或强 owner。RT hook 若将来能合法实现，只写 primitive 到预分配槽，不读 UI View、不格式化、不拿 UI/Surface 业务锁、不做 I/O。
- 两次 preDraw 后移除 listener；另有单次 1 秒清理任务作为失去绘制/脱离时的兜底，只解除观察并 flush，不读 View、不刷新。detach/destroy 也撤销观察；无自重投递、无 heartbeat、无周期刷新。
- 每次 terminal 将最多 8 快照打成**一个**不可变 entry，经现有 worker 写一行，行长最多 32 KiB；仍受原 4/s、burst16、4096/进程、64队列限制。进程最多 16 entry + 1 capability + 1 budget 终止尝试（最多18次新入队尝试、最多576 KiB格式上限），任一拒绝只增计数并释放槽，不补报定时器。预算终止记录也可能丢失。
- 1 秒不是故障判断阈值；callback 迟到或窗口结束后的“无事件”不能被判作线程停滞。现有共享 sink 的保留边界不扩大。

## 如何据记录决定下一步

1. Java 布局尚未到目标：沿原 currentPage/override/fling 路径查应用布局原因；不能先改 Surface 坐标。
2. Java 已到目标，mScreenRect 仍旧：查 `updateSurface()` 是否执行及 early-return/位置判定；OEM重发入口会重发旧缓存，不能当修复。
3. Java 与 mScreenRect 正确，RT 报告旧：查最终 RenderNode 位置、positionChanged/positionLost 与 ownership；直接重发 UI 缓存仍可能被后来的 RT 旧 Rect 覆盖。
4. UI/RT 都正确，实际提交却旧或未提交：按同 SurfaceControl/父节点代次与 frame 检查 deferred/BLAST 事务先后；必须有实际提交侧记录才可区分。
5. 坐标与实际可见区恢复后仍全空：才继续同一运行现场的 Unity 场景/生命周期链；不能从这里改 SO/valid 规则或借车道数据有效掩盖显示问题。

仅当同次事件证实 UI 缓存正确、RT 最终报告不会继续提交旧坐标、且实际调用许可/ABI已核验后，才有资格评审**一次、事件触发**的 OEM 缓存位置重发实验。即便满足这些先决条件，本报告也不推荐立即实现：该入口缺少同步屏障，先应定位丢失的正常位置更新；需要能比较事件前后最终合成坐标的受权验收。禁止写死坐标、反复刷新、切显隐强迫重建或改 native 有效性规则。当前证据不满足上述先决条件，故无可安全提交的恢复补丁。
