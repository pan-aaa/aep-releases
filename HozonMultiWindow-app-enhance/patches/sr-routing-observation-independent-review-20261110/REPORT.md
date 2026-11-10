# SR routing observation — independent static review

结论：**要求修改后复审，不接受当前候选合入。** 固定候选清单摘要为 `3fa96c5be0fa45423bdff7493536f9fd97003a9f173e25cad676eeaed5730849`。Standards 通过，Spec 有 1 项 P2 问题；Tools 仅在实际隔离编译、ABI 和汇编证据范围通过。没有 SR 根因、救机或恢复证明，实车正样本仍为 0。

按主线既定委派，本会话独立完成三个轴，不创建子代理。本目录为唯一写入范围。没有生产/候选作者文件、原封存、Git 或设备修改，没有完整 APK 构建或单元测试。用户本轮要求已转交「主线推进」统筹修复、接收其他现有会话成果及尽快出包；该协调不扩展本独审的修改范围。

## Standards

0 项确认问题。采用仓库规格、app-enhance SOP/smali 约束及 code-review 的启发式基线；工具已执行的格式/寄存器检查不重复当作风格发现。

- 4 个宿主、9 个选中方法：去除明确新增块并恢复 locals 后，原方法文本及摘要逐字相同；114 个未选方法逐字相同；方法之外声明保持。原方法未以 v 寄存器显式引用因 locals 扩展而移动的参数槽。12 个新增宿主助手隔离诊断异常。
- TurnDiagnostics 只增加独立观察提交/工作项及两字段；逆向移除后权威旧 Java 完全相同。SrSurfacePositionDiagnostics 和复制的旧 IO 接缝均保持原字节。没有增加车辆控制、强制页码、坐标回写或恢复动作。
- 数值数组和重复 guarded 助手有明确的有限日志协议、宿主异常隔离目的，未据此报告 Primitive Obsession 或 Duplicated Code 硬性违规。映射不一致作为下方规格问题报告。

证据：`INDEPENDENT-METHOD-PRESERVATION.json`、`HOST-ADDITIONS.diff`、`INDEPENDENT-CHECKS.json`。

## Spec

**SR-OBS-001 / P2：EP32 页返回观察值 24 被自己的消费者拒收。**

`candidate/target/decoded/smali_classes2/com/hozonauto/multiwindow/MainActivity$10.smali:215–218` 在原 EP32 `setOverridePage(index,true)` 返回后，把 `v5=0x18`（24）、原页索引 `v0` 传给新增 `sRoutePoint`。`SrRoutingDiagnostics.java` 的 `point` 保留这个 originalStage 为 stage15 的 a，b 为原页索引，未进行谓词转换。索引由原分支产生 0 或 1。正常 admission 后，该调用可提交新标签的 a24 观察。

但 `candidate/scripts/offline_sr_observation_export.py:115` 只允许 a20/21/22/37（布尔）或 a101/102（返回点）。`SCHEMA.json` 的 stage15 说明也漏掉页索引 24。于是消费者对合法自产记录执行 `require(false)`，归为 `invalid_stage_fields`；继承 IO 的主入口在 `validationClean=false` 时返回 2，导出表现为 partial。这违背 REQUIREMENTS 的独立版本化消费者和路由退出观察要求。预算可能导致记录缺失，不能据此认为不一致无害。

触发条件为无故障、EP32 且 split_float_layout 存在，原选页调用正常返回，并有请求/事件/写入预算。此结论来自生产者 smali、生成 Java 和消费者 AST 的静态数据流；没有执行消费者、制造日志样本或声称现场命中。阶段口述曾错写为 EP40/41，已在正式报告前向主线更正；实际是 EP32，见 `PRODUCER-CONSUMER-CONTRACT.json`。

建议候选作者在新修订中明确纳入 stage24 的原页索引语义，同时修正消费者、schema 和对应静态合同核查；或者按规格重新决定是否保留该新增观察。保持原有 turn_diag、业务选页和其他日志行为。修订后重新封存与独审，当前封存保持原样。本会话未修候选。

其余已检查的限定范围：

