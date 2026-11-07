# 07、11、12只读调查交付

日期：2026-11-07（Asia/Shanghai）。本线离线调查及报告已形成，绑定冻结的 **V2.0.4 `multiwindow-05.33.33-20261107-111940565`**；更早`103420406`不是当前交付对象。主线另行完成的V2.0.5 `122326148`图标修订不参与本线最终包通过声明。本线只写`geometry-lcc/`，没有改生产文件、SO、其他工作线、全局地图/工单/日志或Git索引，没有提交、重置、清理、出包、产品/单元测试、ADB、采集启用、车辆动作、上传发布、新代理或跨会话消息。

## 关键结论

- **工单07：四类历史问题均已证实于冻结源码和最终DEX。** 限幅被无条件goto绕过；正常等长静态数组跳过处理；四处`k << k`不是每格一位；grid命中仅原值写回。额外定位到静态数值/寄存器问题、零长度静态组的诊断读[0]和缓存/异步载荷边界。前四类和相关重建方法属于增强侧，真实OEM原APK没有这些重建方法。没有推定首次引入版本。
- **空数组诊断是有充分静态前提的潜在稳定性问题，实际设备影响未验证。** 初始化/非null帧、G=true、非空车道入口等前提满足且s_x非null长度0时，诊断读取s_x[0]会越界；它发生在输出捕获和ENV/NNP发送之前，当前局部链不吞掉原异常。G关闭或更早无车道出口不触发此读。未证明发生频率、进程必退、持续黑屏或车辆控制影响；采集开关关闭也不保护这段产品诊断。主线已将其列为新旧包交付限制，本线未修改生产。
- **工单11：raw/normalized与Android分发已核实，视觉场景仍未覆盖。** NNP raw4→normalized3暂停，保留原有成果；100个P/N/L/I组合是静态推导，不是运行测试。四命名、ADAS常显、页面往返、退出/恢复及旧色带残留分别列项，用户既有“按钮正常”和上一正式包基础稳定证据保留，未扩大为全部通过。
- **工单12：共存结论为契约不足。** Java端确认原始NNP显示property过滤和0/2替代，PILOT有依赖Unity订阅的条件性转发链。蓝线与本车光圈尚未绑定Unity方法体、资源实例、材质和优先级；没有证据证明被NNP色带屏蔽，也没有证据证明互不干扰。独立“模拟NNP关闭”的来源尚未定位，不把暂停显示选项I当模拟总开关。
- **发送返回仍只证明排队方法返回。** 桥先生成日志String，但后台保存的是可复用原对象引用；未证明后台调用完成或逐帧消费。采集保留input_atomic=false、source_time_unit=unknown、unity_ack=null、rendered=unknown；64个零点也可能满足样本valid，不能当作轨迹/渲染成功。

## 交付文件

| 文件 | 内容 |
| --- | --- |
| [GEOMETRY-CONTRACT.md](E:/muwindown/specs/enhancement-roadmap/parallel-20261107/geometry-lcc/GEOMETRY-CONTRACT.md) | 逐方法/出口、G01–G09、确证/非缺陷/未知、坐标与失效合同、最小建议和触发前提 |
| [LCC-STATE-EVIDENCE.md](E:/muwindown/specs/enhancement-roadmap/parallel-20261107/geometry-lcc/LCC-STATE-EVIDENCE.md) | 车辆到发送/消费边界、蓝线/光圈/色带三条证据链、共存矩阵、采集可回答范围 |
| [UI-STATE-MATRIX.md](E:/muwindown/specs/enhancement-roadmap/parallel-20261107/geometry-lcc/UI-STATE-MATRIX.md) | 工单11自然状态、四命名、ADAS常显、页面和残留逐项状态 |
| [STATE-GATE-MATRIX.csv](E:/muwindown/specs/enhancement-roadmap/parallel-20261107/geometry-lcc/STATE-GATE-MATRIX.csv) | 100组合静态公式展开；同名JSON保留推导边界 |
| [ORIGINAL-CURRENT.md](E:/muwindown/specs/enhancement-roadmap/parallel-20261107/geometry-lcc/ORIGINAL-CURRENT.md) | 真OEM七类方法对比；原包空notify、归一化保留和增强信号覆写归属 |
| [EVIDENCE-INDEX.md](E:/muwindown/specs/enhancement-roadmap/parallel-20261107/geometry-lcc/EVIDENCE-INDEX.md) | 28类固定快照、方法行号及SHA-256；原字节保留inputs/ |
| [LIVE-DRIFT.md](E:/muwindown/specs/enhancement-roadmap/parallel-20261107/geometry-lcc/LIVE-DRIFT.md) | 结束时输入对账；V2.0.5/调度文档漂移与冻结APK独立列明 |
| [COMMAND-EXIT-CODES.json](E:/muwindown/specs/enhancement-roadmap/parallel-20261107/geometry-lcc/COMMAND-EXIT-CODES.json) | 产证据命令及退出码，工具失败保留；细节见TOOL-PROBE-FAILURES.md与ORIGINAL-COMMANDS.json |
| [manifest.json](E:/muwindown/specs/enhancement-roadmap/parallel-20261107/geometry-lcc/manifest.json) | 输入/输出文件字节及SHA-256；manifest.sha256校验其自身，排除自循环 |

