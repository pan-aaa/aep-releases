---
wayfinder:task
Status:closed
---

# SR 避让保留、网格裁剪与诊断（F3）

## 问题（Question）

在新基线上落地 SR 变道/避让的几何处理（车道带计算、插值、网格裁剪）与"未显示可自证"的诊断输出。

Blocked by: 03 SR 落盘链重建（F1）（同一 `EnvironmentData` 顺序编辑，避免寄存器重排互相踩踏）

## EP32 配方（经验手册 §4，证据 `evidence/methods/EnvironmentData.md`）

- `setEnvironmentData`（596→630）末尾新增调 `makeDecisionPts()V`（701 units），内部：
  - `computeBandC0AndStore()V` → `computeBandC123AndStore(II)V`：车道带 C0–C3；
  - `interpDiY(F)F`：决策点插值；
  - `v19GridClip(EnvironmentData;)V`（237 units）：网格裁剪，"步长随车道感知末端"；
  - hide 分支 2 处 `invoke-direct debugSRD`：1/20 节流 + `sDiN>0` 门控，区分"没行车 vs 行车但隐藏"。
- +21 静态字段（全清单：`evidence/method-diff.json` → field_changes）。
- 继承修复：`new-array` 前重新 `const`（防 VerifyError）。

## 版本契约（不得照抄）

- `ap_datatype_package/datatypes/ics/IDT_ADAS_Dataproperties_Struct` 字段偏移；车道/障碍物数据布局。

## 验收

- 新方法逐一反汇编，寄存器全程单类型；
- 调用图 `setEnvironmentData→makeDecisionPts→{computeBand*, interpDiY, v19GridClip, debugSRD}` 完整闭合；
- 回编译后该类无 VerifyError（重提取后 dexdump 校验通过）。

## 解决（2026-11-04，EP32 增强重建 V1.4.0）

makeDecisionPts/computeBand*/v19GridClip/debugSRD 与参照一致；回编译成功且重提取 dexdump 校验通过（最终 APK 重提取对账）。
