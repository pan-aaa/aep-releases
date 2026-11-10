# V219 release tools r3 independent review

结论：**pass_tool_candidate_only**。Standards / Spec / Tools 三轴均 0 项开放发现。原 SR-TOOLS-001 与 SR-TOOLS-002 在这份固定工具候选的静态审查范围关闭；原 r1/r2 失败审查结论和封存保持原样。此次接受不等于真实生产集成、生成、发行、最终 APK/AEP 或实车救机通过。

固定候选：`patches/sr-routing-release-tools-preparation-r3-20261111/`，SHA256.json `719d0431c268c32579210371339fd9fc1adc0f98c2cf871000fbdea498f988ab`，39 payload / 3,391,674 字节。唯一写入目录：`patches/sr-routing-release-tools-r3-independent-review-20261111/`。本报告不提供合成的生产批准回执。

## Standards

0 项发现，静态工具范围。按已读 code-review 和 app-enhance SOP/smali 及明确委托执行；当前会话独立完成，未启动代理。原固定解释器、路径约束、来源封存、失败即停、历史前像和方法级宿主维护规则保持。本轮没有执行 Git、构建或设备命令。

## Spec

0 项发现，工具候选范围。V219继续只增强SR路由/父链诊断；描述保留根因/画面恢复未证明的边界。产品版本、包名、增强身份、兼容条件、激活模式原样；正常apply/finalize保持reviewed=false，runner在最终独立生产审查前结束。

8 direct targets 与已接受准备一致；4hosts / 9选中方法+12新增助手 / 114未选方法原样。36Java/144类仍为未来完整生成预期，不是本轮实际生成通过。主线接收工具后仍须核当前前像/新增缺席并真实执行，再另做最终生产独审。

## Tools

0 项开放发现。完整实现和约束已阅读，并用独立只读审查代码核对固定来源、delta、符号、真实schema和库存；未执行candidate producer/门禁函数。

### SR-TOOLS-002：静态工具范围关闭

r3 finalize SHA256 `2f10d8869a524839136c7ab6859622961a766f375dbf3dfc967f7664f9278445`。唯一运行代码变化是 r2 历史allowlist循环中 `relative` 字符串局部改为 `relative_path`，共6处。反向替换后整份字节精确还原 r2 finalize `8743a498f1c03a847d75cfff33e05f2c5f0c9f2d6dd460e678ea296a5d004684`。其他16份基础脚本/runner/基线/support与r2逐字相等。

独立 AST 和 Python符号表证实：main中的 `relative` 为global/referenced、非local/assigned，Call=[24]、Store=[]；模块继续从真实common导入同名函数，provider源中确有该定义。新的relative_path在原循环内赋值后再引用，后续所有历史路径访问均改名；分支、表达式、检查和写入顺序不变。故原第24行未赋值局部错误的原因已消除。证据：LOCAL-SCOPE-PROOF、INDEPENDENT-FINALIZE.diff、INDEPENDENT-DELTA。

独立扫描全部12份candidate Python及独立重建的组合适配文本，89作用域、17实际provider源；导入/局部同名冲突0、未解析global0、已知provider缺项0。适配namespace来自实际verify_combined的dict关键字，未凭空忽略变量。此静态符号盘点不能证明所有动态分支或任意数据输入正确；具体normal path另按真实函数顺序审阅。

### SR-TOOLS-001：静态工具范围关闭

r3保留r2完整common/freeze源码，作用域修订后正常finalize不再被002阻断。以下链已经完整静态阅读：

1. finalize 第22—25行固定generation、combined、verification pointer的路径和原摘要，先过check_combined_reports；第83行在写计划前再次核同一链，回执固定combinedPointer，保持reviewed=false。
2. common.bound_report对同一份读取字节先核原摘要再JSON解析。check_combined_reports核三个固定引用、pointer的本execution路径与内容、combined→generation绑定、passed、命令退出、静态错误/继承成员、非空实际inputs；重核inputs实际文件、combined.dex和全部generation.dex原摘要。
3. production_core_artifacts从真实回执/固定报告得到必需集合：production-verification、RECEPTION、candidate manifest、generation/combined/pointer、全部实际生成DEX和combined.dex。回执自身摘要同时由真实最终独审productionVerificationSha256固定。
4. approve/freeze/--check共用该core链、check_generation及既有release_contract。--check不在最初冻结snapshot自洽后直接返回，公共core调用处于无条件语句，所有返回在它之后。
5. final_review必须三轴passed/0发现，inputs等于真实P.inputs，artifacts非空且完整覆盖core，禁止production inputs混入不可变artifacts；core与artifacts同路径摘要不一致即失败。
6. approve固定coreArtifacts及真实独审引用；freeze/check核该core、实际独审与嵌入副本、批准库存。FREEZE再固定core与独审引用，--check必须核必需evidence完整覆盖及相同摘要。
7. 所有evidence叠加使用merge_evidence；同路径不同摘要在赋值前失败。冻结先放固定core/独审/批准锚点，再合并来源/当前文件；不再重采原报告摘要来覆盖原断言。日志报告也使用计划固定reportSha256。

