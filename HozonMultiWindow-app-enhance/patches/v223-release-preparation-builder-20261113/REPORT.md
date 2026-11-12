# V223 发行准备交付

2026-11-13。**prepare-only 材料已完成，生产未写入，未启动完整构建。** 当前没有最终业务绑定收据，因此未物化 release-plan 候选，也没有把任何中间 report 当成最终发行输入。

本目录包含精确生产元数据前像、AEP description-only 预览、更新说明草稿、root 最终业务输入绑定合同及仅写本目录的候选驱动。后续 root 可在实际45源/197类生成、SDK/宿主/API28严格验证和业务生产快照固定后，提供外置真实收据并运行该驱动；无需先有整版批准，候选始终 reviewed=false，避免元数据与整版审查循环。

当前实际前像：

| 文件 | SHA256 |
| --- | --- |
| metadata/release-plan.json | c7a87f3acdf6f0bb7688189a1706bf295717fc637b56c5a897f7d2296d7373b9 |
| metadata/aep.json | 089a17695ff828035e9849951b056cf29df9ae927320d57958d7336d68434c21 |

两份原字节在 before/metadata/；当前 release-plan 为 V2.0.22、reviewed=false、212 项旧累计许可，仍引用旧V222生成。这是发行准备态，不能直接构建。INPUTS.json 另绑定既有门禁脚本、1857可信发行记录、V222记录及正式接收，共13个实际输入；没有读取或输出凭据正文。

prepare_metadata_candidate.py 只会将候选 plan 的 enhancementRevision 设为 V2.0.23，保持 reviewed=false，绑定 root 实际最终 generation 并完整重算累计 allowedChanges。previousRecord 仍是 `multiwindow-05.33.33-20261106-185723972` / SHA edadec5523b5713ceb852b4bbc212d661ae00ad60600dab8bdbb76868a35e39f；既有 loggingGeneration、target、productVersion、activation、资源合同和其他顶层字段保持。

驱动在本地内存调用原合同函数检查候选，所有原发行已存在的改动 smali 必须有可信原始前像并重算方法与方法外声明摘要；没有可信前像、新删除、额外资源/SO/Manifest变动或实际验证不完整时停止。它没有批准、生产应用、冻结、编译、构建、设备或 Git 子命令。materialized/ 若已存在也会停止，避免覆盖旧候选。外置收据的 schema 和路径约束见 ROOT-BINDING-CONTRACT.md。

preview/metadata/aep.json 仅修改 description，新增 V223 修订说明并保留旧 V222 描述第3行起的完整尾部。用户稿 UPDATE-NOTES-DRAFT.md 单独列修复（合法更新复核、Car2空行/180ms/暂停）、新增（严格Owner基础边界及诊断）、待验证和遗留，不把诊断增加写成根因修复，不声称三项故障全修或新正例已验证。尚未接入严格供词、跨应用根因与候选歧义继续开放。

实际完成的检查：capture_preimages.py exit0，保存13输入并生成说明预览；verify_preparation.py exit0，重核13项真实原字节、description-only差异、全部旧描述尾部、Python AST语法及驱动实际 --help exit0。没有执行最终 generation 业务门禁、materialize、单测、模拟事件或完整构建，不能将这些准备检查表述为最终生产/发行通过。

后续顺序由 root 控制：固定最终业务输入 → 物化独占候选 → 审核并应用两metadata → 实际 inventory/契约核对 → 整版独审/批准 → 新提交冻结 → 正式授权唯一 builder 前检/一次完整构建/后检。原1857累计门禁保持，实际下一包只对V222用户说明；COMMANDS.md记录唯一入口及失败/存储边界。

本目录准备封存只包含初始准备载荷，未来 materialized/ 是明确排除的独立输出子树，自带清单。封存 `--check` 绑定批准前元数据，root合法应用后不应覆盖或重写本前像来使旧检查继续通过。
