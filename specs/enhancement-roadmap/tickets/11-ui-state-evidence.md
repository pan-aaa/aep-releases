---
tags: [wayfinder:task]
Status: open
Claimed by: parallel-20261107/geometry-lcc（只写独立报告，coordinator集成）
---
# 确定状态显示与Unity消费的证据覆盖

Blocked by: 01 确认本会话范围与采集交互边界

## 问题
哪些UI与状态场景已有证据，哪些需要长期自然观察，而非由按钮正常推导全通过？

## 调查与产出
按当前最终代码和产品约定整理raw到normalized、NNP激活/暂停/退出、LCC选项交叉、四命名NNP/NCA/NOA/MMP、ADAS常显、页面往返、关闭恢复及旧色带残留的真值与证据矩阵；暂停态normalized=3成果保持，不照抄历史raw=4。用户按钮正常是已有证据，但不自动覆盖全部组合。
区分生成、序列化、发送返回、Unity消费与画面；当前returned不等于消费确认，unity_ack=none/rendered=unknown边界保留。没有回执可用时间关联画面说明局限，不假称原子快照。新设备操作与进程重启须明确授权，不注入车辆ADAS状态。

## 决策验收
每场景标通过/不通过/未验证/阻塞/不适用并附依据，未出现状态记未覆盖。不重复整轮装车，不宣称全车型长期稳定。与LCC共存调查共享证据但不互代。
