# 01 · 桌面壳/Launcher 拆分迁移决策记录

状态：已决策（待 L2/L3 验收）｜决策：**B 资源复用+EP32 接口**｜风险：中

## 1. 差异证据（L0）

证据：`verification/evidence/01-desktop-shell.json`（全量清单 `full/01-desktop-shell-*.txt`）。

- 核心类两包同构：78 个共有（Launcher/UnityPlayer/DockCard*/CardShowManager）。
- EP32-only 15 类：`DockCardCarstatusRightBigBinding`、`DockCardItemMedia{Aiquting,Bd,Bt,Usb}Binding` 等 EP32 车型卡片 binding。
- EP40-only 10 类：`DockCardCarstatusRightNormalBinding`、`DockCardItemMediaBigBinding`、`DockCardMediaInfoLayoutBinding`、`DockCardSourceItemLayoutBinding` 等 donor 卡片 binding。
- 资源：共有 33；EP32-only 57（`bg_launcher_music*`、`btn_launcher_alone_*`、`dock_card_activity_*_32` 转场）；EP40-only 37（`launcher_mask_pic*`、`dock_card_source_select_icon` 等）。
- `defaultcardlist` 3/3、`UnityPlayerActivity` 4/4 命中一致；Unity build-id 两包不同（research/01）。

差异类型：卡片布局/binding 按车型分叉；donor 增量主要是 source-selector 与主题变体。**同名资源不等于功能等价。**

## 2. 移植决策

**B**：复用 EP32 既有 Launcher/MultiWindow service/ActivityView/窗口生命周期（spec §2），不引入 donor 的 `DockCardItemMediaBigBinding`/source-selector 分叉；资源仅允许"缺图补图"级核对，且必须经 L2 截图确认渲染差异后再决定。

不采纳 A（复刻 donor 卡片链路）：无证据表明 EP32 卡片链路缺失；分叉更可能是车型 UI 演进而非功能缺失。

## 3. 触发条件与数据契约

| 触发 | 事件 | 契约字段 |
|---|---|---|
| 冷启动 | `boot{mode:"cold"}` | `restored_cards: list[str] \| None`（来自 09 持久化域） |
| 热启动 | `boot{mode:"hot"}` | 无字段；保留现状 |
| Unity 失败 | `unity_failed{}` | 无字段 |
| 卡片操作 | `card_op{op,card}` | `op ∈ add/remove/reorder` |

## 4. 状态机（L1）

`seam/domains/desktop_shell.py` + `seam/tests/test_desktop_shell.py`（5 用例）。

行为：冷启动恢复持久化卡片；缺失回 `DEFAULT_CARDS` 并标注 `restore_missing`；热启动保留现状；Unity 失败 → `degraded=true` 且 `launcher_ok=true`（降级不黑屏）；卡片操作有界（≤12）。

## 5. 渲染与层级

桌面壳为根窗口；卡片渲染层级沿用 EP32 Dock 现状。donor `launcher_mask_pic` 的遮罩层级未验证，不移植。

## 6. 依赖/权限

沿用 EP32 Manifest 现状（`MainActivity` launchMode=3、`MultiWindowService`、`ListenDiedService`，research/01）。无新增权限。

## 7. 异常与降级

Unity surface 失败/卡片缺失 → 保持桌面可用、记录 `unity_failed`；对齐 10 异常域的 `service_died` 路径。

## 8. 回滚

开关 `desktop_shell`；`MigrationSeam.rollback()` 复位卡片状态至 EP32 原生行为（默认卡片集），不删用户数据。

## 9. 验收用例

- 正向：冷启动恢复上次卡片集（L2：logcat+截图时间对齐）。
- 退出：卡片删除/关闭后 Dock 重排正确。
- 异常：`am force-stop` Unity 进程后桌面仍可操作、卡片可打开。

## 10. L2/L3 待验收步骤

1. L2 台架：冷/热启动各 20 次，比对卡片恢复与首帧时间；`dumpsys activity` 记录组件状态。
2. L3 实车：按 spec 验收门槛执行 60 分钟组合操作无未解释错误。

## 11. 未验证项

卡片 binding 分叉的运行时触发条件；donor source-selector 是否为 EP32 产品缺口（需产品确认，静态不可判）。
