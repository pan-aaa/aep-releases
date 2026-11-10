# 车模灯效研究与现有诊断对账

2026-11-08。主线已读专用「车模智驾蓝绿灯可行性」的[首轮结果](../parallel-20261107/broadcast-ui/model-adas-light-feasibility-20261108/RESULT.md)、[精确诊断建议](../parallel-20261107/broadcast-ui/model-adas-light-feasibility-20261108/MINIMAL-DIAGNOSTICS.md)和验证记录。研究已交付，功能与消费者缺证继续开放。

两EP32车模各六个FlowLight由转向和双闪共用，日行灯复用前两个；静态PPtr/材质绑定不证明运行实例是否克隆或内部优先级。优先研究独立附加灯，不实施整组改色；必须保留全部OEM灯效，尤其琥珀流水。颜色/状态/位置/常亮待设计。

| 建议 | 当前覆盖 | 剩余边界与本包决定 |
| --- | --- | --- |
| 原NNP/PILOT raw/normalized | 既有DrivingStatusHelper日志与NavCollector状态观察 | 复用，不另造映射日志；未知raw保留旧normalized的问题不能靠旧值解释成激活 |
| LISTEN_SIGNAL/逐ID注册结果 | 工单13列表长度/11属性membership、原manager/原注册布尔结果 | 仅LCA/AVM白名单；并非全部NNP/PILOT/转向/双闪。尚无可信请求/连接代次，不能把全局最近代次赋给旧回调 |
| 来源去重前质量 | 工单13通用CarService事件及helper入口已有property/area/status/raw timestamp/Integer | NNP/PILOT业务去重前来源及去重结果尚缺，当前不扩白名单或订阅；下一切片须精确核对业务宿主与代次传递 |
| SR门控/NNP override | 既有门控与override日志；本包记录原canSendData2Unity结果 | 不重复读取getter拼快照，不把override当真实智驾原值 |
| 后台对象桥 | 本包记录白名单ADAS_SIGNAL调度前后及$2.run调用前后 | SendObjToUnity可能因接口缺失直接返回；接口内部是否调用、对象突变与连接代次仍缺，当前返回始终unknown消费 |
| 模型生命周期/材质/动画消费者 | 静态资源绑定与声明 | 无可维护消费接缝，不发探针字段、不改SO；consumer_ack未取得，rendered未知，等待明确合法接口 |

本次V2.0.11只合入已逐方法实现并验证的工单13和采集阶段增量，不把更多诊断等同消费者证明。上表缺口保留为下一个独立最小切片，研究不阻塞本包。原F10系统诊断无独立开关；研究提出的可停/新卷预算未被偷偷当作已实现，后续如需新增交互应明确设计。
