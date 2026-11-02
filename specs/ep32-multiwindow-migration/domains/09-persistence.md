# 09 · 持久化/恢复 拆分迁移决策记录

状态：已决策（待 L2/L3 验收）｜决策：**B+版本化**（SensorsData 子项 **D 不移植**）｜风险：中

## 1. 差异证据（L0）

证据：`verification/evidence/09-persistence.json`（全量清单 `full/09-persistence-*.txt`）。

- 持久化底座同构：13 类共有；`MMKV` 字符串 59/59（MMKV native lib 两包同为 `libmmkv.so`，research/01）。
- EP40-only 33 类：**全部**为 `com.sensorsdata.analytics.android.sdk.data.persistent.Persistent*` 及其 adapter（SensorsData 6.0.2-tv 分析 SDK，含其 ContentProvider，research/01 Manifest 差异）。
- 业务持久化键：静态仅见 MMKV/SensorsData 符号，**无业务键清单**（键名运行时才可枚举）。

差异类型：业务持久化同构；donor 增量是**分析 SDK 的私有持久化**，与业务状态恢复无关。

## 2. 移植决策

- **B**：沿用 EP32 MMKV 边界（spec §6）；新增状态键必须带版本号（本模型 `VERSION=1`）。
- **D（子项）**：不移植 SensorsData Persistent*（分析遥测，非桌面功能；移植会引入隐私面与无谓差异）。

## 3. 触发条件与数据契约

| 触发 | 输入 | 契约 |
|---|---|---|
| 冷启动恢复 | `restore(raw)` | `{"version":1,"data":dict}` / v0 旧格式 / `None`（首启）/ 非法 / `StorageUnavailable` 哨兵 |
| 版本迁移 | v0 `{"cards":[...]}` | 迁移为 v1 `{"data":{"cards":[...]}}` |

## 4. 状态机（L1）

`seam/domains/persistence.py` + `seam/tests/test_persistence.py`（8 用例，含 5 种安全默认路径）。

行为：当前版本加载；v0 迁移（成功/失败分离）；`first_start/corrupt/migration_failed/future_version/storage_unavailable` 五类一律安全默认空数据；恢复值只被 01/02 等消费域接受合法值（二次防线）。

## 5. 渲染与层级

不涉及渲染；恢复值仅供 01 桌面卡片、02 SR 模式、03 媒体等域做冷启动初值。

## 6. 依赖/权限

MMKV 存储路径与权限沿用 EP32；不引入 SensorsData ContentProvider（避免无谓 Manifest 变更）。

## 7. 异常与降级

损坏/迁移失败/首启/存储不可用/未来版本 → 安全默认 + 原因可观测（spec §6：四种情况都回安全默认）；不清用户数据（回滚不动 MMKV 文件）。

## 8. 回滚

开关 `persistence`；`rollback()` 仅复位内存态，**不删除** MMKV 用户数据（spec §7 回滚约束）。

## 9. 验收用例

- 正向：写入卡片/SR 状态 → 杀进程 → 冷启动恢复一致。
- 退出：清数据 → 首启安全默认。
- 异常：MMKV 文件破坏 → 应用可启动且为默认值；升级降版（未来版本键）→ 安全默认不崩溃。

## 10. L2/L3 待验收步骤

1. L2 台架：`adb backup`/直接破坏 MMKV 文件矩阵 + 版本混灌，验证五类默认路径。
2. L3 实车：spec 场景 8（热/冷启动恢复、清空/破坏 MMKV）。

## 11. 未验证项

EP32 实际业务键清单与版本化现状（需运行时枚举或源码级确认）；MMKV 迁移真实触发条件。
