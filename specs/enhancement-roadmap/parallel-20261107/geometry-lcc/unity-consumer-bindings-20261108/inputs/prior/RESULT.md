# 车模智驾蓝绿小灯：首轮静态可行性结论

日期：2026-11-08（Asia/Shanghai）。工单14研究交付；仅本目录可写。未修改生产、材质、SO、发行配置、地图或工单，未构建、安装、ADB、注入信号、运行单元测试、提交或推送。

## 结论与建议

**原厂转向流水灯具有可定位的资源和控制声明，但目前不能证明在原灯组上增加智驾蓝绿提示后，仍完整保留全部原厂灯效。优先保留“独立附加小灯”作为设计方向；下一代码阶段只补必要诊断。** 蓝/绿对应什么状态、具体位置及常亮/呼吸方式均未决定，本报告不代替这些产品决策。

本轮最关键的新证据是：EP32增程、纯电车模各有6个 `HozonAssets.FlowLight`；左右转向的 front/rear/mirror 六引用、双闪的 `flowLights[0..5]`、完整 FlowLight 集合完全相同；日行灯 front1/front2 又复用其中两个前灯实例。**这不是独占的“智驾灯”资源。** 直接把原流水材质整组染成蓝/绿，或向原转向属性塞智驾值，均不能满足目前的保留要求。证据见 [精确绑定摘录](LAMP-BINDINGS.md) 和 [原始字段解码](LAMP-BINDINGS.json)。

另已确认：真实NNP/PILOT来源可在增强覆盖前观察；发给Unity的NNP显示值经过增强侧0/2覆写，不能用作真实智驾输入。灯组绑定不是消费合同，发送返回也不是渲染证据。当前“可实现并无损共存”仍为**未验证**，不是已失败或已实现。

## 1. 基线和证据可信范围

- 已实际读完当前 spec/map、研究11/14、几何线来源索引与缺证表、工单14和调度范围。原材料快照及逐项SHA-256见 [SOURCE-INDEX.json](SOURCE-INDEX.json)。早期CHECKPOINT是当时进度，最终范围以本报告为准。
- 当前可核对发行是 `multiwindow-05.33.33-20261108-184140876`，增强V2.0.10，APK SHA-256 `3df95623075f4a962a91ebd3ac15f841cfacaa6ed09ef1dfcc561efb8685f8e4`。本轮只读取既有最终审计收据，没有重跑整包门禁，未把离线发行成功写成装车或实车成功。
- 本轮直接从OEM `input/original.apk`、V210 APK读取 **5个选定条目**：`global-metadata.dat`、两个 `ownvehicle_ep32_*` bundle及其manifest。10次比较均与当前target相同；两个APK的实际摘要及每条目摘要见 [APK-SELECTED-ASSET-BINDING.json](APK-SELECTED-ASSET-BINDING.json)。这不覆盖全部APK、全部Unity载荷或其他车型，也不排除新增Java输入改变同一Unity的行为。
- 两个bundle在本目录解压为CAB，仅解析序列化对象表、内置type tree、字段/PPtr、材质保存属性。没有改包、解码纹理、加载Unity、扫描SO或反编译native方法。普通场景资产只读对象索引及定点字段。完整范围见 [asset-objects.json](asset-objects.json)。
- metadata v27的声明表结构，经6295类型、36813方法、28621字段的名字范围、token类别、方法declaringType及唯一归属一致性核查；只输出32个有关类型的声明，见 [metadata-types.json](metadata-types.json)。它不包含方法体、IL2CPP内存布局、运行时对象或调用顺序。

## 2. 真实状态应从哪里来

一手代码已冻结到 `inputs/smali/`。精确方法行号与摘要见 [METHOD-ANCHORS.json](METHOD-ANCHORS.json)。

