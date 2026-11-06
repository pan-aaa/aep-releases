# 首版采集字段、时序与分批质量方案

日期：2026-11-06。对应08的首版部分；完整导航线融合研究保持开放。当前结论是**已有SR输入与输出足以设计最小本地采集**，转向角、车速单位及真实导航路线不作为首版必需输入。建议预算见下一文档，尚不是用户确认参数或实车测得性能。

## 已核验的接缝

当前类、方法位置、SHA及最终DEX对账范围见 [基线证据](../evidence/collection-baseline.json)，下列路径相对 `HozonMultiWindow-app-enhance/target/decoded/`。

| 接缝 | 当前实际行为 | 对新增采集的影响 |
| --- | --- | --- |
| `smali_classes3/.../sr/util/SrUnityHelper$2.getData` | 先观测回调，再检查 `canSendData2Unity`；允许时把原struct引用提交executor | 入口回调和工作线程处理不是同一时刻；不得把此引用交给新增异步写线程。入口需复制白名单字段并记录到达时间 |
| `SrUnityHelper.sendSRData` | isInit和null检查后复用 `mEnvironmentData`，调用setEnvironmentData、sSrFrameTick，发送ENVIRONMENT_DATA后再计算/发送NNP覆写 | 输入、输出、发送返回分别记录；覆写不能从ENVIRONMENT_DATA发送返回倒推，输出对象会复用 |
| `EnvironmentData.setEnvironmentData` | 提取lane/dynamic/static/decisionInfo；源timestamp经Long.longValue直接复制 | 源timestamp单位、epoch、同步关系未知；部分缺省路径未在每帧清空全部缓存，采集必须记录本帧present和长度，不把残留值当新输入 |
| `EnvironmentData.makeDecisionPts` | 两层门控之一；未命中时输出三组64个0；生成路径纵向索引×步长，横向多项式未直接加C0 | 收集真实当前输出及gate原因；全零是现状，不能擅自解释为Unity的通用缺口协议 |
| `EnvironmentData.sSrFrameTick` | F1开关为true时经 `RoadTestLog.ssTick("sr_full_sample")` 采样，ssTick使用nanoTime、一秒门限 | 当前主dump约1Hz；旧“每20回调”已不适用。print*追加路径另计，不能用主dump频率承诺F1总吞吐 |
| `SrLogStore.append` | F1门控、同步锁/文件I/O；返回void，异常由内部诊断处理 | 不能复用该void返回作为新采集“成功落盘”，也不能为了新采集调用srlog_on |

车道走势描述车道几何；车辆预计路径需要车速、转角定义及车辆运动模型；导航引导路径还需要合法路线接口。`decisionInfo`只是协议中的局部坐标数组，**名称不能证明它等于导航规划轨迹**。

## 字段可用性与首版白名单

“静态可得”表示当前代码/结构存在，不等于每台车、每个场景都有有效值。首版只复制列明字段，禁止整个struct/CarMapData/任意CarPropertyValue的无差别序列化。

