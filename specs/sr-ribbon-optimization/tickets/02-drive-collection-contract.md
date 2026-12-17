---
wayfinder:task
Status: open
Claimed by:
Blocked by:
Title: D 挡环境采集合同
---

## 问题（Question）

确定只读 D 挡持续采集的合同：使用已核实的 `GEAR_SELECTION`/`CURRENT_GEAR` 属性还是其他来源；采集开关与 D 挡的关系；laneData、decisionInfo、dynamicSRData、staticSRData、挡位、时间和状态字段的白名单；本地轮转文件和系统循环日志的双写语义；断连、权限拒绝、D 挡未知、重复时间戳和存储失败的诊断终态。

已知事实：当前五条环境样本间隔约 1 秒，但原导出只保留五帧；同一批日志显示 `callbacks` 已超过 43,000、`throttled` 超过 41,000。说明回调存在，不等于有足够的可持久化回放数据。
