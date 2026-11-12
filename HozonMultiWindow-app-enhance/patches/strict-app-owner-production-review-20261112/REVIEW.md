# Owner r3 实际生产集成独立审查

2026-11-12，Asia/Shanghai。**本轮 Owner 生产集成接收；Standards 零项，Spec 零项。** 主线可继续车2歌词候选的最小融合及最终整版验证。本结论仅覆盖 `patches/strict-app-owner-mainline-20261112/` 的实际生产落点，不是下一版 APK/AEP 的发行批准，也不是实车修复成功证明。

## 固定输入与独立证据

- 实际重算 PREPARATION、APPLICATION、统一生成、验证、旧日志收据及既存复审摘要等18个固定文件，摘要与委派值相同。r2/r3 的既存审查结论作为已固定来源引用；本轮没有重复完整旧候选审查或编译。
- 12 个生产载荷（9 Java、3 Python）逐个与已接收 r2/r3 来源及其固定 MANIFEST 条目相等。8 个既有文件的生产前像与 V222 freeze 相等；4 个新增文件在旧 freeze 中不存在。详见 `PAYLOAD-EQUALITY.json`。
- 独立重算当前14,706个生产输入，对比 V222 的14,679个输入：41个既有文件变化，27个新增，零删除、零意外差异。其中8个既有源文件修改、4个源文件新增，32个既有生成 smali 修改、23个生成 smali 新增，另有 release-plan 的 reviewed 从 true 改为 false。未改变资源、SO、AndroidManifest、apktool、81个保留宿主或其他生产脚本。`metadata/aep.json` 与前像、V222均相同。
- 统一生成实际44份 Java、194个编译 class、194个生成/已安装 smali。逐个核对源文件、class、工具、生成脚本、生成 smali、安装 smali及验证汇编输入摘要。原171类集合完整保留，新增23类，81个宿主类摘要相同；9条作者生成命令均退出0。
- 生产验证器与原搜索诊断验证器逐字节比较，仅替换生成路径及其固定摘要。5条实际验证命令均退出0；ABI收据 errors 与 unresolvedInheritedMembers 为空。实际11,299个宿主 smali 摘要与验证时快照完全一致。194个已安装类与实际 DEX 回读以当前生产严格 canonical 规则独立比较一致，保留 opcode、寄存器、range及其余指令；DEX长度、SHA1、Adler32及194类集合亦独立核对。DEX SHA256：`22c8d0565ae81fede52f43f04f4910c93e5042f002057d7be475f66964438df0`。
- 主线已用已安装导出脚本执行三份既存真实日志，共10,124,673字节，两个命令退出0。本轮逐文件与r2独立导出比较：14份旧事件输出相同，包含两份Owner输出在内的全部16份事件输出相同，健康输出相同。新v7真实记录、invalid、truncated均为0，input_errors为空。本轮未重复导出、未构造事件。
- 独立审查开始与结束的全部生产输入一致，18个固定输入再次核对一致。只写本审目录；未操作生产、元数据、Git、设备、网络、应用、单元测试、旧封存或V222构建/续验进程。

## Standards（规范）

**零项发现。** 权威 Java 及生成产物准确落到主线统一生成边界，未混入另一作者的车2空行/动画候选。生产前后像、已审来源、统一生成及实际回读的链条一致。

`OfflineMusicDiagnostics` 的0–46阶段和v6搜索诊断仍在原位置；47–51为Owner阶段。v7使用slot0、flow/request0、固定数值原因与代次，实际来源为unknown/none，不保存原token、UID、动态包名、账号、歌词或异常消息。仍复用128队列、8个健康保留位、原失败/里程碑预算、5秒观察抑制、60秒留存抑制及原轮转/退避，没有另起writer。诊断异常以Throwable边界隔离。

专用导出器保留字段白名单、整行/整数范围检查、issued/retired状态约束、route0及固定原因表；限制32文件、40,000,000字节、8192行。总导出显式跳过v7 legacy解析并调用Owner导出，capture摘要有对应入口。既存真实日志兼容结果未发生变化。

## Spec（规格）

**零项发现。** 以下核查只说明集成保持已审合同；没有据此推断当前车机歌词故障的唯一根因。

1. **退休、重入与迟到回调。** `invalidate` 先清record/pending/stamp/card并推进revision，之后才诊断与同步快照通知。单项先注销再调用，其他项可被取消；RuntimeException隔离，notifying/revision屏障仍拒绝重入与旧ticket。旧Browser迟到close仅能撤销匹配的route；current保持纯读与弱holder，不查询、不重签发。
2. **生命周期提前撤销。** releaseCard、holder/root脱离、attachCard、beforeSelect、followSelection、explicit升级、目录移除均在原状态改变/seed交接之前撤销。SelectionGuard的select/reconnect在替换Stamp前撤销；原permitsStrictLyrics拒绝策略未放宽。
3. **持续选中观察保留。** 原种子、Proof、观察/成员/卡片代次及follower校验未删除。Browser.attach对continued路径不提前发布Owner；`SourceRuntime.acceptObservation` 保留最终Proof和follower资格复核、render及commitContinued顺序，之后才publishStrictOwner。失败仍执行原close/clearContinued/returned。成员更新前先通知Owner；普通稳定route在无关成员变化时保留，continued route仍依赖完整memberEpoch/Proof。相关包、选中项移除继续撤销，无关包不使稳定记录长期变null。
4. **真实身份门槛。** 仍要求本地主线程/Binder UID、真实用户0或10、Context与PM的宿主UID、原应用身份/版本/权限、原controller package和原token。getUid只使用公开getMethod/invoke，无setAccessible或其他降级；系统原token与package交叉验证，最后复核ticket、Stamp、CardLease、holder。任何读取失败继续拒绝。
5. **QQ仅作合同依赖接入。** 完整合法绑定实现随已审依赖进入类集，但扫描全部11,299个实际宿主smali，外部对该服务及嵌套类型只有QqSelectionGuard的SelectionGuard接口声明。服务类外部主动使用为0，所有open、capture及strictAppQqOwner调用点为0；服务内部84条主动引用均留在服务自身类族中。QQ Selection构造使用的包名常量已内联；没有接入provider、bindService入口或业务调用。不能把存在类定义解释成已启用QQ歌词。
6. **r3小修保留。** 空Stamp/uiId0先归为route0的单行诊断修正精确落地，既存N1/P3关闭状态保留，F1/F2结论未被集成改写。

## 接收边界与后续工作

当前release-plan仍是V2.0.22和旧生成引用，reviewed=false；这是为下一版串行融合撤销旧批准状态，不作为本次有限集成的阻断。最终融合后，主线仍需统一更新版本/生成/允许变更/发行说明，完成整版审查、冻结、完整APK/AEP构建与验包。旧V222 freeze和产物证据保持原状；本审只用其分类差异，未执行旧freeze check要求新生产与旧冻结相等。

未证项继续明确保留：原token.getUid在真实宿主的合法可访问性、正向Owner签发和生命周期/v7落盘、OEM5映射、QQ正常业务授权、完整strict provider、occurrence/request/seek/atomic clock，以及creator PID。新v7运行记录仍为0。车2合法空行保留邻句及过渡动画、候选不唯一的修复与整版最终回归均不在本审接收范围。

按既存明确委派，一名reviewer分别审查规范与规格两轴，未新增代理或聊天。证据与结论以本目录MANIFEST/SEAL为准。
