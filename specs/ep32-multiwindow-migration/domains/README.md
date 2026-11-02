# EP32 多窗口桌面 · 功能域拆分迁移决策记录（索引）

日期：2026-11-03 ｜ 依据：[spec.md](../spec.md)、[research/](../research/)、L0 证据 [verification/evidence/](../../../verification/evidence/)、L1 模型 [seam/](../../../seam/)

## 决策总表

| 域 | 名称 | 决策 | 一句话依据（L0） | 证据等级 | 验收状态 |
|---|---|---|---|---|---|
| 01 | 桌面壳/Launcher | **B 资源复用+EP32 接口** | 核心类 78 个两包同构；卡片 binding 集合按车型分叉（EP32 Big/CarstatusRight，EP40 Big/SourceItem） | L0+L1 | L2/L3 待验收 |
| 02 | SR/驾驶模式 | **B 资源复用+EP32 接口** | 类 16 个零分叉；EP32 图标 v2/v3 自有，EP40 增量为 comfort_night 主题变体 | L0+L1 | L2/L3 待验收 |
| 03 | 音乐卡片/媒体 | **B 资源复用+EP32 接口** | CarMediaManager 5/5、MediaSession 76/76 同构；音源专属 binding EP32 自有 4 个 | L0+L1 | L2/L3 待验收 |
| 04 | 应用框/窗口 | **B 资源复用+EP32 接口** | ActivityView/WindowInsets 同构；EP32 窗口资源 18 个 vs EP40 2 个，EP32 自足 | L0+L1 | L2/L3 待验收 |
| 05 | 布局/分屏 | **B 资源复用+EP32 接口** | 类 26 个零分叉、路径 85 个共有；donor 增量仅主题变体 | L0+L1 | L2/L3 待验收 |
| 06 | 导航/NNP（P0） | **C 受控适配层+安全降级** | 链路类 47 个零分叉、HZ_NNP_ 33/33、INavInfoService 6/6 → EP32 已打包完整链路，缺线非静态可解释，必须 L2 定位断点；禁止伪造信号 | L0+L1（断点定位待 L2） | P0 断点待 L2 |
| 07 | 输入/方向盘/触控 | **B 资源复用+EP32 接口** | CarInputManager 15/15、InputCaptureResponseEnum 2/2 同构 | L0+L1 | L2/L3 待验收 |
| 08 | 动画/转场 | **B 保留 EP32 既有** | EP32-only anim 32 个、EP40-only 0 → donor 无增量可移植 | L0+L1 | L2/L3 待验收 |
| 09 | 持久化/恢复 | **B+版本化**（SensorsData 子项 D 不移植） | MMKV 59/59 同构；EP40-only 33 类全为 SensorsData 分析 SDK | L0+L1 | L2/L3 待验收 |
| 10 | 异常/降级 | **B 资源复用+EP32 接口** | 错误类 10 个零分叉；DeadObject/NoRouteFound/fallback 语义两包一致 | L0+L1 | L2/L3 待验收 |
| 11 | 性能/可访问性 | **B 预算门禁**（无行为增量） | a11y 类同构；choreographer 10/10；无 donor 行为增量 | L0+L1 | L2/L3 待验收 |

决策代码（spec 实现决策 + 工单 05）：
**A**=复刻 donor 事件/能力/渲染链路；**B**=仅复用资源/布局并接入 EP32 原有接口；
**C**=受控适配层/降级显示；**D**=明确不移植。

## 统一证据规则

- 所有运行时结论必须过对应证据等级；无 L2/L3 证据的条目只能标"待验收"。
- 每域记录固定含：差异证据、决策、触发条件、数据契约、状态机（L1）、渲染与层级、
  依赖/权限、异常降级、回滚开关、验收用例（正向/退出/异常）、L2/L3 步骤、未验证项。
- L1 模型：`seam/`（75 个测试全绿）；L0 证据：`verification/evidence/<NN>-*.json` + `full/` 全量清单。
