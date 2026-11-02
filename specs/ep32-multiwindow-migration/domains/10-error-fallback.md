# 10 · 异常/降级 拆分迁移决策记录

状态：已决策（待 L2/L3 验收）｜决策：**B 资源复用+EP32 接口**｜风险：高（可用性兜底）

## 1. 差异证据（L0）

证据：`verification/evidence/10-error-fallback.json`（全量清单 `full/10-error-fallback-*.txt`）。

- 错误处理类零分叉：10 类共有（`ErrorDialog`、`LeftCardFullScreenErrorBinding`、`NoRouteFoundException`、`UnsatisfiedLinkError`、DeadObject 相关），无独有。
- 契约符号：`DeadObjectException` 1/1、`NoRouteFound` 2/2、`fallback` 62/64、`error_dialog` 1/1、`LeftCardFullScreenError` 2/2。
- 资源：共有 13；EP32-only 40（`function_color_error_*` 颜色体系、`bg_input_error_lassie`）；EP40-only 59（`bg_full_screen_error_popup_comfort_night` 等主题变体）。

差异类型：降级**语义**两包一致；donor 增量是错误弹窗/全屏错误背景的主题变体。

## 2. 移植决策

**B**：复用 EP32 既有错误弹窗、服务死亡、Unity/地图失败、路由缺失降级路径（spec §6）；任何新错误状态必须可观测并可回滚。

不移植：donor 全屏错误弹窗 comfort_night 背景（EP32 有自有错误色板与背景自足）。

## 3. 触发条件与数据契约

| 触发 | 事件 | 契约字段 |
|---|---|---|
| 服务死亡 | `service_died{service}` | `service ∈ unity/map/car_service/window/其他` |
| 服务恢复 | `recover{service}` | 同上 |

## 4. 状态机（L1）

`seam/domains/error_fallback.py` + `seam/tests/test_error_fallback.py`（4 用例）。

行为：任一服务死亡 → 错误登记（`service_died:<name>`）+ 错误面可见 + **桌面保持可用**（不卡死/不黑屏，story 15）；恢复清除对应错误；部分恢复保留其余；未知服务安全拒绝（`unknown_service`）。

## 5. 渲染与层级

错误弹窗/全屏错误层级沿用 EP32（`LeftCardFullScreenError` 语义两包一致）；错误显示不得遮蔽导航关键内容（L3 核对）。

## 6. 依赖/权限

Binder 死亡通知（`DeadObjectException` 1/1）与 `ListenDiedService` 沿用 EP32 既有机制。

## 7. 异常与降级

本域即降级中枢：Car service/Unity/地图/窗口失败 → 各域状态机分别安全复位（导航线隐藏、卡片空态、分屏降级），本域统一登记原因并保证桌面可回。

## 8. 回滚

开关 `error_fallback`；`rollback()` 清空错误登记（EP32 原生错误处理继续工作）。

## 9. 验收用例

- 正向：无故障时各模块正常进入（错误面不可见）。
- 退出：恢复服务后错误清除、卡片/导航自动恢复。
- 异常：连续杀死 unity+car_service → 双错误登记、桌面仍可操作、无黑屏 ANR。

## 10. L2/L3 待验收步骤

1. L2 台架：`am kill`/`am force-stop` 矩阵 + Binder 断链回放；logcat 对齐死亡通知与 UI 反应时延。
2. L3 实车：story 15 场景（含行驶中地图失败的安全表现，安全负责人在场）。

## 11. 未验证项

EP32 错误弹窗全屏/局部选择的实际触发矩阵；`fallback` 字符串 62/64 差异的 2 条具体文案语义；错误后"保留导航还是回桌面"的产品约定（research/02 标注待验）。
