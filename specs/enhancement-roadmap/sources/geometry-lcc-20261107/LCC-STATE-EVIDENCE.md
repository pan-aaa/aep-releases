# 工单12：LCC蓝线、本车光圈与NNP色带

固定基线：V2.0.4 `multiwindow-05.33.33-20261107-111940565`，APK SHA-256 `7e239ecc32fc8160b6706aa97d9baaee0a3c46747baa964237aedc4eeb45bc2b`。本线已绑定捕获源码与最终DEX；V2.0.5图标修订另列漂移，不参与下述通过结论。源码/方法真实行号与摘要见 [证据索引](E:/muwindown/specs/enhancement-roadmap/parallel-20261107/geometry-lcc/EVIDENCE-INDEX.md)，OEM对比见 [来源判断](E:/muwindown/specs/enhancement-roadmap/parallel-20261107/geometry-lcc/ORIGINAL-CURRENT.md)。

当前结论是**契约不足**：已证实增强重建n_xyz，并过滤原始NNP显示信号、按G另发0/2；未证实这会屏蔽原厂蓝色车道线或本车光圈，也未证实三者互不干扰。两项原厂视觉的消费者、显隐条件、材质和资源实例尚未定位，不能因均为蓝色就认定同开关或独立开关。

## 状态来源与含义

| 层 | 固定证据 | 能证明和不能证明的事项 |
| --- | --- | --- |
| 车辆property | HzVehiclePropertyIds：`0x21400844 HZ_NNP_STATE`；`0x214008f4 HZ_PILOT_SYSTEM_STATE` | 属性标识已确认；实际车辆自然状态含义还需按车端信号语义关联，显示选项L不能替代真实LCC激活。 |
| DrivingStatusHelper | updateNnpState 663–764；updatePilotState 766–868；IntelligenceDrivingManager.operationInfo与receiveSignal对应分发，$4去重并交executor/IntelliRunnable | NNP raw0→0、1→1、2/3→2、4→3、5→4、6→0；PILOT raw0/4→0、1→1、2→2、3→3、5→4；未知raw保留旧normalized。映射与OEM分支一致，增强加观察及静态镜像。 |
| Android状态 | RoadTestReceiver.sPilotState/sNnpState镜像normalized；raw和normalized各自有RoadTestLog/NavCollector观察 | 暂停为normalized=3；不能把raw NNP4写成normalized4。缓存分别更新、无原子快照/统一帧号，未知raw可能导致旧normalized继续存在。 |
| 自定义显示 | L=`sLccBandOn`；I=`sNnpIconOn` | L参与PILOT状态的色带门控；I参与暂停显示门控。I不是“独立模拟NNP关闭”证据。当前调查未定位到有独立来源与消费者合同的模拟NNP总开关，来源unknown。 |
| 四命名/ADAS常显 | sNamingMode→Android图标资源；sAdasAlwaysOn→ssRefreshAdasIcons→IntelligenceDrivingManager.mapFullScreenOperation/SystemUI显示 | 不能由Android图标或容器显示推定Unity蓝线/光圈开关。notifyCarLogoStatus在当前与真正OEM原包均为空方法。 |

## 两条消息和实际发送边界

```mermaid
flowchart LR
    A[SR回调] --> B[SR页面且Unity未暂停]
    B --> C[worker: setEnvironmentData]
    C --> D[makeDecisionPts按G重建64点]
    D --> E[ENVIRONMENT_DATA对象]
    E --> F[排队ENV原对象引用]
    F --> H[后台SendObjToUnity接口]
    G[再次读取P N L I] --> J[ADAS_SIGNAL NNP=0或2]
    F --> G
    J --> K[排队ADAS新对象]
    K --> H
    H --> U[Unity消费与画面未知]
```

图中的顺序是Java调用/排队关系；没有证明后台完成、跨任务执行顺序或逐帧消费。

