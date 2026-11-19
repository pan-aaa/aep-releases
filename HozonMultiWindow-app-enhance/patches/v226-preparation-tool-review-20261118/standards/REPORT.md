# V226 准备工具独立规范审查

审查日期：2026-11-18。结论：**仅接受所固定字节的准备工具与未批准元数据预览**。P1=0，P2=0，P3=0，无开放发现。此结论不接收最终业务组合，不批准 metadata，不批准发行或构建启动。

## 范围与方法

本次按仓库适用的 app-enhance/SOP、metadata、signing 约束审查 V226 准备目录的 10 份 Python、说明、模板、前像、预览、diff、来源及交付清单，并核对 10 份原始来源和构建身份依赖。未发现仓库另有 AGENTS.md、CLAUDE.md、CODING_STANDARDS.md 或 CONTRIBUTING.md。结果的 inputPins 固定 60 个实际输入，包含 45 个准备交付文件、10 个现行原始来源、稳定身份基线、OEM exporter、V225 接收及记录、Pan1857 记录；不把旧观察清单中的生产源摘要提升为最终生产 pin。

独立只读脚本完成逐字重建、SHA/大小校验、AST 解析和 JSON 比较；没有导入或运行任何候选脚本，没有运行候选 --help、approve、freeze、capture、materialize、build 或单元测试。无网络、Git、设备或生产写入。本审查只创建本 standards/REPORT.md 与 RESULT.json。

## 核对结果

1. **来源和适配闭包。** 五份适配均由固定 V225 原件按 ADAPTATION 中的顺序、上下文和实际出现次数精确重建，结果逐字等于候选。保存的 sources 与当前原件同时满足来源 SHA/大小。freeze_inputs 的 83 个 require 保留；忽略字符串身份后的完整 AST 控制流相同。loader 的 require 为 38→39，materialize 为 48→49；capture 的 22 个 assert、seal 的 13 个 assert 均保留。10 份 Python AST 均可解析。DELIVERY-MANIFEST 的 44 行全部匹配，连同清单自身共 45 个实际文件，无额外交付文件。

| 候选 | SHA256 |
| --- | --- |
| freeze_inputs.py | 63968eaf3b9a4b818c67b263f0fd74bf935b9c5e1c4960ab5d20f9ee58fb94b8 |
| _v226_inputs.py | 03d871d8e5e0000b9ca52c1b07543987160131435198aa470dea0eb49ab891ba |
| capture_preimages.py | e1b40b0563d1a6e0da247b5ad53b503de7675fc7b4ffd1bce70365aa0a7ce752 |
| prepare_metadata_candidate.py | 5028d6ec33ec2175fba03fa782a6066403982e45d5b5351cfbdd6725eecab8e5 |
| seal.py | d318bf59926d527a8a189fba06765fee7f4752901e2e5174bbf21b31e3a01d20 |

2. **真实参数和拒绝占位。** _v226_inputs.py:69 的入口要求固定项目 cwd、固定 Python、-B 且无 -O；参数文件本身须有实际 SHA。六个业务角色、非空且无重复的 evidence/requiredEvidence、独立 delegate schema/exporter 角色及 snapshot 覆盖均被绑定。源/类数量来自实际 generation；真实五命令标签、exit=0、6270 SDK、ABI 无错误、strict readback 和完整实际 host map 门保留。expectedCumulativeWhitelist 必须是正整数，并同时约束捕获前计划和材料化后的实际累计数量。当前模板的 null/空列表及 businessInputsFinalized=false 不能通过；不能把旧 48/209/14733/250 或 2dmdukg6 观察预填为终版。

