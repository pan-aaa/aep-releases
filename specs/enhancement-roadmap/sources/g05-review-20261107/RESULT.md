# G05最小防护候选独立审阅

日期：2026-11-07（Asia/Shanghai）。**结论：可供主线按固定输入摘要集成，未发现本候选的增量阻塞。** 本轮只审阅候选，不证明修复已在生产/最终包生效，也不代替设备验收。原07/11/12调查的RESULT、manifest及155项封存文件保持原字节；本轮所有新增证据仅位于`geometry-lcc/g05-review/`。

## 核验对象与结果

| 项目 | 独立核验 |
| --- | --- |
| 基线 | 主线指定V2.0.5 `multiwindow-05.33.33-20261107-122326148`的EnvironmentData输入；该类原字节亦与封存V2.0.4相同。本轮不对V2.0.5整个包重新验收。 |
| before类SHA-256 | `b6538af23fced583debc06be97c28259733a54af385e113a7bfd53227ec971a0`，152003 B |
| candidate类SHA-256 | `797d9133d5f580a594304a287a8ba2b23dcafdf7bc3699f3e39db799c486302d`，152084 B |
| 方法SHA-256 | makeDecisionPts原`c703eb011488320890d2d5b7d9ac2cc07475804a98b4298364c5e5e2e5bdd252`；候选`846cf35f7909ad2530c7f77f6b73cceadb3c4555a2c429de9d7334eba3ca6081`；主线声明与独立复算一致。 |
| 修改范围 | 31方法中仅makeDecisionPts变化，另30方法与方法外原字节完全一致；只增加两条if-lez和一条array-length，无新标签/字段/调用/try/catch，locals仍15。 |
| null/空/非空 | 已抵达诊断块后，null沿原跳转；空s_x保留sLen=0并跳过sx0/st0；s_x非空而type空保留sx0并跳过st0；均到原cond_18继续。两组非空时仍以索引0读取，原日志和产点数据流保持。 |
| v5与合流 | s_x复用原len值；type新len写v5后，非空路径原const0恢复索引。cond_18后v5在使用前被日志tag覆盖，随后两条几何分支各自重新定义步长；C1–C3、stopD、lat、hit寄存器不被新指令触碰。 |
| cond_18 | 候选3160，后缀与原相同：日志尾部→LogUtils.i→产点→grid→诊断。不是提前return；仅省略不可读首项字段。 |
| 静态门禁 | 独立读取本地类声明上下文、覆盖候选单方法：0错误、0未解析继承成员；1方法/35调用/5布尔字段/8本地成员。边界保留：非完整ART/平台/JNI ABI验证。 |
| 离线组装与回读 | before、candidate各自组装为单类DEX并反汇编，31方法及类外声明规范化匹配；javac和两次Java命令均退出0。没有加载或执行应用类。 |
| 生产/旧交付 | 捕获与结束对账记录输入是否漂移；原交付SHA清单保持。生产写入、git写入、产品/单元测试、设备/车辆/网络动作均未执行；未开代理。 |

详见 [路径与寄存器审阅](E:/muwindown/specs/enhancement-roadmap/parallel-20261107/geometry-lcc/g05-review/PATH-AND-REGISTER-REVIEW.md)。九种null/空/非空组合是静态控制流推导，未构造执行产品输入；若更早的旧数组/几何缺陷导致无法抵达诊断，不在本防护的解决范围。

## 集成意见及未决项

主线可在before类/方法摘要再次匹配后应用这份精确候选，并将该方法纳入发行差异合同。该候选对G05的两处诊断空数组读有充分防护；不需猜测坐标或Unity缺口格式。原异常传播策略保持，没有新增catch；采集开关关闭时本段仍可能执行，防护不依赖采集启用。

G01—G04/G06—G09保持未解决，不能把G05通过改写为“几何算法已修好”。单类组装和定点静态门禁不能证明完整ART类型验证、最终签名APK/AEP接线、设备触发频率、进程恢复或画面效果。主线集成后仍需按唯一完整构建与最终包链核验新修订；本轮没有执行或替主线宣布这些阶段完成。

## 证据与输入输出摘要

- [INPUT-MANIFEST.json](E:/muwindown/specs/enhancement-roadmap/parallel-20261107/geometry-lcc/g05-review/INPUT-MANIFEST.json)：15项原字节快照、来源SHA及复制期稳定性；含5项候选输入、主线说明、封存原类、live基线、工具源码与固定normalizer。
- [METHOD-COMPARE.json](E:/muwindown/specs/enhancement-roadmap/parallel-20261107/geometry-lcc/g05-review/METHOD-COMPARE.json)：逐方法原/新SHA和行号；类外及其余原字节一致。
- [CONTROL-FLOW-CHECK.json](E:/muwindown/specs/enhancement-roadmap/parallel-20261107/geometry-lcc/g05-review/CONTROL-FLOW-CHECK.json)：两guard/cond_18位置、v5首个重定义、后缀及标签核对。
- [INDEPENDENT-STATIC-CHECKS.json](E:/muwindown/specs/enhancement-roadmap/parallel-20261107/geometry-lcc/g05-review/INDEPENDENT-STATIC-CHECKS.json)：独立门禁；ABI-CONTEXT-MANIFEST记录声明来源摘要，不将live声明检查冒充最终包验收。
- [ASSEMBLY-ROUNDTRIP.json](E:/muwindown/specs/enhancement-roadmap/parallel-20261107/geometry-lcc/g05-review/ASSEMBLY-ROUNDTRIP.json)：两份单类DEX/回读SHA、全部31方法规范化比较和工具边界。
- [FINAL-INPUT-CHECK.json](E:/muwindown/specs/enhancement-roadmap/parallel-20261107/geometry-lcc/g05-review/FINAL-INPUT-CHECK.json)：候选及上下文结束时对账、父交付封存校验。
- [COMMAND-EXIT-CODES.json](E:/muwindown/specs/enhancement-roadmap/parallel-20261107/geometry-lcc/g05-review/COMMAND-EXIT-CODES.json)：实际产证据命令、退出码及工具入口探测失败；不是产品失败。原始组装argv/stdout/stderr另存ASSEMBLY-COMMANDS。
- [manifest.json](E:/muwindown/specs/enhancement-roadmap/parallel-20261107/geometry-lcc/g05-review/manifest.json)：本子目录输出SHA-256清单；manifest.sha256校验清单自身。

原调查manifest SHA-256仍为`9b3a130c096e06ee13c688b3a8b492de122d6b9791dd721625b08783ed540d60`，本轮只新增子目录，不把新审阅并入或覆盖原封存清单。
