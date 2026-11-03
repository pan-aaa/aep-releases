---
wayfinder:task
Status:closed
---

# SR 几何门控与 NNP 状态覆写（F2）

## 问题（Question）

在新基线上落地四规则几何门控：按路测开关组合决定是否向 Unity 覆写 NNP 显示状态，解决车端信号未接通时 SR 卡片不显示的路测障碍。

Blocked by: 01 路测控制模块移植（roadtest 包）；03 SR 落盘链重建（F1）（同方法 `sendSRData` 顺序编辑，先落盘后门控）

## EP32 配方（经验手册 §3，证据 `evidence/methods/SrUnityHelper.md`、`DrivingStatusHelper.md`）

- `sendSRData` 尾部（104→152 units）：读 `RoadTestReceiver.sPilotState/sLccBandOn/sNnpState/sNnpIconOn`，四规则任一成立发 `"2"` 否则 `"0"`：
  ① `nnpState==2`；② `pilotState==2 ∧ lccBandOn`；③ `nnpState==4 ∧ nnpIconOn`；④ `pilotState==3 ∧ lccBandOn ∧ nnpIconOn`。
- 新增 `sendNnpStateOverride(Ljava/lang/String;)V`（56 units）：构造 `CarAdasValue{mValue, mPropertyId=0x21400844, mTimestamp=now, mAreaId=0, mStatus=0}` → `CarMapData{action="ADAS_SIGNAL"}` → `MultiWindowDataManager.sendData2Unity("SR", …)`。
- 状态镜像：`DrivingStatusHelper.updateNnpState/updatePilotState` 各 +2 units，把车端状态写入 RoadTestReceiver 静态字段。

## 版本契约（不得照抄）

- propertyId `0x21400844`（车厂信号定义）；状态枚举 2/3/4 语义；`ADAS_SIGNAL` action；`sendData2Unity("SR",…)` 通道名；`CarAdasValue/CarMapData` 字段。

## 验收

- 四规则真值表逐分支静态走查；
- Unity 侧实际消费行为属 L2 未决——文档一律写"静态接线成立"，不得写"显示已生效"。

## 解决（2026-11-04，EP32 增强重建 V1.4.0）

四规则真值表与参照一致；sendNnpStateOverride 新增 F10 门控日志入口（ssLogGate）；propertyId/通道/枚举与配方一致。Unity 消费属 L2 未决，文档按"静态接线成立"表述。
