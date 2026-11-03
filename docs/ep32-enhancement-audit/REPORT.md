# EP32 多窗口桌面 AEP 增强产物全量审计报告

- 审计日期：2026-11-03（本会话独立复核并汇总；方法级证据由同日早前审计会话生成，全部经过本会话抽查复验）
- 审计对象：`多窗口桌面-哪吒 L（EP32）-V1.3.1-2026-1014-1245.aep`（仓库根目录）
- 性质：只读静态审计。未安装、未连接设备、未修改任何输入。

## 0. 结论速览

| 问题 | 答案 |
|---|---|
| 增强落在哪个应用 | `com.hozonauto.multiwindow`（多窗口桌面，EP32 哪吒 L，车机系统 05.33.33 固定映射） |
| 落在哪些进程 | 仅主进程。Manifest 无 `android:process`、无新增组件；所有增强经代码动态接线生效 |
| 落在哪些类 | 5 个新增类（全部在 `com.hozonauto.multiwindow.roadtest`，classes2.dex）+ 12 个既有类共 42 处方法修改（classes2/classes3.dex）；类数 11095 → 11100 |
| 落在哪些资源 | 新增 13 个资源 ID（9 个 NNP 图标 XML + 4 个 PNG：ss_acc_on/off、lcc_band_on/off）；39 个 `$xxx` → `ss_xxx` 工具性改名；XML 内容与资源值 0 变化 |
| 是否动了 native | 是。`lib/arm64-v8a/libil2cpp.so` 被 5 字节、2 处定点修改（ARM64 指令级，见 §7；语义未归因，AEP 元数据未声明此项） |
| 完整性 | 本会话独立复跑官方 `aep.py verify`：`loaderSchemaVerified/headerVerified/payloadVerified` 全 true，exit 0；载荷 APK SHA-256 与认证头一致；apksigner 验签通过（仅 v3，CN=App Enhance Signing） |
| 验收边界 | 全部结论为静态证据；未做安装/实车验证，不构成运行时验收 |

## 1. 身份链与验证链

| 证据 | 值 | 来源 |
|---|---|---|
| AEP 文件 | 207,044,600 B，SHA-256 `f7f835fd…b9b0dced0` | `evidence/identity.json` |
| 认证头构建 ID | `multiwindow-05.33.33-20261014-1911`（对外版本 V1.3.1，取代 1910） | `evidence/authenticated-header.json` |
| 解密载荷 APK | 207,042,497 B，SHA-256 `ffe17329…0af95f6a`（与头部一致） | 同上 + 本会话 `aep.py verify` |
| 基线（stock）APK | `HozonMultiWindow.apk`，SHA-256 `28f51757…e3e3811`，认证头 `stockApkSha256` 显式引用 | 同上 |
| 包内身份（stock=enhanced） | versionName `3.10.25.1411.534eb14.P`，versionCode 31025（增强包保持 OEM 版本身份） | `evidence/stock-badging.txt` / `enhanced-badging.txt` |
| 兼容条件 | `ro.hozon.car.assembly.version=05.33.33` 且 `ro.hozon.car.code=5` | `authenticated-header.json` |
| 签名 | apksigner：仅 v3 scheme true；证书 `CN=App Enhance Signing, OU=App Enhance, O=Public`（RSA-4096，本技能生成的公开用途证书；与 OEM 证书不同，AEP 离线加载只要求签名有效） | 本会话复验输出 |

本会话独立执行（工作目录 `.aep-verify/work-verify2`）：

```
JAVA_TOOL_OPTIONS=-Dfile.encoding=UTF-8 python -I <skill>/scripts/aep.py verify <AEP> --work-dir .aep-verify/work-verify2
→ {"headerVerified": true, "payloadVerified": true, "loaderSchemaVerified": true, "id": "multiwindow-05.33.33-20261014-1911"} exit 0
```

## 2. 应用 → 目标 → 功能总表

应用唯一：`com.hozonauto.multiwindow`。以下按功能域展开；"目标"列即增强实际落点（类 / DEX / 资源 / 进程边界）。