| 环节 | 本轮静态确认 | 对小灯的含义 |
| --- | --- | --- |
| SDK标识 | `HZ_NNP_STATE=0x21400844`、`HZ_PILOT_SYSTEM_STATE=0x214008f4` | 标识声明不保证某车支持或已经订阅成功 |
| 智驾业务入口 | `IntelliUtils`将两ID列入业务订阅map；`IntelligenceDrivingManager$4.onChangeEvent`检查map、经过`IntelliValueStorage.isValueChange`去重，再投递`IntelliRunnable` | 可观察实际CarPropertyValue，但回调/线程/断连仍需证据；去重后没有新事件不代表信号失效 |
| 原值分发 | `IntelligenceDrivingManager.receiveSignal`分别把Integer传给`updateNnpState`、`updatePilotState` | 原始property层是独立状态提示的候选来源；不从模拟显示反推 |
| 映射 | NNP raw 0/6→0，1→1，2/3→2，4→3，5→4；PILOT raw 0/4→0，1→1，2→2，3→3，5→4；其他值不赋新normalized | `normalized=3`是现有暂停映射。未知raw会保留旧缓存，不能把旧normalized当新鲜可信状态 |
| 观察 | `DrivingStatusHelper`已有raw/normalized的RoadTestLog和NavCollector挂点；NavCollector只在已启用、就绪且无保存待定时更新时间 | 可复用已有四值/本地时间。采集关闭时没有这些落盘，不等于车辆没有事件；无需重复造一套raw/normalized日志 |
| 状态不足 | 业务Helper只保存normalized int，映射处不带原property status/area/source timestamp；两路状态各自更新 | 必须分别记录来源质量、连接代次和本地时间，不能以两个get调用假装原子快照；冷启动、未知raw、异常status均保留未知 |

以上映射证明当前代码分类规则，不证明车辆此刻已接管。NNP/PILOT同时出现时的显示优先级、哪些状态应显示蓝或绿、暂停时是否显示，均待设计；不得把此报告的表格变成默认颜色合同。

## 3. Java → Unity 的实际消息边界

原厂动态链为：Unity发 `LISTEN_SIGNAL` → `SrUnityHelper.handleUnityReceiveMessage`解析 `SignalBean.signalIds` → `LeftCardWarnViewHelper.setAdasIds` → 车服务 `registerCallback` → 通用属性回调/缓存 → `canSendData2Unity()` → LooperUnityThread → `sendCarPropertyValue` → `MultiWindowDataManager.sendData2Unity` → 后台`$2.run` → **`com.hozonauto.unitymessage.AndroidToUnity.SendObjToUnity`** → `SendObjectToUnity.SendMsgToUnity`。

这里实际使用的是 `com.hozonauto.unitymessage` 对象桥，不能套用同包另一套 `com.android.car.unity` 字符串接口或泛称UnitySendMessage来推断收发合同。

| 边界 | 已确认 | 尚不能确认 |
| --- | --- | --- |
| 订阅/注册 | Unity提供ID列表；manager为null时注册方法返回；`registerCallback(...,0.0f)`布尔返回当前未消费 | 车上实际ID列表、每ID注册结果、重连后是否恢复。0.0f不擅自解释为失效 |
| 门控/缓存 | 通用属性先缓存，`!mIsUnityPaused && mCurrSrStatus`才继续；恢复有最后值重放 | 重放值的有效期/源时钟、新场景是否仍适用、灯效实际重置 |
| 通用对象 | `CarMapData.action="ADAS_SIGNAL"`，target/source=`"SR"`，`canData`携带`mPropertyId/mAreaId/mStatus/mTimestamp/mValue` | 这不是任意颜色或节点控制协议；不能自创字段期待Unity消费 |
| NNP区别 | `sendCarPropertyValue`显式跳过原`0x21400844`；`sendSRData`随后按增强门控另发0/2；override时间用`currentTimeMillis`，area/status写0 | override值和时间不等于原车NNP原值/时钟；不能送回真实状态链或作为激活证明 |
| PILOT和转向/双闪 | PILOT可走条件通用转发；SDK还声明`HZ_TURN_LIGHT_STATUS=0x2640052d`、`HZ_HAZARD_LAMP_STATUS=0x21400590`等。Unity声明有TurnLightStatus、HazardLight等方法 | 实际车型采用哪个转向/双闪ID、area和值的合同，以及有没有订阅，均须实证；不从常量存在推定车上支持 |
| 后台/接口 | 队列持有原对象；`SendObjToUnity`要求参数与接口非null，接口返回类型void | 前台返回不证明后台调用，更不证明Unity消费；缺接口也可能仅记录警告后返回。没有小灯ACK |