原报告变更/缺核心artifacts/摘要覆盖路径因此在固定r3的这套静态门禁中均会被拒绝。没有通过执行approve、freeze或构造成功fixture作证明。历史r1/r2审查的changes_required及r2 prior001Closed=false保留原字节；本报告的关闭只适用于固定r3工具范围。

### 原整套约束和控制流

- 14,634实际production inputs与V218验证冻结 `0e447f595fa4a112f18778c88685fa8ef214d17431c5977b0dadb62d2242b2ed` 完全一致，inputset `69eaa971c9efb95422e3a7e2b09294a2ee8d9c3c65355c71e1f9296f92446a85`。10来源seal payload独立重哈希，包括r1/r2失败审查；原read/library/source锚点没有刷新。
- apply生产写范围仍是8直接目标+2metadata，先preflight/原contract/历史前像/快照/写前inventory，再写入并精确核delta；已有完整或部分execution拒绝自动重跑。新执行材料只写execution，候选seal排除execution。组合流程只在既有.work创建材料。
- previousRecord仍为 `out/multiwindow-05.33.33-20261106-185723972.json`，摘要 `edadec5523b5713ceb852b4bbc212d661ae00ad60600dab8bdbb76868a35e39f`。全部已有beforeFile与真实历史发行相符；未来仅MainActivity$12在现值等于历史时新建前像，不刷新原快照。
- common原r1合同全部字节仍为r3前缀。目标前像/缺席、来源set、宿主精确重建、114未选方法、禁止删除、metadata投影、历史累计allowlist与scope检查保留。new helpers只在实际生成后进入smali，不能拿候选整DEX替换生产。
- 完整预期36Java/144类，变化族21=9不变+4更新+8新增。独立读取3个smali根11,241实际.class，全局唯一；136既有生成描述符位置正确、8新增缺席，无额外相关族。81OEM保护类字节和配置不变。
- 累计ABI scope282项没有缩小，完整144生成集合和既有logger由原组合入口全选。固定SDK/OEM ABI、继承成员、宽槽/汇编、真实SurfaceView声明和ART未验证边界保留。独立重建组合适配文本并AST解析，摘要仍 `b8ec49a42a2692c86d724ddefc75b156da364efb6b55e00e79038561d65ea32d`，没有执行适配代码。
- runner原字节保持，从真实进程退出和末行JSON取generation/combined路径，非零即停；不挑最新报告、不直接整包或批准。中央完整生成/组合验证/最终签名APK所有DEX核验仍由后续主线真实执行。
- 为核真实字段和路径，只读读取V218原production-verification/generation/combined/pointer及1份生成DEX、combined.dex，重核摘要并快照。未将旧对象伪装V219通过回执，未独立声称V219二进制通过。

### 最终生产审查合同

精确机器结构见 FINAL-PRODUCTION-REVIEW.schema.json；动态core路径、原摘要、inputs精确相等和批准前后reviewed库存区别见 FINAL-PRODUCTION-REVIEW-CONTRACT.md。它们是规格文件，不是合成的通过回执。

后续真实独审必须绑定本次实际production-verification摘要、完整inputs和三轴0发现；artifacts非空并覆盖所有core原摘要及真实DEX。本次工具REVIEW使用pass_tool_candidate_only，不含finalReleaseReview=true，不能送进approve冒充生产独审。

## 真实检查与边界

独立audit_tools由record运行，exit0/chunk `1522aa`，argv/时间/stdout/stderr/退出码已记录。补充准备/宿主/闭包/适配检查exit0/chunk `26faf2`；独立delta/89作用域/17provider及真实历史schema复核exit0/chunk `f013e1`。未重复执行作者或主线已过的只读preflight，没有调用作者inspect_symbols；独立实现符号与provider盘点。

本轮主来源快照107份、准备/规范29份，另provider17份及真实历史链6份。全部源摘要和生产库存还会在封前再核。命令exit0表示相应只读核验实际完成；正式结论须与本目录固定seal配对。

一次资料读取尝试读取并不存在的prepare_r3.py，命令报找不到；实际候选清单只有沿用prepare_r2.py，随后按固定manifest完整检查，不用不存在的文件或作者口头声明证明通过。此前429限流保留为历史环境中断，不计代码失败。

唯一写入为本新独审目录。无candidate导入/门禁执行、apply、生成、编译、汇编、approve/freeze/--check、单测、整包、设备、Git或新代理。未改原seals、metadata/target/scripts。SR根因/恢复/救机仍未证明，新增实车正样本0。工具候选通过之后仍须主线当前状态核验、真实生产集成/最终独审、完整发行与真实实车验收。

Standards0 / Spec0 / Tools0；固定r3仅工具候选静态通过，001/002仅在该范围关闭。