| # | 功能域 | 落点类（DEX） | 新增资源 | 进程 |
|---|---|---|---|---|
| F1 | SR 感知数据落盘修复（本版核心） | `EnvironmentData`、`SrUnityHelper`（classes3） | 无 | 主进程 |
| F2 | SR 几何门控 + NNP 状态覆写 | `SrUnityHelper`、`DrivingStatusHelper`（classes2/3） | 无 | 主进程 |
| F3 | SR 避让保留 / 网格裁剪 / 诊断 | `EnvironmentData`（classes3） | 无 | 主进程 |
| F4 | 路测控制模块（广播命令中心） | `RoadTestReceiver` + 3 个 ClickListener（新增，classes2） | 无 | 主进程 |
| F5 | 桌面路测开关 UI 注入 | `MainActivity`、`WidgetButtonManager`、`SwapClickListener`（classes2） | 无 | 主进程 |
| F6 | SystemUI ADAS 图标强制门控 | `AdasToSysUIDispatcher`、`IntelligenceDrivingManager($1)`、`AdasAccView`、`AdasCcsView`、`NavRoadSpeedLimitView`（classes2） | 无 | 主进程（经 SystemUILib 跨进程影响 SystemUI 图标） |
| F7 | NNP 图标命名模式（NNP/NCA/NOA/MMP） | `AdasNnpView`、`NamingModeClickListener`（classes2） | 9 个 `adas_icon_nnp_*` drawable | 主进程 |

## 3. F1 — SR 感知数据落盘修复（本版核心）

**做了什么**：修复 1910 版遗留的 SR（Smooth Run / 感知渲染）数据无法写文件的问题——原落盘链挂在 `env_log` 调试开关上，10-14 关闭 env_log 后整条链断，`srlog_on` 广播也写不出文件。

**怎么做的**（全部静态核实）：
- `EnvironmentData` 新增实例方法 `sSrFrameTick()V`（24 units，4 寄存器单一类型）：由 `SrUnityHelper.sendSRData` 每帧直调（`invoke-virtual`，紧跟 `setEnvironmentData` 之后），与 `printLog`/`env_log` 彻底解绑。
- 节流：`sSrFrameCnt` 每 20 帧（约 1Hz）调用一次 `logSRFull()V`（新增，1406 units，全量导出车道/障碍物/decision 点位）——避免 1910 之前每帧写盘造成的卡顿。
- 总闸：`sAppendSR(String)`（新增）检查 `RoadTestReceiver.sSrFileLogOn`（由 `srlog_on`/`srlog_off` 广播控制，默认关）。
- 落盘路径：`sResolveLogPath()`（新增）→ `/sdcard/Download/sr/log/sr_full_log_YYYY-MM-DD-HHmm.txt`，单文件超 5,000,000 B 自动换带秒的新文件；`sCleanupSR()`（新增）每 600 次追加触发一次，清理 7 天（604,800,000 ms）前的旧文件。
- `printLanes/printDynamicObjs/printStaticObjs/printSRLineObjs` 各 +6 units：在原有 logcat 输出之外把同一文本 `sAppendSR` 追加进文件（enhanced 与 stock 逐行比对确认仅此增量）。

**目标类**：`Lcom/hozonauto/sr/unity/data/EnvironmentData;`（classes3.dex）、`Lcom/hozonauto/sr/util/SrUnityHelper;`（classes3.dex）。

## 4. F2 — SR 几何门控（四规则）与 NNP 状态覆写

**做了什么**：在 `sendSRData` 尾部按路测开关状态合成 NNP 信号覆写发给 Unity，绕开车端信号未接通时 SR 卡片不显示的问题。

**怎么做的**：
- `SrUnityHelper.sendSRData`（104 → 152 units）尾部读取 `RoadTestReceiver` 静态镜像 `sPilotState/sLccBandOn/sNnpState/sNnpIconOn`，判定：
  1. `nnpState==2`（无条件）或
  2. `pilotState==2 && lccBandOn` 或
  3. `nnpState==4 && nnpIconOn` 或
  4. `pilotState==3 && lccBandOn && nnpIconOn`
  → `sendNnpStateOverride("2")`（显示），否则 `sendNnpStateOverride("0")`。
- `sendNnpStateOverride(String)`（新增，56 units）：伪造 propertyId `0x21400844` 的 `CarAdasValue`，包成 `ADAS_SIGNAL` 经 `MultiWindowDataManager.sendData2Unity("SR", …)` 下发。
- `DrivingStatusHelper.updateNnpState/updatePilotState`（各 +2 units）：把车端真实状态同步写进 `RoadTestReceiver.sNnpState/sPilotState` 静态字段（状态镜像，供 F2 门控与 F5 UI 使用）。

## 5. F3 — SR 避让保留、网格裁剪与诊断

**做了什么**：对 SR 变道/避让显示增加空间几何处理与可实证的诊断输出。