## 固定输入及实际核验

| 对象 | 字节/范围 | SHA-256或结果 |
| --- | --- | --- |
| 当前冻结APK | 207071238 B | `7e239ecc32fc8160b6706aa97d9baaee0a3c46747baa964237aedc4eeb45bc2b` |
| OEM input/original.apk | 206714938 B | `28f517575a421f21753a8f26acd103cbffd86be9dc2fa1b2b9d038aa8e3e3811` |
| classes.dex | 当前APK实际字节与独立验收缓存复算 | `4e81a791a8ea697eb45fff95d2735e2f38f4bf63e8622486cd46ff7e210d6fde` |
| classes2.dex | 同上 | `e5e7333c3bcd4a5b6e6ce057b82c7d17b310af402ef00442507de5e3b42f18be` |
| classes3.dex | 同上 | `4b9b54ef9c52b785dc3db37bfcffbb2bbdc35d90b1a344804146aae69c86c693` |
| EnvironmentData.smali | 冻结原字节 | `b6538af23fced583debc06be97c28259733a54af385e113a7bfd53227ec971a0` |
| SrUnityHelper.smali | 冻结原字节 | `021cbd0aa451926fc9c5f8e4142e029f8d9a46a16f9ed10607032c08abf386b7` |
| DrivingStatusHelper.smali | 冻结原字节 | `6a19fdbb2905fe9f41f1003417df1c54e0eeab7b64c88563dd47f0771297e8e9` |
| NavCollector.java | 独立验收修复后同次输入 | `2aab9e8c2aec3894f252803ab2b0e8895b9004d712fc0aa7d950897b7d06f372` |
| NavSnapshot.java | 冻结原字节 | `c9e8b96c248689213ed16ff816a516da81a65276243262e728368effbc5f1323` |
| verification/lcc-evidence/manifest.json | 8项原副本/生产来源均实际复算 | `caac3cf0633bdec235b29fad26cb316fbd2f33e8daf32ba2e22aca55641a388b` |
| 冻结快照 | 46项；全部复制期稳定、结束时原副本摘要复核 | INPUT-MANIFEST.json / FINAL-INPUT-CHECK.json |
| 冻结源码对最终DEX | 28类、281方法全部匹配固定normalizer | FINAL-SOURCE-COMPARE.json；未用live新源 |
| Unity载荷 | 156项assets/bin/Data及libil2cpp/libunity逐字节与OEM相同 | ARTIFACT-BINDING.json；不推导视觉无冲突 |
| OEM定点反汇编 | 原APK的classes2/3.dex共7类，javac/两次Java均退出0 | ORIGINAL-MANIFEST.json / ORIGINAL-METHOD-COMPARE.json |
| 历史设备证据 | 2026-11-06 20:09:11–20:09:38的上一正式V2.0.3有限摘要 | HISTORICAL-DEVICE.json；不充作V2.0.4实测 |

复用verification的固定final-inventory/最终反汇编，未重复整个APK提取、重建、签名或AEP全验收。本线只证明所列输入、方法、DEX与载荷事实，不代替独立验收或本包设备验收。

结束时live输入共有8项变化：RoadTestReceiver、metadata/aep.json、release-plan.json及5份上层地图/计划/工单文档。RoadTestReceiver只有四个保存方法增加ShortcutButtonIcons图标刷新接线；EnvironmentData、SrUnityHelper、NavSnapshot、NavCollector仍与本线冻结输入一致。MainActivity不在本线46项输入内，不宣称其无变动。两份APK摘要保持；冻结快照没有被新源替换。具体新旧SHA、方法及副本见LIVE-DRIFT和FINAL-INPUT-CHECK；这些是独立修订/调度变更，不记为冻结APK变化或混合通过。

## 状态、集成边界及剩余事项

| 工单 | 本线交付状态 | 产品/自然场景状态 | 主线可集成内容 |
| --- | --- | --- | --- |
| 07 | 通过（离线调查/证据完成） | 四类实现性质不通过；坐标/分段/无效策略阻塞；设备实际影响未验证 | 报告及G05独立最小防护建议。没有算法候选代码可直接合入。 |
| 11 | 通过（状态/覆盖矩阵完成） | 全组合显示、页面、退出与恢复未验证；独立模拟定义阻塞 | 状态语义、证据分级、自然场景矩阵。保留normalized3与既有日志成果。 |
| 12 | 通过（可到达链路与未知边界完成） | 共存契约不足，消费/资源/画面未验证 | 原始NNP过滤/替代事实、条件性PILOT链、最小取证计划。没有共存隔离或native补丁。 |

最小后续工作是：由主线按输入摘要评估G05稳定性修订；明确轴/单位/原点、有效长度、分段与失效合同后再修几何；在另有设备授权时，以自然安全场景分别关联原厂蓝线、本车光圈和NNP色带，补Unity订阅/消费优先级证据。未见某个自然状态就标未覆盖，不能为凑组合伪造ADAS信号或要求驾驶中交互。

本线不自动关闭全局工单，不把未上车判功能失败。报告与摘要交主线统一回写；后续生产变动按具体方法与摘要重新评估，不能用旧整文件覆盖。
