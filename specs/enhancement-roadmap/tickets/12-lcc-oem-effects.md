---
tags: [wayfinder:task]
Status: open
Claimed by: coordinator（可达链路调查已完成，共存消费者契约不足）
---
# 追踪LCC原厂蓝色车道线与车身光圈及NNP色带共存

Blocked by: 01 确认本会话范围与采集交互边界

## 问题
用户新增长期观察：真实LCC开启且不模拟NNP时，两侧白色车道线变蓝高亮与车身蓝色光圈如何实现？NNP色带是否屏蔽原效果，能否互不干扰？

## 调查与产出

2026-11-09新增[空线、ACC及owner/renderer门控归因](../research/20-unity-empty-boundary-receipt.md)已接收。重复Off可提前返回，Hide关闭owner而不显式清renderer缓冲；静态行为不能等同旧线画面。继续NNP/PILOT共享回调的属性注册路由与注销链，不改SO，不据报告关闭共存工单。
从当前原厂基线和增强最终DEX逐层追踪LCC状态/门控、SR字段、序列化发送、Unity消费者及材质/显隐参数；分别找车道线高亮与车身光圈，不因同为蓝色认定同一开关。区分原车LCC、NNP真状态、模拟NNP与自定义显示选项。查增强是否覆盖共享字段、提前返回、互斥显隐或复用缓存；现阶段没有证据能确认屏蔽，记录假设而非结论。
建立LCC开关、NNP真实状态及模拟关闭条件下的生成—发送—消费—画面矩阵，结合退出、切换、无车道线和数据过期行为。动态场景仅自然安全出现且另有授权，禁止伪造车辆信号；行驶中不交互。

## 决策验收
说明两种原厂效果各自实现链、共享/独立资源与冲突证据，给出可共存、需隔离、契约不足的结论和最小方案。原厂SO保持，不先承诺native补丁。长期观察而非本轮立即实现；任何共存修改不得影响真实ADAS控制，不以两分钟稳定代替视觉验收。

## 2026-11-07 调查终态与历史

2026-11-08新增：SP_Pilot/SP_NNP与ADAS.PILOT已按程序集、token和ELF地址区分，ResetPilotLane到RemoveColor的直接调用有原始字节证据，见[主线接收](../research/16-unity-method-binding-receipt.md)。虚调用目标、材质恢复及颜色仲裁未证，不能据此宣布共存实现；继续定点追踪接收合同，工单保持open。

最新状态：恢复后完整LCC调查与共存矩阵已交付，[正式集成](../research/11-geometry-lcc-integration.md)采纳原NNP过滤/0或2替代与依赖Unity订阅的PILOT链。蓝线/光圈/色带的消费优先级和画面仍未知，结论契约不足，工单open；没有共存或native修复。

V2.0.6采集包与G05最小防护已通过完整构建及独立最终核验，见[最新包说明](../../../HozonMultiWindow-app-enhance/docs/collection-v206-package.md)；这不覆盖本工单尚缺的实际状态/Unity消费/画面。

### 12:35中断时的历史记录

下述材料记录恢复前状态，当前调查已交付，消费者与画面仍缺证。

已有OEM/增强发送差异、Unity符号与门控枚举阶段材料；独立线在12:35左右被平台安全系统拦截，没有最终RESULT和完整LCC消费者/蓝线/光圈终审。主线仅保存[阶段状态](../research/09-interrupted-static-status.md)和摘要，不补跑该调查，不认定共存或屏蔽结论，工单保持open。

本轮保留原厂SO与LCC/NNP显示规则；采集只提供状态/车道/输出的部分观察，valid和发送返回不能当Unity消费或画面证据。没有新增装车、实际采集、自然场景回读或车辆动作。

2026-11-09主线接收[NNP属性路由证据](../evidence/unity-nnp-route-20261109-receipt.json)：163项交付及前轮165项封存重新核对，原worker11300静态检查记录通过，只读audit退出0。0x21400844从Java后台桥、object proxy、队列/LateUpdate到SR模块属性监听、NNP随后Pilot处理的条件路由已闭合；实际接口安装、场景对象选择、注册成功、消息消费和像素仍未观测。该路由不提供清线协议、物理坐标单位或几何失效策略，未改SO/算法，工单保持open。