原厂PILOT蓝线/光圈、NNP导航色带和拟新增小灯分别记录；这三者的命名、颜色相似不构成同一个消费者。工单12/13缺证由主线既有归属处理，本片不接管。

## 4. 车模、材质与流水动画证据

两套车模均为Unity `2020.3.32f1`。增程：`CAB-dd8f1cbe92946fedc8af6d2f8d3e75e0`，`SelfVehivleConfig` pathId `-1852487075439904773`；纯电：`CAB-ff8a1978d18bd764029fb0866f44c529`，config pathId `6281778275994528171`。**pathId只能在所属CAB内解释。** 模板不证明车辆当前实际加载哪个bundle或是否被外部皮肤替代。

1. `SelfVehivleConfig._TurnLight_Left/Right`在两包中均绑定 **`HozonAssets.Light_Turn`**，其front/rear/mirror各绑一个FlowLight；`_Hazard`绑`Light_DoubleFlashing`，`_DRL`绑`Light_DRL`。metadata另有`Light_Turn_32`声明，但本次两个目标bundle并未把转向入口绑到它，不能只凭后缀32选错hook。
2. 每个FlowLight的`lightMat/haloMat`精确绑定`lamp_f_left_water`、`lamp_f_right_water_water`、`lamp_b_left/right_water`、`lamp_f_left/right_mirror_water`及相应halo材质。名字不是唯一证据：PPtr、classId、type tree字段和实际对象均已核对。
3. 六FlowLight由转向/双闪共用，前二又由DRL复用。相关12个water/halo材质各有1至3个MeshRenderer引用。是**序列化共享**，不能据此断言运行时使用sharedMaterial还是克隆材质；同样不能假定运行时独占。
4. `Light_Turn.turnLightColor`与双闪`color`保存为约`#FFBA10`。材质保存`_Color/_LightColor`为白、`_Progress=1`，镜灯`_Reverse=1`，其他此类材质为0。控制器默认色和材质默认色不同，说明不能拿保存材质的白色推断原车显示，也不能仅替换一个颜色常量就证明共存。
5. metadata确认`FlowLight`声明Turn/DRL/Position/Warning、lightMat/haloMat、lightsOn/currentOn；方法有Awake、TurnOn、TurnOff、CheckLight、SetLight、Flow、SetProgress、FlowLoop。`FlowLightArgs`声明color/level/progress/animType。**这些名字不证明优先级、参数单位、循环周期、恢复相位、Tween取消或最终着色器行为**，本轮未定位方法体。

目前未取得“独立智驾小灯节点+已知消费接口”的完整绑定。不能用现有光圈节点代替转向区域小灯，也不向ADAS_SIGNAL发新property或新action作实验。

## 5. 三条路线比较

| 路线 | 保留原厂灯效的条件 | 当前缺口/代价 | 本轮建议 |
| --- | --- | --- | --- |
| A 独立附加小灯/独立渲染通道 | 独立节点/材质/动画所有权；不写六FlowLight及其halo、原转向色、progress或原信号；恢复只清自有对象；原厂提示空间优先 | 尚无可用消费者入口或场景挂点；原车Unity创建/管理能力、坐标、遮挡/透明排序、昼夜/缩放及生命周期待证 | **优先研究方向，未达实现就绪。** Android平面叠层只能作另行设计候选，不能冒充随车模转动的灯 |
| B 共用原灯组按优先级临时复用 | 须掌握FlowLight内部仲裁、所有OEM所有者、写入点与取消/恢复规则；双闪/转向/日行/制动/位置/雾灯等任何原厂效果保持；退出需重算当前原状态并完整保留流水相位 | 已证转向/双闪/DRL共享；缺方法体、优先级和材质实例化合同。单写“琥珀优先”或保存旧颜色不能证明恢复全部效果 | **暂不进入实施。** 全局材质替换、反复刷蓝绿及把原闪烁改常亮不符合保留条件 |
| C 先仅补诊断 | 只观察现有状态/注册/门控/对象桥，不新增Unity命令、不改灯效；有界、用户可停、异常隔离 | Java端可定点补；Unity消费/实际材质实例仍需合法接缝，不能用更多发送日志填补 | **下一包最小建议。** 与既有几何/LCC/工单13诊断取交集，由主线统一接入，不因本研究重出V210 |

