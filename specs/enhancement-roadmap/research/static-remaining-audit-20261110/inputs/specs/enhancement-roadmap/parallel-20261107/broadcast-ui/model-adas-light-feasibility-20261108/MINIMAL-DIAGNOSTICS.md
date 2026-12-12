# 下一包最小诊断建议（未实现）

日期：2026-11-08。仅供主线统一审查/集成；不要求为本研究另出V210，不授权设备操作。目标是补齐证据断点，不改原厂逻辑、信号、灯色、动画或显隐门控。实际原始挂点见本目录METHOD-ANCHORS.json。

## 先复用，再补缺

已存在：DrivingStatusHelper的raw/normalized RoadTestLog记录、NavCollector四状态值和本地时间、SrUnityHelper门控/override/ENV发送观察。先与主线下一包的几何/LCC/工单13诊断对账；同一事件和同一字段只留一份，不为小灯新建常驻采集开关或第二条无限日志链。

NavCollector的observeState只在用户已启用、就绪且非保存待定时接受；它不自行写盘/启动。业务入口在raw/normalized前有值去重，所以“没有新normalized记录”不能单独当作信号过期。这些限制应进入导出说明。

## 精确最小挂点

| 事件 | 候选挂点 | 需要新增/复用的最小字段 | 观测边界 |
| --- | --- | --- | --- |
| `listen_ids` | SrUnityHelper.handleUnityReceiveMessage已解析LISTEN_SIGNAL后，setAdasIds原调用前 | 连接代次、接收序号、本地elapsed时间、列表长度/摘要、白名单ID membership、截断计数；列表变化才落详细记录 | 不修改列表，不补订阅，列表不含某ID不等于车型不支持 |
| `register_result` | CarServiceHelper.registADASListener原每次registerCallback紧后 | 请求代次、ID、原布尔返回、managerPresent、原失败类型/原返回路径 | 正确接住原返回值只供诊断，不据结果改变重试/门控；异常仍按原路径处理 |
| `source_event` | IntelligenceDrivingManager$4.onChangeEvent在map检查后、去重前；SR通用入口共享同一诊断接缝 | eventId、origin=car_property、propertyId/areaId/status、Integer raw/type、sourceTimestamp原值、sourceTimeUnit=unknown、本地elapsed、连接代次、sameValue/去重结果 | 只记原事件；未核实area/enum不转译左右/激活；明确不是nnp_override |
| `state_mapping` | DrivingStatusHelper.updateNnpState/updatePilotState的现有观察点 | 复用raw/normalized；补eventId、knownRaw、mappedChanged、原输入status的关联，独立N/P更新时间 | 未知raw归为unknown，不因缓存仍是2就记录active；诊断不修改原映射 |
| `gate_outcome` | LeftCardWarnViewHelper.sendCanSignalToUnity缓存/原canSendData2Unity判断之后 | eventId、cached/queued/blocked、原pause与SR读取快照、实际分支拒绝原因、cacheReplay/原事件age（时钟域已知时） | 只观察原分支结果，不额外重读门控拼出虚假一致值，不改原短路求值 |
| `bridge_enqueue/dequeue/interface` | MultiWindowDataManager.sendData2Unity→$2.run→com.hozonauto.unitymessage.AndroidToUnity.SendObjToUnity | 只对白名单SR/ADAS_SIGNAL；eventId、本地阶段时间、origin、五元组摘要、接口present、分支是否实际调用/returned、mutationMismatch | 不记录整个CarMapData/ENV；队列和dequeue分别快照白名单字段，不改原业务引用/投递顺序；void返回不是ACK |
| `connection/lifecycle` | 原CarService连接/断连和SR pause/type/销毁回调 | generation、本地时间、连接/暂停/SR页/初始化状态、缓存失效标记、drop counters | 无新增动作、刷新或重连；分别保存N/P健康，不用应用进程存活代替信号健康 |

白名单以已确认NNP/PILOT两ID为必要项；转向/双闪只在实际LISTEN_SIGNAL或既有事件中确认后纳入。SDK候选有`0x2640052d`、`0x21400590`等，不新增注册或读写去“试出”含义。`nnp_override`用单独origin，只复用其现有诊断，不进入真实状态统计。

