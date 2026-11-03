# EP32 AEP 增强实现经验手册（纯静态）

- 依据产物：`多窗口桌面-哪吒 L（EP32）-V1.3.1-2026-1014-1245.aep` 及其同链产物（见 §0）
- 方法：纯静态（AEP 官方认证/解密 → APK 验签 → DEX 符号级 diff → 资源/Manifest/native 逐层对比）；未连接设备/实车
- 配套：落点证据 `REPORT.md` + `evidence/`；移植路线图 `specs/aep-enhancement-replay/`
- 用法：把本文件与 `REPORT.md`、`evidence/`、`specs/aep-enhancement-replay/` 一起拷入新项目即可从零复刻

## 0. 四产物关系（一次构建链，2026-10-14 12:47–12:49）

```
multiwindow-05.33.33-20261014-1911b.apk   (201,866 KB, 12:47)  ← 签名/对齐前中间产物（待文件核实）
        │  sign_apk.py（16KB 对齐 + v3 签名）
        ▼
multiwindow-05.33.33-20261014-1911.apk    (202,190 KB, 12:47)  ← 已签名 APK；SHA ffe17329…0af95f6a
        │  new_aep_record.py
        ▼
record-20261014-1911.json                 (1 KB, 12:48)        ← 构建记录（APK 摘要/ID 的原件）
        │  aep.py create（认证头 + AES-256-GCM 载荷）
        ▼
多窗口桌面-哪吒 L（EP32）-V1.3.1-2026-1014-1245.aep (202,192 KB, 12:49)
```

- 已证实：AEP 载荷 ≡ 已签名 APK（大小逐字节一致、SHA 与认证头 `sha256` 字段一致、`aep.py verify` 三项全 true）。
- 待补：`record-*.json` 原文；`1911b.apk` 的 SHA 与条目对比（确认其仅缺签名/对齐、无第二套增强）。
- 教训：**AEP 不是一个独立格式的研究对象**——先解出 APK 再做对比，一切"增强在 AEP 里"的直觉都要落到 APK 的 DEX/资源/native 三层。

## 1. 总原则（本案例可复用的经验）

1. **门控总闸挂动态广播，不挂 Manifest**：所有开关状态收敛到 `RoadTestReceiver` 的 public static 字段，Receiver 运行时注册——Manifest 零组件变更，改动面最小，且免重打包可切状态（发广播即可）。
2. **功能链与调试链解绑**：1910 的落盘功能挂在 `printLog(env_log)` 调试链上，关调试日志即断功能——1911 用每帧直调（`sSrFrameTick`）解绑。教训：增强链不得经过任何可被外部开关关断的调试路径。
3. **节流三件套**：高频写盘路径必配节流（每 20 帧≈1Hz）+ 分卷（5MB）+ 过期清理（7 天）——三个参数都是血泪换来的（每帧写盘曾致卡顿）。
4. **程序化 UI 优先**：桌面注入 4 个按钮全部用代码创建 ImageView，不改任何 XML 布局——资源层只新增图标，不动宿主布局。
5. **显式状态上报**：隐藏图标时同步上报 off 状态（`acc_off`/`cc_off`），不留残留状态（SystemUI 跨进程只认最后一次上报）。
6. **native 字节补丁是最后手段且必须声明**：5 字节 il2cpp 补丁未写进 AEP 描述，属交付文档缺口——凡动 native 必须在元数据与工作日志双处声明。
7. **版本契约红线**：目标、OEM 版本、包名、JNI 名称、偏好键、资源 ID、方法描述符、系统路径不随"类似目标"自动同步（app-enhance 技能边界）。每域契约清单见各节。

## 2. F1 — SR 感知数据落盘（修复 1910 遗留失效）

**实现了什么**：SR（Smooth Run 感知渲染）每一帧的车道/障碍物/决策点数据可落成文件，供路测取证；总开关广播控制，默认关。

**如何实现**（链路，全部静态核实）：

