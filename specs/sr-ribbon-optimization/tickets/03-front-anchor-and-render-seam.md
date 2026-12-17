---
wayfinder:prototype
Status: open
Claimed by:
Blocked by:
Title: 车头锚点与渲染接缝
---

## 问题（Question）

用原厂 Unity 静态证据和离线 64 点回放确定近端锚点、点序、坐标轴、补点和渐隐方向。验证“从车头开始变向”不是简单把第一个点置零，而是保持车模、道路透视和轨迹数据的同一坐标系；同时定义动态目标遮挡或近端冲突时的最小安全接缝。

已知事实：原厂 `NNP_Line.DrawNppLine` 将 LineRenderer 点数设为输入数量加一，先写一个额外点，再从输入序列写入；原厂 `makeDecisionPts` 输出 64 点，当前日志的近端点为坐标原点，尚未证明屏幕上的车头锚点和日志第一个点一一对应。
