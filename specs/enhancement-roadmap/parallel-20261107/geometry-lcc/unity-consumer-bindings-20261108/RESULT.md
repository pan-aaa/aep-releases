# Unity 消费者定点绑定：首阶段可审交付

当前基线 V2.0.11；主线接收提交 `064e4f3`。开始于 2026-11-08 21:43:10 Asia/Shanghai，首阶段目标 22:03:10。本目录是静态证据交付，不是新工程或发行。V211 已接收的 Java 诊断没有重做。

已把七个指定方法从字符串/声明推进到 **assembly → type → method token/RID → codegen module → 重定位后的方法指针 → ELF RVA**。26 个相关类型的签名/字段、七段有界原始字节及逐条受限指令证据已落盘。接收 action 与实际运行实例之间仍有缺口；本轮不宣称消费、渲染或车上验收通过。

## 1. 精确方法入口

`global-metadata.dat` 是 v27；声明一致性覆盖 6295 类型、36813 方法、28621 字段，54 个 image/assembly。6295 个 byval 类型索引均与本 SO 的 native Il2CppType 记录对应；其中18个基础类型按各自类型码及完整 System 名字核验，其他为 class/value type。

| 方法 | assembly / type index | method index / token | 签名（返回值；参数） | ELF RVA |
|---|---|---|---|---|
| UpdateLanes | EnvironmentSim.dll / 4670 Road | 28679 / 0x06000130 | void；int[] ids | 0x1b5dd78 |
| ProcessNNP_State | EnvironmentSim.dll / 4734 SP_NNP | 28893 / 0x06000206 | void；ADASSignal value | 0x1b6198c |
| ProcessPilotState | EnvironmentSim.dll / 4736 SP_Pilot | 28932 / 0x0600022d | void；ADASSignal value | 0x1b61e64 |
| ProcessNNPState | EnvironmentSim.dll / 4736 SP_Pilot | 28933 / 0x0600022e | void；ADASSignal value | 0x1b61edc |
| GetNNPLine | EP40_EnvironmentSim.dll / 4874 SR.EnvironmentData | 29552 / 0x0600015d | UnityEngine.Vector3[]；无参数 | 0x1a567f8 |
| LaneDataValid | EP40_EnvironmentSim.dll / 4905 SR.DataOptimization.DataOp_LaneData | 29728 / 0x0600020d | bool；SR.EnvironmentSim.LaneData laneData | 0x1a53cb8 |
| ResetPilotLane | EP40_EnvironmentSim.dll / 4940 ADAS.PILOT | 29884 / 0x060002a9 | void；无参数 | 0x188f270 |

完整命名空间、参数 runtime type index、返回类型、metadata 记录偏移、token、RID、pointer slot 和 file offset 见 [TARGET-METHODS.json](TARGET-METHODS.json)。token 在各 assembly 内解释，不能用全局 method index 直接索引 native 指针表。

EnvironmentSim module 位于 `0x28ba750`，587 个方法，指针表 `0x2a46998`；EP40 module 位于 `0x28b98f0`，750 个方法，表 `0x2a42bd8`。module 名字通过真实重定位引用定位；EnvironmentSim 名字被 ELF 池化为 EP40_EnvironmentSim.dll 的后缀，因此没有把“字符串前必须 NUL”当作条件。每个选中非空方法槽均实际验证 `R_AARCH64_RELATIVE=1027`。两个 module 的 token RID 连续、所有表项为空或对齐且在可执行 PT_LOAD 中。

这里 RVA 指 image base 0 的 ET_DYN 虚拟地址；运行时 ASLR/load base 未读取。metadata/string offset 都有单独标签，绝不作为 RVA。原始字节窗口止于同 module 下一个更高指针并上限16KiB，**不是声称完整编译器 symbol 大小**。证据见 [ELF-BINDING.json](ELF-BINDING.json)、[TARGET-BODY-WINDOWS.json](TARGET-BODY-WINDOWS.json)。

## 2. 本轮增加的有界方法体事实

直接分支目标与四个相关 module 的指针表匹配，保留相同地址的全部候选名。见 [DIRECT-CALL-BINDINGS.json](DIRECT-CALL-BINDINGS.json) 和 [NATIVE-INSTRUCTION-EVIDENCE.json](NATIVE-INSTRUCTION-EVIDENCE.json)。未识别指令保留原字，不用伪代码填补。

