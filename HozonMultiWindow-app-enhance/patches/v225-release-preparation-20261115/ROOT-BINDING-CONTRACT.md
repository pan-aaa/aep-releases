# 主会话实际参数契约

这是一份接口说明，不是最终参数文件。当前没有 final generation、validation、delegate 最终修订或业务闭环的假定摘要。本目录不提供可运行的占位 JSON。

## 所有后续脚本的必填参数

| 参数 | 内容 |
| --- | --- |
| `--root-parameters` | 真实主会话 JSON 的工程相对 POSIX 路径 |
| `--expected-root-parameters-sha256` | 该真实文件的实际小写 64 位 SHA-256 |

materializer 还保留 `--binding`、`--expected-binding-sha256` 两项必填参数；它们必须与主参数中的 `businessBinding` 完全相等。freeze driver 的 `--approve` 仍要求原有五项实际 SHA 参数，不能由本准备阶段省略或补猜。

路径不得包含冒号、反斜线、空段、`.` 或 `..`；必须位于工程内，逐级拒绝 symlink/junction。`{path, sha256}` 绑定行只允许这两个键，读取真实文件并核对摘要。JSON 重复键拒绝。

## 顶层严格字段集

| 字段 | 必需值或规则 |
| --- | --- |
| `scope` | `v225-release-preparation-parameters` |
| `sourceThreadId` | 新唯一调度 `01a1de30-b0e5-7c60-a4f1-314b6aa48cb0`，标题“主线推进与调度接续” |
| `revision` | `V2.0.25` |
| `businessBinding` | 实际 `{path, sha256}`；文件路径必须为下述 integration 目录下的 `V225-METADATA-BINDING.json` |
| `metadataPreimages` | 键恰好为 `metadata/release-plan.json` 和 `metadata/aep.json`，值分别为未来 capture 时真实前像 SHA |
| `integrationDirectory` | 主会话提供的实际工程相对 `patches/` 目录；不在本说明中推测 |
| `reviewDirectory` | 主会话提供的实际工程相对 `patches/` 独立审查目录 |
| `materializedDirectory` | 固定为 `patches/v225-release-preparation-20261115/materialized` |
| `reviewScope` | 主会话提供的明确范围字符串；包含 `v225`，以 `independent-review` 结尾；未来 review seal 必须完全相同 |
| `descriptionPrefix` | 主会话最终确定的实际 UTF-8/LF 文件 `{path, sha256}`；以 `V1.3.1` 换行及 `【增强修订】V2.0.25` 开头，以换行结尾，无 CR；不得用本目录未来生成的 `AEP-PREFIX.txt` 作为输入 |
| `requiredEvidence` | 非空、路径不重复的实际 `{path, sha256}` 数组；各行必须在业务 binding 的 evidence 中以相同摘要出现 |
| `delegateInputs` | 键恰好为 `musicDelegateSchema`、`musicDelegateExporter`；各值均为实际 `{path, sha256}`，允许两种职责由同一真实文件实现 |

三个目录须互不相同。上述参数文件、前缀原件、业务 binding、各证据及 delegate 输入在后续阶段保持不可变；如最终范围或内容变化，主会话需要重新固定实际输入及审查范围，不允许复用旧 SHA 冒充新内容。

`metadataPreimages` 的 SHA 格式会在加载时检查，真实前像摘要由 capture 核对、materializer 再次核对。后续合法 approve 会改变 live plan 的 reviewed 字段，因此通用 loader 不要求所有阶段的 live metadata 始终等于旧前像。freeze 阶段使用完整 final inputs 与唯一 reviewed 转换继续校验。

capture 沿用原契约：旧 plan 的 revision 为 `V2.0.24`、`reviewed=false`、累计白名单数 246；旧描述首两行必须为 `V1.3.1` 和 `【增强修订】V2.0.24（OEM包关联诊断与发行资源环境）`。本候选不替主会话进行这个前置生产状态转换，不直接沿用此前 `reviewed=true` 的 live plan 摘要。主会话须提供 capture 时实际满足门禁的两份 metadata 前像 SHA。

## 最终业务 binding

`V225-METADATA-BINDING.json` 沿用原 schema，要求 `scope=v225-metadata-candidate-inputs`、上述主会话 ID、`revision=V2.0.25`、`businessInputsFinalized=true`、`productionReviewed=false`。以下字段均绑定实际文件 `{path, sha256}`：

| 字段 | 作用 |
| --- | --- |
| `generation` | 已安装到真实目标的最终生成报告；`status=passed`、`installed=true`、`inputsUnchanged=true`、`stubInDex=false` |
| `validation` | integration 目录下 `validation-candidate/REPORT.json` |
| `sourceSnapshot` | 固定的真实来源快照，覆盖生成报告全部 sources/generated、配置、唯一 builder、OEM exporter 和两种 delegate 输入 |
| `actualHostInputs` | 与 validation 报告同目录的真实完整宿主清单 |
| `abi` | 与 validation 报告同目录；errors 和 unresolvedInheritedMembers 均为空 |
| `readbackMismatches` | 与 validation 报告同目录，实际内容为 `[]` |
| `evidence` | 非空、无重复路径的实际 `{path, sha256}` 数组，包含 requiredEvidence 全部固定项 |
| `trustedPreimages` | 可选；原流程所需的 1857 可信前像映射，materialize/freeze 仍逐项核对实际文件 |

sources 和 generatedClasses 取已哈希固定的 generation 实际非空数组长度；validation 的 generatedClasses 与 selectedClasses 必须等于后者。宿主数取实际映射长度并与 REPORT.actualTargetDefinitions 比较，最终 materializer/freeze 继续与真实完整库存核对。SDK 数仍固定为原门禁 6270。

validation 仍要求源 generation SHA 一致、严格调试信息回读相等、验证期间目标不变，以及五项命令全部退出 0，标签集合精确为：`compile-drivers`、`assemble-selected-union-api28`、`readback-selected-union`、`compile-locals-reader`、`readback-host-locals`。这些是未来读取真实报告时执行的要求，本次未运行命令或验证真实最终报告。

## 其余不可变约束

- 唯一 builder 仍为 `scripts/build_release.py`，SHA `915a9dc1d2d0b19601e3cb4b3d6bc7a924259a27018e2ffe5a3e4b3265284f49`。
- OEM exporter 原 pin 保持 `e17263b32a2b4ede5547c6ea6e300a245c418134946a8f1aed3c9eba28e6e605`。
- 累计基线仍为 `out/multiwindow-05.33.33-20261106-185723972.json`，SHA `edadec5523b5713ceb852b4bbc212d661ae00ad60600dab8bdbb76868a35e39f`。
- 相邻发行仍为 V224 / `multiwindow-05.33.33-20261114-190655486`，接收凭据 `patches/v224-final-reception-root-20261114/FINAL-RECEPTION.json`，SHA `4c3dddcf6f3ac04c9f9af7077f88523b795535892a5ef254245faf0a796e0ae3`。
- 主会话保留生产合入、正式 metadata 应用和唯一 reviewed 转换的权限；唯一 builder 会话仍为 `01a1b52c-b023-7ea1-a393-445e36c96569`。
- 应用 ID、enhancementId、作者资料、签名和激活模式沿用现有主包。候选 AEP metadata 只替换 description 的新前缀，旧描述尾部及其余字段逐项保留。
- 所有已列问题的闭环由主会话按用户最新发行范围确认；本加载器只校验输入身份和静态门禁，不把任何静态标志提升为业务验收结论。