**怎么做的**（均在 `EnvironmentData`，由 `setEnvironmentData` 末尾新增调用 `makeDecisionPts()` 驱动）：
- `makeDecisionPts()V`（新增，701 units）：决策点生成主干；内部调用 `computeBandC0AndStore`（→ `computeBandC123AndStore`）计算车道带 C0–C3，`interpDiY(F)F` 插值，`v19GridClip(EnvironmentData)`（新增，237 units）做网格裁剪（"步长随车道感知末端"）。
- `debugSRD()V`（新增，165 units）：在 hide 判定分支被调用（`invoke-direct debugSRD`，共 2 处），自带 1/20 节流 + `sDiN>0` 门控，输出"没行车 vs 行车但隐藏"的区分诊断，消除盲区。
- `setEnvironmentData`（596 → 630 units）+21 个静态字段（`sBandC0F…sDiY[F、sGridLoI、sHoldCntI、sAvoidZEF` 等，见 `method-diff.json` field_changes）。
- 继承 1910：`new-array` 前重新 `const`（VerifyError 修复）也在本类改动集内。

## 6. F4+F5 — 路测控制模块与桌面开关注入

**做了什么**：一个免重打包的路测控制面——广播命令中心 + 桌面上 4 个程序化注入的图标按钮 + 既有部件按钮集成。

**怎么做的**：
- 新增包 `com.hozonauto.multiwindow.roadtest`（5 个新类，classes2.dex，stock 中 0 命中、enhanced 中逐一确认）：
  - `RoadTestReceiver extends BroadcastReceiver`：**不在 Manifest 注册**（stock/enhanced Manifest `receiver` 数均为 0），由 `MainActivity.onCreate` 调用 `RoadTestReceiver.ssInit(Activity)` 动态 `registerReceiver`，action `com.hozonauto.multiwindow.ROADTEST`。命令字：`swap`（发 `hozon.intent.action.setBounds` level=3 换边）、`adas_on/adas_off`、`lcc_on/lcc_off`、`srlog_on/srlog_off`、`naming_next`。状态持久化在 SharedPreferences `roadtest_sp`（`adas_always_on` 默认 **true**、`naming_mode`、`lcc_band`、`nnp_icon_on`）。
  - `AdasToggleClickListener` / `LccBandClickListener` / `NamingModeClickListener` / `SwapClickListener`：图标按钮的点击处理（翻转开关 + `ssSave*` 持久化 + `iconOf/iconOfMode` 换图标 + 触发刷新）。
- `MainActivity.initRightFaultView()`（149 → 345 units）：在 `fault_root_layout` 中程序化创建 4 个 50×50 ImageView（topMargin=560，leftMargin=90/210/330/450）：ADAS 常开开关（`ss_acc_on`）、换边按钮、命名模式按钮、LCC 车道带按钮——然后继续原有故障卡逻辑。`onCreate` +3 units 即 `ssInit(this)` 接线。
- `WidgetButtonManager`：`lambda$addListener$4`（58 → 25 units）改为翻转 `sAdasAlwaysOn` + `ssSaveState` + `refreshStatus` + `ssRefreshAdasIcons`；`refreshStatus`/`init` 读取 `sAdasAlwaysOn` 决定部件按钮图标状态——既有桌面部件与新开关状态打通。

## 7. F6 — SystemUI ADAS 图标强制门控（附 native 层说明）

**做了什么**：`adas_always_on`（默认开）为真时无视地图全屏/连接状态强制显示 ADAS 图标链；为假时显式全关，并保证 SystemUI 侧收到明确 off 状态。

**怎么做的**：
- `AdasToSysUIDispatcher.isDisable()`（15 → 21 units）：方法头插入 `if (RoadTestReceiver.sAdasAlwaysOn) return false`——绕过原 `isMapFullScreenEnable && !mIsConnected` 禁用逻辑。`setIconVisible/setIconStatusAndVisible/setIconSpeed` 同样先查 `sAdasAlwaysOn`（共 5 处引用）。
- `IntelligenceDrivingManager$1.onConnectCallback`（12 → 9）与 `onSRCarCardShow`（13 → 12）：去掉对当前分屏状态的读取/取反，改为**无条件** `mapFullScreenOperation(true)`。
- `AdasAccView.updateStatus`（+4）/`AdasCcsView.updateStatus`（+1）/`NavRoadSpeedLimitView.setRoadLimitSpeed`（+1）：隐藏分支改为 `setIconStatusAndVisible(…, "acc_off"/"cc_off", false)` 显式上报 off 状态（stock 只调 `setIconVisible(false)`，SystemUI 状态残留），与门控配套。
- `RoadTestReceiver.ssRefreshAdasIcons`：开关为假时经 `SystemUILibManager.setVisible` 把 `type_acc/type_accarrow/type_speedlimit/type_cc/type_pilot/type_nnp/type_adas` 全部隐藏并 `setAdasContainerVisible(false)`。