挂点签名、实际所属DEX和方法内容必须在主线集成时再核对，尤其共用桥：生成Java仍走唯一生成/宿主逐方法接线/最终DEX核验链。此表不是可直接机械粘贴的smali补丁。

## 记录资源预算（拟议上限，待主线与既有writer对账）

- 本地、显式可停，可由现有授权导出动作导出；不自动上传，不记录VIN、账号、token、路线、坐标、完整ENV或截图。
- 优先用既有有界writer。若已有writer无法共享预算，独立诊断建议为2卷×2,000,000字节、单条最多1024字节、队列128条；只有本次新命名卷受管，不删除旧日志。**这些是提案，不是已部署能力。** 使用既有writer时登记它的实际总预算，不再声称增加的4MB也属于原预算。
- 注册/连接/列表变化、映射变化、门控变化、桥失败作为事件记录；同一状态重复聚合，每秒最多一条汇总；详细阶段记录全局最多20条/秒且仍受队列/卷限制。上限不是保证每次转向边沿均被记录。
- 超限不阻塞回调/渲染/CarService线程；只丢诊断记录并按reason累加`rate_limited/queue_full/oversize/io_error`。汇总包含received/kept/filtered/dropped和first/last时间；采样、队列或I/O丢失时不能把缺日志当作没执行。
- 诊断异常隔离在新helper边界；不给原业务异常吞掉或改成功返回。I/O异步、短时间锁，不额外调用车辆getter、灯控或UI动作。保存失败/低空间显示和停止行为沿用已有契约，由主线静态检查与发行链验证。

## Unity侧必须另补的证据

Java诊断到接口最多只证明“调用事实”。以下字段仅在已有合法consumer hook或可维护Unity源码入口得到确认后设计；本轮不实现native hook、不猜JNI/IL2CPP偏移，也不发探针命令：

1. 实际加载bundle/模型实例generation；场景/节点路径、renderer及材质实例身份、是否共享/克隆、原FlowLight所有者。序列化pathId不可当运行时instanceId。
2. 消费到哪一个原始属性/eventId、调用哪个实际方法、是否接受/拒绝、最后应用时间；禁止把Android returned转写为consumer_ack。
3. 转向、双闪、DRL、Position、Warning等请求在FlowLight内部的优先级、同时请求时当前owner，颜色/进度/反向的最终写入来源，Tween/动画取消与恢复。没有方法体或runtime记录时继续unknown。
4. 若将来增加独立节点，记录它的创建/绑定/材质/遮挡、场景失效与释放；保证它不会写原六FlowLight、原renderer材质或原动画。具体蓝绿值、映射及节奏仍是待确认设计。

导出默认保留`consumer_ack=null`、`rendered=unknown`。消费者合并成功即使可记录apply返回，也仍不能证明最终像素；实际画面需同包、同场景、时间关联的独立观察。蓝线、光圈、色带、小灯、原流水分别记账。

## 后续自然观察矩阵（未执行）

| 自然出现的情形 | 要关联的事实 | 通过边界 |
| --- | --- | --- |
| 可信状态进入/暂停/退出 | 原raw+status/代次→映射→发送→消费→同时间画面 | 没有consumer或画面时只闭环到实际达到的层 |
| 转向开始、持续、结束，与状态重合 | 原流水颜色/方向/节奏及新增提示让位 | 不以静止截图证明流水节奏；未出现记未覆盖 |
| 双闪与状态重合 | 两侧原灯同步、控制所有者、退出恢复 | 不拿单侧转向代替双闪验证 |
| DRL/位置/制动/雾灯等原厂效果 | 原始灯效行为、共享材质/实例写入 | 不把本轮只追FlowLight误写成全部OEM灯效通过 |
| 页面隐藏/返回、模型重建、断连恢复 | generation失效、未知/缓存、新输入和绑定恢复 | 不保留可能误导的新灯；不更改原厂行为 |

本片不安排驾驶中操作、制造ADAS/告警状态、车辆控制、广播试探或故障注入。由主线在已有授权、安全条件和自然发生场景中选择取证；缺场景可以继续保留未验证，不影响本次研究交付。
