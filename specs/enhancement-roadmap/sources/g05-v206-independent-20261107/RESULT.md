# V2.0.6 G05诊断空数组防护独立核验结果

**通过：G05的两处诊断空数组读取已在精确候选、冻结源码及本次最终签名APK的静态范围闭环。** 核验绑定`multiwindow-05.33.33-20261107-132746239`，上一包为`multiwindow-05.33.33-20261107-122326148`，完成于2026-11-07T13:50:21.002919+08:00。最终DEX只改EnvironmentData.makeDecisionPts()V的三条防护指令，全部旧类、DEX分区、采集和图标闭包保留。没有确认本修订增量未决问题。

本结论不扩大为几何算法、完整ART/平台、设备或Unity验证。G01—G04/G06—G09等其他已知几何缺陷保持原状态；实际触发频率、画面/进程行为、长期采集与性能仍未验。原V2.0.4和ui-v205报告中的G05未闭环是对应旧包的历史事实，本轮不回写旧报告；它们不代表本次新包防护未生效，也不能由本轮通过反推其他几何问题已修复。

## 冻结输入与候选集成

13:28:44.657834 +08:00交接记录状态为source-frozen-build-running，9项冻结生产摘要全部匹配。71项原字节快照保存于inputs/frozen/，输入清单SHA-256为`3989c9a3c2619a15734ddb3cc62b288654182e5cf8044bee1c5c17ea776e1076`，捕获后未覆盖。收尾冻结检查通过；如有后续说明文档漂移则单列completed-inputs/manifest.json，不用新文档替换冻结规格。

生产EnvironmentData为152084 B，SHA-256 `797d9133d5f580a594304a287a8ba2b23dcafdf7bc3699f3e39db799c486302d`，与独立审阅候选完全一致；before为152003 B，SHA-256 `b6538af23fced583debc06be97c28259733a54af385e113a7bfd53227ec971a0`。makeDecisionPts方法SHA从`c703eb011488320890d2d5b7d9ac2cc07475804a98b4298364c5e5e2e5bdd252`变为`846cf35f7909ad2530c7f77f6b73cceadb3c4555a2c429de9d7334eba3ca6081`。

相对上一包14,440个decoded输入，只有该文件变化；31方法中只改这一个方法，另30方法和类外原字节完全一致，locals仍15，无新字段/调用/标签/try/catch。只增加`if-lez v5, :cond_18`、`array-length v5, v4`、`if-lez v5, :cond_18`。保留原null跳转；s_x为空时跳过sx0/st0，s_x非空但type为空时保留sx0并跳过st0，两组非空保留原首项读取。均进入原cond_18继续日志与后续几何，未提前return或新增吞异常；cond_18后的原字节保持。

独立候选审阅封存清单SHA-256仍为`10c9658f42fcbc27f610a543bef27e678367b2ecf2e5275b4caca6d9b9aa3e05`，40项交付全部复算匹配。该审阅已完成路径/寄存器推导和单类离线组装，本轮没有重复完整几何调查或相同输入的单类组装；本线新增工作是核对精确集成并绑定到实际新包。

7份权威Java、9个feature生成类（8采集+1图标）与上一包保持。原5源/9类feature生成记录SHA-256 `0412b2a3f5a7a10ef65b72f3855a94b9d174af7770cf12c59e62552891116cbe`，读取固定成功记录并核对输入、工具、生成闭包，未重新编译。相对正式185723972的累计源合同为15文件；旧14项合同逐项保持，只增加本EnvironmentData方法合同。历史宿主差异也按精确方法合同核对。

## 本次最终APK与AEP

主线完整入口于`2026-11-07T13:45:46.146+08:00`正常结束，buildExitCode/finalVerificationExitCode/exitCode均0，runtimeVerified=false；原记录已复制到completed-inputs/。本线在该终态后验收同一组产物，未用未完成构建或主线自检代替独立新包检查。

| 项目 | 独立核验结果 |
| --- | --- |
| 最终DEX增量 | 前后均11115类，无新增/删除，全部原分区保留。11114类语义不变，唯一变化为EnvironmentData.makeDecisionPts；其余30方法及类外声明不变。完整最终类与已审候选规范化匹配。 |
| 缓存复用 | 旧V2.0.5封存5847项全部复算；旧11115个类文件对所属V2.0.5/V2.0.4清单复算。旧APK实际三DEX摘要及类集合也核对；本次重新从新APK提取全部三DEX，classes.dex/classes2.dex与旧字节相同才复用缓存，变化的classes3.dex新反汇编。未用旧结果直接宣称新包通过。 |
| 采集/图标 | 九类均在classes3，旧最终DEX、新最终DEX及当前权威来源规范化匹配，原始生成源摘要不变。其余原宿主随全类增量比较保持。 |
| 当前方法静态门禁 | 最终包全部声明上下文下，仅检查makeDecisionPts；计数{"methods": 1, "invoke": 35, "booleanFields": 5, "wideOperands": 0, "localMembers": 8}，错误0。不是完整ART或运行验证。 |
| 签名/对齐 | 对本次新APK实际apksigner、zipalign和aapt badging/Manifest检查退出0；证书SHA-256 `30bf79743710d8e97bd6837b789cfa0cd8fe8048e37a3ef9fde6ed0275ccdb0f`保持。 |
| 运行库 | BaseApplication.attachBaseContext框架super之后立即接入，在宿主catch外且先于初始化。RuntimeInjector与固定bundle一致；仅arm64-v8a。libaep.so SHA-256 `417485945615748b8adb875ad0ac1fcce7a9a4790b3b3a34270b8ff57064035b`，ELF/JNI/依赖和16KB对齐通过。 |
| SO与载荷 | 新旧APK非DEX/非签名归档载荷差异0，涵盖Manifest、资源、assets、Unity载荷和运行库；另与真实OEM original.apk核对九个原厂SO逐字节一致。 |
| AEP结构与身份 | 本次AEP独立structure-signature-only通过，header/schema通过；产品V1.3.1、增强V2.0.6、作者/增强ID、VIN模式、平台身份、兼容条件、最低宿主版本等精确保持。 |
| 元数据与记录 | 新record的14440项输入摘要与独立捕获及当前来源完全一致，metadataSha256匹配；AEP sidecar与record.aep相同。输入metadata只改描述的修订行并增加G05段，原按钮/采集说明后缀保持；发行计划仅修订号及精确EnvironmentData合同变化。AEP头中的release/time/APK摘要大小/nonce及描述按本次产物更新，其余字段保持。 |

