---
tags: [wayfinder:task]
Status: open
Claimed by: 主线（V2.0.11最终包已验并接收，车端事件/消费者待验）
---
# 排查转弯侧视、盲区告警与车模提示的执行链

Blocked by: 无（用户自然场景反馈，优先调查）

## 问题

2026-11-07 用户反馈转弯时没有盲区提示，确认侧视画面、盲区声光告警和桌面车模周边提示三类均需调查，并要求核实分支是否可正常执行。

## 调查与产出

先核对现有实现、真实触发条件及 OEM/已确认上车版本/候选最终 APK 差异。分别追踪全景窗口协作、LCA 属性订阅与切卡、环境数据与 Unity 消费。禁止把 SDK 常量存在、包构建通过或发送返回当作运行/画面通过。

## 当前结果

见[静态报告](../research/14-turn-blindspot-paths.md)及[四包比较](../evidence/turn-alert-20261107/comparison.json)：26 类、当前 387 方法完成对账；LCA 分支条件可达，实时切卡受 Unity 暂停/SR 门控及故障卡优先条件影响，门槛来自原厂。V2.0.7 在此范围与 V2.0.6 一致。旧 `.work/ref-decoded` 并非纯 OEM，报告改以原 APK 重新提取的代码为证。

2026-11-08已将同范围补核到实际装车V2.0.8成品及冻结V2.0.9 target：26类387方法相对V2.0.6归一化一致，见[新对账](../evidence/turn-alert-20261108/comparison.json)。当前装车身份已明确，转弯时的订阅/事件/门控与最终画面声音仍未取得，保持open。

## 诊断实现进展

2026-11-08最新终态：V2.0.11完整离线发行及主线接收通过，构建/最终核验/入口/前后冻结均0，最终92功能类及三DEX通过。见[成品说明](../../../HozonMultiWindow-app-enhance/docs/diagnostics-v211-package.md)和[接收收据](../evidence/diagnostics-v211-release.json)。下列待出包为历史；尚未安装、取得自然事件或证明盲区功能修复，保持open。

2026-11-08最新：源码提交287ca0c、冻结提交7033e17，14578输入冻结检查通过；正按[唯一发行交接](../../../HozonMultiWindow-app-enhance/patches/diagnostics-next-20261108/BUILD-HANDOFF.md)交原builder。日志如何判断每段实际执行见[读取说明](../../../HozonMultiWindow-app-enhance/docs/turn-diagnostics-reading.md)。下列候选未合入描述为先前阶段，最终包和实车未据此计通过。

2026-11-08后续统一集成：上述候选已按新[诊断增量范围](../../../HozonMultiWindow-app-enhance/patches/diagnostics-next-20261108/PLAN.md)与采集worker诊断合入唯一生产工程，92功能类统一生成，组合106类674方法真实ABI/隔离汇编0错误0未解析。V2.0.11最终APK/AEP发行和实车尚未执行；原V2.0.10成品/冻结证据保持，工单仍open。

2026-11-08新增[被动诊断候选交付](../../../HozonMultiWindow-app-enhance/patches/turn-diagnostics-20261108/RESULT.md)：11相关属性、40阶段，九宿主16方法及独立TurnDiagnostics有界后台队列。Java/D8、真实ABI、隔离汇编与完整回读通过；原分支移除新增观察后可逐方法还原。异步切卡身份为unknown，桥返回不等于渲染。首轮DEX字节往返失败及精确类型列表重排解释保留。生产/已发V2.0.10保持，本候选未合入或装车，工单仍open。

## 关闭条件

取得实际装车基线、自然场景事件及相关消费者证据，将现象定位至具体边界；如需修复，先确立契约与最小改动，再做现有静态门禁、最终包核验及获准驻车检查。声音和侧视自动拉起不可由桌面 LCA 切卡的结论代替。当前根因、实车执行、画面和声音仍未验证，保持 open。

2026-11-09 V213已上车，包含既有转弯诊断与生命周期增量。当前回收的只读运行窗口没有完成自然转弯/声音/画面的对应验收，不能沿用旧“未装诊断包”作为当前状态，也不能据上车宣称盲区修复。工单保持open。
