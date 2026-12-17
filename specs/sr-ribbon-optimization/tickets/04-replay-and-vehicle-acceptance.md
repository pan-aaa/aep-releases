---
wayfinder:grilling
Status: open
Claimed by:
Blocked by:
Title: 回放与实车验收门槛
---

## 问题（Question）

定义可重复的离线和实车验收：连续帧数量、弯道/直道/换道/单侧缺失/前车阻挡样本、几何指标、候选选择稳定性、长度突变、近端横向误差、系统日志落盘完整性，以及“请求已发送、Unity ack、屏幕实际绘制”的分层判据。

车 3 基线只有五条生成记录，且 `unity_ack=null`、`rendered=unknown`；这批数据只能证明输入和 64 点输出存在，不能签署视觉修复成功。