3. **路径、写入和前像顺序。** 参数路径只接受项目内相对 POSIX 路径，并拒绝路径穿越、绝对路径、symlink/junction 祖先；materialized 固定在本轮准备目录。capture 先加载并验证参数与业务证据，核对实际 metadata 前像、构建入口、相邻记录及累计基线，再排他创建 FINAL-PREIMAGES.json/final-before/preview/AEP-PREFIX；不会覆盖初始 INPUTS/before/candidate。materialize 重新验证所有前像、snapshot、generation、host、DEX/class 输入和原生产合同，并在输出前复查完整库存不变，之后只以 xb/x 创建本地 materialized。实际 metadata 应用由 root 的后续收据承担，不能直接复制本目录 candidate 预览。

4. **最终五 pin、完整库存和应用约束。** freeze_inputs.py:167 固定 metadataApplication、finalReleaseInputs、finalProductionSnapshot、reviewResult、reviewSeal 五种路径角色。validate 在合同执行前校验 root 传入的五个实际摘要。完整库存使用与原 release_contract/reverify 相同的生产路径谓词，最多 8 个只读哈希工作者，并重读路径集合；合同前后完整库存均须精确匹配。metadata 应用收据必须证明仅两份 metadata 改动、库存键集不变、其余 snapshot 行原样。独立整版审查必须有封存的完整载荷、两轴零开放、manualReviewComplete、freezeDriverReviewed、审查期生产不变，以及固定 driver/MANIFEST/SEAL 和完整最终生产输入。仅在这些门后允许 release-plan reviewed=false→true 的精确转换；收据与 FREEZE 排他新建，不覆盖旧冻结。

5. **基线、稳定身份和唯一入口。** Pan1857 的 out/multiwindow-05.33.33-20261106-185723972.json 与 edadec5523b5713ceb852b4bbc212d661ae00ad60600dab8bdbb76868a35e39f 继续作为累计合同基线。相邻本地成品是实际接受的 V225（multiwindow-05.33.33-20261115-191709351），接收摘要 b83cc12d0d998ea45988f8172eeab452ba81532afb436be15efe72828e57d179，记录摘要 18e32326bb7d89a37c2421f25679b386d76af37ae6f7f1fbff063c39a2312fd1；两者未混为一个基线。scripts/build_release.py 的固定 SHA 915a9dc1d2d0b19601e3cb4b3d6bc7a924259a27018e2ffe5a3e4b3265284f49 保留唯一完整发行入口，其现有 keystore、公钥、platform config、Pan/muwindown author profile、稳定增强 ID、VIN、原厂兼容性和最终验证门未被替换。OEM exporter 仍固定 e17263b32a2b4ede5547c6ea6e300a245c418134946a8f1aed3c9eba28e6e605。准备工具自身不调用完整构建。

6. **预览与最终说明。** 独立 JSON 比较确认 AEP 只变 description；offlineAepLabel、schemaVersion、enhancementId、name、package、activationMode、compatibility 全部保留，compatibility/enhancementId 仍等于稳定构建基线。description 第一行仍 V1.3.1，下一行 V2.0.26，prefix 后的旧说明尾部逐字保留并有历史段落说明。plan 只变 enhancementRevision，reviewed=false、旧 featureGeneration、allowedChanges 与 previousRecord 均原样。当前 prefix 的 r2 待合入、C02 待评估和实车待验文字是预览状态；最终 root 须按实际接收和最终范围另定稿 prefix，并使用实际 SHA。当前生产 SourceDirectory 已是 r2 字节属于预期主线进展，不能据此把旧 INPUTS 的源摘要漂移记作本工具缺陷，也不能把单文件相同视为最终整版接收。

## 结论边界

接受仅绑定 RESULT.json 的 inputPins 和上述准备行为。当前交付尚无 FINAL-PREIMAGES/materialized/PREPARATION-CHECK/正式候选 SEAL、最终五 pin 或新 FREEZE；这些不是本轮准备审查的完成条件，也未被本报告虚构。最终 C01/C02 组合、受控生成与实际验证、定稿 metadata 应用、完整最终库存、整版两轴审查、批准、提交、冻结和新成品均需各自实际证据及后续独立审查。本次静态通过不证明运行或实车效果。
