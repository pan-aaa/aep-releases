# EP32 NNP 导航线原车链路重建（静态候选）

当前输入位置（2026-12-01）：EP32读取 `E:/muwindown/HozonMultiWindow-app-enhance/input/original.apk`；EP40 donor读取 `E:/muwindown/HozonMultiWindow-app-enhance/input/baselines/originals/application-3.08.16/com.hozonauto.multiwindow-3.08.16.1340.3421671.P-30816.apk`。下文旧文件名、原命令和测量结论为历史事实；真实脚本已迁接这两个输入，本次只整理路径，未重跑原分析或实车验证。

## 范围与证据边界

本次只读比较了两份 APK：`HozonMultiWindow.apk`（按用户映射为 EP32）和 `com.hozonauto.multiwindow-3.08.16.1340.3421671.P-30816.apk`（按用户映射为 EP40 donor）。没有实车、目标系统日志或运行时 trace，所以“来源、触发时序、权限已生效、线已绘出”均只能标为候选，不能视为验收结论。APK 原文件未修改。

输入摘要（与 [早期工作记录](../../../排查/双版本静态对照/早期工作记录.md) 一致）：

| 角色 | 文件 | SHA-256 | Manifest 版本 |
|---|---|---|---|
| EP32 目标 | `HozonMultiWindow.apk` | `28F517575A421F21753A8F26ACD103CBFFD86BE9DC2FA1B2B9D038AA8E3E3811` | `com.hozonauto.multiwindow`, versionCode `31025`, versionName `3.10.25.1411.534eb14.P` |
| EP40 donor | `com.hozonauto.multiwindow-3.08.16.1340.3421671.P-30816.apk` | `07D5CB9B6D9F6BDB6369B449F941A2F14261D54F138B9036A64624008EE95386` | `com.hozonauto.multiwindow`, versionCode `30816`, versionName `3.08.16.1340.3421671.P` |

静态工具：`7z 25.01`（归档清单/抽取）、PowerShell `Get-FileHash`、Python 3（ZIP、字符串和二进制 AXML 解析）。关键输入均可由 APK 内部路径复查。

## 证据链（候选）

1. **NNP/智驾状态候选源**：两包 DEX 都含 `android.car.HzVehiclePropertyIds` 相关字符串，包括 `HZ_NNP_*`、`HZ_DRIVING_ADCS_NNP_*`、`HZ_NNP_STATE`、`HZ_NNP_ON`、`HZ_NNP_ACTIVE_ON`、`HZ_NNP_LANE_PENDING_ON`、`HZ_NNP_NEXT_NAVIATION_DISTANCE`、`HZ_NNP_NEXT_NAVIATION_TYPE`、`HZ_LANE_NAVIGATION`、`HZ_NETA_PILOT_ON` 等。`com/hozonauto/adas/view/AdasNnpView`、`AdasNnpView$PilotNnpStateRunnable`、`AdasNnpView$SelfCalibrationRunnable` 以及 `INavAlarmListener` 同时存在。它证明 APK 有 NNP/ADAS 状态消费和告警 UI 代码，不能证明这些属性一定由多窗口进程直接发布。
2. **导航信息 Binder 候选源**：两包均含 `com.hozonauto.maplibs.navinfo.INavInfoService`、`INavInfoListener`（Stub/Proxy/Default）、`AidlLocation`、`LaneInfo`、`TbtInfo`、`NeHighInfo`、`NePointInfo`，以及 `NavServiceManager`/`NavInfoServiceManager`。可见的回调/日志字符串包括 `onTbtInfo`、`onLaneInfo`、`onHighWayInfo`、`onNePointInfo`、`onSignalInfo`、`onSpeedLimit`、`onCardStatusChanged`；这是“路线/车道数据进入 UI”的最小候选接缝。
3. **导航线/浮层渲染候选**：两包均含 `TrafficLaneView`、`SplitSkinTrafficLaneView`、`SplitGuidanceRoadInfoView`、`SplitGuidanceRoadLineFloatingCard`、`GuidanceRoadLineFloatingBinding`、`GuidanceTbtFloatingView`、`CardShowManager`，以及资源布局 `res/layout/guidance_road_line_floating.xml`、`guidance_road_info_view.xml`、`split_guidance_tbt_floating.xml`、`traffic_lane_divide.xml`、`nav_lane*.xml`。这些是线/车道 UI 的消费者和绘制容器，不能单独证明数据来源。
4. **跨进程/Surface 候选接缝**：两包均含 `RemoteSurfaceManager`、`Navi`、`NavContentProvider`、`IRemoteAutoWidgetCallBacks`、`IAutoSimilarWidgetViewService`、`MultiWindowInterface`/`MultiWindowCallback`、`MultiWindowDataManager`、`MultiWindowService`、`MainActivity`。DEX 字符串出现 `android.view.Surface`、`SurfaceHolder`、`SurfaceView`、`WindowManager`、`Canvas`、`getSurface`、`setSurface`、`surfaceCreated/surfaceDestroyed`、`hideSurfaceView`、`nativeSetSurface`、`ACTION_SPLIT`、`com.hozonauto.splitMode`。Manifest 两包均声明系统 UID、`android.permission.INTERNAL_SYSTEM_WINDOW`、`SYSTEM_ALERT_WINDOW`、`SYSTEM_OVERLAY_WINDOW`、`android.car.permission.CAR_VENDOR_EXTENSION` 等，并注册 `MainActivity`、`MultiWindowService`、`ListenDiedService` 和 `NavContentProvider`。这支持“多窗口负责承载/转发/遮罩”的候选判断，但不支持把导航线所有权归给多窗口。
5. **Unity/其他进程边界**：两包都注册 `com.unity3d.player.UnityPlayerActivity` 并带 Unity `libil2cpp.so`/`libunity.so`。因此地图或智驾可视化仍可能由 Unity/地图进程提供 Surface，MultiWindow 只持有远端 Surface 或浮卡；需运行时确认。

