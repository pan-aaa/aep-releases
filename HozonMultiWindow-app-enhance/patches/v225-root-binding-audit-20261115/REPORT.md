# V225 root 绑定与 metadata 应用助手审查

2026-11-15。本审查只读取实际工程与静态证据，仅向本独占目录写入；未执行四个受审助手、生成器、单测、模拟、设备或 Git 写入。适用规范沿用 app-enhance/SOP、code-review 的 Standards/Spec 分轴和父任务明确的不再派生代理约束。

修订后开放发现：P1=0、P2=0。初稿确认过1项 P2，执行前已关闭，原始字节和证据保留。此结论是允许继续固定业务输入、准备/应用未审批 metadata 的静态结论，不批准发行或运行闭环。

## Standards（规范）

未发现开放 P1/P2。固定解释器、cwd、非优化及 -B 检查在四助手中保留。`finalize_business.py` 只以排他创建写 integration 证据；`prepare_final_review.py` 只排他创建 FINAL-REVIEW-PINS；`receive_final_review.py` 只排他创建 FINAL-REVIEW-RECEPTION，没有生产写、reviewed 转换、冻结、builder 或设备调用。

`apply_metadata.py` 的生产写目标集合精确为 metadata/aep.json 与 metadata/release-plan.json。它先核材料清单、binding/参数身份、候选 reviewed=false、revision/generation、旧 plan 允许字段和 AEP 仅描述前缀差异，以及完整生产前库存；第47—53行依次验证两份 metadata 前像/后像并用 xb 保存备份，第二个循环才写两份生产 metadata。两备份都完成后才有生产写。已有收据/备份会拒绝重复执行；中断后的人工恢复未演练，不能把它称为原子事务。

metadata 写后继续调用原 `load_plan(ready=False)`、`verify_versions`、`check_changes`、`check_feature_generation`、`check_historical_hosts`，要求完整库存只改变这两个 metadata；原 builder/导出器/合同/核验工具均与 V224 冻结摘要相等。`ready=False` 只用于此时仍未审批的候选校验；唯一 builder 仍使用默认 `load_plan(cli.plan)` 的 reviewed=true 门禁。没有放宽既有发行门禁。

## Spec（规格）

当前生产完整库存实际14,729项；相对 V224 的14,724个前像，45个既有输入变化、5个新输入均属于应用合同/生成输出/唯一 reviewed=false 转换，零未授权变化、零删除。可排除集合外的14,508个前像全部相等；其余授权集合也逐项核对应用合同与实际生成报告。47源、207个类和受审候选相等；generation报告固定SHA `974eae827d59f789f7bcf9c391d9b2444b3df4573aa54fbace7c23518c3f843f`，当前生成源、已安装/生成目录smali、classInputs、DEX、配置和生成脚本摘要均吻合。

完整实际宿主清单与当前库存精确相等，共11,312个定义；SDK为6,270。已有验证报告的五项命令均0、strict回读差异为空、ABI errors/unresolvedInheritedMembers为空，组装DEX实际摘要吻合。本审查重读重算这些证据，没有重新执行五项命令。初次绑定15,201个输入在审查结束全部重哈希；root随后授权的助手修订另以 RECHECK.json 对其余输入及新固定字节再次复核。

拟生成业务快照279项覆盖全部生成sources/generated、配置、生成器与host contracts、指定发行工具、两个 metadata 与实际导出器；文档在 evidence 独立固定。绑定明确 `businessInputsFinalized=true`、`productionReviewed=false`，INTEGRATION-VERIFICATION 和后续助手保留 runtimeVerified/releaseApproved/fullBuildStarted=false、新v9样本0。业务输入固定不表示所有运行场景已通过。

累计1857基线的当前实际差异为248项；旧累计白名单246项仍在，新增两项均为此前不存在的 AlbumTieDiagnostics 与 OfflineMusicDiagnostics$AlbumState。不存在需要新可信旧前像、但 binding.trustedPreimages 未提供的既有 smali，空映射不会在这个实际集合上漏掉原门槛。

## 已关闭 P2：ROOT-BINDING-01

初稿 `finalize_business.py:90,152` 把 docs/music-delegate-schema.md 从 sourceSnapshot 集合排除，却在 delegateInputs.musicDelegateSchema 指向该文档。`_v225_inputs.py:149—156` 要求两个 delegate 角色均在 sourceSnapshot 且摘要相等；因此初稿将被 loader 确定性拒绝。若简单把docs并入快照，又会违反 freeze_inputs.py:258—267 要求快照每项属于 final_inputs 的原门禁，因为库存原本不收docs。

root在执行前保留初稿，SHA `ccc5ec28956c71640cc66e5938b1ba94493b760ec225ed1873942a56571feac6`，修订仅把该角色改为已在库存/快照中的 scripts/export_delegate.py，并加两行解释。既有 ROOT-BINDING-CONTRACT 明确允许两个角色由同一真实文件承担；该实际文件的 FIELDS、RESULTS、parse_line 声明字段、枚举、整数范围、确认与变化跨字段约束。两角色现在均可由原279项快照覆盖；人类可读schema仍在合同文档证据pin中。未改 loader、inventory、snapshot 或冻结门槛。此项复核关闭。

## 比较说明与后续 pins

`docs/media-v225-v224-comparison.md` SHA `06b774c8bfde09e1a5104c529ca7f01a6af39277422f064823afd7e1a822927a` 的 V224 相邻成品基线与最终接收凭据一致。它把47/207、11312/6270与五命令0限定为静态集成，明确未完整出包、装车、发布；54份既有导出输出一致属于r2已有实日志证据，并以当前shipping脚本摘要复用。暂停/车2滚动/吒友接线列为V223已有，20日志缺完整暂停/控制链、车2版本未知、SR用户确认及v9样本0等边界与既有证据相符。未发现虚报运行通过。

`prepare_final_review.py` 当前把四助手、尝试记录、comparison、metadata、业务证据、validation及freeze候选工具pin入未来独审输入；只创建pins。`receive_final_review.py` 核独审scope、SEAL/清单载荷、root pins逐字相等、各生产/证据摘要、零开放发现、人工审查完整、冻结driver已审及运行限制false，并核两份完整生产库存相等；只创建接收收据。两者均未执行，未来真实独审能否通过不能由本次静态审查预先断言。

最终实际四助手摘要及修订对账见 RESULT.json/RECHECK.json。Standards开放0项，Spec开放0项；原P2执行前关闭。metadata候选尚未生成，本审查未声称已核其未来实际后像；它必须先通过原materializer门禁，应用后仍须整版独立审查。
