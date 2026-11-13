# V224 唯一 builder 发行准备核查

当前仅准备，不构建、不核验旧冻结、不改生产/metadata/冻结/Git。唯一 builder 仍为 `01a1b52c-b023-7ea1-a393-445e36c96569`，主线协调为 `01a1b16b-8c6a-7ee3-92f2-d395f939e163`。当前具体摘要、资源计数和未交付项见 READINESS.json。

唯一完整入口仍是工程根目录运行：

```powershell
& 'E:/WorkBuddy/resources/vendor/python/python.exe' -X utf8 -B 'E:/muwindown/HozonMultiWindow-app-enhance/scripts/build_release.py'
```

入口依次执行原契约/前置检查、原 build_aep 全阶段、最终签名 APK 全 DEX 核验及 AEP 独立结构检查。不能以直接 build_aep、单独签名/封包或已有成品替代。新 build-id 和时间由入口生成；获授权后仅完整执行一次，失败保留真实日志及退出码，不自动重跑。

## V223 实际基线与内存合同

相邻发行基线固定 V223 `multiwindow-05.33.33-20261113-034027526`，APK SHA256 `9352c2815f85b91486dd1335511227e11c1056df12e31eeb6ac457d79f9f0481`。正式接收为 `patches/v223-protection-union-recovery-root-20261113/FINAL-RECEPTION.json`；车1启用为 `.work/car1-v223-deploy-20261113/DEPLOYMENT.json`，2026-11-13 11:49:23.342 原生增强成功。用户同源歌词/状态恢复的正向反馈与跨独立应用切源仍 open 分别记录；不能把待审 OEM 诊断当作业务修复。

原 V223 完整入口 build/final/entry 为 0/1/1。04:07:06 原 JVM 在处理 classes2.dex 的初始化阶段 native mmap 266338304 字节失败，默认 MaxHeapSize 4238344192 字节（4042 MiB）；随后 Python 解码错误遮住原子进程输出。原 Java 数值退出码未留存。root 在新审计保持原工具与四成品，只在 scratch 隔离后给原 JAVA_TOOL_OPTIONS 追加一次 ` -Xms32m -Xmx512m`；原完整核验、相邻 V222 比较、冻结前后及独立集合后检均为0，之后正式接收。还用了独审的保护集合并集适配，未覆盖旧审计或原退出码。

当前完整入口第83行仍硬写：

```text
-Djava.io.tmpdir=NEW_AUDIT/temp -Duser.home=NEW_AUDIT/java-home -Dfile.encoding=UTF-8 -XX:-UsePerfData
```

它会覆盖外层 JAVA_TOOL_OPTIONS，并移除 `_JAVA_OPTIONS`、`JDK_JAVA_OPTIONS`、`CLASSPATH`。最终核验器又读取 invocation.environment。因此外层 export 或 PowerShell 设置 heap 不会自动传入完整构建。下一版须由主线在新冻结前明确、独审并绑定资源环境集成：原属性逐字保持，仅追加上述32m/512m后缀，或另交获审外置适配。这里未改工具，也未擅自创建替代入口或更改门禁。512MiB是既有获接收的核验设置，尚不能保证下一版 apktool/D8 等所有阶段在同一上限下通过；若出现真实内存错误，先保留证据再由主线处理。

## 空间预算

只读取 C/D/E 可用计数及当前内存，没有扫描全盘或 .work/patches，也没有复制大缓存。完整出包预算以既存 V223 SPACE-MEASUREMENTS/SPACE-BUDGET 的真实历史测量为依据：历史新写基础约2.924GB，增量余量从10%提高到25%，另留1GiB，计算约4.728GB，准备门槛向上取5GiB。签名APK、AEP、保留构建工作、完整核验/1857累计比较和相邻V223比较均包含在估计内。READINESS.json记录本次真实空余值；最终源/类规模固定后、启动前再按新冻结及资源计数确认，预算是估计而非磁盘保证。没有执行旧冻结检查来追查已依法去重删除的历史AEP。

## 主线启动前必须交付

1. 实际获审业务差异及融合接收摘要：吒友循环/收藏在当前V223上的精确融合、OEM诊断五项修订正式审结；明确哪些是功能、哪些只是诊断。没有实际变更不能出无变化包。
2. 最终生产快照、真实Java/生成smali集合、统一generation报告、真实SDK/宿主ABI与严格回读validation报告，全部给路径及SHA256。数量以新报告为准，不沿用197/238作为新版本硬门槛。
3. 新元数据实际应用收据、AEP描述与release-plan的精确差异/摘要；稳定作者公钥、enhancementId、VIN激活、车型/兼容条件沿用。1857累计previousRecord保持，V223为另行相邻对比基线。
4. 整版独审RESULT/REVIEW/MANIFEST/SEAL，阻断0或有root明确接收且固定的外置门禁。JVM环境控制如集成到入口或适配也须一并获审。
5. 新批准收据、新FREEZE.json、冻结驱动及其来源清单摘要、inputSetSha256、输入数量、sourceCommit和唯一builder绑定。完整输入及证据应按实际并集保护，不再假设原保护集合天然覆盖冻结全集。
6. root明确只授权一次完整构建的启动消息，绑定最终入口/核验器/环境合同/冻结/审查摘要、磁盘及内存就绪。当前没有这一授权；不能使用V223旧冻结启动V224。

获授权后的顺序为新冻结前检 → 原唯一完整入口一次 → 新冻结后检 → 最终四成品实际摘要/大小与原审计终态 → 相邻V223全ZIP/DEX/既有类方法及声明比较 → 主线接收。比较沿用原严格canonical/normalized，包括已补全的outside_methods名称绑定；资源、Manifest、SO和稳定身份按实际差异解释。部署另由主线安排。
