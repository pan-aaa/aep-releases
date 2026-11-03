---
wayfinder:task
Status:closed
---

# 路测控制模块移植（roadtest 包）

## 问题（Question）

在新基线上落地 5 个新增类组成的路测控制模块：广播命令中心 + 持久化 + 图标点击处理。它是 F2/F5/F6/F7 的公共依赖（状态静态字段的宿主）。

Blocked by: 00 基线身份与接缝类核对

## EP32 配方（审计还原，证据 `evidence/methods/RoadTestReceiver.md` 等）

- 新增包 `com.hozonauto.multiwindow.roadtest`，5 类（EP32 中全部落在 classes2.dex；stock 中 0 命中）：
  - `RoadTestReceiver extends BroadcastReceiver`：**不进 Manifest**，由宿主动态 `registerReceiver`；
  - `AdasToggleClickListener` / `LccBandClickListener` / `NamingModeClickListener` / `SwapClickListener`。
- `RoadTestReceiver.ssInit(Activity)`：保存 Activity；读 SharedPreferences `roadtest_sp`：`adas_always_on`（默认 **true**）、`naming_mode`（默认 0）、`lcc_band`、`nnp_icon_on`（默认 false）；`sNnpState` 初始 -1；两参 `registerReceiver(this, filter)` 注册 action `com.hozonauto.multiwindow.ROADTEST`。
- `onReceive` 命令字：`swap`、`adas_on/adas_off`、`lcc_on/lcc_off`、`srlog_on/srlog_off`、`naming_next`；各自回写 SP 并刷新。
- `ssApplySwap`：翻转 `sSwapSide` 后广播 `hozon.intent.action.setBounds`（extra `level=3`）。
- `ssRefreshAdasIcons`：`IntelligenceDrivingManager.mapFullScreenOperation(sAdasAlwaysOn)`；关闭时经 `SystemUILibManager.setVisible` 隐藏 7 类图标并 `setAdasContainerVisible(false)`。

## 版本契约（不得照抄）

- 广播 action 串（`…ROADTEST`、`hozon.intent.action.setBounds` 及 level 语义）；
- SP 文件名与键名；
- SystemUI 图标类型串（type_acc/type_accarrow/type_speedlimit/type_cc/type_pilot/type_nnp/type_adas）。

## 验收

- dexdump 确认 5 类进入预期 DEX；Manifest 中 receiver 数为 0（纯动态注册）；
- 8 个命令字逐一静态可达；SP 读写键与配方一致。

## 解决（2026-11-04，EP32 增强重建 V1.4.0）

5 类落 classes2（+F10 RoadTestLog 共 6 新类）；Manifest receiver=0；8 命令字静态可达；SP 键与配方一致。证据 `HozonMultiWindow-app-enhance/audit/evidence/method-diff.json` + `check_expected.py` 24/24。