- `SP_NNP.ProcessNNP_State`：`0x1b619ac` 直接调用 `System.Int32.TryParse`（0x15666b8）；随后 `tbz w0,#0` 跳过写入/更新。通过时在 `0x1b619bc` 写入 this+44（字段表对应 `m_NNP_State`），`0x1b619c0` 直接调用 `SP_NNP.UpdateNNPState`（0x1b619d0）。这只证明此短方法的解析成功分支及写入，不证明上游 action/property 已匹配到它。
- `SP_Pilot.ProcessNNPState`：同一 TryParse 后有成功门控，读取 this+24（`PILOT`），再经 `blr` 间接调用。实际虚调用目标仍 unknown，不能仅凭名字当作 ADAS.PILOT.UpdateNNPState 已运行。
- `SP_Pilot.ProcessPilotState`：同样直接调用 TryParse，后续确有与2和3比较的分支、this+24 读取及间接调用；没有把 TryParse 返回位用作紧随其后的成功门控。其间接目标、2/3的产品含义和颜色映射未证明，不能由比较常量推出蓝/绿或接管状态。
- `Road.UpdateLanes`：`0x1b5df10` 直接调用 `Lane.SetLaneLine`（0x1b58600），`0x1b5df18` 调用 `Lane.UpdateLane`（0x1b58a08）；另有已绑定的 `ThrowArgumentOutOfRangeException`。完整循环、lane ID 选择和几何阈值不在本轮结论内。
- `LaneDataValid`：`0x1a53cb8` 检查参数非空；从参数+16读取 byte（字段 `laneState`）并与1比较，不等则走返回 false。后续浮点/向量指令尚未解码，**不声称这两个条件已充分保证 valid，也不猜长度阈值**。
- `GetNNPLine`：`0x1a5683c` 写入 this+320（`_nnpline`）；体内依次读取 this+280/288/272，对应 `n_y/n_z/n_x`，存在空引用与长度比较分支。未解码浮点/向量运算，未证明坐标轴、符号、单位、点数或重采样公式。
- `ADAS.PILOT.ResetPilotLane`：读取 this+48（`carLane`），通过 UnityEngine.Object 的比较/隐式 bool 门控；两处直接 `LaneLine.get_colorObject` 后分别 `BL` / 尾 `B` 到 `ColorObject.RemoveColor`（0x1b530c0），参数准备将 this 传入。**未进入 RemoveColor 方法体**，所以不声称材质恢复策略、优先级、renderer 所有权或最终颜色。

## 3. DTO 与 receiver 候选

字段全表、raw native offset、声明方法索引/签名/RVA见 [TARGET-TYPES.json](TARGET-TYPES.json)。raw offset 是注册表原值；value type 的 boxed 布局与实际参数 ABI 不能直接混用；static/literal 与泛型未实例化的0偏移不能当作运行对象地址。

| 类型 | 已取到的结构 |
|---|---|
| MultiWindow.CarPropertyValue / SR.CarPropertyValue | 都是 mPropertyId:int、mAreaId:int、mStatus:int、mTimestamp:long、mValue:string；raw offsets 为16/20/24/32/40 |
| Hozon.SR.Core.ADAS.ADASSignal | **value type**；mPropertyId:int、mAreaId:int、mValue:string，注册 raw offsets16/20/24；没有声明 status/timestamp 字段 |
| MultiWindow.EnvironmentData | timestamp；目标对象 id/type/brakeLightStatus/carLightStatus/x/y/z/length/width/height/heading/isHighlight；静态对象 s_id/s_type/s_x/s_y/s_z；laneState/laneColor/laneType/laneID、C0..C3、width/lineWidth/start/end；n_x/n_y/n_z |
| SR.EnvironmentData | 前述同名字段；另有 _dynamicSRObjects/_staticSRObjects/_laneDatas/_nnpline 缓存，raw offsets296/304/312/320 |
| SR.EnvironmentSim.LaneData | byte laneState/color/type/ID；Single 方程、宽度、起终点；IEquation _Equation；实例 raw laneState16/startX44/endX52 |