- 每次 Envelope.run 仍调用原 Runnable 一次；inline 调度先执行再返回的顺序可保留，重复 run 产生同请求的新 call；无取消、detach 或过期门槛。原异常通过生成的 `throw p0` 及宿主 catch/rethrow 传回同一对象。
- 入口只携带准确 Runnable 上的本地请求；ThreadLocal 作用域保存/恢复同步父调用，未用上一事件、时间邻近或全局 current-request 补链。诊断分配/准入失败允许缺行；普通故障不作为恢复证据。
- ancestry 至多 24 节点、34 槽；started/complete、获取掩码及异常/时间/搜索/循环结束原因分开。owner_match 为当次引用比较，hash 只作提示；getGlobalVisibleRect=false 时矩形保持 missing；global/root 矩形与 screen 坐标分开。
- 搜索 64 节点/深度 8，2ms 为合作式预算，不能抢占平台 getter。UI 弱槽 16、每 owner 每 phase 2 次、进程 capture 16；phase2 始终显式不关联请求。
- 请求 128、每请求 call16/event32/depth8；观察写入 512、同时 outstanding8、共享队列64/attempt4096/初始16/每秒4。复用现有 AbortPolicy 单工作队列，提交拒绝释放 outstanding；原诊断可用量受共享预算影响，已在 schema 明示。没有新线程/轮询/强 View 注册表。
- 新消费者只认新标签、显式 process/request 键，不推断车辆事件。继承 read_input/main/Output 的排序只依赖仍存在的 fields process/mono_ns/seq；ObservationScan 已覆盖 observe/summary，文件/行/输出预算保留。

## Tools

隔离证据通过，0 项确认工具错误；这不覆盖消费者规格问题或实车运行。

- 独立完整重算 787 个候选载荷文件、13,917,680 字节，根相对排除仅 SHA256.json / SEAL.json，嵌套同名文件纳入。固定修正封存有效，撤回旧封存不被接受。原首次验封错误仍保留在候选 SEAL-CORRECTION 和主线历史档案。
- 78 个作者来源 pin 同时匹配原路径和冻结快照；其中 68 项 target/scripts 绑定原 V218 FREEZE。主线独立验包修正涉及的两个发行验证脚本不属于本 SR 应用源修改。
- 10 个实际 JDK/SDK/D8/apktool/Python 工具路径、长度和摘要重新匹配。build-r4 的实际 12 条命令均为 exit0，完整命令和 stdout/stderr 被复制固定；未重新编译以重复既有充分证据。
- BUILD-SOURCES 与当前固定候选字节一致；3 份 Java 形成 21 个真实程序 class/smali，D8 min-api28。OEM stub 仅作 classpath，未列入 D8 程序输入；5 份 HOST-ABI 对真实 public 成员。SDK public 调用及 1,890 个符号调用/字段解析证据保持无 unresolved，受保护接收者完整数据流等限制沿用，未升级为 ART 证明。
- 21 个生成类与 4 个宿主组成 25 类隔离汇编，输入与 combined 副本逐字一致；两次 roundtrip 的 25 个文本独立一致。三份 DEX 的 SHA1/Adler32 重算通过。生成 Envelope 恰有一个原 Runnable.run，rethrow 的唯一指令为 `throw p0`。

`ISOLATED-BUILD-REVIEW.json`、`TOOL-PINS-CHECK.json`、`ROUNDTRIP-PINS.json` 给出独立派生证据。作者 339 个静态检查均通过的记录并不覆盖 stage15 所有实际生产值；独审因此仍拒绝规格接收。没有将校验器 exit0 当作无缺陷保证。

## 实际命令与边界

`commands/` 保留固定作者完整性校验、独立快照/字节检查和合同核对的实际 argv、UTC 开始结束、stdout/stderr 摘要及退出码。独立合同核查 r1 因本审查脚本的跨方法正则错误退出 1；收窄到单一方法并去除注解后 r2 退出 0，仍报告同一 a24 缺陷。r1 失败未删，属于审查辅助脚本修正，未修改候选或断言来掩盖候选问题。

运行、全量 APK、最终签名、AEP、完整主线闭包和 SR 恢复均未验证。本报告不能替代主线最终出包验收；本次只应作为要求修改静态观察候选的收据。救机判断仍需真实故障轨迹和经授权的恢复验收，解除增强不是这次静态审查的前置条件。