本线独立AEP结构scope中的payloadVerified/envelopeVerified/apkSignatureVerified均false，没有做full信封解密。APK签名另由前述独立apksigner验证。主线author-create-self-check记录payload/APK签名true、envelope false，作为已有记录分别列明，不能混作本线独立payload解密结果。

| DEX | 类数 | SHA-256 |
| --- | ---: | --- |
| `classes.dex` | 5503 | `4e81a791a8ea697eb45fff95d2735e2f38f4bf63e8622486cd46ff7e210d6fde` |
| `classes2.dex` | 772 | `60cbcf98c42086c6a5cb852d7d795c9f9c77bbd98d42be250970cf2fa7028fae` |
| `classes3.dex` | 4840 | `10eee6fa1e779151e5d3a10c8d922fbb9a009c716dbf767e8bad6e2cf291504e` |

## 产物与证据

以下四项在本轮独立核验前后及收尾时大小和摘要保持：

| 文件 | 字节 | SHA-256 |
| --- | ---: | --- |
| `multiwindow-05.33.33-20261107-132746239.apk` | 207071238 | `e453b1e25f8ea1695b6e6111a958185be16dfa7787bb2f7ad2c7921ab1af89a0` |
| `多窗口桌面-哪吒 L（EP32）-V1.3.1-2026-1107-1327.aep` | 207078465 | `0c518a1ddc448a9671bf7bdd88bdbadb16fb00328ec679031b07e068d9c1dd30` |
| `multiwindow-05.33.33-20261107-132746239.json` | 2143190 | `8312a94bcb5fc69f682575b4ae3dcda8f7831ad337452f2c1eec72c280341db2` |
| `multiwindow-05.33.33-20261107-132746239.aep.json` | 1228 | `a6d11d87778fe77c6465f30cf84f9b9e8215e8845f6d3e5a70fa30b935ff35d1` |

实际命令退出码见COMMAND-EXIT-CODES.json，完整嵌套argv及stdout/stderr在artifact-check/multiwindow-05.33.33-20261107-132746239/。初次读取entry-result.json的退出1仅表示构建尚未结束，本线因此等待；不记成核验失败。所有实际核验阶段退出0。

- `source-contract.json`: `3cc4b6789d2fce6f311db60a8d66fa496b9af49fc8c5b8a02ecb4c141e88e42f`
- `cache-integrity.json`: `a2dbad552c17c0b949a0c1523eddccaa801cba13e0756d10821627b8e9bff28c`
- `package-comparison.json`: `d10d11950e2bb63e734a905159eec51c6d7dc7b5493886121262efca947089b7`
- `final-static-checks.json`: `45347925797b3ae3e070ab2e04c8ef8e7ba904064254c3f2420beba6a6c5765a`
- `artifact-check/multiwindow-05.33.33-20261107-132746239/final-stage.json`: `e5c162494db4c3a40de91ac56592af0093a113f748737375b6f0265a4c545ac4`
- `artifact-check/multiwindow-05.33.33-20261107-132746239/independent-structure.json`: `24b34d944016344309fbaa7d19010f82c5c6285fc408811c0e9ccbdcfe812373`
- `final-input-check.json`: `2acbc8d29d312349644c643746d1a7cc4c4662a0aa1976377a848ecd417a3366`

旧V2.0.4封存清单SHA-256仍为`28e539b5aa6d6da2e3ce8b7a50a34498023ca2008d87e36578fcab4a34fa0afe`，旧ui-v205清单仍为`1ac73a86bf2b6f822587c420161a3b0e5225817a21bb11cc52499c7aeaa8a2e2`；旧交付未改。本目录OUTPUT-MANIFEST.json及侧车、OUTPUT-VERIFY.json由封存步骤生成；以成功回执及其自身清单SHA为准，清单/侧车/回执排除自循环。

本轮全部写入限于verification/g05-v206/，未修改生产、其他线、旧报告或Git；没有重建/签包、产品执行或单元测试、ADB/广播/车辆/实际采集/网络动作，也没有新会话或子代理。未遇本轮平台拦截。G05结论限定于上述两处诊断空数组防护；自然设备、长期采集、Unity消费/画面与其他几何缺陷继续按各自未验或未解决状态处理。
