# SR 主线准备独立审查

**准备审查通过，Standards / Spec / Tools 均无新增问题。** 结论只适用于本报告固定的 23 份 before/proposed/diffs/收据/准备脚本：与已审 r2 和最小集成清单一致，可供主线按前像重核后推进源码应用及生成。生产应用、完整生成闭包、最终 APK/AEP 和设备验收仍未完成，不是 SR 救机结论。

固定依据：

| 材料 | SHA256 |
| --- | --- |
| 最小集成清单 SHA256.json | `ae97740b59b35bc919097eceeeee7b608cdc0d6ec468df09d24abdd8cbd94736` |
| r2 候选 SHA256.json | `63494254ffb12777a982db7b836a55308f7c53d47e50263c784e97aecf3b33f9` |
| r2 独审 SHA256.json | `6ddc8fdb952a82ac8c5fddea5e68c33782196698b189f1a0d9332a080fee8296` |
| 本次 PREPARATION.json | `98ea69ad4ac3e704aa1fb00c84d424c9a157686f8456d13299dff8236b790f87` |
| 本次 prepare_application.py | `88400d327130753f10a19bfa05ffa53225a1f23c39f25b0a9a96b60c2ca4212d` |

准备目录自身没有作者封存清单。本独审完整快照其 23 个文件并生成 PREPARATION-PINS，开始/结束重新核对集合及摘要未漂移；因此接受的对象是该精确快照，不是未来同名目录的任意版本。集成清单、r2 和旧独审的完整固定载荷均重新核验，旧封存只读。

## Standards

通过，0 项发现。

四个宿主通过方法级重建，没有以旧整文件覆盖当前来源。独立解析原始方法字节，核对 9 个选中方法和 12 个新增助手；114 个未选方法逐字保留。独立按原方法 span 只替换选中方法，再按签名顺序附加新增助手，可逐字重建 proposed。原有方法外字节完全保留，额外差异仅为每个新增助手前的一个 LF 分隔符。

各 proposed 宿主的整文件摘要与原候选摘要不同，但方法集合及每一个方法文本都相同；原因是原候选和主线准备的助手排列/分隔方式不同。不会用这项整文件差异冒充业务差异。相反，若主线应用后整文件不再匹配本次 proposed 摘要，须重新审查实际差异。

Java 权威源和离线配套文件采用已审精确字节；没有改动 OEM SO、签名、身份或行为。生成类尚未复制到 proposed 或生产，没有用手改生成 smali 冒充 Java 生成。prepare_application.py 所使用的 method_delta/parse_methods/outside_methods 来源均固定；outside_methods 本身规范化空白/注释，独审另外做了更强的原方法外字节核查，未依赖它证明字节保留。

## Spec

通过，0 项发现。

8 个直接目标与清单 productionFiles 完全一致：4 宿主、TurnDiagnostics.java、SrRoutingDiagnostics.java、2 个离线脚本。5 个现有文件前像匹配，3 个新直接路径均缺席。所有 before/proposed/diff 摘要重新计算，diff 精确匹配；没有额外生成文件混入 proposed。

宿主 9 个选中方法去除原有 sr_route_candidate 新增标记块、恢复原 locals 后，原业务指令、元数据和原异常相关文本逐字还原；12 个助手与已审版本逐字相同。完整方法文本转移保证没有引入新的分支、catch 范围、异常对象转换或参数交换。保留既有判定：准确 Runnable 一次调用、inline/重复调用行为、原 Throwable 同一对象重抛、同步局部作用域和实际页守卫/字段写点均来自原已审候选，没有在准备阶段改变。静态文本证据不升级为 ART 或时间行为通过。

TurnDiagnostics 与 SrRoutingDiagnostics Java 分别与原候选权威源码相同；新 exporter 与固定 r2 replacement 相同，IO 接缝与原已审副本相同。stage15/a24 仍是 EP32 原 page index 0/1，布尔域和 missing 域分别保留。SCHEMA 和 write_schema 的 r2 三文件合同与清单 overlays 一致，并按约定只作证据，不映射到生产根目录；旧 SR-OBS-001 关闭范围仍只是固定 r2 静态合同。

