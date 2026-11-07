# V2.0.5 图标修订独立核验结果

本轮图标增量、生成记录与最终签名包的离线核验完成，通过范围绑定 **`multiwindow-05.33.33-20261107-122326148`**。相对V2.0.4 `111940565`，最终DEX只新增ShortcutButtonIcons一类，并修改两个宿主的六个方法；八个采集类与原采集Java保持。规格轴与规范轴在图标范围均未确认未闭问题，细节见[SOURCE-REVIEW.md](SOURCE-REVIEW.md)。本轮结束时间：2026-11-07T13:14:43.062071+08:00。

**整包仍有已知G05未闭环，暂缓推荐开始长期设备采集。** 几何/LCC调查线确认：已初始化/帧非null、门控G=true、非空车道入口且先前访问成功时，s_x非null而长度为0会在诊断s_x[0]读取越界；s_type[0]还有独立零长风险。诊断发生在captureOutput和ENV/NNP发送之前，局部原处理链不吞原异常，采集包装器保留原异常。静态目标为空即可产生相关零长数组，不要求构造畸形Parcel。门控关闭或更早无车道返回不进入此读。没有证明自然发生频率、进程必退、持续黑屏或车辆影响。

上述G05来自几何/LCC线的独立调查，本线只确认冻结EnvironmentData SHA-256 `b6538af23fced583debc06be97c28259733a54af385e113a7bfd53227ec971a0`及最终DEX与来源一致；没有扩大为完整几何复审或混入后续长度检查候选。补充来源原字节及SHA保存在[supplemental-inputs/provenance.json](supplemental-inputs/provenance.json)。图标/包一致性通过不能解释为整包无发行限制。

## 冻结输入与审查范围

原输入快照103项，10项交接生产摘要全部匹配。`inputs/20261107T123455452677/manifest.json` SHA-256为`df34d29e823661760f2539751b4ad34b74b1f352258095814e140ae5957f8a31`；未重采或覆盖。收尾前后冻结检查通过，全部原副本仍匹配，非Markdown生产输入无漂移；说明文档的补充变动单列，沿用原冻结规格。

相对1119的14,440个decoded源文件只有MainActivity、RoadTestReceiver和新图标类三项变化。MainActivity只改initRightFaultView/onDestroy，Receiver只改四个save；字段、类外内容、其余方法及原保存/日志前缀保持。ADAS恢复初图按已恢复选项分支，四槽映射/既有调用方状态更新、弱Activity和按钮引用、新旧owner交接、主线程防护及资源更新异常限频均通过静态审查。

权威target/java共7个文件：4采集、2既有日志、1图标。feature生成记录是5源/9类，8条既有命令退出0；本线读取固定记录，没有重跑生成。生成静态检查86方法/675调用/116布尔字段/366宽寄存器项/155局部成员项，错误0。不能混称7个源均为本轮新生成。

## 最终成品核验

| 项目 | 独立结果及适用边界 |
| --- | --- |
| APK签名与对齐 | 实际apksigner、zipalign及aapt badging/Manifest检查退出0；证书SHA-256 `30bf79743710d8e97bd6837b789cfa0cd8fe8048e37a3ef9fde6ed0275ccdb0f`。 |
| 三个真实DEX | 已从本次APK提取并确认SHA，类数5503/772/4840，共11115。classes.dex与此前独立反汇编DEX字节相同，核对后只读复用缓存；classes2/3本轮新反汇编。 |
| 相对1119增量 | 原11114类及分区全部保留；11112原类语义未变；仅一新增类、两个宿主六方法。旧11114份smali全部对原封存清单复算后才复用。八采集类语义相同，源文件另按字节确认未变；非DEX/非签名归档差异0。 |
| 相对正式185723972累计 | 11106→11115类，恰好9新增（8采集+1图标），五宿主十一方法变化；23个指定来源类与最终DEX匹配，包含EnvironmentData。非DEX/非签名载荷差异0，九个原厂SO逐字节相同。 |
| 静态检查 | 97方法/969调用/124布尔字段/367宽寄存器项/310局部成员项，错误0；34条继承Android成员诊断均为已有NavCollectionButton平台成员，未据此声称完整ART或平台验证。 |
| 反射声明 | 13类50字段的声明、描述符及访问路径检查通过；不是Android运行或来源时效证明。 |
| AEP运行库 | attachBaseContext框架super后立即接入、在宿主catch外且先于初始化；RuntimeInjector固定bundle一致，只有arm64-v8a。libaep.so SHA-256 `417485945615748b8adb875ad0ac1fcce7a9a4790b3b3a34270b8ff57064035b`，ELF/JNI/平台依赖及16KB对齐通过。 |
| AEP容器 | 本线独立`structure-signature-only`通过，只验证header/schema等结构范围；payloadVerified/envelopeVerified/apkSignatureVerified在该scope均false。本次APK签名由前述独立apksigner另外验证，不能等同AEP full解密。主线create自检记录payload/APK签名true、envelope false，作为既有记录另列。 |

