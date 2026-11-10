# Unity 方法绑定主线接收

2026-11-08，工单07《核实几何缺口与Unity输出契约》、12《追踪LCC原厂蓝色车道线与车身光圈及NNP色带共存》继续推进。

主线读取[首阶段报告](../parallel-20261107/geometry-lcc/unity-consumer-bindings-20261108/RESULT.md)，并用[接收脚本](../evidence/receive-unity-bindings-20261108.py)对封存输出、当前输入、七方法 metadata token、ELF重定位、可执行地址、原始方法字节和九宿主方法快照重新核对，102项通过，见[收据](../evidence/unity-bindings-20261108-receipt.json)。这不是对全部指令解码语义的独立证明，也没有运行或画面结论。

本轮已将 Road.UpdateLanes、SP_NNP.ProcessNNP_State、SP_Pilot.ProcessPilotState/ProcessNNPState、SR.EnvironmentData.GetNNPLine、DataOp_LaneData.LaneDataValid、ADAS.PILOT.ResetPilotLane 从名称线索绑定到指定程序集、token、真实方法指针与ELF地址。可以据此定点继续分析，无需无目标扫描整个SO。

当前可确定的边界包括 NNP 字符串解析后的字段写入、车道更新的直接调用、ResetPilotLane 到 RemoveColor 的直接调用。尚缺 action 分派、Java字段键、ADASSignal搬运、虚调用目标、浮点阈值和材质仲裁，不能由入口存在推出LCC蓝线、光圈、色带已共存或可安全修改。

已把下一切片直接交给原几何会话，输出独占新目录 `unity-receiver-contract-20261108`，追踪接收action、字段搬运和间接目标。原封存交付不再修改；不操作生产、设备或原厂SO。07、12保持open；V211发行件不因接收研究报告重建。
