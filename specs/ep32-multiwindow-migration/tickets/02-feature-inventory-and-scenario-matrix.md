---
wayfinder:research
title: 多窗口桌面全模块功能清单与场景矩阵
status: done
claimed_by: feature_matrix_research
---

现行路径（2026-11-29实际迁接）：本页列出的工作区根静态报告、paths/strings/classes和六个分析辅助脚本已移到 `E:/muwindown/排查/双版本静态对照`；报告原字节保留，下面历史测量/原命令按当时事实保留。分析脚本从自身目录定位报告、从工作区根读取原APK/既有提取目录，调用不再依赖cwd；本次未重跑分析。逐文件映射见原治理CURRENT-COORDINATION.json/staticComparisonShallowMigration1129。

## 问题（Question）

针对两款车型/两份 APK，建立逐项可核验的全量差异矩阵：桌面壳、SR、音乐卡片、应用框、导航卡/导航线、NNP 状态、快捷入口、壁纸/主题、布局与分屏、触摸/方向盘交互、动画、持久化、异常/降级、性能与可访问性。对每个条目记录“源车型表现、EP32 表现、差异类型、触发条件、输入/数据源、渲染层、依赖、证据、移植价值”，并覆盖启动、切换、来电、导航、NNP 开/关、断网、冷启动/热恢复等场景。

## 研究要求

- 先用静态资源/代码建立候选清单，再用可用设备或录屏/日志验证；无法运行的条目必须标记为待验证，不得填“支持”。
- 把“缺失、行为不同、仅资源不同、仅车型开关不同、无法判断”分列，避免把同名资源当成功能等价。
- 每个模块至少给出一个正向用例和一个异常/退出用例；驾驶相关显示单独标注安全等级。

## Blocked by:

无

## 研究结果摘要（feature_matrix_research）

已完成 EP32/EP40 APK 离线条目、资源、DEX/SO、组件/类名及资源命名差异的候选清单，并写入 [`research/02-feature-matrix.md`](../research/02-feature-matrix.md)。证据覆盖桌面壳、SR、音乐卡片、应用框/窗口、导航/NNP、分屏、输入、动画、持久化、异常/降级、性能与可访问性；附正向/异常场景矩阵及 10 组待实车用例。当前无 ADB/实车授权，所有运行时行为、车辆信号、权限、窗口策略、NNP 安全状态、持久化迁移和降级顺序均保持“未验证”，未将静态命中写成支持结论。

证据路径：`HozonMultiWindow.apk`、`com.hozonauto.multiwindow-3.08.16.1340.3421671.P-30816.apk`、`.ep32.paths.txt`、`.ep40.paths.txt`、`.tmp_ep32.strings.txt`、`.tmp_ep40.strings.txt`、`.tmp_ep32.classes.txt`、`.tmp_ep40.classes.txt`。
