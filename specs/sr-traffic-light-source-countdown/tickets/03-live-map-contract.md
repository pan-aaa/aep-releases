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

## 2026-12-15 EP32 1.3.1 现场样本

原件为 `日志/桌面/261215-lyrics/EP32_1215-135918_all_SV99RN.zip`，长度 4,793,710 字节，SHA-256 为 `24669419B0BFE381477C7C6CFFB7629DCE0D9709D8AE605F4843D582C0E47B20`。用 Python `zipfile` 只读核对 14 个条目，CRC 通过，版本提取与关键词统计退出 0。

- `getprop.txt` 显示 Android 11（API 30）。`dumpsys.txt` 第 121779 行起的地图包 `com.hozonauto.launcher` 版本为 `24.11.07.1416.4dff80d.P`，地图增强构建号待确认。第 124193 行起的桌面包版本为 `3.10.25.1411.534eb14.P`。
- `logcat.log` 第 10572–14190 行间的 1,067 条 `MWEnhance` 记录覆盖 13:59:28.329 至 14:00:02.143。它们及 `dumpsys.txt` 中 96 条同类记录都指向 `multiwindow-full-053333-20261213-adapt-131-r1`。已交付的红绿灯包构建号为 `multiwindow-full-053333-20261215-lights-131-r1`。该样本只能说明采集时段内旧版桌面的情况。
- `hmi-navi-evidence.log` 有 73 处路线灯数字段 `trafficLightCount`。`dumpsys.txt` 有 3 处旧协议 `AUTO_WIDGET_UPDATE_TRAFFIC_LIGHT_INFO`。全包未检出 `HMI_TRAFFIC_LIGHT`、独立数值 `60073`、`lightsData`、`sr_lights` 或双清屏键。无法据此推断地图是否发送新协议。

## 2026-12-15 车 3 EP32 1.2.1 实车接收

车 3 的桌面构建为 `multiwindow-full-stock30814-20261215-lights-121-r1`。Android 11 系统广播历史有地图包 `com.hozonauto.launcher`（PID 7721）发出目标 Action 的记录，桌面 PID 25258 已动态注册。15:53:30.868 至 15:53:36.029 采到 16 个地图快照，原车输入为空，27 次提交与同请求绘制相符。随后截图的有效上部像素中可见左转红 43 秒、直行红 9 秒和无数字的右转灰灯。原始文件、摘要和限制见工作区 `日志/桌面/261215-car3-sr-r1/说明.md`。

系统历史可确认观察到的调用方，未验证应用能对每帧鉴别发送者。桌面日志与屏幕采样时间不同，地图诊断文件缺少对应时段的逐灯原文。地图增强构建、巡航或导航状态和真实路口相位均未确认。

## 待补现场证据

车 3 仍需补原车输入、四档冲突、清屏、驶离路口、分屏与前后台变化等现场记录。L 1.3.1 与猎装仍需各自红绿灯构建的发送、接收和画面证据。API 30 无法使用 API 34 的发送包名观察接口，发送方与接收权限需结合目标系统和地图开发方确认。现场步骤见[三版验证说明](../verification.md)。