1. `SrUnityHelper$2.getData`（51–92）观察回调与canSendData2Unity；后者（766–795）仅要求`!mIsUnityPaused && mCurrSrStatus`，没有NNP激活要求。许可成功时包装原Runnable交executor。`sendSRData`再检查isInit与frame非null，失败分别早退。
2. `sendSRData`（1550–1752）复用mEnvironmentData，执行set→captureOutput→F1/可选日志，复用mSrData/action=ENVIRONMENT_DATA/envData引用，再调用`sendData2Unity("SR", mSrData)`，随后标sendReturned。之后独立重读P/N/L/I，依同样G调用sendNnpStateOverride("2"或"0")并记录overrideReturned。**生成门控与覆写逻辑相同，但读取时间不同，未原子绑定**。
3. `sendNnpStateOverride`（571–641）检查isInit和value非null，新建CarAdasValue/CarMapData，action=ADAS_SIGNAL，property=0x21400844，mValue为字符串0或2；timestamp用本地wallclock，area/status为0，送同一桥。它没有调用车辆property写入接口，是显示侧消息。overrideReturned观察的是调用返回；若期间isInit变false而方法早退，也不能单凭该字段证明排队成功。
4. `sendCarPropertyValue`（1282–1479）初始化检查后显式过滤原始NNP 0x21400844。没有对PILOT 0x214008f4的同类明确过滤；EP32一般分支以原value.toString并保留property/timestamp/area/status建立ADAS_SIGNAL。carPort float[]另走sobs_data。
5. `MultiWindowDataManager.sendData2Unity`（581–646）先Gson.toJson对象，允许特殊浮点数；这个String仅用于日志分支，随后$2保存并排队的是**原data对象引用**。$2.run才调用AndroidToUnity.SendObjToUnity。send_returned只能证明排队方法返回，不能证明后台run、接口调用、消费、渲染。Gson预先得到String不构成后续载荷的不可变快照。
6. `AndroidToUnity.SendObjToUnity`（42–79）source/data为null或sendObjectToUnity尚未初始化仅warning返回；否则调用SendObjectToUnity.SendMsgToUnity。Java全树定点搜索未找到InitInterface调用者或接口实现，可能来自Unity/JNI边界；这里停止于**实现未知**，不宣布功能缺失。
7. UnityToAndroid→UnityHelper$1→MainActivity.OnReceiveMessage→MultiWindowDataManager.sendData2Client→SR分发，已定位LOADING_STATE/SHOW_STATE等。没有发现与每帧ENVIRONMENT_DATA或ADAS_SIGNAL逐一对应的ACK；Unity初始化就绪不能替代某帧被消费的证据。

原包比较确认：mEnvironmentData/mSrData复用以及后台保存原引用来自既有发送链；增强新增几何重建、NNP过滤和覆写。复用可能在worker重叠或后台晚读时混合帧，现有采集能保守标重叠，不能保证最终消费者载荷就是captureOutput时的数组。没有本线运行证据证明该风险实际触发。

## PILOT原始信号如何到达共享桥

`handleUnityReceiveMessage`（797–1069）处理LISTEN_SIGNAL，读取Unity实际请求的property ID列表，交LeftCardWarnViewHelper.setAdasIds。setAdasIds（860–886）建立mSrAdasPropIdMap并通过现有CarService注册；`onChangeEvent`（545起）进入sendCanSignalToUnity（215–374）。后者要求property在Unity请求的map中，先缓存CarPropertyValue，再检查canSendData2Unity，经LooperUnityThread排队。LooperUnityThread.sendMessage在线程未start时早退；其$1.run取消息后调用sendCarPropertyValue，再走ADAS_SIGNAL桥。

因此PILOT有可达的**条件性转发链**；尚未捕获当前Unity的LISTEN_SIGNAL列表，不能仅凭SDK常量存在就宣布PILOT已在该设备订阅或已实际转发。LeftCardWarnViewHelper.reSendSRLastCan2Unity（694起）可在页面/暂停恢复时重发缓存，未见按age过期处理。SrUnityHelper.setCurrSrStatus（1808起）及setUnityPaused（1977起）恢复后在gate允许时调用该重发；这不等于已见最新车辆真值。

## 三种视觉分别追踪

