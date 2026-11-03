---
wayfinder:task
Status:closed
---

# 统一滚动日志接缝

## 问题（Question）

在新基线上实现上车即启用的滚动日志：全部功能域向 `/sdcard/Download/Mutwindown/` 输出带关键参数的日志，固定两份文件轮转、单份上限 10MB、滚动清除历史——作为 L2/L3 实车验证核对"实际输出和参数"的证据通道。需求来源：`specs/ep32-enhancement-rebuild/spec.md` 实现决策 11。

Blocked by: 00 基线身份与接缝类核对

## 设计（模式来源，无 EP32 对应实现）

- 模式来源：`EnvironmentData.sAppendSR / sResolveLogPath / sCleanupSR` 的静态追加 + 分卷 + 清理（`evidence/methods/EnvironmentData.md`）——推广为**单一公共日志接缝**，各功能域调用，不逐域复制逻辑。
- 轮转：固定两份文件（如 `mutwindown_1.log` / `mutwindown_2.log`），当前文件写满 10MB 切另一份；两份全满覆盖较旧者；目录内只保留这两份。
- 行格式：`时间戳 | 功能域标签 | 参数键值 | 实际输出/命中分支`（如门控行：pilotState=2 lccBand=true nnpState=-1 nnpIcon=false → 规则② → override="2"）。
- 埋点清单（对齐 spec 用户故事 22）：开关切换（前后状态 + SP 写结果）；8 个广播命令（命令字 + 参数）；四规则门控判定（四输入 + 命中规则 + 输出）；SR 落盘（路径 / 字节 / 卷状态）；几何关键参数（车道带 / 裁剪阈值）；命名切换（mode → 资源 ID）；换边（广播 action + level）；图标刷新（7 类可见性结果）。
- 频率：事件型即时记；帧型数据沿用既有 1Hz 节流，不新增每帧日志。F1 既有 `/sdcard/Download/sr/log/` 通道保持不变。

## 版本契约（不得照抄）

- 目录名 `Mutwindown`（需求原文拼写，与仓库名差一字母，实施时为一处常量）；10MB 取 10,000,000 B 还是 10×1024² B，实施时定死并写入日志头。

## 验收

- 全部功能域到日志接缝的调用图静态可达；
- 两份轮转 + 10MB 上限 + 只保留两份的清除逻辑反汇编闭合、无越界写；
- F1 既有 sr/log 通道行为不变；
- 日志行含时间戳/标签/参数/输出四要素。

## 解决（2026-11-04，EP32 增强重建 V1.4.0）

F10 落地：RoadTestLog 单一接缝（两份轮转/10,000,000 B/覆盖较旧者/只留两份），12 处埋点全接（含四规则判定 r1-r4、落盘卷状态、几何参数、命名、换边、图标刷新）；F1 sr/log 通道不变；调用图静态可达（audit/evidence/landing-callers.json）。