## 6. 候选共存与退出规则（设计约束，未实施）

- 原厂灯效始终按原状态与时序工作。若新增独立灯在画面上占用相同区域，原厂任何提示出现时新提示应让出该区域；具体隐藏区域与优先级待确认，不把此提议当作已获准的UI。
- 不伪造转向/双闪、NNP或PILOT，不改原告警阈值。蓝绿映射不从色带开关、四命名、ADAS常显或`sendNnpStateOverride`推导。
- 暂停、明确退出、异常status、未知raw、连接失效/来源不可信时，候选应回到“无新增提示/未知”，保留原灯；不以旧normalized缓存维持似乎仍在接管的颜色。NNP/PILOT同时有效如何选色仍待定。
- 事件去重和按变化上报意味着“超过固定秒数没回调”未必等于失效。有效期应结合连接代次、status、合同中的刷新方式确定，**本轮不凭空给产品填5秒或10秒超时**。先记录本地单调age与断连，不用不同时间域相减。
- 页面隐藏/暂停、模型切换、昼夜切换、退出再进、重连、销毁/重建都使新灯的绑定与运行健康失效；取得新实例和可信状态前保持无新增提示，不保存上次亮灯结果跨启动恢复。
- 若走独立通道，只创建、取消和释放自身动画；若最终必须共用灯组，取得所有写入者和真实恢复合同前保持不实施。只恢复启动时保存的颜色不等于恢复此时正确灯态。

## 7. 四级证据状态

| 层级 | 本轮实际证据 | 明确不能宣称 |
| --- | --- | --- |
| 状态 | 原property→业务去重→raw/normalized映射的静态路径；已有观察挂点 | 当前车上真实激活、全部状态已覆盖、来源一直新鲜 |
| 发送 | 对象字段、门控、缓存、NNP过滤/override、后台与接口的静态路径 | 实际逐事件送达、Unity收到或认可新灯命令 |
| 消费 | metadata声明所有者；两个bundle的type tree、灯组/PPtr/材质静态绑定 | 方法已运行、优先级已核实、色值/动画已消费；序列化绑定不算运行消费通过 |
| 像素 | 无本轮设备、画面或运行时材质取证 | 蓝绿小灯已显示、琥珀流水/双闪保持、全场景视觉回归通过 |

## 8. 最小下一包诊断与完成边界

精确挂点、字段白名单、复用判断、节流和丢失计数见 [MINIMAL-DIAGNOSTICS.md](MINIMAL-DIAGNOSTICS.md)。优先补实际订阅/逐ID注册结果、来源质量与代次、后台接口事实；已有raw/normalized、SR门控、NNP override记录先复用。Java送出记录的`consumer_ack`保持null、`rendered`保持unknown。

只在取得已知Unity消费接缝后，才设计consumer侧的模型实例/灯组所有者/真实材质参数/动画时序记录。缺此接缝不阻塞交付本诊断建议，也不靠写未知字段制造“回执”。未来观察优先关联合法自然出现的状态；未出现的转向、双闪或智驾组合记未覆盖，不制造驾驶或告警场景。

本轮研究交付完成；功能实施、下一包诊断集成、设备/视觉验收均未完成。主线决定工单状态及后续集成。本线不改工单13/14和地图。

## 9. 复现与工具限制

本目录四个取证脚本依次为 `metadata_survey.py`、`bundle_extract.py`、`asset_survey.py`、`lamp_bindings.py`；`freeze_sources.py`负责来源快照、方法锚点和五条目APK绑定。全部使用本机Python 3.14标准库、`-B`禁止缓存，不安装依赖。所有输出约束到本目录。

格式探测期间遇到metadata空表起点-1/跨程序集token重置、无type tree时无依赖块、bundle块为LZMA、bundle自身有type tree、外部/空PPtr，以及Windows默认GBK等问题；均根据实际字节/表边界更正分析脚本后再核对，不涉及产品门禁修改。详细失败与最终命令见 [VERIFICATION.md](VERIFICATION.md)。

在线Unity文档搜索/打开未返回正文，三个格式工具源URL读取均超时；见`format-references/retrieval.json`。未把网络失败当作不存在相应API，也不称已核实在线文档。本轮结论完全依赖已保存本地一手字节与既有报告的明确边界。
