# V224 构建资源环境候选独立审查

结论：`integratable=true`，P1=0、P2=0。仅批准这份固定单行候选的静态集成适用性。没有执行或批准完整构建，不能据此称 V224 已构建成功。

对象：[candidate/scripts/build_release.py:83](E:\muwindown\HozonMultiWindow-app-enhance\patches\v224-builder-readiness-20261113\resource-environment-candidate-r1\candidate\scripts\build_release.py:83)。前像 SHA-256 `0caf648daa15caf96d8194c8cc8b8bfb1f573681f318c6b556125fdbed5228d6`，后像 `915a9dc1d2d0b19601e3cb4b3d6bc7a924259a27018e2ffe5a3e4b3265284f49`。精确固定点为 before/candidate 字节及当前生产前像，不使用 HEAD 空 diff。

| 候选固定文件 | SHA-256 |
|---|---|
| SEAL.json | `f62e9f7681025b0448b8c2dd94f261e2874d037fa7a0f823af4bb1905a6eb8a1` |
| MANIFEST.json | `4470defeff85fa3354a36281931ab9af6d7279a9985714fa40655ea6496f7d47` |
| CONTRACT.json | `08fc223c6523a4245d23b06aa99a4d02ebc783b6bd7412452b305198ef3201fd` |

## Standards（规范）

规范轴：成文违规 P1/P2＝0；坏味道（判断题）＝0。唯一 hunk build_release.py:83 仅追加堆参数。原环境传播、断言、真实失败退出和前后保护保留，未违反 spec.md:55、第95行及 SOP 唯一入口／最终签名包重提取要求。封存摘要、12载荷及3依赖一致，live仍为before。仅静态可集成；512MiB完整构建尚未验证，也不代表总RSS上限。未执行Java、构建、单测或设备操作。

## Spec（规格）

规格轴0项（P1/P2均0），未发现遗漏、范围蔓延或误实现。difflib确认候选入口仅第83行追加一次 -Xms32m -Xmx512m，原scratch、UTF-8及UsePerfData原样保留；第88/120/129行共用env，第115–117行记录同值。核验器第87→95行恢复环境后创建DexTools；构建及Java helpers继承环境。三依赖快照与live摘要一致，其余入口字节未变，符合“沿用唯一构建与最终核验链”（spec第55行）。未验证边界：512MiB完整构建、总进程RSS及设备效果。未执行作者脚本、入口、Java、整包或单测。集成时仍须复核精确前像并纳入新冻结。

## 主审独立核验

主审只读审计 `audit_resource_candidate.py` 实际退出 0（终态 chunk 3129ad）。证据见 [EVIDENCE-AUDIT.json](E:\muwindown\HozonMultiWindow-app-enhance\patches\v224-resource-environment-review-20261113\EVIDENCE-AUDIT.json)；其 SHA-256 为 `732070e832bc9253c89715a1d4759b88bfd7bb835d91921d75f2876b8f8ef013`。

- 固定 SEAL/MANIFEST/CONTRACT 三摘要全匹配。精确递归集合为12载荷、92,640字节，另含MANIFEST/SEAL，无额外文件、链接或重名清单；全部载荷尺寸与SHA逐项重算。父readiness清单与两份观察文件保持原固定摘要。
- 当前生产入口逐字节等于before。候选只在第83行原字符串尾新增17字节；逆转唯一字符串后缀后AST等同，原30条assert均保留。全部其他字节相同，构建命令、门禁、累计基线、作者身份、白名单、产物及输入保护、错误处理和退出路径因此不变。
- build_release:83建立有效env；:88工具版本、:120完整build、:129最终verify均显式env=env。:115保留JAVA_TOOL_OPTIONS记录键，:116从同一env捕获invocation；最终verify:87恢复invocation环境，再于:95创建DexTools，:104/:201分别反汇编成品及历史基线DEX。
- build_aep.run_logged:86及aep_runtime.run:29均不覆写env，DexTools javac:129与java:136沿该helper启动。另读签名/包检查helper，无显式env覆写。verify_release、build_aep、aep_runtime三个候选快照均逐字节等于live并匹配合同SHA。
- 既有作者静态证据stdout/stderr摘要和exit0收据相符；主审未执行作者脚本。候选只做AST解析和语法编译，未import/执行入口，也未启动Java、单元测试、整包或设备操作。

原V223内存依据也已核固定摘要：真实hs_err记录RuntimeDex处理classes2.dex时native mmap 266338304失败、默认MaxHeapSize4238344192；原Java数值退出码缺失仍保留未知。既有同成品续验收据final=0、原完整final=1均保持，未将恢复核验换写成原构建一次全通过。

主审脚本首次运行自身对ndiff结果的比较错误保留了两字符差异前缀；只修正该比较表达式后重跑exit0。未修改候选或验收合同，首次失败事实记录于EVIDENCE-AUDIT。

## 运行边界与集成条件

实际SDK 36.1.0签名脚本 [apksigner.bat:73](E:\muwindown\HozonMultiWindow-app-enhance\patches\v224-resource-environment-review-20261113\support\apksigner.bat:73)含 `defaultXmx=-Xmx1024M`，:108-109将该参数交给Java。它仍继承环境；环境字符串出现-Xmx512m不代表所有Java启动的实际最大堆均512MiB。此为既有工具边界，不是本次单行差异引入的P2。签名脚本只读快照及原SHA保存在本审目录。

`-Xmx`描述Java堆上限，不能当总RSS上限；native、线程栈等内存以及工具启动参数须分别看待。候选尚未以新完整入口跑apktool等全部阶段；现有32m/512m续验成功仅支持过去的核验场景。下一次若实际失败，保留真实日志和退出码，交root按证据处理。

集成前复核live仍是所审前像，精确应用候选后像；将入口新SHA、本候选与本审摘要、有效资源环境纳入新整版合同和冻结。原唯一builder在root绑定最终输入并明确启动后使用唯一完整入口。此报告不修改生产/metadata/Git/旧封存，也不构成无业务变化出包理由。

两轴各0项、各轴最严重问题均无。
