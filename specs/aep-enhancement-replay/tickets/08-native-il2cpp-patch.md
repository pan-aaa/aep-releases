---
wayfinder:grilling
Status:closed
---

# native il2cpp 补丁归因与复刻决策（HITL）

## 问题（Question）

EP32 版对 `libil2cpp.so` 打了 5 字节、2 组 ARM64 补丁（见下），但 AEP 元数据未声明。新项目要回答三个决策：
1. 该 native 补丁是否复刻？（不复刻 → F2 的 Unity 侧显示强开可能不成立；复刻 → 必须写入 AEP 描述与工作日志）
2. 归因路径怎么走：带符号 `libil2cpp.so` + Unity `global-metadata.dat` + il2cpp dump 定位函数，还是接受"指令级推断"留档？
3. 若新基线 il2cpp 版本不同，字节偏移必然漂移——补丁是重定位还是放弃？

Blocked by: 00 基线身份与接缝类核对（确认新基线是否同 il2cpp 构建）

## EP32 补丁事实（经验手册 §8，证据 `evidence/native-diff.json`）

| 偏移 | stock → enhanced | 语义 |
|---|---|---|
| `0x188f1c4` | `b9402a68 → b9403a68` | `LDR W8,[X19,#0x28]` → `LDR W8,[X19,#0x38]`（换读字段偏移） |
| `0x188f4c8` | `LDR[0x28];CMP#1;B.NE` → `LDR[0x38];CMP#2;B.NE`；后续 `CMP#2;B.NE` → `CMP#2;B`（无条件） | 两处状态判断统一为"读 0x38 字段并视为状态 2"，其一必通过 |

与 F2"2=显示"语义一致（推测：Unity 侧显示强开的引擎级配合）；无符号不能归因到函数。

## 解决要求

与用户对话决策（grilling + domain-modeling）；结论记入本工单答案 + AEP 元数据描述模板；若复刻，产出补丁脚本（偏移定位逻辑 + 前后字节断言）。

## 验收

- 决策记录（复刻/放弃/待归因）+ 理由；
- 若复刻：补丁脚本与其元数据声明文案。

## 答案（2026-11-04）

用户决策：**本轮不复刻**该 native 补丁，留作后续实车验证事宜——L2/L3 阶段若蓝束显示不成立再议。约束：届时若复刻，必须写入 AEP 描述与工作日志（EP32 版缺口）；归因路径不变（带符号 il2cpp + global-metadata.dat）。同步记录：`specs/ep32-enhancement-rebuild/spec.md` 实现决策 8 与范围外。

## 解决（2026-11-04，EP32 增强重建 V1.4.0）

决策已执行：本轮不复刻。最终 APK libil2cpp.so 与 stock 字节一致（native-diff changed_bytes=0）；AEP description 已声明该决策。