| 对象 | 已证实的Java端输入/改动 | Unity侧有限线索 | 消费与画面结论 |
| --- | --- | --- | --- |
| 两侧车道线由白变蓝 | SR laneState/laneColor/laneType/C0–C3等数组随ENVIRONMENT_DATA对象进入桥；真实PILOT可走上述条件链。增强make重建n_xyz，没有在该方法改写laneColor | metadata含Display_Pilot、SP_Pilot、ProcessPilotState、Pilot_OnLaneLine、UpdateLanes、LaneDataValid等符号 | 具体哪项信号/组合触发、laneColor枚举、显隐优先级、材质/节点均未知；未证实蓝线使用PILOT单一开关。 |
| 本车蓝色光圈 | 同一SR/ADAS_SIGNAL共享桥可能承载相关状态；notifyCarLogoStatus两端为空，不能据名当本车光圈入口 | Pilot_CircleColor、Pilot_Circle、pilot_Particle等名字可定点追踪 | 未绑定到本车实例/实际材质、方法体或状态条件；不能把通用haloMat或颜色名直接认作本车效果。与蓝线是否独立未知。 |
| 增强NNP色带 | makeDecisionPts重建64点；原始NNP过滤，G决定另发NNP=0/2；decisionInfo最后被重建结果覆盖 | ProcessNNPState、ProcessNNP_State、Display_NNP、NNP_DecisionLine、NNP_NavLine_Red/Blue、m_NNPState等名字 | Java发送事实已证实；具体资源、颜色、分段、与PILOT蓝线/光圈互斥规则未知。未确认已屏蔽，也未确认可共存。 |

有限符号发现绑定当前APK的`assets/bin/Data/Managed/Metadata/global-metadata.dat`，SHA-256 `70ad57c18909ae35e66314e1ca3ed80a1404c227d7d2f228151f5bacd8bfb1b6`，header版本27。`UNITY-SYMBOLS.json`保留名字及偏移，例如ProcessPilotState775662、ProcessNNPState775680、Pilot_CircleColor811062、NNP_DecisionLine811113。**字符串命中不是方法体、类型归属、资源实例或显隐证据**，本轮未继续无关native漫游。

本线实际逐字节核对156个Unity数据/运行库载荷条目，当前包与OEM原包相同（含libil2cpp/libunity）。这限定了本轮未改这些载荷，不能推导新增Java信号不影响原消费者，也不能用SO相同证明视觉共存。

## 门控矩阵

下面以固定源码的同一次假想状态快照推导G；L/I列顺序固定为00、01、10、11。O表示normalized 0/1/4。数值1代表G=true并选择override2，0代表G=false并选择override0。它不是单元测试、信号注入或设备场景验收；实际两个读取点可能不同。100个组合的完整静态推导见STATE-GATE-MATRIX.csv/json。

| N | P | L/I=00 | 01 | 10 | 11 |
| --- | --- | --- | --- | --- | --- |
| 2 | 2 | 1 | 1 | 1 | 1 |
| 2 | 3 | 1 | 1 | 1 | 1 |
| 2 | O | 1 | 1 | 1 | 1 |
| 3 | 2 | 0 | 1 | 1 | 1 |
| 3 | 3 | 0 | 1 | 0 | 1 |
| 3 | O | 0 | 1 | 0 | 1 |
| O | 2 | 0 | 0 | 1 | 1 |
| O | 3 | 0 | 0 | 0 | 1 |
| O | O | 0 | 0 | 0 | 0 |

## 共存与退出场景：实际覆盖

