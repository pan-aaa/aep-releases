# 规范轴源码与工具审查

固定基线为 main `6d196e80d714affd10e558d8325ba451e59f86a5`；比较固定前像与候选后像，不以尚不存在的提交 diff 代替。三份前像均逐字节匹配基线 Git 对象，完整差异与 candidate.diff 一致。

未发现 P1/P2/P3。真实 Browser 回调经 valid 后恢复已关闭且未销毁的控件，新实例仍执行原 start/gate/endpoint；旧 pending、nonce 与订阅不延续。attach 尾部经完整 route/stamp/owner/CardLease/holder 门后读取严格 seed。被动对账没有新增注册、重连或命令路径。十二项坏味道启发式均已逐 hunk 考虑，无需额外抽象。

本轮九份脚本通过静态语法检查，29 项工具输入已 pin；原生成器与实际宿主/API28 回读门保持，新增 bridge 比较及五类方法白名单边界明确。源审接收见 RESULT.json，工具接收见 TOOLS-REVIEW.json。

首次 inspect 失败暴露出规范轴一并接受的 frame 预期错误：默认生成器输出 `.registers 1` / `.registers 2`，原 checker 却写成 `.locals 0`。该错误未改生产输出，但会拒绝合法生成。修正仅两条精确声明；TOOLS-REGISTER-REVIEW.json 固定原前像、新工具及严格限定的旧 pin 接收规则，原失败收据保留。

实际生成与回读已独立接收：报告 SHA `56672ce6f561c8aa673cfbf24d32763fb31df1610b9aa35e3940f1f868b1ccb0`，48 源、209 个编译类及生成类；10 类原始变化、5 类语义变化，限定一字段、三业务方法及两桥接方法。重新散列 11314 份实际宿主输入，独立逐类比较 209 份当前 smali 与 API28 回读一致。GENERATED-RECEPTION.json 含 734 项输入 pin，P1/P2/P3 均为 0。最终 metadata 集成由 root 在双轴接收后执行。

本审查者未运行生产工具、完整 APK、ADB、单测或合成事件，未宣称运行效果。