三DEX SHA-256分别为`4e81a791a8ea697eb45fff95d2735e2f38f4bf63e8622486cd46ff7e210d6fde`、`60cbcf98c42086c6a5cb852d7d795c9f9c77bbd98d42be250970cf2fa7028fae`、`d0221cdc9b068071624ed8d3c27aa91a559ad9e24a87ae422eacb21663d757a4`。详细命令、stdout/stderr、清单和阶段JSON保存在`artifact-check/multiwindow-05.33.33-20261107-122326148/`。

主线完整入口2026-11-07 12:40:35.425 +08:00结束，buildExitCode/finalVerificationExitCode/exitCode均0，runtimeVerified=false。本线独立阶段也全部退出0，见[COMMAND-EXIT-CODES.json](COMMAND-EXIT-CODES.json)。旧V2.0.4封存清单SHA仍为`28e539b5aa6d6da2e3ce8b7a50a34498023ca2008d87e36578fcab4a34fa0afe`；旧关键报告未改，见[final-input-check.json](final-input-check.json)。

## 生产产物

以下四项在本线核验前后及收尾时均保持大小和摘要：

| 文件 | 字节 | SHA-256 |
| --- | ---: | --- |
| `multiwindow-05.33.33-20261107-122326148.apk` | 207071238 | `818634375d7c1d4e15b984876bd4890f74647a2188c625be8127fd5188fc3fc5` |
| `多窗口桌面-哪吒 L（EP32）-V1.3.1-2026-1107-1223.aep` | 207078178 | `1a88630ab751f21d089001fe2bae2ae2c5f466c1645bb6ca5b10436f9b8e81dd` |
| `multiwindow-05.33.33-20261107-122326148.json` | 2143190 | `bbc3c250b18a2811477a0e6eba4dff824d3c1b0b4439a2320a2ffe927ab98a2d` |
| `multiwindow-05.33.33-20261107-122326148.aep.json` | 1228 | `8af6a47f7774b8bd5d50e84ca534c61c4fcfb41592b0ffbf58dc939eb25d8a3d` |

## 证据摘要与交付边界

- `source-contract.json`: `fb0ddca61ce0bccea1149d32fae280465d471f6cc44597616f80473cea83d460`
- `collection-artifact-comparison.json`: `6bb2d1aea2607462dca7a5edf07ab4d7f4f61957404a6c13946fb6b2f1295cb6`
- `SOURCE-REVIEW.md`: `32b5880b1b653eab3f01726614c2273c6b952ec5d1fcb649786e2322f0b095d9`
- `artifact-check/multiwindow-05.33.33-20261107-122326148/final-stage.json`: `6254ba1f4914138f101a5c018ea1e8951808cc43fefe68a28517a0777223dc2f`
- `artifact-check/multiwindow-05.33.33-20261107-122326148/compare-stage.json`: `836fe119cc3ccec04c77411544cc9ee65df5d81650dfb5feca926baff4b71860`
- `artifact-check/multiwindow-05.33.33-20261107-122326148/reflection-abi.json`: `62efbe552e0bf1f1f7c9b433ffdd5808f21ee5ff3f5f0cab8558b18c56a55990`

`OUTPUT-MANIFEST.json`、`OUTPUT-MANIFEST.sha256`和`OUTPUT-VERIFY.json`由后续封存步骤生成，记录本ui-v205目录交付文件及复算结果，排除清单/侧车/回执自身以免循环引用；以回执成功为封存完成证据。

此前平台中断后，用户明确授权一次正常接续，本轮恢复成功且未再遇平台拒绝；没有循环重试或更换路线。全部写入限于本ui-v205子目录，未修改生产、旧验收或Git，没有生成/构建/签包、单元测试、产品执行、ADB/广播/采集/车辆操作、网络、上传推送发布、新会话或子代理。

实车导入、ART类加载/反射、重启恢复图标、实际点击/广播、昼夜显示、偏好持久化及长期采集仍未验证。采集文件契约和保存预算可供回收分析准备使用；当前G05未闭环，不据本轮通过推荐启动长期设备采集。
