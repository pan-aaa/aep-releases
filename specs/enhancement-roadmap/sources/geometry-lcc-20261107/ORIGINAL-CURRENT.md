# OEM 原 APK 与冻结增强包的定点比较

OEM 来自 input/original.apk，SHA-256 `28f517575a421f21753a8f26acd103cbffd86be9dc2fa1b2b9d038aa8e3e3811`。只提取 classes2/classes3.dex 并离线反汇编七类；没有加载或执行应用。使用现有固定 normalizer 统一 .registers/.locals、调试信息、标签边界和不可执行对齐，保留指令、常量、寄存器及异常表。原始文本差异在 OEM-DIFF/；变更方法的规范化差异在 OEM-METHOD-DIFF/。差异不自动等于缺陷。

| 类 | 方法相同 | 方法变化 | 增加 | 删除 |
| --- | --- | --- | --- | --- |
| Lcom/hozonauto/adas/DrivingStatusHelper; | 18 | 2 | 0 | 0 |
| Lcom/hozonauto/adas/IntelligenceDrivingManager; | 41 | 1 | 0 | 0 |
| Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager; | 16 | 0 | 0 | 0 |
| Lcom/hozonauto/sr/unity/data/EnvironmentData; | 7 | 6 | 18 | 0 |
| Lcom/hozonauto/sr/util/SrUnityHelper; | 19 | 8 | 5 | 0 |
| Lcom/hozonauto/sr/view/LeftCardWarnViewHelper; | 17 | 0 | 0 | 0 |
| Lcom/hozonauto/unitymessage/AndroidToUnity; | 5 | 0 | 0 | 0 |

## 与本轮判断有关的来源结论

- OEM 没有 makeDecisionPts、computeBandC0AndStore、computeBandC123AndStore、interpDiY、v19GridClip；这组几何重建属于增强侧。原包 setEnvironmentData 在复制 decisionInfo 后返回，增强侧在末尾重建 n_xyz。不能将本轮发现的重建算法问题归给原厂，也没有从七类比较推断首次引入版本。
- OEM 与冻结包的 NNP/PILOT raw→normalized 分支一致；变化为 raw/normalized 观察及 RoadTestReceiver 状态镜像。暂停 normalized=3 是保留的语义；raw NNP=4 不可直接当 normalized=4。
- notifyCarLogoStatus 在两端均只有 return-void，方法规范化相同；不能凭名字定位车身光圈。
- 增强 sendCarPropertyValue 明确新增原始 NNP property 0x21400844 过滤，sendNnpStateOverride 是增强新增方法；OEM 原发送路径没有这项过滤。
- MultiWindowDataManager 七类定点比较内的全部16个方法相同；AndroidToUnity全部5个方法、LeftCardWarnViewHelper全部17个方法相同。后台排队和发送接口边界来自原有桥；不能据此证明 Unity 实际消费者行为。
- OEM setEnvironmentData 也在某组为 null 时跳过而不清旧数组；异步复用 mEnvironmentData/mSrData 同样见于 OEM sendSRData。来源归属不代表该行为满足新的轨迹时效要求。
- .work/ref-decoded 的来源是 enhanced-payload.apk，未用于本报告 OEM 对比。

完整逐方法结果、原包DEX和类摘要：ORIGINAL-MANIFEST.json、ORIGINAL-METHOD-COMPARE.json、ORIGINAL-COMMANDS.json。