```
CarService→SrUnityHelper.sendSRData(IDT_ADAS_Dataproperties_Struct)   每帧入口（既有）
  ├─ EnvironmentData.setEnvironmentData(struct)                        解析帧数据（既有）
  ├─ EnvironmentData.sSrFrameTick()                    ★新增：每帧直调，与 env_log 解绑
  │    └─ 计数 %20==0 → logSRFull()                    ★新增：~1Hz 节流全量导出（1406 units）
  │         └─ printLanes/printDynamicObjs/printStaticObjs/printSRLineObjs(false,…)
  │              └─ 各自 +6 units：同文本追加 sAppendSR(line)   ★新增
  └─ (env_log 开启时) printLog(...)                     既有调试链（可关，不影响落盘）
EnvironmentData.sAppendSR(String)                     ★新增：总闸=sSrFileLogOn（广播 srlog_on/off）
  ├─ sResolveLogPath()  /sdcard/Download/sr/log/sr_full_log_YYYY-MM-DD-HHmm.txt
  │     单文件 >5,000,000 B → 换名带秒新卷；mkdirs
  └─ sCleanupSR()       每 600 次追加触发，删 7 天前旧文件
```

**关键参数**：节流 20 帧；分卷 5,000,000 B；清理阈值 604,800,000 ms；路径 `/sdcard/Download/sr/log/`；`sSrFrameTick` 为实例方法、`.registers 4` 全程单类型（smali 寄存器类型一致性是回编译生死线）。

**静态验证**：dexdump 确认 `sendSRData → sSrFrameTick` 直调存在、中间无 `printLog/isEnvLogEnable` 依赖；stock DEX 中 `sSrFrameTick` 0 命中。

## 3. F2 — SR 几何门控与 NNP 状态覆写

**实现了什么**：车端 NNP 信号未接通时也能让 SR 卡片按路测开关组合显示（四规则），并可强制关闭。

**如何实现**：

```
sendSRData 尾部（104→152 units）：
  读 RoadTestReceiver 静态镜像 sPilotState / sLccBandOn / sNnpState / sNnpIconOn
  四规则（任一成立 → "2"显示，否则 "0"）：
    ① nnpState==2                          （NNP 行车中，无条件）
    ② pilotState==2 ∧ lccBandOn            （LCC 行车 ∧ 第2开关）
    ③ nnpState==4 ∧ nnpIconOn              （NNP 待命 ∧ 第4开关）
    ④ pilotState==3 ∧ lccBandOn ∧ nnpIconOn
  → sendNnpStateOverride("2"/"0")          ★新增
       构造 CarAdasValue{mValue, propertyId=0x21400844, ts=now}
       → CarMapData{action="ADAS_SIGNAL"} → MultiWindowDataManager.sendData2Unity("SR", …)
DrivingStatusHelper.updateNnpState/updatePilotState（各 +2 units）
  → 把车端真实状态写入 RoadTestReceiver 静态字段（状态镜像，供本域与 F5 UI 共用）
```

**版本契约**：propertyId `0x21400844`（车厂 CAN 信号定义）；状态枚举值 2/3/4 的语义；`ADAS_SIGNAL` action 串；Unity 侧 `sendData2Unity("SR",…)` 通道名。

**静态验证**：四规则真值表逐分支走查 smali；stock 中 `sendNnpStateOverride` 0 命中。Unity 侧消费行为 L2 未决，不得写"已支持"。

## 4. F3 — SR 避让保留、网格裁剪与可实证诊断

**实现了什么**：变道/避让场景的 SR 显示按车道带几何计算保留/裁剪，且"没显示"可自证原因。

**如何实现**：`setEnvironmentData`（596→630）末尾新增调 `makeDecisionPts()`（701 units），内部：

- `computeBandC0AndStore` → `computeBandC123AndStore(II)`：车道带 C0–C3 计算；
- `interpDiY(F)F`：决策点插值；`v19GridClip(EnvironmentData)`：网格裁剪（"步长随车道感知末端"，237 units）；
- hide 分支补 `invoke-direct debugSRD`（2 处）：1/20 节流 + `sDiN>0` 门控，区分"没行车 vs 行车但隐藏"；
- +21 个静态字段（`sBandC0F…sDiY[F、sGridLoI、sHoldCntI、sAvoidZEF` 等，全清单 `evidence/method-diff.json` field_changes）；
- 继承修复：`new-array` 前重新 `const`（VerifyError 是 smali 手写高频雷）。

