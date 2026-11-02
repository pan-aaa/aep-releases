# 07 · 输入/方向盘/触控 拆分迁移决策记录

状态：已决策（待 L2/L3 验收）｜决策：**B 资源复用+EP32 接口**｜风险：中低

## 1. 差异证据（L0）

证据：`verification/evidence/07-input.json`（全量清单 `full/07-input-*.txt`）。

- 输入机制同构：13 类共有（`CarInputManager`、`GesturesView`、`InputCaptureResponseEnum` 等）；`CarInputManager` 15/15、`InputCaptureResponseEnum` 2/2、`GesturesView` 4/4。
- EP32-only 3 类：`HorizontalSeekBar{,$1,$DisableTouchCallback}`（EP32 自有滑杆控件）。
- 资源：共有 38；EP32-only 35（`bg_input_*_lassie` 等 EP32 主题输入背景、ep32/ep36 输入布局）；EP40-only 122（`bg_input_disable_{comfort_night,dream,...}` 大量主题变体）。
- `onKey` 53/41、`input_capture` 3/3。

差异类型：机制同构；donor 增量是输入控件的**主题变体**与 donor 车型输入布局；EP32 自有滑杆与主题自足。

## 2. 移植决策

**B**：复用 EP32 既有 CarInputManager 捕获、GesturesView 手势、WindowInsets 避让机制（spec §6）；捕获失败、键盘遮挡、非法输入、取消全部可恢复。

不移植：donor 122 个输入背景主题变体；EP32 无对应主题体系，且无证据表明 EP32 输入资源缺失。

## 3. 触发条件与数据契约

| 触发 | 事件 | 契约字段 |
|---|---|---|
| 捕获结果 | `input_capture{granted}` | bool（`InputCaptureResponseEnum` 语义） |
| 按键 | `key{code}` | `up/down/left/right/enter/back/其他` |
| 取消 | `cancel{}` | 无字段 |

## 4. 状态机（L1）

`seam/domains/input.py` + `seam/tests/test_input.py`（4 用例）。

行为：授予 → `captured`，按键入有界历史（≤16）；拒绝 → `released/capture_denied`；非法键 → 拒绝并记录 `illegal_input`，捕获态不受污染；取消 → `released/cancelled` 焦点恢复。

## 5. 渲染与层级

输入框/验证码/密码布局与键盘避让沿用 EP32（`WindowInsets` 152/151 同构）；无新层级。

## 6. 依赖/权限

`CarInputManager` 系统权限沿用 EP32；方向盘键值映射表 L2 实测确认。

## 7. 异常与降级

捕获失败（服务拒绝）→ 释放+可重试；键盘遮挡 → 收起恢复；非法输入 → 拒绝不崩溃；取消 → 焦点回原对象。

## 8. 回滚

开关 `input`；`rollback()` 复位释放态（EP32 原车输入行为）。

## 9. 验收用例

- 正向：方向盘方向/OK/返回键在卡片、应用框、分屏间正确路由。
- 退出：搜索框取消 → 键盘收起、焦点回卡片。
- 异常：捕获被系统拒绝 → 桌面触控仍可用；非法键值不崩溃。

## 10. L2/L3 待验收步骤

1. L2 台架：注入方向盘键值矩阵 + 触控滑动；`dumpsys input` 对齐捕获事件。
2. L3 实车：story 16 场景（键盘遮挡/非法输入/取消）各 20 轮。

## 11. 未验证项

EP32 方向盘真实键值表；HorizontalSeekBar 在分屏宽度下的可用性；donor 输入布局是否含 EP32 缺失的交互（需产品确认）。
