---
wayfinder:task
Status:closed
---

# SystemUI ADAS 图标强制门控（F6）

## 问题（Question）

在新基线上落地 `adas_always_on` 图标门控：开（默认）时无视地图全屏/连接状态强制显示 ADAS 图标链；关时全部显式隐藏且向 SystemUI 上报明确 off 状态。

Blocked by: 01 路测控制模块移植（roadtest 包）（读 `sAdasAlwaysOn`）

## EP32 配方（经验手册 §6，证据 `evidence/methods/AdasToSysUIDispatcher.md`、`IntelligenceDrivingManager.md`、`AdasAccView.md`、`AdasCcsView.md`、`NavRoadSpeedLimitView.md`）

- `AdasToSysUIDispatcher.isDisable()`（15→21）：方法头插 `if (RoadTestReceiver.sAdasAlwaysOn) return false`；`setIconVisible/setIconStatusAndVisible/setIconSpeed` 头部同门控（全类共 5 处引用）。
- `IntelligenceDrivingManager$1.onConnectCallback`（12→9）与 `onSRCarCardShow`（13→12）：删除分屏状态读取/取反，改为无条件 `mapFullScreenOperation(true)`。
- `AdasAccView.updateStatus`（+4）、`AdasCcsView.updateStatus`（+1）：隐藏分支改 `setIconStatusAndVisible(…, "acc_off"/"cc_off", false)`——显式上报防跨进程状态残留（stock 只调 `setIconVisible(false)`）。
- `NavRoadSpeedLimitView.setRoadLimitSpeed`（+1）：同一致性小改。
- 关闭路径：`RoadTestReceiver.ssRefreshAdasIcons` 经 `SystemUILibManager.setVisible` 隐藏 type_acc/type_accarrow/type_speedlimit/type_cc/type_pilot/type_nnp/type_adas 七类并 `setAdasContainerVisible(false)`。

## 版本契约（不得照抄）

- SystemUI 图标类型串（七类）；状态串 `acc_max/acc_off/acc_on/cc_off`；`mapFullScreenOperation` 与 `SystemUILibManager` API 面。

## 验收

- `isDisable` 真值表静态走查（sAdasAlwaysOn 短路优先）；
- 所有隐藏路径显式上报 off；
- 跨进程实际可见性属 L2，未验证不得写"已生效"。

## 解决（2026-11-04，EP32 增强重建 V1.4.0）

isDisable 门控/无条件 mapFullScreenOperation/acc_off·cc_off 显式上报与参照一致；7 类图标隐藏路径闭合。
