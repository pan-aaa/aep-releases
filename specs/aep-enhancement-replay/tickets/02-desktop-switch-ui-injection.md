---
wayfinder:task
Status:closed
---

# 桌面开关 UI 注入

## 问题（Question）

在新基线上把路测开关以程序化 UI 的形式注入桌面：MainActivity 4 个图标按钮 + 既有部件按钮集成，让开关免重打包可达。

Blocked by: 00 基线身份与接缝类核对；01 路测控制模块移植（roadtest 包）

## EP32 配方（证据 `evidence/methods/MainActivity.md`、`WidgetButtonManager.md`）

- `MainActivity.initRightFaultView()`（149 → 345 units）：在 `fault_root_layout` 内程序化创建 4 个 ImageView（50×50，topMargin=560，leftMargin=90/210/330/450）：
  1. ADAS 常开开关（初始资源 `ss_acc_on` = 0x7f070564）+ `AdasToggleClickListener(ImageView)`；
  2. 换边按钮（图标经 `SwapClickListener.iconOf(sNnpIconOn)`）；
  3. 命名模式按钮（图标经 `NamingModeClickListener.iconOfMode(sNamingMode)`）；
  4. LCC 车道带按钮（图标经 `LccBandClickListener.iconOf(sLccBandOn)`）。
  注入完成后继续原有故障卡逻辑（`CarConfig.isFaultEnable()` 分支保持不动）。
- `MainActivity.onCreate`（741 → 744 units）：+3 units 即 `RoadTestReceiver.ssInit(this)` 接线。
- `WidgetButtonManager.lambda$addListener$4`（58 → 25 units）：改为 `sAdasAlwaysOn ^= 1` → `ssSaveState` → `refreshStatus()` → `ssRefreshAdasIcons()`；`refreshStatus` / `init` 读 `sAdasAlwaysOn` 选图标——既有部件按钮与新开关状态打通。

## 版本契约（不得照抄）

- `fault_root_layout` 资源 ID（0x7f090138）与 `RightFaultView` ID（0x7f090137）；
- 像素布局（不同分辨率车机需重排）；
- WidgetButtonManager 的 lambda 方法名（宿主编译产物，随基线漂移）。

## 验收

- 反汇编确认 4 按钮注入位于原故障卡逻辑之前、不改变原分支语义；
- 所引用资源 ID 在新基线 resources.arsc 中存在。

## 解决（2026-11-04，EP32 增强重建 V1.4.0）

MainActivity/WidgetButtonManager 与参照逐指令一致；引用资源在新 resources.arsc 存在（资源语义 diff +13 ID）。check_expected PASS。
