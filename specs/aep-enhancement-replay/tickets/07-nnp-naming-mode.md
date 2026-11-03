---
wayfinder:task
Status:closed
---

# NNP 图标命名模式与资源（F7）

## 问题（Question）

在新基线上实现 NNP 状态图标的四套命名（NNP/NCA/NOA/MMP）三态切换，含资源新增与图标选择器。

Blocked by: 01 路测控制模块移植（roadtest 包）（`naming_next` 命令与 `sNamingMode` 字段宿主）

## EP32 配方（经验手册 §7，证据 `evidence/methods/AdasNnpView.md`、`NamingModeClickListener.md`、`resource-semantic-diff.json`）

- `AdasNnpView`：新增 static `sInstance`（`initView` +2、`setCurrentStatus` 14→16 里赋值）；`nnpOnState/nnpStandbyState/nnpSuspendState`（各 +5）改经新增 `ssModeIcon(II)I`（80 units，namingMode 0–3 × status → 资源 ID）选图标；新增 `ssRefresh()V`（8 units）供切换后整树刷新。
- `NamingModeClickListener.iconOfMode(I)I`：按钮图标随模式切换。
- 资源：新增 13 ID——`adas_icon_nnp_{nca,noa,mmp}_{active,standby,suspend}`（9 XML drawable，多密度）+ `ss_acc_on/ss_acc_off/lcc_band_on/lcc_band_off`（4 PNG）。资源 ID 11953→11966，配置值 33257→33270。
- 39 个 `$xxx→ss_xxx` 改名是 apktool 对 `$` 前缀的转义（同 ID 同内容），移植时不视为功能项。

## 版本契约（不得照抄）

- 全部新资源名称/密度限定符（新基线资源表不同则 ID 全变）；naming mode 枚举 0=NNP,1=NCA,2=NOA,3=MMP；图标美术资产需随车型重制。

## 验收

- 重编译后 resources.arsc 新增 13 ID、既有 ID 值零变化；
- `ssModeIcon` 对 4×3 全组合返回有效资源 ID（静态走查）；
- `naming_next → ssNextNamingMode → ssRefresh` 链路闭合。

## 解决（2026-11-04，EP32 增强重建 V1.4.0）

13 资源 ID 新增（+13、0 值变化——构建工具保值差异另分类）；ssModeIcon 12 组合与参照一致；naming_next→ssNextNamingMode→ssRefresh 闭合。