**版本契约**：`ap_datatype_package` 结构体字段偏移；车道/障碍物数据布局。

**静态验证**：新方法逐一反汇编核对寄存器类型单一性；调用图 `setEnvironmentData→makeDecisionPts→{computeBand*,v19GridClip,debugSRD}` 完整闭合。

## 5. F4+F5 — 路测控制模块与桌面开关注入

**实现了什么**：不重打包即可控制增强行为的完整路测面：8 个广播命令 + 桌面 4 个可点图标 + 既有部件按钮联动。

**如何实现**：

- 新增包 `com.hozonauto.multiwindow.roadtest`（5 类，classes2.dex）：`RoadTestReceiver`（BroadcastReceiver）+ 4 个 ClickListener。**不进 Manifest**（stock/enhanced receiver 数均为 0），`MainActivity.onCreate` +3 units 调 `ssInit(this)` 动态注册。
- `ssInit`：读 SP `roadtest_sp`（`adas_always_on` 默认 **true**、`naming_mode`、`lcc_band`、`nnp_icon_on`），注册 action `com.hozonauto.multiwindow.ROADTEST`，`sNnpState` 初始 -1。
- `onReceive` 命令字 → 行为：`swap`→`ssApplySwap`（广播 `hozon.intent.action.setBounds` level=3 换边）；`adas_on/off`→`sAdasAlwaysOn`+`ssSaveState`+`ssRefreshAdasIcons`；`lcc_on/off`→`ssSaveLccBand`；`srlog_on/off`→`sSrFileLogOn`（F1 总闸）；`naming_next`→`ssNextNamingMode`+`AdasNnpView.ssRefresh`。
- `MainActivity.initRightFaultView`（149→345）：程序化注入 4 个 50×50 ImageView（topMargin=560，leftMargin=90/210/330/450）到 `fault_root_layout`，图标按当前状态选取，注入完继续原故障卡逻辑。
- `WidgetButtonManager.lambda$addListener$4`（58→25）：既有部件按钮改为翻转 `sAdasAlwaysOn` + `ssSaveState` + `refreshStatus` + `ssRefreshAdasIcons`——新旧开关状态一致。

**版本契约**：两个广播 action 串及 level 语义；SP 键名；`fault_root_layout` 资源 ID（0x7f090138）与像素布局；WidgetButtonManager lambda 方法名（宿主编译产物随基线漂移）。

**静态验证**：Manifest receiver=0；`MainActivity→ssInit`、按钮→ClickListener→静态字段调用链闭合；8 命令字逐一可达。

## 6. F6 — SystemUI ADAS 图标强制门控

**实现了什么**：`adas_always_on`（默认开）为真时，无视地图全屏/连接状态强制显示 ADAS 图标链；为假时全部显式隐藏且 SystemUI 收到明确 off。

**如何实现**：

- `AdasToSysUIDispatcher.isDisable()`（15→21）：方法头插入 `if (sAdasAlwaysOn) return false`，绕过原 `isMapFullScreenEnable && !mIsConnected` 禁用逻辑；`setIconVisible/setIconStatusAndVisible/setIconSpeed` 头部同门控（共 5 处）。
- `IntelligenceDrivingManager$1.onConnectCallback`（12→9）、`onSRCarCardShow`（13→12）：删除对当前分屏状态的读取/取反，改为**无条件** `mapFullScreenOperation(true)`。
- `AdasAccView.updateStatus`（+4）/`AdasCcsView.updateStatus`（+1）：隐藏分支从 `setIconVisible(false)` 改为 `setIconStatusAndVisible(…,"acc_off"/"cc_off",false)`——显式状态上报，防跨进程残留。
- `NavRoadSpeedLimitView.setRoadLimitSpeed`（+1）：同类一致性小改。
- 关闭路径：`ssRefreshAdasIcons` 经 `SystemUILibManager` 隐藏 type_acc/type_accarrow/type_speedlimit/type_cc/type_pilot/type_nnp/type_adas 七类图标。

**版本契约**：SystemUI 图标类型串；状态串 `acc_max/acc_off/acc_on/cc_off`；`mapFullScreenOperation` 语义。

