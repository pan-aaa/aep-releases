# D1 r3

源码已冻结：SOURCE-FREEZE-r3.json，总摘要1bf6c362328b01014ecd5d169c1b93ff351b7d64eca75aa4b1ae2646452cd013；57文件、6差异；REVIEW-RESPONSE-r3.md逐项回应r2三个定点。完整链行新上界1006，最终1024检查仍保留。静态投影exit0，157生产前像未变。

正在做：最终r3隔离SDK/D8；宿主DEX实际handler和ABI。r2宿主验证最初权限失败、然后Windows路径断言失败均保留；修复仅将同一Path转as_posix，未删断言。r3源码变化导致在途r2验证若报source drift属预期失效，不能作r3验证。

剩余：最终编译及静态命令真实结果，全部review响应/行号，HANDOFF.md和DELIVERY.json，空间和loss边界。不会称独审已过，不合生产、不设备、不测/合成事件、不混C1。

r3 SDK/D8 generation/f-0ha5ijc9/report.json exit0（9命令），仅代表1bf6c3冻结源码。主线指出lifecycleGap取时并发边界后，已把取时放同一诊断短锁并gapAt=max(now,lastAt)，待r3a冻结；在途r2/r3完整validator如报最终sources changed属于源码版本已变，保留断言，不能冒作最终验收。最终将用r3a新报告，不削弱绑定检查。

r2 validation-r2-elevated2实际exit1是Strict readback differs，READBACK-MISMATCHES.json仅MediaStatusManager$2；SDK/真实宿主ABI、driver编译、API28汇编、DEX回读三命令均已exit0，未走到末尾源码重核。因此不把这次失败说成sources drift。根因已读实际回读：嵌套Throwable/RemoteException源区间被DEX拆分。最终比较保留原raw差异，生成类原严格比较不变；两宿主按每条完整规范化非catch行及每个边界有序异常覆盖等值核对，另直接核实际DEX handler。工具源码和SHA全部交付，不伪造严格文本完全相等。

最终SOURCE-FREEZE-r3a.json已落，总摘要8ae255461a6ba22f623258d19db73edc7c0491cdf1d0587a9aad6d25d5dd85d3；相对r3仅helper:129一行。完整r3a生成在途。未完成宿主同源验收。

r3 validation-r3-final实际exit1：compile-drivers失败，HostHandlerAudit误用了org.jf.dexlib2命名空间，真实固定apktool2.12.1使用com.android.tools.smali.dexlib2。已对照现有RuntimeDex/CandidateAssembler改为真实namespace与同款DexBackedDexFile API；候选源码/SHA不变。旧错误stderr保留，未将其解释成源码漂移。r3a最终SDK/D8 generation/f-66u267ae/report.json已exit0，最终宿主验证将用此新报告。

validation-r3a-final和audit-tool-precheck仍compile-drivers失败，实际6项API错误（真实瘦身jar无DexFile/getMethods/TryBlock/MOVE_EXCEPTION枚举字段且Iterable raw）。已用本地javap实际描述符修正：classSection、direct/virtual方法、DexBackedTryBlock、raw迭代显式cast及opcode.name。audit-tool-precheck2两命令exit0，实际旧DEX五诊断/一原注册首handler及move-exception均pass；topology-precheck两宿主指令+有序异常覆盖全部相等，$2 raw不同/$5 raw相等。两项仅验证工具预核，不能冒用为最终r3a同源产物验收。

最终validation-r3a-final2已在途，输入f-66u267ae，源码保持8ae255冻结不变；最终交付会重核实际staging两宿主SHA等冻结，记录最终validator/比较器/driver摘要。