**native 层（重要观察）**：`lib/arm64-v8a/libil2cpp.so`（44,298,576 B）被定点修改 5 字节、2 组（`evidence/native-diff.json`）：
- `0x188f1c4`：`b9402a68 → b9403a68`，即 `LDR W8,[X19,#0x28]` → `LDR W8,[X19,#0x38]`（读取字段偏移 0x28 → 0x38）。
- `0x188f4c8` 起：原 `LDR [X19,#0x28]; CMP W8,#1; B.NE` 序列改为 `LDR [X19,#0x38]; CMP W8,#2; B.NE`；且后续 `CMP W8,#2; B.NE` 被改为无条件 `B`。
- 解读：这是对 Unity IL2CPP 引擎内某状态判断的补丁，把两处比较统一为"读 0x38 字段并视为状态 2"（与 F2 中"2=显示"语义一致），其中一处改为必通过。**具体函数无法在无符号离线条件下归因；且 AEP 认证头的 description 未声明此项修改**——已记入 §9 未决项。

## 8. F7 — NNP 图标命名模式与资源层

**做了什么**：给 NNP 状态图标增加 4 套命名（NNP/NCA/NOA/MMP，`naming_next` 循环切换），每套 active/standby/suspend 三态。

**怎么做的**：
- `AdasNnpView`：新增静态 `sInstance`（`initView`/`setCurrentStatus` 里赋值）；`nnpOnState/nnpStandbyState/nnpSuspendState`（各 +5 units）改经 `ssModeIcon(II)I`（新增，80 units：namingMode × status → 资源 ID）选图标；`ssRefresh()V`（新增）供切模式后整树刷新。
- 新增资源 13 个 ID：`adas_icon_nnp_{nca,noa,mmp}_{active,standby,suspend}`（9 个 XML drawable，`res/drawable*` 多密度）+ `ss_acc_on/ss_acc_off/lcc_band_on/lcc_band_off`（4 个 PNG）。资源总 ID 11953 → 11966；配置值 33257 → 33270。
- 39 个 `drawable/$xxx__N` → `ss_xxx__N` 改名是 apktool 重编译对 `$` 前缀资源的转义产物，**同 ID 同内容**，非功能性变化（`resource-semantic-diff.json`：值变化 0、XML 内容变化 0）。

## 9. 边界、未决与审计声明

1. **未验收**：未安装、未连车。所有"生效"表述均为静态接线证据；实车行为（尤其 SystemUI 跨进程可见性、Unity 侧消费 `ADAS_SIGNAL`）待 L2/L3。
2. **native 补丁未归因**：libil2cpp.so 5 字节补丁语义为指令级推断（§7）；无符号无法定位函数。**AEP 元数据 description 未声明 native 修改**——发布元数据与实际产物存在文档缺口，建议下次发版补记。
3. **安全面**：新增广播 `com.hozonauto.multiwindow.ROADTEST` 动态注册且未设权限/包名限制（`registerReceiver(receiver, filter)` 两参形式），同设备任意应用可发命令切换 ADAS 常显/换边/日志落盘；落盘写入 `/sdcard/Download/sr/log/`。属路测用途设计，量产前应评估。
4. **对比范围**：全 3 个 DEX 符号级规范化比较（忽略池索引/绝对地址/调试信息，保留寄存器/字面量/分支偏移），66 个方法元数据变化 = 42 处既有类方法 + 5 新类 24 方法；`dex-metadata-diff.json` 与 `changed-methods.diff` 互相印证。
5. **EP40 与 `seam/`**：仅属迁移研究上下文，不作为本 AEP 增强归因证据（`identity.json` scope 声明）。

## 10. 证据索引

| 证据 | 路径 |
|---|---|
| 身份与摘要 | `evidence/identity.json`、`evidence/completion-summary.json` |
| 认证头 | `evidence/authenticated-header.json` |
| Manifest 对比 | `evidence/manifest.diff`、`stock-manifest.txt`、`enhanced-manifest.txt` |
| DEX 方法级差异（权威） | `evidence/changed-methods.diff`、`evidence/method-diff.json`、`evidence/dex-metadata-diff.json` |
| 每类方法反汇编 | `evidence/methods/*.md`（17 类） |
| 落点与调用方 | `evidence/landing-code.txt`、`evidence/landing-callers.json` |
| ZIP/资源/native | `evidence/zip-diff.json`、`evidence/resource-semantic-diff.json`、`evidence/xml-semantic-diff.json`、`evidence/native-diff.json` |
| 解密载荷与反汇编（可删） | `.aep-verify/`（enhanced-payload.apk、stock/enhanced dexdump、target-*.txt） |
| 审计脚本 | `audit_package.py`、`complete_audit.py`（只读输入，输出落 `evidence/`） |
| 工作日志 | `../../apk-comparison-app-enhance/docs/app-enhance-work-log.md` |
