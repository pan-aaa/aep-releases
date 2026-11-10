# SR 整块空白：位置恢复机制核对（2026-11-10）

当前交付为只读机制分析与最小诊断设计，**没有修复候选、生产变更或设备操作**。已有观测足以解释整块车模、道路、环境为什么一起不显示：目标 Surface 相对标准 View 几何左偏一整卡宽，裁剪后可见宽度为零。尚未证明哪个布局/RenderThread 事件造成并维持这个偏差，也未证明 Surface 内的完整场景已正常绘制。

## 已观测

复用原专项 `patches/sr-desktop-clip-analysis-20261110/analysis/encodedviews-r2/CORRELATION.json`，不重采、不重解码。PID 前后均为 27122；View 和 SurfaceFlinger 为相邻顺序采集，**不是同一原子时刻**。View 采集 UTC 07:36:39.944875–07:36:41.110244，SF 采集 UTC 07:36:41.110871–07:36:42.687628（本地为 15:36）。

| 项目 | 原观测 |
|---|---|
| SurfaceView 本地 bounds | `[0,0,582,648]` |
| 标准属性推导的屏幕 bounds | `[6,6,588,654]` |
| SF 中裁剪前 Surface bounds | `[-576,6,6,654]` |
| 相对差值 | `X=-582`，恰为一张卡宽 |
| 父窗口 crop | `[6,6,588,1080]` |
| 可见结果 | visible region 空，目标不在 output layers |
| 标准祖先属性 | 10 层均无 scroll/translation/rotation，scale/alpha 为 1，VISIBLE |

这排除了“把当前普通 View 祖先 scroll 再减一次便能解释偏差”的说法。未导出的 RenderNode/animationMatrix、outline 状态、SurfaceView 私有缓存仍未知，不能由标准属性正常推出渲染坐标一定正常。

## 静态可达机制

分析只使用已存在的实际 framework 反汇编与已严格解析的 V215 APK 引用表；路径、摘要和方法偏移见本目录 `SOURCE-PINS.json`、`evidence/v215-selected-methods.json` 和 `evidence/framework-methods.txt`。

1. `SurfaceView` 构造器给 `mRenderNode` 注册 `mPositionListener`。现存外层实现有两条位置提交路径：UI `updateSurface()` 与 RenderWorker `setParentSpaceRectangle(Rect,J)`。后者使用传入 Rect，经 `applySurfaceTransforms()`、`onSetSurfacePositionAndScaleRT()` 生成位置/缩放事务，并按 BLAST 状态采用同步事务或 apply。
2. `updateSurface()` 在没有 frame/root/有效根 Surface 时提前返回；创建、格式、尺寸、显隐、alpha、窗口显隐、位置、布局尺寸均未变化时也不进入更新块。即使进入更新块，**尺寸未变、非新建且 `mRtHandlingPositionUpdates=true` 时，UI 路径跳过 `setPosition`**；BLAST 分支只请求同步事务。由此，`requestLayout()` 的返回不能证明 Surface 位置已经重发，更不能证明合成位置恢复。
3. V215 `CardScrollLayout.requestLayout()`（classes2 code `0x1c0384`）先调用 super；当 Scroller 已完成且非 moving 时，移除 fling、abort、重新算页，再把 currentPage 写入 overridePage。`onLayout()`（`0x1c01d0`）取已有首个子 View 的 left；若 overridePage 非 -1，则使用 `-getWidth()*overridePage` 作为起点并清除 override，逐个 child.layout，必要时 offset 所有子 View。`tryOffsetChildrenLeftAndRight(I)`（`0x1c07d8`）实际调用各子 View 的 `offsetLeftAndRight`。这些路径能让 Java 几何按整卡宽复位，但尚无对应时刻 RT 缓存/事务记录。
4. 名字为 `updateSrLoactionX()`（`0x1befe8`）的方法读取屏幕 X、分档修改 `RoundCornerDrawable` 的滤色并 invalidate FrameLayout；读取的整个方法中没有 Unity/SR 定位消息或 SurfaceControl 事务。不能把它当作“重发 SR Surface 坐标”的入口。
5. **“原尺寸动画缺少 surfaceViewRequestLayout”假设关闭。** V215 `ThemeConstraintLayout$8/$10.onAnimationUpdate`（`0x1c51b4` / `0x1c488c`）都改 srLayout/cardLayout 高度、请求两者布局，并在 `+0x4a` 调用 `UnityViewHelper.surfaceViewRequestLayout()`。该 helper 只是对子 0 的 SurfaceView 调用 requestLayout。重复添加同调用不足以构成机制修复。
6. `ThemeConstraintLayout$1.run()`（`0x1c4a54`）另有设置 Unity 容器/子容器/SurfaceView 尺寸并 requestLayout、setVisibility 的实际分支；`$9/$11.onAnimationEnd` 主要写尺寸设置、发 CardSizeChangeBean。`UnityViewHelper.hideSurfaceView/showSurfaceView` 对 SurfaceView 写 GONE/VISIBLE；onResume/onPause 调用 UnityPlayer 的 resume/pause。方法返回与显隐请求不等于 native 场景或合成像素确认。

## OEM 额外入口的边界

实际外层 `SurfaceView.smali` 存在 `public blacklist requestUpdateSurfacePositionAndScale()V`（行 3086–3151）。它仅在 mSurfaceControl 为 null 时返回，否则直接使用 **现有 `mScreenRect`** 的 left/top 和宽高除以 mSurfaceWidth/mSurfaceHeight，在 mTmpTransaction 中调用 `onSetSurfacePositionAndScaleRT()`，然后 apply。它没有重新 getLocation、没有更新 `mRTLastReportedPosition`、没有清除 RT 接管，也没有按帧 defer/同步或等待 RT 完成。

