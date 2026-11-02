# 03 · 音乐卡片/媒体 拆分迁移决策记录

状态：已决策（待 L2/L3 验收）｜决策：**B 资源复用+EP32 接口**｜风险：中低

## 1. 差异证据（L0）

证据：`verification/evidence/03-music-card.json`（全量清单 `full/03-music-card-*.txt`）。

- 媒体链路同构：`CarMediaManager` 5/5、`MediaSession` 76/76 命中；类 66 个共有。
- EP32-only 4 类：`DockCardItemMedia{Aiquting,Bd,Bt,Usb}Binding`（音源专属 binding）。
- EP40-only 1 类：`DockCardItemMediaBigBinding`（donor 大卡布局）。
- 资源：共有 29；EP32-only 76（`bg_launcher_music*`、`ic_launcher_music_{aiqutin,bilibili,huawei,...}` 音源图标、歌词/循环/展开图标）；EP40-only 37（`lyric_loading_ani`、按钮 selector 的 `*_comfort_night` 变体、`dock_card_media_selector_bg`）。

差异类型：EP32 覆盖**音源专属布局与图标**，donor 覆盖**大卡/源选择器**；媒体数据链路（CarMediaManager/MediaSession）两包完全同构，无缺失。

## 2. 移植决策

**B**：以 EP32 既有 CarMediaManager/MediaSession 能力为数据入口（spec §4），统一映射播放/暂停/上下曲/音源/歌词/展开/关闭；按钮可用性由真实会话能力位决定。

不移植：donor `DockCardItemMediaBigBinding` 大卡布局（EP32 无对应 binding，属车型 UI 分叉，强行搬运需重写 binding 链且无证据表明 EP32 缺功能）。donor 音源 selector 如产品要求，另立工单走 L2 验证。

## 3. 触发条件与数据契约

| 触发 | 事件 | 契约字段 |
|---|---|---|
| 会话更新 | `session{...}` | `source ∈ bt/usb/radio/none/其他`、`session_alive`、`playing`、`track`、`can_{pause,prev,next}` |
| 关闭卡片 | `close_card{}` | 无字段 |

## 4. 状态机（L1）

`seam/domains/media.py` + `seam/tests/test_media.py`（7 用例）。

状态：`content/empty/unavailable/closed`。行为：会话中断 → `empty/session_interrupted` 且**曲目清空**（防残留）、按钮全禁用；无源 → `no_source`；USB 空 → `no_track`；未知音源 → `unavailable/unknown_source`（不猜测）；关闭后可由新会话重建；按钮位只反映真实能力。

## 5. 渲染与层级

卡片渲染沿用 EP32 Dock 层级与尺寸约束（含分屏下约束，联动 05 域）；donor 主题变体不移植，EP32 夜间适配随 EP32 主题体系。

## 6. 依赖/权限

媒体会话权限沿用 EP32 现状；蓝牙/USB/广播源可用性由系统能力决定，卡片不得伪造按钮态。

## 7. 异常与降级

会话中断、USB 空、音源不可用 → 可理解空态；来电焦点抢占与恢复由媒体系统处理（L2 验证 story 13）；卡片可安全关闭。

## 8. 回滚

开关 `media`；`rollback()` 复位为 `unavailable/no_session` 安全态，卡片关闭路径保留。

## 9. 验收用例

- 正向：BT/USB/Radio 三源切换，播放/暂停/上下曲与实际能力一致。
- 退出：拔 USB → 空态；关卡片 → 消失且不残留音频状态显示。
- 异常：媒体进程杀死（会话中断）→ 空态无残留曲目；来电接通/挂断后恢复正确按钮态。

## 10. L2/L3 待验收步骤

1. L2 台架：三源 × 播控 × 歌词/展开 矩阵回放，录屏+logcat MediaSession 事件对齐。
2. L3 实车：来电打断/恢复、空 USB、会话中断各 20 次。

## 11. 未验证项

歌词/展开在 EP32 尺寸约束下的渲染；donor 大卡是否为 EP32 产品需求（需产品确认）；音源图标与实际源映射表。