## EP32 与 EP40 的静态差异

### DEX/类

- 导航链核心类在两包都存在，类集合差异集中在媒体卡片、测试卡片和少量 ADAS/布局绑定；没有发现 EP40 删除 `INavInfoService`、`NavInfoServiceManager`、`RemoteSurfaceManager`、`SplitGuidanceRoadLineFloatingCard` 或 `AdasNnpView`。
- `Lcom/hozonauto/maplibs/traffic/TrafficLaneConstanst;` 仅在 EP32 类字符串集合中出现；EP40 仍有 `LANE_ACTION_EMPTY`、`LANE_ACTION_NULL`、`mFrontLaneInfo`、`mLaneBackInfo`、`mLaneOptimalInfo`，更像常量/实现重构而非功能消失。不能把该类直接从 donor 复制到 EP32。
- 两包都保留车道数据结构标识 `IDT_LaneData_Struct`/`IDT_LaneDataProperties_Array` 和 `LaneInfo`。这支持数据契约延续，但坐标单位、车道状态枚举和刷新频率仍未知。

### 资源、布局和配置

- EP32 有 `res/drawable-mdpi-v4/icon_pop_warning_no_lane_line.png`、`guidance_info_bg.png` 以及 `adas_icon_*` 的 XML selector；EP40 改为大量 PNG/主题变体，并没有归档路径名为 `icon_pop_warning_no_lane_line` 的资源。
- EP40 增加 `comfort_night`、`dream`、`lite`、`lassie` 主题资源，含 `guidance_float_bg_*`、`split_guidance_tbt_floating_bg_*`、`public_nav_lane_*_comfort_night`、`public_nav_tbt_remain_line_color_comfort_night`、`guidance_float_traffic_line_bg_*`、`guidance_float_traffic_line_blue_color_comfort_night`、`guidance_float_traffic_line_gary_color_comfort_night` 等。EP32 主要只有 `guidance_float_traffic_line_bg` 与 `guidance_float_traffic_line_white` 等基础键。候选含义是 donor 对导航线颜色/夜间主题做了扩展，不等于 EP32 缺少数据链。
- 同名布局内容确实变化：`guidance_road_line_floating.xml` EP32 1252 bytes、EP40 1204 bytes；`nav_lane.xml` 2468/2440；`nav_lane_acc_view.xml` 1572/1356；`nav_lane_speed_view.xml` 1368/1192；`split_guidance_tbt_floating.xml` 4516/4412（EP32/EP40）。应按资源 ID/绑定字段逐项核对，避免仅替换文件名。
- 归档条目统计：EP32 共 3097 条（res 2661、assets 247、DEX 3、lib 9），EP40 共 3648 条（res 3220、assets 239、DEX 3、lib 9）。两包都含 `assets/navi_alarm_info*.json`；EP40 的资源增量主要是主题/配置，而非新增 NNP Binder 类。

### 告警配置中的可疑缺口

`assets/navi_alarm_info_ep32.json` 在 EP40 donor 中把 10072（文本 `ep32_adas_alarm_info10072`）映射到 `icon_pop_warning_no_lane_line`，但 EP40 ZIP 清单没有同名 `res/drawable*` 或 `assets/*` 条目；EP32 有该 PNG。这是一个**静态候选缺口**，可能导致资源查找回退或告警图标空白，需通过资源解析/运行时截图确认。EP40 同一 JSON 还把 10067/10101 等映射到 `nnp_icon_warn_acc_close`，10068/10065/10085 映射到 `adas_icon_pilot_standby`。它说明 NNP 告警与导航线状态有交集，但不证明线本身由告警配置绘制。

## 最小原车逻辑接缝（候选）

优先保留 EP32 的现有链路，仅核对并补齐以下接缝：

