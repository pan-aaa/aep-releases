# 06 · 导航/NNP 导航线 拆分迁移决策记录（P0）

状态：**已决策为受控适配（断点定位待 L2）**｜决策：**C 受控适配层+安全降级**｜风险：高（驾驶安全）

## 1. 差异证据（L0）

证据：`verification/evidence/06-nav-nnp.json`（全量清单 `full/06-nav-nnp-*.txt`）、[research/03-nnp-chain.md](../research/03-nnp-chain.md)。

**关键结论：EP32 已完整打包 NNP 导航线链路，缺线不能用静态差异解释。**

- 导航链类零分叉：47 类共有，**两包均无独有类**——`INavInfoService/INavInfoListener`（6/6）、`NavInfoServiceManager`、`AdasNnpView`（含 `$PilotNnpStateRunnable`/`$SelfCalibrationRunnable`）、`TrafficLaneView`、`SplitGuidanceRoadLineFloatingCard`、`GuidanceRoadLineFloatingBinding`、`RemoteSurfaceManager`、`NavContentProvider`、`NavigationRenderer`、`CarNavigationInstrumentCluster`。
- 智驾契约符号同构：`HZ_NNP_*` 33/33、`HZ_DRIVING_ADCS_NNP_*` 15/15、`HZ_LANE_NAVIGATION` 1/1、`onTbtInfo/onLaneInfo/onHighWayInfo/onNePointInfo/onSignalInfo` 均 3/3、`IDT_LaneData` 8/8。
- 资源：共有 106；EP32-only 83（`adas_icon_nnp_{active,standby,suspend}` selector、`icon_pop_warning_no_lane_line.png`）；EP40-only 81（`adas_40car_*_comfort_night` 等 donor 车型渲染图与主题变体）。
- **反向缺口**：`icon_pop_warning_no_lane_line` EP32 1 / EP40 0 —— donor 在 `navi_alarm_info_ep32.json` 引用该图标却没有打包它（research/03 §告警配置缺口）。**donor 资源不可盲搬**的直接证据。

## 2. 移植决策

**C（受控适配层+安全降级）**，这是 spec 唯一允许的路径：

1. 不采纳 A（盲复刻 donor 链路）：链路类两包同构，"EP32 缺 donor 代码"不成立；复刻无从下手，缺线真正断点在运行时（事件未到/门控关闭/Binder 断链/Surface 被覆盖/坐标裁剪/权限失败之一），必须 L2 定位。
2. 实施受控门控：导航线可见性 = `服务绑定 ∧ Surface 存活 ∧ 有有效路线 ∧ 路线未过期 ∧ NNP=active`，任一条件破坏立即隐藏并记录原因（spec §5：禁止用"NNP 开关为真"直接画线）。
3. donor 资源不直接复制；EP32 已有 `adas_icon_nnp_*`/告警图标自足，donor 反有缺口。
4. L2 断点定位后，若确认是 EP32 端单一配置/门控缺陷，升级为 B（最小接缝修复）并重新走门禁；若属外部服务边界，走 OEM 契约（spec §5），无契约则保持降级显示。

安全红线：任何未知/过期/权限不足 → 隐藏；**禁止伪造智驾/导航信号**（spec 解决方案 §4、用户故事 23/24）。

## 3. 触发条件与数据契约

| 触发 | 事件 | 契约字段 | 候选来源（L2 待证） |
|---|---|---|---|
| NNP 状态 | `nnp_state{state}` | `active/standby/suspend/fault/takeover/calibrating/off/其他` | `HZ_NNP_*` 车辆属性 |
| 路线数据 | `route{has_route}` | bool + 事件时间戳 | `INavInfoService` 回调 |
| 服务绑定 | `service{bound}` | bool | `NavInfoServiceManager` |
| Surface 生命周期 | `surface{alive}` | bool | `RemoteSurfaceManager`/WindowManager |

## 4. 状态机（L1）

`seam/domains/nav_nnp.py` + `seam/tests/test_nav_nnp.py`（10 用例，本域测试最多）。

隐藏原因全集（可审计）：`no_data / nnp_inactive / nnp_fault / nnp_takeover / nnp_calibrating / unknown_state / no_route / expired / service_down / surface_lost / rolled_back`。

行为：全条件满足才可见；退出态（off/suspend/fault/takeover/calibrating）即时隐藏并区分原因；未知状态值隐藏（不伪造）；路线过期（>5s，L2 冻结）tick 隐藏；新路线恢复可见；回滚复位隐藏。

## 5. 渲染与层级

- 候选承载：`TrafficLaneView`/`SplitGuidanceRoadLineFloatingCard` → `guidance_road_line_floating.xml`/`traffic_lane_divide.xml` → `RemoteSurfaceManager`/MultiWindow Surface（research/03）。
- 约束：不遮挡关键驾驶内容；坐标系/刷新节拍/z-order/退出时延以 EP40 donor 与 EP32 实车测量为准（spec §5）——L2 用 SurfaceFlinger 层级快照测量。

## 6. 依赖/权限

系统 UID、`INTERNAL_SYSTEM_WINDOW`、`CAR_VENDOR_EXTENSION` 等 EP32 Manifest 既有权限（research/01）；Binder 契约 `INavInfoService` 的 bind action 与签名校验**未由静态证据确定**（research/03 未知项），L2 dumpsys 确认。

## 7. 异常与降级

无路线/规划失败/断网 → `no_route` 隐藏；服务重启 → `service_down` → 重绑恢复；Surface 丢失 → `surface_lost`；状态未知/超时 → 安全隐藏。降级显示保留普通导航/TBT 与告警文字，绝不显示自绘伪线。

## 8. 回滚

开关 `nav_nnp`；`rollback()` 复位隐藏（EP32 原车行为=不显示 NNP 线）；恢复原 APK/配置，不触碰 NNP 算法与 ECU（spec §7）。

## 9. 验收用例

- 正向：NNP active + 有效路线 → 线出现，时延不劣于 donor 基线（L3 实测对齐）。
- 退出：NNP 关闭/暂停/接管/导航退出 → 线即时消失（连续 20 次无错状态转移，spec 门槛）。
- 异常：断网/规划失败/服务重启/杀 Surface → 无残留、无伪线、有原因记录。

## 10. L2/L3 待验收步骤（P0 优先）

L2 台架（research/03 §L2 全套）：
1. dumpsys package/activity/services 确认组件与权限实际授予。
2. 回放 NNP 状态机 off→standby→active→lane-pending→suspend/fault→recover，对齐 `HZ_NNP_*` 属性 → Binder 回调 → UI 刷新 → Surface 合成时间戳。
3. SurfaceFlinger 层级/尺寸/裁剪快照，定位"线不见"断点。
4. 告警 10072 资源回退验证（EP32 有图，确认 donor 缺口行为差异）。

L3 实车：封闭道路回放高速/匝道/变道/无车道线/MRM，四者（事件、数据、Surface、截图）时间对齐方可通过。

## 11. 未验证项

`INavInfoService` 真实 owner/bind action/签名校验；`LaneInfo/TbtInfo` 字段与坐标系；NNP 属性发布进程；`RemoteSurfaceManager` 远端 Surface owner/z-order；缺线真实断点（L2 待定位）；EP40 与 EP32 线渲染时延基线。
