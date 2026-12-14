---
wayfinder:research
title: SR 灯色与读秒的静态接缝盘点
status: closed
---

## 问题（Question）

比对 L 双版与猎装的原厂灯控件，定位方向、灯色和数字布局。

## 结果（Answer）

2026-12-14 补核 `.work/l-joint-lyrics-20261212-r1/121-r2/decoded`。L121 与猎装的 `TsrTrafficLightView`、`$LightRunnable`、`IntelliUtils` 和 `map_layout_tsr_light.xml` 四文件 SHA-256 分别相同。L131 用背景换图，另两版用图像资源。三版的 Runnable 都从 `AlarmBean` 读取 `instructValue` 和 `instructValue1`，调用 `setData(II)`。

广播转桌面时，左、直、右依次从 1、2、3 转为 2、1、3。红、绿、黄依次从 0、1、3 转为 1、3、2。原车颜色 0 表示无信号。掉头没有原车灯位，建议单独处理，不能并入左转。

`CardShowManager.updateTrafficLightNeedShow` 和 `TsrTrafficLightView.updateShowHide` 是显示门控，不是读秒来源。SR 布局包含三个方向灯图；`TsrTrafficLightView` 的状态和 `setData(II)` 仅承载类型/颜色，没有时间字段或数字文本视图。因此现有原厂 UI 可作为两款车上保留的灯色基线，增加读秒属于新增 UI 与独立数据适配，不是现成控件简单解锁。

**尺寸与宽度边界**：两个基线的 `map_layout_tsr_light.xml` 都是横向 `LinearLayout` 内容，三个灯图各为 `@dimen/px_18`，左右图有 `@dimen/px_1` 横向 margin。`nav_lane.xml` 中控件本身为 `layout_width=wrap_content` 且水平居中，两侧灯图以外未见给该控件写死的固定宽度。因此，从结构上可以在相应方向灯图旁增加宽度随内容变化的读秒视图；无有效秒数时设为 `GONE`，不会保留空白宽度，不能用 `INVISIBLE`。

三版默认 `res/values/dimens.xml` 中 `px_18` 为 72 dp，`px_1` 为 4 dp。猎装外层直写 72 dp。默认三灯与四处边距合计 232 dp，高 72 dp。实际资源覆盖、父容器可用宽度与左右角标间距仍需测量，尤其要测三方向同时三位数。

原现场归档 `日志/桌面/261213-tsr-map/结论.md` 当时记录：巡航日志虽有路口/相位布局、地图广播 action 注册证据，但该批 `traffic_signal` 样本为空且没有实际广播字段；`trafficLightCount` 是路口数量，路线 `remainTime`/`nextCrossInfo` 不是灯相剩余秒数。现已收到地图开发方书面协议 `资料/待接收/traffic-light-broadcast-protocol.md`，补足独立 HMI 广播规范字段和清屏规则；它不反证旧现场日志，也不能证明 L 与猎装目标版本当前运行时已实际发包。

三版可共用显示规则，各自适配原厂换图方式并验证实际广播与画面。

## 证据

- L：`.work/l-joint-lyrics-20261212-r1/131/decoded/smali_classes2/com/hozonauto/adas/view/TsrTrafficLightView.smali`、`TsrTrafficLightView$LightRunnable.smali`、`AdasView$3.smali`、`IntelliUtils.smali` 与 `res/layout/map_layout_tsr_light.xml`。
- 猎装只读原包：`s-hunter-fresh-20261207/reference/decoded/smali/com/hozonauto/adas/view/TsrTrafficLightView.smali`、`TsrTrafficLightView$LightRunnable.smali`、`AdasView$3.smali`、`IntelliUtils.smali` 与 `res/layout/map_layout_tsr_light.xml`。
- 运行日志分析边界：`日志/桌面/261213-tsr-map/结论.md`。
- 当前 L 产品工作记录：`HozonMultiWindow-app-enhance/docs/app-enhance-work-log.md`，记载地图读秒仍未接通。