接收候选的真实声明及直接 call 见 [RECEIVER-EDGE-CANDIDATES.json](RECEIVER-EDGE-CANDIDATES.json)：

- `SRMultiWindowAdapter.OnReceiveObjData(object)` 在0x1898d1c，实际出现 ComputeStringHash、String.op_Equality 及对 GetCanData 的直接调用；未绑定参与比较的 literal，不能由字符串 switch 的存在宣布哪个 action 已证明。
- `GetCanData(AndroidJavaObject)` 在0x1899698，直接构造 SR.CarPropertyValue。具体 Java 字段读取键仍未证明。
- `GetEnvData(MultiWindow.EnvironmentData)` 在0x189980c，直接构造 SR.EnvironmentData，并调用反射 GetFields/GetField/SetValue；实际字段拷贝条件和 action 入口未完整还原。
- `SR.CarPropertyValue.op_Implicit` 在0x1a4ba28，返回 ADASSignal 并调用其构造；**各字段搬运、status/time 丢弃发生条件尚未单独证明**。DTO没有这些声明不等于已证明输入质量检查缺失。
- `MessageProcessor.PutInMessage/DistributeMessage` 在当前 codegen module 的对应槽为空。泛型/膨胀入口未解，保留 null RVA；不猜地址。
- `ENVIRONMENT_DATA`、`ADAS_SIGNAL`、`LISTEN_SIGNAL` 及相关目标名 literal 的 metadata offset 独立保存在 [TARGET-LITERALS.json](TARGET-LITERALS.json)，它们不是 action→receiver 的完整证明。

## 4. 复用材料和不越界结论

复用既有蓝绿灯研究的 metadata/资源图和已选 APK 条目绑定，冻结于 `inputs/prior/`，不重新解包 bundle。既有 EP32 两套资源中，转向/双闪使用同六个 FlowLight，DRL复用前二；这仍是序列化共享证据。FlowLight 的字段/方法声明本轮只补 native 类型与地址，不解码其 body。原材质仲裁、运行实例/克隆、动画取消与恢复合同仍 unknown。不能由 ResetPilotLane 的 RemoveColor 调用推出 FlowLight 共存已可实施。

当前 V211 package 文档冻结在 `inputs/v211-package.md`。文档记录构建 `multiwindow-05.33.33-20261108-210319721`，APK SHA256 `c1c9beb40e919a89d9a12b48e330f571d0e7b733d1568c3aa8b02f630bc007da`；本轮没有另行全包摘要或装车验证，不能把既有 V210 资源核对扩大为 V211 全包核验。

## 5. 宿主 before/diff、摘要、退出码与未验项

宿主没有代码变更。9个具体方法的当前逐字节方法块冻结在 `host-before/`，对应 `host-diff/` 文件均为0字节，逐项 **N/A：只读任务，无宿主变更**。路径、方法签名、源行号、源文件摘要、方法块摘要见 [HOST-METHOD-BEFORE-DIFF.json](HOST-METHOD-BEFORE-DIFF.json)。范围涵盖 SrUnityHelper 的 sendSRData/sendCarPropertyValue/handleUnityReceiveMessage/sendNnpStateOverride/canSendData2Unity、manager sendData2Unity/后台run、对象桥 SendObjToUnity/SendMsgToUnity。

输入 SHA256见 [INPUT-SHA256.json](INPUT-SHA256.json)，宿主输入在上项索引，输出逐文件 SHA256见 [OUTPUT-SHA256.json](OUTPUT-SHA256.json)，收尾完整性与输入稳定性见 [VERIFICATION.json](VERIFICATION.json)，真实命令退出码及解析器失败保留在 [COMMAND-RECEIPTS.json](COMMAND-RECEIPTS.json)。这是只读结构/封存检查；按授权未运行单测、完整构建、设备、ADB、采集、回放、信号注入或发布。

最小下一步材料：能识别当前 v27 泛型及虚调用布局的既有原生解析/反汇编证据，或按已授权范围继续定点解释 receiver action literal 比较、GetCanData字段键、ADASSignal搬运、SP_Pilot间接目标。随后才可讨论 action→实际状态→几何/材质消费者。当前已提供可靠入口与原始字节，无需再做无目标 SO 扫描。浮点阈值、坐标转换、材质仲裁、实际加载模型与像素效果仍明确未验。
