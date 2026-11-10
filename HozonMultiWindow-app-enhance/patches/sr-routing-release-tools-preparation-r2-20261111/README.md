# V219 工具 r2：持续绑定收尾报告

本目录为原工具候选的最小返修。原候选 `264cc9ee91e56ee3f32ccc1f56d8e9a65631bf72fcb80b4c901f90ca4eed5f4c` 保留，其正式独审结论为 changes_required、唯一 SR-TOOLS-001/P2。本 r2 仍须原独审会话完整复审和主线接收，不继承通过结论。

正式失败审查位于 `E:/muwindown/HozonMultiWindow-app-enhance/patches/sr-routing-release-tools-independent-review-20261111/`，清单固定为 `d98bbb42ec9c6c039656e8ba0709e5a9d1447bc09f5c4dc4a365cdfaca98aee2`，REVIEW.json 为 `51f92014175f4d104e7864a89c032ec4ab02b22b8fe699386e334f6a2a9318c5`。PINS.json 与 inputs/failed-review/ 固定引用，不改原审查。

## 返修范围

`finalize_production.py` 在 production-verification.json 中新增 `combinedPointer={report,sha256}`，保存当时真实 execution/verification.json 的原摘要。原 featureGeneration 和 combinedVerification 同样保留路径与原摘要。finalize 在写计划前再次核对该链，不把后来读取的摘要改写进原引用。

`common.py` 新增固定报告读取、组合报告链核验和证据冲突合并。approve、freeze、--check 均先从同一 production-verification 贯穿核对：generation 报告原摘要、combined 报告原摘要、pointer 原摘要及指向、combined 到 generation 的绑定、passed 状态、命令退出和静态错误；逐项核对 combined.inputs 的实际文件、生成 sources/generated/work副本及既有 release_contract 的工具/配置/宿主合同，并核对实际生成 DEX 与 combined.dex 摘要。

最终独审 `artifacts` 必须非空，并完整包含下列原摘要。不同数量的真实生成 DEX 按实际报告扩展，不预设虚构路径：

| 必需路径 | 摘要来源 |
| --- | --- |
| 本次 execution/production-verification.json | 最终独审 productionVerificationSha256 |
| 本次 execution/RECEPTION.json | production-verification.receptionSha256 |
| 本次 SHA256.json | production-verification.candidateToolManifestSha256 |
| 完整生成报告 | production-verification.featureGeneration |
| 组合报告 | production-verification.combinedVerification |
| execution/verification.json | production-verification.combinedPointer |
| 每份实际完整生成 DEX | 固定 generation 报告 dex 数组 |
| 实际组合汇编 combined.dex | 固定 combined 报告 assembledDexSha256 |

该集合以外可有独审自有证据。生产库存文件仍通过完整 inputs 和实际输入检查绑定，不将可变生产文件混入 artifacts。缺少必需路径、核心摘要不相等、同一路径不同摘要都拒绝；空 artifacts 不再通过。

approve 把核心集合固定在 REVIEW-RECEIPT.coreArtifacts，freeze 必须逐项等于它；FREEZE 再固定 coreArtifacts 和最终独审引用。`--check` 不再在旧快照自洽时直接返回，而是重走同一报告/输入/产物链，检查实际固定独审、批准回执、冻结核心集合与 evidence 覆盖。所有 evidence 叠加使用 merge_evidence，相同路径必须相同摘要；读取当前文件只可补充或确认，不可覆盖既定原摘要。日志生成报告也取计划已固定 reportSha256。

其余 apply、组合 ABI 适配、中央完整生成、宿主前像、OEM保护、产品/增强身份、激活和历史比较约束沿用原候选。预期仍为36份Java/144类，当前未生成。previousRecord 仍为11月6日185723972真实记录，不改成V218；应用和收尾保持 reviewed=false。V219是SR路由/父链诊断，SR恢复未证明。

## 主线只读复核

固定 cwd 和解释器：

```powershell
Set-Location -LiteralPath 'E:/muwindown/HozonMultiWindow-app-enhance'
$taskToolDir = 'E:/muwindown/HozonMultiWindow-app-enhance/patches/sr-routing-release-tools-preparation-r2-20261111'
$taskPython = 'E:/WorkBuddy/resources/vendor/python/python.exe'
```

先用交接消息中的具体 r2 摘要核对本目录 SHA256.json。`$taskR2Sha` 必须为主线已独立核对的该值：

```powershell
& $taskPython -X utf8 -B (Join-Path $taskToolDir 'verify_delivery.py') --manifest-sha256 $taskR2Sha --preflight
if ($LASTEXITCODE -ne 0) { throw 'r2验封/基线失败' }
```

只有原53de独立复审完成且主线明确接收后，主线才可运行：

```powershell
& (Join-Path $taskToolDir 'run_mainline.ps1') -CandidateSha256 $taskR2Sha
```

runner 依次执行 apply→现有 scripts/regenerate_features.py --install→组合ABI/汇编→finalize，用各进程真实末行JSON取得report，不挑“最新目录”。非0立即停止；已有完整或部分 execution 拒绝覆盖。它停在最终生产独审前，不执行批准、冻结、完整构建或设备动作。

真实生产静态验证完成后仍须单独最终生产独审。三轴标准沿用旧 schema，但 artifacts 必须满足上述完整集合。用真实独审回执的工程相对POSIX路径 `$taskFinalReview` 执行：

```powershell
& $taskPython -X utf8 -B (Join-Path $taskToolDir 'freeze_inputs.py') --approve --review $taskFinalReview --candidate-sha256 $taskR2Sha
if ($LASTEXITCODE -ne 0) { throw '最终审查/核心绑定失败' }
& $taskPython -X utf8 -B (Join-Path $taskToolDir 'freeze_inputs.py') --freeze --candidate-sha256 $taskR2Sha
if ($LASTEXITCODE -ne 0) { throw '冻结失败' }
& $taskPython -X utf8 -B (Join-Path $taskToolDir 'freeze_inputs.py') --check --candidate-sha256 $taskR2Sha
if ($LASTEXITCODE -ne 0) { throw '冻结核心链核验失败' }
```

以上应用/批准等入口在本返修任务中均未运行。不构造通过回执、不用合成成功样例、不做故障注入。静态核查与真实已有V218报告schema只能说明源路径和已有证据身份，不证明未来V219执行通过。编译、生成、最终包与设备验收均待主线后续实际执行。
