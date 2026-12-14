---
wayfinder:research
title: 复核地图路口灯色和读秒的真实数据合同
status: open
---

## 问题（Question）

开发方现已提供协议规格，文档层 schema 已有答案。剩余问题是分别确认 L 与猎装目标地图版本/车机是否实际发送、接收端有无限制，并对照实收方向/颜色/读秒/时间戳/clear/TTL。查清地图融合或原始发布路径与前后台生命周期；不把旧 `AUTO_WIDGET_UPDATE_TRAFFIC_LIGHT_INFO` 现场注册当作新 HMI Action 的载荷证据，不注入广播、猜字段、跨车型复用运行证据或从日志推算秒数。

## 文档合同摘录（2026-12-14）

来源：`资料/待接收/traffic-light-broadcast-protocol.md`（SHA-256 `A17B18E0C5240980EC13A854311B470AE8481CCA15BCCADB9F2E137E770A1F4B`）；本文描述协议，不等同于目标车运行证据。Action 为 `io.github.netamade.HMI_TRAFFIC_LIGHT`，`KEY_TYPE=60073`，接收方动态注册隐式广播。主字段 `lightsData` JSON 数组含方向 `dir`、颜色 `status`、倒计时 `countdown`、`waitNum` 和 `showType`；HMI 扩展含 `hmiState`、`nextStatus`、`curEndTime`、`nextEndTime`。顶层 `timestamp` 是 Unix 毫秒（文档定义为发送时刻）。有效状态约 1 Hz、变化即时发送；清屏使用空数组、`clearLights`/兼容键，TTL 是接收端负责的断流保护。注意 timestamp 不代表原始数据采样时刻；接收侧需要用收包单调时钟计算本地帧龄，不能只靠可能被系统校时影响的 wall-clock。

方向编码为 0 掉头、1 左、2 直、3 右；`status` 为 0 红、1 绿、3 黄；`countdown` 为 1..999 秒、-1 无读秒。导航顶层主灯按 `mainDir` 匹配，不匹配时取首灯。来源说明巡航使用首个有效 `CrossTli`；导航依用户四档设置发布融合结果，通常为 `published.fused`，特定“仅原车”等无融合输出时可回退 `published.raw`。因此该 Action 是地图应用汇出的结果帧，不必然代表独立的“地图原始源”，也不保证与桌面 `AlarmBean` TSR 输入互不重叠。目标是地图优先时，需确认当前地图设置是否融合 TSR；否则同一车端信号可能两路同时出现。

协议声明 `sendBroadcast(intent)` 为不指定包或组件的全局隐式广播，列出了车辆坐标 `lon`/`lat`，但本规格没有列发送者权限、签名级授权、允许接收者范围或发送者身份校验。接收端不能仅凭 Action/KEY_TYPE、timestamp 和非空字段信任状态；需与地图开发方确定受限发送/接收及兼容车机 API 的注册方式，并评估定位字段是否有必要广播。已分析的 L 与新猎装桌面 APK 声明 `targetSdkVersion=30`，但最终改包版本和车机 API/安全策略仍应读冻结输入核实，不以静态资源代替部署验证。

该协议也是哪吒地图发布的导航结果，未提供每灯独立路口 ID；`lon`/`lat` 仅在整帧顶层。若同一帧多方向灯阵列属于同一前方路口，可按 `dir` 配对；对于地图和 TSR 两源之间的方向/路口关联，仍需要运行数据说明，不能只因方向相同就合并读秒和灯色。

## Blocked by:

无