| 自然场景 | 固定源码预测 | Java/包证据状态 | Unity消费 | 蓝线、光圈、色带画面 |
| --- | --- | --- | --- | --- |
| PILOT normalized2、NNP不active、L=0，且N不处于I允许的暂停 | G=0，n_xyz为64个0并选择override0；PILOT若被订阅可另行转发 | 通过（静态）；真实LCC语义仍需关联 | 未验证 | 未验证 |
| PILOT2、NNP不active、L=1 | G=1，增强轨迹分支并选择NNP显示值2，即使真实NNP未激活 | 通过（静态）；“不模拟NNP”独立控制未定位 | 未验证 | 未验证；不能宣称这就是不覆写NNP的原厂LCC基线 |
| NNP2、PILOT任意、L/I任意 | G=1，选override2 | 通过（静态）；历史V2.0.3有N2/P1发送边界证据 | 未验证 | 未验证 |
| NNP3、PILOT非2/3 | I=0时G=0；I=1时G=1 | 通过（静态），保留暂停normalized3 | 未验证 | 未验证 |
| PILOT3、N为O | 仅L=1且I=1时G=1 | 通过（静态） | 未验证 | 未验证 |
| PILOT2且NNP3 | G=L或I；关闭单一选项未必关闭色带 | 通过（静态） | 未验证 | 未验证 |
| 退出到N/P均O | G=0，发零轨迹与override0；静态缓存未全部清理 | 通过（静态）；旧色带能否及时消失未知 | 未验证 | 未验证 |
| SR页离开/Unity暂停 | callback gate关闭；未承诺每次离开向Unity发送专用清空消息；恢复可能重发缓存 | 通过（静态） | 未验证 | 未验证 |
| 无车道/null组/空组/断流 | 无车道部分出口为零轨迹；null组可保留旧数组；空静态诊断有条件越界；没有新帧时不保证主动清除 | 通过（数据流）；空数组实现性质不通过，见几何报告G05 | 未验证 | 未验证 |
| 独立“模拟NNP关闭” | 未找到对应独立来源/消费者，不能用I=0代替 | 阻塞（定义/来源） | 阻塞 | 未验证 |

历史`car1-lit-20261106T2009116140800/result.json`的有限摘要已保存HISTORICAL-DEVICE.json，原文件SHA与时间均保留。它属于上一正式V2.0.3，能看到P1/N2、L/I=true、generated、ENV返回、override2返回；不能当本包运行证据，也不能证明真实LCC P2且NNP关闭时两种原厂效果与色带共存。既有基础稳定和用户按钮正常成果继续保留。

## 采集包能回答的范围

当前采集有raw/normalized四项观察及时间、lane白名单（最多8行）、源decisionInfo（最多64）、dynamic/static（最多16）、n_xyz（最多64）、显示选项和处理/写入时序。callback许可不要求NNP active，因此**真实LCC自然出现且NNP不active时，采集逻辑可以进入**，但还要满足入口就绪、用户已启用、SR页面/Unity gate、节流和写入条件。本线没有启用采集或证明设备已产生此类样本。

缺少完整独立ADAS_SIGNAL消息流、Unity实际LISTEN_SIGNAL列表、蓝线/光圈状态或材质、逐帧ACK和像素画面。输出快照在排队前，不能等同异步消费者晚读载荷。NavSnapshot.output只检查长度和有限值；gate_off的64个零也可outputValid=true，若其他条件成立可valid=true。valid是采集定义的样本健康，不代表有意义轨迹或已显示。状态context明确atomic=false，source_time_unit=unknown，unity_ack=null/rendered=unknown；这些边界不能在汇总时抹掉。

## 可集成结论和最小方案

- 本轮可集成的是来源证据、状态/共存矩阵及上述未知边界；现有结论不足以实施共存隔离或native补丁。保留现有normalized暂停态与日志成果。
- 已有明确共享点是NNP property显示值、ENVIRONMENT_DATA及发送桥；两种原厂视觉的共享材质/互斥显隐尚未知。最值得核实的假设是“NNP覆写0/2改变PILOT相关显示优先级”，它目前只是候选机制，不能当冲突事实。
- 后续授权自然观察时，最小取证组合为P2/N非active的L=0和L=1、N2、N3/I切换，以及退出/恢复/无车道。每次分别记录蓝线、本车光圈、色带有无及时间，不用一个“蓝色效果正常”代替三项。
- 若新增技术取证，先定点补Unity LISTEN_SIGNAL及PILOT/NNP消息事实，再绑定消费者方法、节点/材质与状态优先级。即使拿到画面，缺少ACK时继续说明仅时间关联；不要求驾驶中交互，不伪造ADAS状态。