1. **输入契约**：从系统/地图服务获取 `INavInfoService`，注册 `INavInfoListener`，确认 `LaneInfo`、`TbtInfo`、`NePointInfo`、`NeHighInfo`、`AidlLocation` 的 parcel 字段、坐标系、空值语义和回调线程。
2. **状态门控**：将 `HZ_NNP_*`/`HZ_DRIVING_ADCS_NNP_*` 的值映射到 `AdasNnpView` 与导航线可见性，区分 NNP active、standby、suspend、lane pending、MRM/故障和普通导航。不要用“NNP 开关为真”直接强制画线。
3. **渲染绑定**：在 `NavInfoServiceManager` → `TrafficLaneView`/`SplitGuidanceRoadLineFloatingCard` → `guidance_road_line_floating`/`traffic_lane_divide` 的现有路径上核对 LaneInfo 更新和 `invalidate`/动画刷新；坐标转换、缩放、裁剪和 z-order 必须从 EP32 实际字段与运行时测量得到。
4. **Surface/Window 生命周期**：确认 `RemoteSurfaceManager`、`SurfaceView`/`WindowManager` 和 `MultiWindowService` 的 attach/detach、`surfaceCreated`、`surfaceDestroyed`、split enter/exit、前后台切换和 NNP 状态切换是否丢回调。只在原车允许的系统 UID/签名权限下复刻。
5. **资源回退**：为 10072 等 `icon_pop_warning_no_lane_line` 先做资源存在性检查；缺失时沿原车默认告警/纯文本回退，禁止用空的自绘线冒充原车导航线。

### 替代/降级路径

若 Binder/Surface 契约或签名权限无法满足，使用受控适配层：继续显示地图/普通 TBT，隐藏 NNP 专属导航线，保留告警文字和状态机；在连续回调超时、Surface 丢失、坐标非法或 NNP 状态未知时回退。降级必须记录原因、时间戳和最后一次有效状态，并提供可回滚开关。此路径不能宣称“原车线复刻”，只作为安全显示降级。

## 未知项

- `INavInfoService` 的真实 service owner、bind action、权限/签名校验和系统端实现未由 APK 静态证据确定。
- `LaneInfo`/`TbtInfo` 的字段含义、坐标系（屏幕/地图/车辆坐标）、单位、版本兼容和刷新率未知。
- NNP 属性是由车辆 HAL、ADAS 服务、地图服务还是 Unity/其他进程发布未知；多窗口 APK 可能只是订阅者/承载者。
- `RemoteSurfaceManager` 的远端 Surface owner、显示区域、z-order、遮罩策略和系统 compositor 行为未知。
- 缺少 EP32 实车日志，无法判断“线不见”发生在事件未到、状态门控、Binder 断链、资源缺失、Surface 被覆盖、坐标裁剪还是权限/签名失败。

## L2/L3 运行时验证步骤

### L2（台架/模拟 HAL，先于实车）

1. 在与 EP32 相同签名/系统 UID 的台架镜像安装原包，记录 `dumpsys package com.hozonauto.multiwindow`（组件、权限、provider、sharedUserId）及 `dumpsys activity services`。
2. 对 NNP 属性和导航回调做可控回放：覆盖 off → standby → active → lane-pending → suspend/fault → recover；记录 `HZ_NNP_*`、`HZ_DRIVING_ADCS_NNP_*`、`LaneInfo`/`TbtInfo` 时间戳及 listener 注册/注销。
3. 观察 `NavInfoServiceManager`、`RemoteSurfaceManager`、`MultiWindowService` 日志和 Binder death/reconnect；同时抓取 `dumpsys SurfaceFlinger --list`、窗口层级、Surface 尺寸/裁剪/z-order，确认线所在层是否创建并持续刷新。
4. 对比普通导航、NNP active、NNP suspend、split enter/exit、前后台切换、夜间主题和旋转/分辨率变化截图；核对 `guidance_road_line_floating` 与 `traffic_lane_divide` 是否仍有有效尺寸和可见 alpha。
5. 触发告警 10072，验证 EP40 donor 的资源缺口是否回退；确认缺图时降级到安全文字/默认图标，不影响驾驶状态告警。

### L3（授权实车）

1. 先采集原车 EP32 基线：车辆档位/速度、导航路线、NNP 状态、地图主题、屏幕/分屏状态、线显示区域和时间戳；同步抓取 logcat、SurfaceFlinger、系统车载 HAL/ADAS/导航服务日志。
2. 在封闭道路或台架道路回放进入/退出高速、匝道、变道、无车道线、NNP lane pending、MRM/故障和路线重算，逐事件对齐属性 → Binder 回调 → UI 刷新 → Surface 合成。
3. 只验证经过签名和权限审查的最小改动；任何 Binder 拒绝、Surface 丢失、坐标越界或状态未知均执行降级并回滚原 APK。以“事件、数据、Surface、截图四者时间对齐”作为通过依据。

## 结果摘要

静态证据支持一条“车辆/导航服务（候选）→ `INavInfoService`/`NavInfoServiceManager`（数据接缝候选）→ `TrafficLaneView`/`SplitGuidanceRoadLineFloatingCard`（线渲染候选）→ `RemoteSurfaceManager`/`MultiWindowService`/Surface（承载候选）”的链路。EP32 与 EP40 的核心类和 Binder 结构基本同构，EP40 主要增加主题/颜色资源并重构少量常量；不能据此认定导航线由多窗口单独拥有，也不能把 donor 的颜色资源直接当作修复。当前最小行动是先在 EP32 运行时确认 listener、字段、Surface 生命周期和 10072 资源回退，再决定是否只补资源/布局接缝，或采用无 NNP 导航线的安全降级。