**静态验证**：isDisable 真值表走查；隐藏分支显式 off 上报确认；跨进程实际可见性属 L2（未验证）。

## 7. F7 — NNP 图标命名模式

**实现了什么**：NNP 状态图标支持 NNP/NCA/NOA/MMP 四套命名（`naming_next` 或桌面按钮循环切换），每套 active/standby/suspend 三态。

**如何实现**：

- `AdasNnpView` +static `sInstance`（`initView`/`setCurrentStatus` 里赋值）；`nnpOnState/nnpStandbyState/nnpSuspendState`（各 +5）改经新增 `ssModeIcon(namingMode,status)I`（4×3 组合 → 资源 ID）选图标；`ssRefresh()` 供切换后整树刷新。
- 新增 13 资源 ID：`adas_icon_nnp_{nca,noa,mmp}_{active,standby,suspend}`（9 个 XML drawable，多密度）+ `ss_acc_on/off`、`lcc_band_on/off`（4 个 PNG）。资源 ID 11953→11966。
- 39 个 `$xxx→ss_xxx` 改名 = apktool 重编译对 `$` 前缀的转义，**同 ID 同内容**，非功能变化。

**版本契约**：全部新资源名称/密度限定符；naming mode 枚举（0=NNP,1=NCA,2=NOA,3=MMP）。

**静态验证**：`resource-semantic-diff.json`：新增 13 ID、值变化 0、XML 内容变化 0；`ssModeIcon` 12 组合全覆盖。

## 8. native 层 — libil2cpp.so 5 字节补丁（⚠ 含文档缺口）

**发现了什么**：Unity IL2CPP 引擎（44,298,576 B）被定点改 5 字节、2 组：

| 偏移 | stock → enhanced | 指令语义 |
|---|---|---|
| `0x188f1c4` | `b9402a68 → b9403a68` | `LDR W8,[X19,#0x28]` → `LDR W8,[X19,#0x38]`（换读字段偏移） |
| `0x188f4c8` | 序列 `LDR[0x28];CMP#1;B.NE` → `LDR[0x38];CMP#2;B.NE`，且后续 `CMP#2;B.NE` → `CMP#2;B`（无条件） | 两处状态判断统一为"读 0x38 字段并视为状态 2"，其一必通过 |

与 F2 的"2=显示"语义一致，推测为 Unity 侧显示强开的引擎级配合；**无符号无法归因到函数**。

**经验**：① native 补丁要随 AEP 元数据声明——本版 description 未提，属交付缺口（下次发版必修）；② 对 44MB so 的字节级对比（5 字节/2 组）是"增强是否偷改 native"的唯一可信手段；③ 归因路径：带符号 `libil2cpp.so` + `il2cpp dump.py`（需对应 Unity 工程的 `global-metadata.dat`）。

## 9. 验证链（可整链复跑，全程离线）

```
aep.py verify  → loaderSchema/header/payload 全 true（本会话 exit 0 复跑）
apksigner verify --print-certs → 仅 v3 true，CN=App Enhance Signing（公开用途证书，AEP 只要求签名有效）
aapt dump badging → 增强包保持 OEM versionName 3.10.25.1411.534eb14.P / versionCode 31025
DEX 符号级 diff → 类 11095→11100（+5 roadtest），66 方法元数据变化，changed-methods.diff 为权威
资源语义 diff → +13 ID、0 值变化、0 XML 内容变化、39 工具性改名
Manifest diff → 零组件变更、零 process 属性、权限表仅重排
native diff → 5 字节/2 组（见 §8）
```

边界声明：以上全部为静态证据。运行时行为（Unity 消费覆写信号、SystemUI 跨进程可见性、SR 落盘实际增长）**未验证**，待设备/实车授权（L2/L3）。

## 10. 安全观察（移植前必须决策）

- `com.hozonauto.multiwindow.ROADTEST` 动态注册、无权限/包名限制——同设备任意应用可切 ADAS 常显/换边/开日志落盘；写 `/sdcard/Download/sr/log/`。路测用途可接受，量产前需加固（权限级/签名级/仅 adb），方案待 `specs/aep-enhancement-replay/` 交付链工单决策。
