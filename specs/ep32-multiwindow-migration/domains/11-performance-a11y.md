# 11 · 性能/可访问性 拆分迁移决策记录

状态：已决策（待 L2/L3 验收）｜决策：**B 预算门禁**（无行为增量移植）｜风险：中（验收门槛载体）

## 1. 差异证据（L0）

证据：`verification/evidence/11-performance-a11y.json`（全量清单 `full/11-performance-a11y-*.txt`）。

- 性能/无障碍类同构：26 类共有；EP32-only 2（`HorizontalPicker/NumberPicker$AccessibilityNodeProviderImpl`）；EP40-only 1（`NumberPicker$AccessibilityNodeProviderImpl` 包名迁移）。
- `accessibility` 389/407、`ContentDescription` 104/103、`choreographer` 10/10。
- native 差异仅是候选测量入口：`libil2cpp/libunity/libpag` 大小不同（research/01），不代表性能差异。

差异类型：可访问性覆盖等价（NumberPicker a11y provider 包重构）；无行为增量。

## 2. 移植决策

**B**：不移植任何性能/a11y 代码（无增量）；本域的"实现"是**预算门禁**——把 spec 验收门槛（首帧、掉帧、60 分钟稳定性、无未解释回归）落为可执行预算：首帧 >2000ms 或掉帧累计 >30 → 触发 `degrade_animation`（联动 08 域降级）并记录原因。

预算常量为 L1 占位，**L2 基线测量后冻结**（spec："阈值在 L2 基线测量后冻结"）。

## 3. 触发条件与数据契约

| 触发 | 事件 | 契约字段 |
|---|---|---|
| 首帧上报 | `first_frame{ms}` | int |
| 掉帧上报 | `frame{dropped}` | int（窗口内累计） |

## 4. 状态机（L1）

`seam/domains/performance.py` + `seam/tests/test_performance.py`（4 用例）。

行为：预算内 `within_budget=true`；首帧超预算 → `first_frame_over_budget` + 降级动画；掉帧累计超阈值 → `dropped_frames_over_budget` + 降级动画；回滚复位。

## 5. 渲染与层级

不直接渲染；降级信号由 08 动画域消费（关闭/简化转场），属于接缝协调而非域内自行动作。

## 6. 依赖/权限

`WindowOnFrameMetricsAvailableListener`/Choreographer 系统能力，两包同构，无新增权限。

## 7. 异常与降级

预算突破本身即异常路径：降级动画、记录原因、数据进入验收报告；不中断桌面功能。

## 8. 回滚

开关 `performance`；`rollback()` 复位计数（不改变已采集数据文件）。

## 9. 验收用例

- 正向：分屏+地图+媒体连续操作，首帧/掉帧在冻结阈值内。
- 退出：N/A（本域无用户退出路径）。
- 异常：低内存压力下触发降级动画，桌面仍可用。

## 10. L2/L3 待验收步骤

1. L2 台架：同场景 CPU/内存/首帧/掉帧采集 × 3 轮取基线，**冻结阈值**。
2. L3 实车：60 分钟组合操作（spec 门槛）+ 触控探索（TalkBack）抽查。

## 11. 未验证项

EP32 基线数值（L2 待测）；TalkBack 在 EP32 卡片上的实际可操作性；native 库差异对帧率的实际影响（仅 L3 可证）。
