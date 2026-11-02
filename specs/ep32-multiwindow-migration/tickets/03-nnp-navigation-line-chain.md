---
wayfinder:research
title: EP32 在 NNP 开启时缺失导航线的原车链路重建
status: done
claimed_by: nnp_chain_research
---

## 问题（Question）

以“NNP 智驾开启后，EP32 缺失导航线”为案例，重建 donor 车型与 EP32 的完整链路：触发条件与状态机、导航/智驾事件来源、跨进程或 OEM API、数据格式与坐标系、绘制 Surface/Window/Canvas/Compose 层、遮挡与生命周期、退出/降级路径。定位 EP32 的确切断点（事件未到、能力判断关闭、资源/布局缺失、权限/签名阻断、层级被覆盖或其他），并判断“原车原逻辑复刻”的最小接缝与不可移植部分。

## 研究要求

- 同时使用静态证据和可运行证据；若没有目标车/授权日志，必须把结论降级为候选假设并给出验证步骤。
- 明确导航线是否归多窗口应用所有；若归其他服务所有，记录接口契约、依赖方和需要的授权，不把跨系统猜测写成实现方案。
- 列出至少一个原逻辑复刻路径和一个替代路径（例如受控适配层/降级显示），并标注安全风险、延迟/刷新率和回滚边界。

## Blocked by:

无

## 研究结果摘要（nnp_chain_research）

- 已完成只读对比，详细发现写入 [`research/03-nnp-chain.md`](../research/03-nnp-chain.md)。两包都保留 NNP/ADAS 状态名、`INavInfoService`/`INavInfoListener`、`LaneInfo`/`TbtInfo`、`NavInfoServiceManager`、`TrafficLaneView`、`SplitGuidanceRoadLineFloatingCard`、`RemoteSurfaceManager` 和 `MultiWindowService`；候选链为车辆/导航服务 → Binder 导航信息 → 线/浮层 UI → Surface/Window 承载。
- 证据路径：APK 根目录 `AndroidManifest.xml`、`classes.dex`/`classes2.dex`/`classes3.dex`、`resources.arsc`；`res/layout/guidance_road_line_floating.xml`、`res/layout/traffic_lane_divide.xml`、`res/layout/nav_lane*.xml`；`assets/navi_alarm_info_ep32.json`；以及 `lib/arm64-v8a/libunity.so`、`libil2cpp.so`。APK 摘要和 Manifest 版本已在研究文档列出。
- 静态未知项：真实 service owner/bind action/签名权限、LaneInfo/TbtInfo 字段和坐标、NNP 属性发布进程、远端 Surface owner/z-order、线缺失发生在事件/数据/门控/资源/Surface/权限哪一段。
- 建议 runtime：先做 L2 台架回放（NNP 状态机、Binder callback、SurfaceFlinger/窗口层级、资源 10072 回退、主题/分屏切换），再做授权 L3 实车事件对齐；详见研究文档的 L2/L3 步骤。所有结论当前标为候选，未宣称多窗口拥有导航线或已通过实车验收。

