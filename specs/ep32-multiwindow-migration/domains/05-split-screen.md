# 05 · 布局/分屏 拆分迁移决策记录

状态：已决策（待 L2/L3 验收）｜决策：**B 资源复用+EP32 接口**｜风险：中（驾驶显示相邻）

## 1. 差异证据（L0）

证据：`verification/evidence/05-split-screen.json`（全量清单 `full/05-split-screen-*.txt`）。

- 分屏类零分叉：26 类共有（`SplitConstraintLayout`、`SplitReceiver`、`splitscreenmanager`、`SplitGuidanceTbtFloatingView`、`SplitSkinTrafficLaneView`），无任一包独有。
- 资源：共有 85；EP32-only 2（`split_guidance_tbt_floating_bg.xml`、Unity `sharedassets2.assets.split25`）；EP40-only 5（`split_guidance_tbt_floating_bg_{comfort_night,lassie,lassie_night}.xml` 主题变体、`sharedassets4.assets.split{0,1}`）。
- 契约符号：`ACTION_SPLIT` 4/4、`com.hozonauto.splitMode` 2/3、`SplitConstraintLayout` 19/20。

差异类型：机制完全同构；donor 增量是 TBT 浮卡背景的**主题变体**；Unity assets 分片编号不同（构建差异，非功能）。

## 2. 移植决策

**B**：复用 EP32 既有分屏约束、TBT 浮卡与广播机制；分屏拖动、边界、地图未就绪、广播丢失采用单窗/原车布局降级（spec §2）。

不移植：donor `comfort_night/lassie` 浮卡背景（EP32 主题体系决策，同 02 域逻辑）。

## 3. 触发条件与数据契约

| 触发 | 事件 | 契约字段 |
|---|---|---|
| 进入分屏 | `split_enter{map_ready}` | bool |
| 拖动分割线 | `divider_drag{ratio}` | float |
| 广播丢失 | `broadcast_lost{}` | 无字段 |
| 退出分屏 | `split_exit{}` | 无字段 |

## 4. 状态机（L1）

`seam/domains/split_screen.py` + `seam/tests/test_split_screen.py`（5 用例）。

状态：`single/split/degraded`。行为：地图未就绪 → 降级单窗（`map_not_ready`）；拖动比例钳制 `[0.2, 0.8]` 不越界；分屏中广播丢失 → `degraded/broadcast_lost`；退出清除比例无残留。

## 5. 渲染与层级

地图窗与卡片窗比例约束沿用 EP32 SplitConstraintLayout；TBT 浮卡在地图窗之上、关键导航内容不被遮挡（story 11，L3 实测遮挡边界）。

## 6. 依赖/权限

分屏广播 `ACTION_SPLIT`/`com.hozonauto.splitMode` 沿用 EP32 现状（同签名同权限域）；无新增权限。

## 7. 异常与降级

广播丢失/地图进程死亡/拖动越界 → 单窗或原车布局降级并记录原因；地图未就绪时进入分屏请求被安全拒绝。

## 8. 回滚

开关 `split_screen`；`rollback()` 复位单窗模式（EP32 原车布局）。

## 9. 验收用例

- 正向：地图+媒体/车辆卡片分屏，拖分割线到两端不越界。
- 退出：退出分屏后单窗布局正确、比例无残留。
- 异常：分屏中杀地图进程/广播丢失 → 降级单窗不黑屏。

## 10. L2/L3 待验收步骤

1. L2 台架：`ACTION_SPLIT` 广播回放 + 地图就绪/未就绪矩阵；`dumpsys window` 核对比例与层级。
2. L3 实车：拖动边界 60 秒连拖（spec 场景 10）+ TBT/车道线显示与退出。

## 11. 未验证项

EP32 实际比例边界常量（L1 用 0.2/0.8 占位，L2 实测后冻结）；TBT 浮卡与导航线（06 域）的层级叠加关系。
