---
wayfinder:research
title: 双 APK 身份、版本与车型基线核验
status: done
claimed_by: apk_baseline_research
---

现行路径（2026-11-29实际迁接）：本页列出的工作区根静态报告、paths/strings/classes和六个分析辅助脚本已移到 `E:/muwindown/排查/双版本静态对照`；报告原字节保留，下面历史测量/原命令按当时事实保留。分析脚本从自身目录定位报告、从工作区根读取原APK/既有提取目录，调用不再依赖cwd；本次未重跑分析。逐文件映射见原治理CURRENT-COORDINATION.json/staticComparisonShallowMigration1129。

## 问题（Question）

在不修改输入 APK 的前提下，确认两份 APK 的包名、versionName/versionCode、签名证书摘要、Manifest 入口、DEX/原生库/资源清单和构建差异。用户已确认：`HozonMultiWindow.apk` 来自 EP32，`com.hozonauto.multiwindow-3.08.16.1340.3421671.P-30816.apk` 来自 EP40；本工单要把这条人工映射与包内证据对齐，并输出可复查的 EP32 目标基线/EP40 donor 对照关系。若包内证据与人工映射冲突，明确列出需要用户或实车补充的最小信息。

## 研究要求

- 记录 SHA-256、工具绝对路径/版本、命令和关键输出位置；遵守 `app-enhance` 的只读基线与工作日志约束。
- 静态检查至少覆盖 Manifest、组件/Intent、字符串与资源 ID、车型关键词、导航/NNP/SR/音乐/应用框相关类和资源、DEX/SO 差异。
- 不把文件名、目录名或单个字符串命中当成车型归属；每个映射给出证据等级和置信度。
- 产出可复查的文件清单和“未知/需实车确认”列表，供后续差异矩阵使用。

## Blocked by:

无

## Result summary

已完成双 APK 只读基线：SHA-256、包名/versionName/versionCode、同一 HozonAuto 签名证书摘要、Manifest 入口/组件、DEX/SO/资源数量与逐条差异、EP32/36/40/41 车型资源线索均已记录。用户确认的身份映射为 `HozonMultiWindow.apk=EP32`、`com.hozonauto.multiwindow-3.08.16.1340.3421671.P-30816.apk=EP40 donor`；静态证据未改变该映射，但也不能单独证明运行时车型选择。

完整结果：[research/01-apk-baseline.md](../research/01-apk-baseline.md)。证据文件：`apk-static-analysis.json`、`apk-static-diff.json`、`ep32-manifest.txt`、`ep40-manifest.txt`（均位于工作区根目录）。工具限制：apktool/apkanalyzer 不在 PATH，使用 SDK Build Tools 36.1.0 的绝对路径 `aapt`/`apksigner`、7-Zip 25.01、Python 3.14.5；未安装、推送或修改 APK。运行时车型开关、目标车兼容性及 NNP/SR/音乐/应用行为为“未知/需实车或用户补充”。
证据补充：已保存 `ep32-badging.txt`/`ep40-badging.txt`（aapt dump badging）和 `ep32-cert.txt`/`ep40-cert.txt`（apksigner verify --print-certs）。
