# V2.0.8 同成品核验修复

基线提交 `1bbb8d5255fd2ea63ade1612e1cd82fbb86cf51d`。原发行 `multiwindow-05.33.33-20261108-154055052` 构建退出 0、最终核验及入口退出 1，失败在 `MediaManager.getSourceName(I)Ljava/lang/String;`。

协调已授权有界解冻必要 scripts/metadata 核验文件，要求保留旧 FREEZE、原失败审计和已生成成品；target、版本、资源白名单及＋增量不动。无单元测试、设备操作或再次构建。

根因：旧 normalizedSource 仅识别 sparse-switch 的 return 后对齐，且把 packed-switch 表中的 case 目标误当作标签声明，丢掉了有序分支表。

最小修改：

1. `metadata/build-baseline.json` 只替换 normalizedSource；严格区分标签定义和 payload 项，保留 case 顺序、键、目标、异常表及普通 nop；只处理紧随 return、没有标签入口、紧邻完整合法且被正确 switch 引用的不可达对齐 nop。未知或有歧义的 payload 不放行。
2. `scripts/build_release.py` 增加明确的同成品续验选项；默认构建路径保持。
3. `scripts/reverify_release.py` 核验旧冻结、旧失败、固定成品、精确授权核验文件差异和新冻结后，在新目录执行原 `verify_release.py` 全流程。旧 invocation/protectedHashes 不改写；新 invocation 仅记录明确允许的旧→新核验输入，不盲目刷新保护摘要。
4. 本目录保存可读规范化源、真实 DEX 检查、全提取成品对比、解冻/重冻结收据、审查与交接。不得把重验结果回写成原入口成功。

验收：原方法的真实 DEX 指令偏移和 10 个 case 均核对；实际源/最终提取全部对应方法比较；普通 nop 和 payload 表完整保留。原成品全 DEX、资源、运行库、签名与 AEP 检查由唯一出包线在新审计完成，主线不自行重跑完整构建。
