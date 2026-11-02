# 08 · 动画/转场 拆分迁移决策记录

状态：已决策（待 L2/L3 验收）｜决策：**B 保留 EP32 既有**｜风险：低

## 1. 差异证据（L0）

证据：`verification/evidence/08-animation.json`（全量清单 `full/08-animation-*.txt`）。

- 动画类同构：3 类共有（`WindowInsetsAnimationCompat`、`AnimatorSet`），无独有。
- 资源：共有 23；**EP32-only 32、EP40-only 0** —— EP32 转场资源更全（`dock_card_activity_exit_32/slide_exit`、`activity_*`、`dialog_*`、`toast_*`、`hud_*`、scale/alpha animator 共 61 条，research/02）。
- 字符串：`dock_card_activity` 9/2、`anim_` 160/54、`animator` 344/333。

差异类型：**EP32 为超集**，donor 无动画增量可移植（research/02 也标注"EP40 新增 anim 很少，可能复用代码/主题"）。

## 2. 移植决策

**B（实为"保留 EP32 现状"）**：复用 EP32 既有动画/转场与主题系统；唯一工程要求是行为健壮性——快速重复点击、中断、首帧异常不得导致错误状态（spec §6）。

不采纳 A/D：无 donor 增量，也无需裁剪 EP32。

## 3. 触发条件与数据契约

| 触发 | 事件 | 契约字段 |
|---|---|---|
| 转场控制 | `transition{id,action}` | `action ∈ start/end/interrupt`，`id` 为转场实例 |

## 4. 状态机（L1）

`seam/domains/animation.py` + `seam/tests/test_animation.py`（4 用例）。

行为：start 幂等登记（同 id 重复点击不叠加）；end 移除（未知 id 防御忽略）；interrupt 清空全部并记录 `interrupted`；busy 态由活跃集合派生，不卡死。

## 5. 渲染与层级

转场渲染沿用 EP32（`dock_card_activity_*` 卡片转场、dialog/toast/hud 动画）；11 性能域首帧超预算时可触发 `degrade_animation` 关动画（联动）。

## 6. 依赖/权限

无新增依赖；动画资源随 EP32 包内嵌。

## 7. 异常与降级

中断 → 全清；重复点击 → 幂等；首帧异常 → 由 11 域降级信号关闭动画；不留中间态。

## 8. 回滚

开关 `animation`；`rollback()` 清空活跃转场。

## 9. 验收用例

- 正向：卡片开合、对话框、Toast 转场完整播放。
- 退出：连续快速点击卡片 20 次 → 无卡死、无叠加错位。
- 异常：转场中打断（旋转/关闭）→ 状态干净可重入。

## 10. L2/L3 待验收步骤

1. L2 台架：脚本连点/中断/旋转矩阵，录屏核对首帧与结束帧。
2. L3 实车：spec 场景 10 组合操作中观察转场异常。

## 11. 未验证项

EP32 转场在低性能模式下的实际表现；EP40 是否通过代码级动画（非资源）存在未打包差异（静态不可判）。