| 字段组 | 来源/权限与当前事实 | 单位、时间、缺失行为 | 首版决定 |
| --- | --- | --- | --- |
| 会话/记录身份 | 新增schema_version、随机session_id、递增sample_seq及控制generation；只用于本进程采集 | session不使用VIN、设备号或账号；重启换session，sequence不跨重启延续 | 必需；每条带版本、应用构建标识 |
| 接收与处理时间 | 新增回调到达、worker开始、快照完成、排队、写入完成的单调时间；另附墙钟毫秒 | 原源timestamp原值单独保留，domain/unit均unknown；不得相减求端到端延迟 | 必需；本地排队/写耗时可算，传感器延迟不可算 |
| SR源timestamp | `IDT_ADAS_Dataproperties_Struct.timestamp:Long` → EnvironmentData.timestamp | 代码无单位说明；null、重复、回退各标记。SRFULL里的ts取currentTimeMillis，是写日志时的墙钟，不能替代源时间 | 必需质量元数据；未知不伪装epoch毫秒 |
| lane原始数组 | laneData.data；state/color/type/id、C0—C3、laneWidth/lineWidth、start/end XY | boxed字段可能缺失；输入数组各自长度与present单列，物理单位和坐标原点待07 | 核心输入；保留原值、非有限/缺项掩码；不改系数 |
| dynamic局部目标 | dynamicSRData.data：帧内id、type、localPose XYZ、obSize、heading、isHighlight | id只表示传感对象；不得拼接位置/长期身份；坐标和角度单位待07 | 辅助输入，受条数/字节上限；记录原数量和截断，不承诺全场景完整 |
| static局部目标 | staticSRData.data：id/type/localPose XYZ | 无数据、空数组和被截断分开；不伪造障碍 | 辅助输入；同上 |
| decisionInfo | decisionInfo.data的局部XYZ及原数量 | 当前生成可复用其缓存；新增采集应从当前输入复制，不能把sDi*缓存当本帧原始数据 | 辅助输入；含义unknown，不命名为已验证导航路线 |
| 当前输出 | setEnvironmentData结束后的n_x/n_y/n_z，点数、有限值数、gate与生成结果 | 当前常见64点不等于协议永远64；坐标单位/原点未知。C0日志与实际产点分开 | 必需输出；实际数组、来源及截断标志，不做输出修复 |
| 几何诊断 | 当前bC0—bC3、laneC0、sobHit、sobXE/ZE、avoidZE、gridLo/Hi、diN | 多为static缓存，非原子；只能注明observed阶段，不能断言来自同一传感帧 | 可选；核心输入/输出预算优先 |
| NNP/PILOT | `DrivingStatusHelper.updateNnpState/updatePilotState`的raw/normalized及其观测时间 | 保持normalized active=2、paused=3。现有F10缓存观测不是车辆真值证明；状态之间异步 | 必需上下文；每项标source、observed_at、age或unknown |
| 显示选项/覆写 | RoadTestReceiver的nnpIcon/lcc/adas/naming及sendNnpStateOverride实参 | 第二按钮是暂停态色带；未找到独立“模拟NNP”开关键，不能把nnpIcon当模拟。覆写是Unity显示消息，非车辆状态 | 必需；真实观察、显示选项、发送覆写分字段，模拟状态无来源时unknown |
| SR发送门控 | initialized、paused、current_sr、callback/worker计数、ENVIRONMENT_DATA发送阶段 | 发送returned不等于Unity消费；mEnvironmentData复用，不附假ACK | 必需；unity_ack=none、rendered=unknown |
| 车速 | `CarServiceConnection.getCarSpeed` → CarServiceHelper → `getFloatProperty(0x2160064d,-1)`；helper未就绪返回-1；另有已注册监听回调 | getter不携带timestamp/status，且不是标准PERF_VEHICLE_SPEED ID；单位未知，不能自动换算km/h或m/s | 可选；优先观察现有CarPropertyValue回调中的该ID，记录status/源timestamp和本地到达时刻；不新增轮询或订阅权限 |
| 车速回调位置 | `IntelligenceDrivingManager$4.onChangeEvent`存在值去重与间隔过滤；`LeftCardWarnViewHelper.onChangeEvent`在SR门控后还会比较speedValue | 只在过滤后采样会把恒速当断流；选用现有回调入口、在去重前仅复制允许ID，服务恢复重新失效旧缓存 | 记录接入方案；不把当前getter或初始0当“停车确认”，无有效事件就unknown |
| 转向角 | SDK常量PERF_STEERING_ANGLE=0x11600209、HZ_STEERING_ANGLE_STATUS=0x2160087b、HZ_STEER_ANGLE_SPD=0x21601820 | 全解码树符号与应用包内ID搜索未找到对应业务读取；常量不证明权限/车端支持，更不证明角度/曲率含义 | 首版缺项；不新增读取，不作曲率输入 |
| 导航状态 | MainActivity浮卡/小卡显示组合 → `SrUnityHelper.setTbtStatus` → TBT_STATUS的"1"/"0" | 这是UI显示状态，非路线激活或导航进度；时间仅能记本地观察 | 可选字段`tbt_ui_visible`；真实路线、经纬度、道路名、目的地都不采 |
| 采集健康 | enabled意愿、状态/原因、最近有效采样与写入时间、队列/丢弃/失败/低空间、受管字节数 | 不从F10无异常推导新采集健康；持久化结果独立记录 | 必需；小而有界，不以健康心跳刷新“有效数据”时间 |

