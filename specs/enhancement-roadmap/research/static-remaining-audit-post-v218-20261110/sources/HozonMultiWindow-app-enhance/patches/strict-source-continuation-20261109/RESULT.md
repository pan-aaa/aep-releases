# 工单10严格供词独立续作交付

2026-11-09，Asia/Shanghai。**V215 独立快照和本轮静态候选已可审查；QQ 仅实现原始服务连接，四音源严格供词仍未闭环，工单10保持 open。未集成生产、未出 APK/AEP、未上车。**

| 交付 | 本轮结果 |
|---|---|
| V215 独立依赖 | `SNAPSHOT-READY.json`；11,486 文件，11,229 项宿主 smali/Java 与 V215 冻结集合和摘要双向一致；包含冻结 `.work/feature-generation-rpxi0xbm` 全部材料、SDK/D8/apktool、验证模块。固定 JDK 路径和九项工具摘要见最终验证报告；Python 摘要见旧 TOOLS。 |
| 生成材料溯源 | `V215-GENERATION-AUDIT.json`：按原生成报告验证 343 项工件摘要，包括 94 class 输入、94 生成类及对应宿主、28 Java 原源/生成源、DEX 与宿主合同。 |
| 汽水新增调查 | 请求信息真实写者为 Playlist/Artist 队列响应链，ID 来自响应 logId，时间来自 server UTC；同一 context 批量传播、可变填充及复制继续复用。这些不能当播放 occurrence/单调源时钟。17 新方法不在旧 165 清单中。 |
| 风火轮新增调查 | RNTP wrapper → Media3 C0/T0 的 seek 预测/队列/计数应答和 y1 实际进度写者；补 period/window 序号 e1/F$b 的分配与复用。底层确有序号，但未证明随原歌词任务传播，也不能把汇总 count、Promise.resolve 或 t/s/t 双读当严格完成/原子快照。Hermes v96 原歌词任务缺口仍在。 |
| 精确证据 | `METHOD-INDEX.md/json`、`METHOD-DELTA.json`、`method-evidence-01/`：53 方法、16 类，smali 原字节切片、原 DEX 指令字节/文件偏移、全部指令/code-unit 偏移；原 APK ZIP 条目逐字节匹配、独立代码区长度一致。 |
| QQ 新候选 | `java/.../QqServiceBinding.java`；真实选择 guard、用户 0/10、UID/token/generation、组件/权限/signer 检查、后台 descriptor、超时/死亡/销毁/断连释放，无自动重连。不发 QQ 业务命令，不断言正常授权，不生成默认 Sampler。 |
| 最终静态验证 | `verification-04/report.json` passed：真实 SDK javac/javap、D8 min28；旧 11 源 + 新 1 源得到 60 类；真实 V215 原 94 类 + 新 10 类得到 104 类。11,199 个宿主与 6,270 个 SDK 类供 ABI 解析；对 104 类检查 681 方法、4,156 调用，0 错误/0 未解析；隔离汇编回读一致，原 94 类定义/字段/方法全文保持。 |
| 独立审查 | code-review 技能两路只读代理。规范 0 未解决发现；规格首轮 1 个 P1（主线程 descriptor 阻塞）已修正，复核 0。全集门禁建议已加固，实际快照无缺失或夹带。详见 `REVIEW.md`。 |

`FINDINGS.md` 给出写者/队列/消费者矩阵和缺失合同；`INTEGRATION.md` 给出真实接入前提和限制。QQ 原始 Binder 不是可撤销业务授权；主线必须在选择撤销时 close 并丢弃旧引用。底层 descriptor IPC 若阻塞无法强制取消，最多占住一个 daemon worker；主线程超时独立执行，后续 probe 拒绝关闭。没有设备运行证据支持更强结论。

旧 `INPUTS.json`、原失败脚本/日志和前两轮成功证据保留，原 import 失败发生在 main 前、未产生持久化 report 的事实也明确记录。新增输入另用 V215/SUPPLEMENTARY/STRICT-COMMON 清单，不改旧收据。早期 `PRODUCTION-BEFORE.json` 只代表旧观察；后续复核完全使用本目录快照，不要求主线生产目录继续等于 V215。

所有本轮写入限于本目录。没有生产/共享 map/worklog/index/Git 写入，没有网络、ADB、私有缓存读取、SO 修改、单元测试、应用/native/JS 执行、播放器出包或部署。隔离 DEX 只作结构证据。SDK/寄存器检查不等于完整 ART 数据流验证，也不覆盖设备行为、真实正常授权或实际 source instance/seek/clock 合同。

最终封存入口为 `REVIEW-READY.json`、`OUTPUT-SHA256.json` 和 `FINAL-VERIFICATION.json`。主线可独立接收这些静态材料；严格适配放行仍须满足 `FINDINGS.md` 的源端合同。