因此，它静态上能重发 UI 缓存的位置/缩放；不是“重新测量并修正全部位置”。若 mScreenRect 本身旧，仍会重发旧值；若随后 RT 提交旧 Rect，静态外层路径允许后来的事务再次覆盖。当前没有实际 RT 回调/事务时序，**不能断言已经发生覆盖**。声明 public/blacklist 不能证明当前进程能调用，反射或直接调用的链接/隐藏 API 权限均未验证；本轮不实现、不调用、不加入生产。

framework 原封存 JAR SHA256 为 `30a861610bd63e3a38335a5be7e04d0ae12e0169059b31af68a19a7c5078516b`；沿用已有 SurfaceView 外层反汇编 SHA256 `ee2539439af0fad957b84d61abccc15999477da3824ae0dbfdad3225d2c767c0`。原严格 reader 对四个 framework DEX 的 SHA1 检验失败，Adler32 虽通过也未放宽。现有 TSV 只提供 `SurfaceView$1.positionChanged(JIIII)V/positionLost(J)V` 的声明，内层方法体缺失；不能用 AOSP 方法体代替实际 OEM 回调并宣称已独立严格认证。

## 尚待闭环

“卡片 Java 几何复位，而 RenderNode/RT 保留上一卡位置”是与证据相容的假设；触发点、RT 所报 Rect、mScreenRect、是否有渲染动画矩阵、事务先后尚未观测。单凭差值等于 582，不能倒推出历史某个守护页面，也不能给坐标写死为 6 或加 582。

最小诊断设计另列于 `DIAGNOSTIC-CONTRACT.md`；本报告交付时仍不宣称 SR 已修复或真实运行通过。

## 交接索引与复查

所有路径以项目根 `E:/muwindown/HozonMultiWindow-app-enhance/` 为基准；`SOURCE-PINS.json` 给出 12 个实际绝对来源、字节数、完整 SHA256，复制快照在 inputs，19 个 V215 方法的逐指令既有引用及偏移在 evidence。没有再打开 APK/ZIP/DEX，也未运行目标代码。V215 原 APK 摘要 `7ca72d5284ca66f575f191f2b86cc6e1281ce9f02575fe4f0adc758fcf46df65` 与严格解析状态沿用原封存，不能冒充本轮重新认证。

| 证据 | 固定来源 / 摘要 / 精确定位 |
|---|---|
| View/SF 相关性 | `patches/sr-desktop-clip-analysis-20261110/analysis/encodedviews-r2/CORRELATION.json`；SHA256 `fb27214d5733bfdb2dfdd93310b7c20526f8b894049d490e3adf60e837721e36` |
| V215 方法引用 | 同目录 `analysis/v215-page-byte-refs.json`；SHA256 `828aea88bed29eb5c4a7b1545631eef10d0e8ac8f6bf443a3c08f11e6d18dfb3`；`evidence/v215-method-index.json` 给出 code_item 起点与指令字节摘要 |
| Card 布局 | `inputs/v215-readback/classes2/com/hozonauto/multiwindow/map/nav/view/CardScrollLayout.smali`；SHA256 `62b182085b08c90f2d82dd6054782693db9ee0db564c63097fc2d36e8f76b44f`；onLayout 行3134、requestLayout行3402、tryOffset行4018；真实指令 `offsetLeftAndRight` 在 code `0x1c07d8` +`0x13`，file `0x1c080e` |
| 原尺寸动画已有调用 | Theme$8 code `0x1c51b4` +`0x4a`，file `0x1c5258`；Theme$10 code `0x1c488c` +`0x4a`，file `0x1c4930`；Theme$1 direct Surface requestLayout 位于 code `0x1c4a54` +`0xc3`，file `0x1c4bea` |
| Unity helper 定义 | 同 inputs/v215-readback 的 `classes3/com/hozonauto/sr/view/UnityViewHelper.smali`；SHA256 `efe0b8d910a24786b248cb512435bb78cc02577f2296802c46b4ffc2bd4046f1`；clip行97、onPause684、onResume722、show961、surfaceViewRequestLayout987；当前给定资料没有其定义的严格 DEX code_item 偏移，明确留空，实际 V215 动画 callsite 已定位 |
| 实际 framework 外层 | `.work/car1-sr-framework-20261110T122639/classes3.dex-scan/smali/android/view/SurfaceView.smali`；SHA256 `ee2539439af0fad957b84d61abccc15999477da3824ae0dbfdad3225d2c767c0`；applySurfaceTransforms590、setParentSpaceRectangle1324、requestUpdate3086、updateSurface3796、skip UI position4570；同样只给真实行锚点，不伪造受 SHA1 阻断的 DEX 偏移 |

原资料的比较还显示 CardScrollLayout 和 UnityViewHelper 的 OEM/V215/V216 smali 整文件一致；所选页面/尺寸方法的 V215 与 OEM 引用归一后指令相同。此比较不包括整个资源、异常表、所有类或完整 APK，不能推出“V215 与 OEM 所有行为完全一样”。目前无法把此异常单独归因于新增补丁。

只读复查命令：

```powershell
& 'E:/WorkBuddy/resources/vendor/python/python.exe' -X utf8 -B 'E:/muwindown/HozonMultiWindow-app-enhance/patches/sr-position-recovery-analysis-20261110/verify_evidence.py'
```

该命令只读既有来源、本目录快照/引用表与封存清单，检查是否漂移；不运行目标代码，不是运行测试或 SR 修复验收。