SrSurfacePositionDiagnostics、RoadTestLog、ThreadUtils、FlingRunnable、三个原 lambda 等 unchangedDependencies 均逐一匹配当前生产和固定快照，开始/结束重核。原业务回调、旧日志格式和线程/共享预算不由本准备扩大。

闭包清单恰有 21 个生成描述符，候选每个 .class 与清单一致，均绑定固定 build-r4 来源：13 个现有类里 9 个候选字节相同、4 个候选字节变化；8 个新类应缺席。未漏掉 TurnDiagnostics$SrObservationEntry 或 SrRoutingDiagnostics 的内部类，也未包含 compile-only stub 或整份 DEX 替换。

## Tools

在本次准备/来源静态范围通过，0 项发现。

独立审查脚本实际 exit0，完整命令和 stdout/stderr 保存于 commands/independent-preparation-r1；它不 import 或执行候选、准备脚本、生成器或消费者。没有重跑 prepare_application.py。97 项来源清单、固定三份完整封存、8 目标、21 方法、21 生成条目及依赖在本目录快照固定；已完成部分与待做部分分别记录。

本次补充只读扫描当前 3 个 smali 根共 **11,241 个 smali 文件的真实 .class 声明**，记录每份完整文件的长度、摘要和描述符。所有声明可唯一解析；对于本次相关闭包：13 个现有描述符各仅出现在指定生产路径一次，8 个新描述符在所有根中均未出现；没有额外同族 descriptor；4 个宿主 descriptor 也各唯一。闭包候选描述符恰好 21 个，与预期族完全相同。详见 SCANNED-SMALI-PINS 与 DESCRIPTOR-CLOSURE-REVIEW。

PREPARATION 中 descriptorPathUnique 原本只是文件路径核对，本报告不把它提升成全 DEX 事实。上述新增证据只覆盖当前 smali 源的真实声明，**不证明最终二进制 DEX 的描述符唯一性、调用/字段闭包、method-ID 上限、签名或 ART**；生成后仍需正常最终包门禁。当前生成 metadata 的 minApi28、smali_classes3 和受影响两个 packagePrefix 也被只读核对，但未由此宣称新类已生成或已纳入最终包。

扫描记录各文件在本次顺序读取时的摘要，不是文件系统原子快照；准备集合与相关前像/缺席已在审查结束重核。主线稍后应用时仍需重新核对，不把较早读取的状态当作永久保证。

原 build-r4 编译及 21+4=25 类隔离汇编/roundtrip 是此前审查的历史证据。准备中的方法/Java未改，故未重复编译；本次没有新构建/消费者运行/日志样本/单测/设备动作。曾有一条只读元数据打印命令把 SOURCE-PINS 的 dict 误按 list 切片，退出1；修正后读取其 files 字段，不用于通过性断言，未改变材料。正式独立审查命令第一次即 exit0。

## 主线接收与保留边界

1. 只接收本次精确 proposed 快照；应用前重核当前前像、全部新增路径和相关 descriptor 缺席。其他会话若已改变输入，不可套用旧结果。
2. 应用 8 个直接目标后，通过既有 Java 生成链绑定完整 21 类族，按清单保留 9 个相同类、更新4个现有变化类、增加8个新类；不得遗漏或整体替换 DEX。相关生成 metadata、release-plan、aep 身份/版本仍由主线决定并审查。
3. 对应用/生成的真实产物重新固定摘要和差异，完成正常最终签名 APK/AEP、多 DEX 与原厂/无关类保留验收。本准备通过不能代替该阶段。
4. 原候选、r2、原独审、当前独审和已接收 V218 成品保持各自证据身份；本次不改 Git、不写生产或设备。SR 根因、恢复、真实正样本均仍未证，正样本为0。

正式结论：**pass_preparation_only；准许主线在前像未变前提下推进下一阶段，不作最终发行或设备恢复接收。**