源struct只包含timestamp及四组SR数据，代码结构见证据中的 `smali/ap_datatype_package/datatypes/ics/IDT_ADAS_Dataproperties_Struct.smali`。没有在此首版白名单加入精确位置或路线；后续若确需它们另行确认。

## 复用现有日志的限度

F10继续提供状态变化、门控和发送诊断；F1已有SR结构化片段及实际落盘证据。复用指分析既有材料，不自动打开F1，也不修改它的目录、容量或保留规则。

E4仅有截取的1,500 B首样本及文件大小增长。可确认文件存在、格式与部分字段可读；不能从截断样本给出完整帧大小分布、非空车道覆盖、丢包率或长期写入速率。F1一帧可拆多行，现有时间与static缓存也不是严格同帧。新增采集需要独立写入回执及会话序号，不能直接把F1目录增长映射为“进行中”。

## 输入—输出—画面的时间关联

1. 到达回调时分配本会话序号，复制预算内的当前输入；保存复制前后单调时间、原数量和缺失标记。上游是否复用/并发修改源struct未明，必须保留 `input_atomic=false`，不靠引用相同认定快照完整。
2. 用明确的内部token把该采样与宿主worker处理关联；如果不改lambda桥就无法跨队列可靠关联，应记 `association=unknown`，不得按“最近一帧”强配。桥接改动要逐方法审查、保留原executor调度语义。
3. 在宿主原有转换结束后复制输出，分别记录生成完成、ENVIRONMENT_DATA发送返回及NNP覆写值/返回。不要给宿主原有异常新增吞掉逻辑；采集自身异常不得向宿主传播。
4. 采集写线程只持有有界不可变副本；每个字段保留自己的观测时间。跨线程状态不宣称同帧，缓存年龄未知就写unknown。
5. 使用本地单调时间判断新鲜度、排队和写入耗时；墙钟只供对齐人工记录。源时钟单位未确认时不做换算。时间回退/设备休眠/会话切换必须形成可辨边界。
6. 获准画面取证时独立记录视频/截图时钟与session区间、静止可识别事件和对齐误差；不自动录屏、不保存定位，也不把发送返回当消费ACK。

采集健康的“有效”只指本轮schema合法、来自近期回调、字段状态明确且输出关联满足本版要求；不代表几何正确或传感器绝对新鲜。重复源timestamp、缺失required字段、非有限核心输出、未知配对的记录可以用于诊断，但不得更新最近有效写入时间。源时间长期不变或缺失时先显示等待/数据质量不足，短样本阶段再确认该源时钟契约，不能强行把收到重复缓存当新数据。

## 分批质量门槛

| 阶段 | 所需证据 | 未满足时的处理 |
| --- | --- | --- |
| 首版实现前 | 当前字段来源明确；09预算/四态/临时位置方案确定；新增桥接可保留算法与LCC | 先解决必需契约，转角/路线等可选缺项不拦首版 |
| 最终APK/AEP | 独立采集类生成闭包、接线和宿主方法差异；原五日志类、状态修复及原厂SO完整；唯一发行检查 | 不用源码正确代替成品包含；未获构建范围时保持未执行 |
| 驻车短样本 | 用户明确授权后：首次关、开启等待、真实有效采样及文件回读、主动关闭、原意愿保持；四态原因一致 | 尚无本轮数据，不预填通过。不能以心跳增长代替采样成功 |
| 首次自然用车 | 已通过短样本；仅自然出现的直道/弯道、无车道、SR隐藏/恢复、NNP/PILOT状态及中断 | 驾驶中不要求点击；缺场景列未覆盖，不制造ADAS状态 |
| 每批回收 | 按session看缺失率、重复源时间、关联成功率、截断/丢弃、实际记录字节分布、存储错误与画面对齐误差 | 先报告实测分布再定算法/性能阈值；容量上限是硬约束，性能阈值不凭空给“通过” |
| 算法候选 | 07坐标/有效长度/缺口契约，12真实LCC效果和共存矩阵，代表输入与输出/画面 | 才比较车道、车辆路径、导航路径候选；不预先承诺融合更好 |

可做的首版工作和长期工作已分开：08首版调查有产物，08总体继续open；09预算与临时入口落定后可交接实现，不需要等待08长期研究整体关闭。
