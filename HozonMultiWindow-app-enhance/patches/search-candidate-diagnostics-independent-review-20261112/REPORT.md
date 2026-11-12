# 搜词候选诊断独立审查

日期：2026-11-12。审查对象为 `patches/search-candidate-diagnostics-20261112` 原封存，不包含主线正在准备的新 r2。

结论：**需修订，当前候选不可直接集成。** 共 2 项 P2：诊断在 finally 中缺少调用方异常隔离；跳过特定长度的超长 v6 行会吞掉下一条有效旧日志。精确位置、触发条件、依据和最小修订见 `SPEC.md`。这两项均已通知主线；原候选、生产及已有证据未修改。

## Standards（规范）

未另发现规范硬违例或需单独登记的坏味道；详情见 `STANDARDS.md`。没有新增代理，两轴线由本人分别完成。

## Spec（规格）

F1/P2：`HistoricalLyricsClient.java:157`，以及 `SearchCandidateDiagnostics.java:73`。`record` 内部捕获覆盖不到进入方法前的静态初始化失败，失败回报自身也无二层保护；原返回或异常可被新增 finally 改写。需要调用方保护完整调用，并保护失败回报。

F2/P2：`candidate/scripts/offline_music_export.py:217`。已含换行且长度为 65537 的候选行仍触发续读，额外消耗下一条日志。需要仅在未读到换行时续读。

## 实际核验与证据边界

本次实际执行了候选 `seal_candidate.py --check`，exit 0，864 份文件及三个外部摘要匹配；另用 `audit.py integrity` 独立重算完整封存、42 份生产 Java 输入、43 份编译叠加输入、生成报告/工具/宿主/类文件/DEX 摘要和 171 个生成类。仅 9 个生成 owner 改变，全部属于 HistoricalLyricsClient、OfflineMusicDiagnostics、SearchCandidateDiagnostics 三个家族。

本次重新读取 11274 个当前生产 smali 定义与 6270 个真实 SDK 类定义，覆盖候选后执行静态 ABI/调用字数/参数检查，错误和未解析继承成员均为空。对 171 个已保存生成类、汇编输入、DEX owner 集合和严格回读重新比较，一致。未重新运行 Java 编译器/汇编器；原先 5 条编译/汇编/回读命令的 exit 0 证据来自封存记录。

本次重新核对两份真实保留车2日志摘要，并将封存中 12 份旧输出逐字节比较，均一致；未再次运行离线导出，原先两次导出 exit 0 来自封存记录。新 v6 真实记录仍为 0，因此新格式合法/畸形/截断/恢复后缀/预算分支仅作静态检查，不能称已通过动态边界验证。没有单测、伪造事件、应用模拟、ADB、网络、APK/AEP 构建或 Git 操作。

固定 Python 为 `E:/WorkBuddy/resources/vendor/python/python.exe -X utf8 -B`。本次所有写入均在本审查目录；结束时复核生产输入、宿主及原候选封存仍匹配。本审查目录另行生成 MANIFEST/SEAL，不能替代原候选封存或批准集成。

诊断能力不解决 request72 具体版本/专辑身份、候选歧义、偶发清屏、空行、纵向过渡或整个路线图的运行时验收。没有进行实车验证；静态通过项和两项 P2 同时成立。

计数：Standards 0；Spec 2，最高 P2；集成决定为 `revise-before-integration`。
