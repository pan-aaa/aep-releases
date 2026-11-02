# 04 · 应用框/窗口 拆分迁移决策记录

状态：已决策（待 L2/L3 验收）｜决策：**B 资源复用+EP32 接口**｜风险：中

## 1. 差异证据（L0）

证据：`verification/evidence/04-app-window.json`（全量清单 `full/04-app-window-*.txt`）。

- 窗口机制同构：20 类共有（`ActivityView`、`WindowManager`、`WindowInsets` 及内部类）；EP32-only 仅 `WindowManagerGlobal`（框架类，非业务差异）；EP40-only 0。
- 资源：共有 0；EP32-only 18（`bg_activity_window_lassie`、`bg_dialog_window*`、`ic_common_fullscreen/exit_fullscreen`、`fullscreen_mask`、sw1080/sw1600 多尺寸）；EP40-only 2（`fullscreen_mask{,_comfort_night}.png`）。
- 字符串：`bg_activity_window` 6/0（EP32 主题引用自足）；`ActivityView` 12/12、`WindowInsets` 152/151。

差异类型：EP32 窗口资源**自足且更全**（多尺寸/主题变体），donor 无功能增量。

## 2. 移植决策

**B**：复用 EP32 既有 ActivityView/WindowManager/SplitConstraintLayout 与窗口生命周期（spec §2）；应用框创建、全屏、退出、旋转、焦点、失败回收由统一接缝协调，禁止卡片自行持窗。

不采纳 A：donor `fullscreen_mask` 仅是 EP32 已有资源的主题变体，无行为差异证据。

## 3. 触发条件与数据契约

| 触发 | 事件 | 契约字段 |
|---|---|---|
| 窗口动作 | `window{action,target}` | `action ∈ open/fullscreen/exit/close` |
| 创建失败 | `create_failed{detail}` | 无必需字段 |
| 键盘遮挡 | `keyboard{occluded}` | bool |
| 焦点变化 | （由窗口动作派生） | `focus_owner ∈ desktop/app_frame` |

## 4. 状态机（L1）

`seam/domains/app_window.py` + `seam/tests/test_app_window.py`（5 用例）。

状态：`closed/open/fullscreen`。行为：open 后焦点 `app_frame`；close/创建失败 → 焦点回 `desktop`（story 10：返回键/方向盘恢复正确对象）；创建失败标记 `create_failed` 且 `recoverable=true`；键盘遮挡可标记可恢复；未知动作安全忽略不漂移。

## 5. 渲染与层级

应用框窗口层级沿用 EP32 WindowManager 现状；`fullscreen_mask` 遮罩在应用框之上、系统栏之下（以 EP32 原车为准，L2 截图核对层级）。

## 6. 依赖/权限

`INTERNAL_SYSTEM_WINDOW`/`SYSTEM_ALERT_WINDOW` 等 EP32 Manifest 既有的系统 UID 权限（research/01、03）；无新增权限申请。

## 7. 异常与降级

创建失败 → 关闭回收、桌面可用；键盘遮挡 → 收起后恢复；旋转/尺寸变化沿用 EP32 多 sw 资源自适应；失败不卡死（联动 10 域）。

## 8. 回滚

开关 `app_window`；`rollback()` 复位为 `closed` + 焦点 `desktop`（EP32 原车布局）。

## 9. 验收用例

- 正向：打开应用框 → 全屏 → 退出全屏 → 关闭，焦点与返回键全程正确。
- 退出：关闭后方向盘 OK 键作用于桌面卡片而非已关闭窗口。
- 异常：构造 ActivityView 创建失败（无空闲 Surface）→ 桌面可恢复操作，无黑屏。

## 10. L2/L3 待验收步骤

1. L2 台架：开/全屏/退/关 × 旋转 × 键盘弹出矩阵；`dumpsys window` 核对层级与焦点。
2. L3 实车：story 9/10 场景，返回键与方向盘组合操作 20 轮。

## 11. 未验证项

EP32 旋转/多尺寸（sw1080/sw1600）实测选择；donor `fullscreen_mask` 遮罩透明度差异是否有产品意义。
