# V219 工具 r3：finalize 名称作用域返修

本目录只准备工具候选，不运行生产。原 r2 清单 `516f9f2047c62adc1c7d54db5cebf8b92d8e2203cb31cf82a5bd0ead4b8d612a` 保留。r2 的 SR-TOOLS-002/P2 阻断整套接收；r3须原独审会话完整复审，再由主线接收，不能凭作者静态检查运行生产。

正式r2独审完整路径为 `E:/muwindown/HozonMultiWindow-app-enhance/patches/sr-routing-release-tools-r2-independent-review-20261111/SHA256.json`，固定摘要 `90e496c185e6c2f27482ffef2d857e26eafa1b725a244146f8ba9319fcee3b9c`；同目录REVIEW.json为 `ae2859a513511b6a45efa32ae7a6d9e1673e52f32a5613ce6691f4dd62360bbb`。171payload/24,433,511字节均按完整相对路径核对；不按basename筛选或遗漏嵌套SHA256。结论changes_required、prior001Closed=false保持。原路径由PINS固定，小快照在inputs/failed-review-r2/。

## 最小修改

`finalize_production.py` 早先在main第24行调用导入的 `relative(...)`，但第53行又有局部 `relative = ...`，Python把整个main中的该名判为局部。正常前检完成后会读到未赋值局部，发生UnboundLocalError。

r3仅把历史路径循环的局部名及其引用改为 `relative_path`，共6处。将r3的 `relative_path` 反向替换为 `relative` 后，整份源码逐字等于r2；helper调用、报告指针、判断、分支和写入顺序不变。其他复制的脚本、support及runner逐字保持r2，摘要见validation/EXACT-DELTA.json。

新增 `inspect_symbols.py` 仅用于静态盘点：Python symtable检查全部入口/支持源码及组合适配文本的作用域，记录每个符号的local/global/imported/assigned/parameter/referenced，核导入名与局部绑定冲突、已知provider的实际导出名和未解析全局名。它不导入apply/finalize/freeze，不执行其main；组合适配只用既有render_source生成文本做静态检查，不执行组合验证。

符号表确认r2的relative为local=true/global=false/assigned=true，24行调用、53行赋值；r3为local=false/global=true/assigned=false、无局部Store。89个作用域、12份Python文件加组合适配文本、17个实际provider源码的核对见validation/SYMBOL-INVENTORY-FINAL.json。此检查覆盖名称解析和所列静态源路径，不宣称通用全路径赋值分析或运行通过。

## 报告证据链与范围

r2的common.py、freeze_inputs.py、apply_reviewed.py和组合验证入口原字节保持。finalize仍固定generation、combined和pointer原摘要；approve/freeze/--check仍共享两报告/指针/actual inputs/真实DEX产物核验、核心artifacts非空且完整覆盖、相同路径摘要冲突拒绝。r2正式审查对SR-TOOLS-001只确认源守卫增加，并未关闭；r3不自行将其升级为通过。

最终生产独审必须包含三轴passed/0发现、实际完整inputs及productionVerificationSha256。artifacts必须非空并含本次production-verification、RECEPTION、候选SHA256、generation/combined两报告、verification pointer、全部真实生成DEX和combined.dex的固定原摘要。任何缺项或冲突拒绝。完整定义仍由实际报告schema和common.production_core_artifacts给出。

范围保持：8个直接准备目标；9选中+12助手；114未选方法保留；完整中央生成预期36Java/144类；81个OEM保护；previousRecord绑定11月6日185723972真实历史记录。正常应用/收尾reviewed=false。产品、包名、增强ID、激活及兼容条件沿用；标题为V2.0.19（SR路由与父链诊断），SR恢复未证。

## 只读复核命令

```powershell
Set-Location -LiteralPath 'E:/muwindown/HozonMultiWindow-app-enhance'
$taskToolDir = 'E:/muwindown/HozonMultiWindow-app-enhance/patches/sr-routing-release-tools-preparation-r3-20261111'
$taskPython = 'E:/WorkBuddy/resources/vendor/python/python.exe'
```

先将交接消息中的具体r3清单摘要与本目录SHA256.json独立核对，核对后的值作为 `$taskR3Sha`：

```powershell
& $taskPython -X utf8 -B (Join-Path $taskToolDir 'verify_delivery.py') --manifest-sha256 $taskR3Sha --preflight
if ($LASTEXITCODE -ne 0) { throw 'r3验封/基线检查失败' }
& $taskPython -X utf8 -B (Join-Path $taskToolDir 'inspect_symbols.py')
if ($LASTEXITCODE -ne 0) { throw '名称作用域检查需复核' }
```

第二条不带--report时只输出，不改变封存；原静态盘点回执已在validation。两条都是只读，不执行任何生产入口。

## 主线接收后的未来顺序

原53de整套复审完成且主线接收后，才可用同一核对过的摘要执行：

```powershell
& (Join-Path $taskToolDir 'run_mainline.ps1') -CandidateSha256 $taskR3Sha
```

runner精确顺序为apply→既有scripts/regenerate_features.py --install→组合ABI/汇编→finalize。每个报告从真实进程末行JSON获取；非0停止，已有完整或部分execution拒绝覆盖。只到待审收尾，不包含批准、冻结、全包或设备动作。

随后另做实际最终生产独审，用真实审查回执的工程相对POSIX路径 `$taskFinalReview` 分步执行：

```powershell
& $taskPython -X utf8 -B (Join-Path $taskToolDir 'freeze_inputs.py') --approve --review $taskFinalReview --candidate-sha256 $taskR3Sha
if ($LASTEXITCODE -ne 0) { throw '最终审查/固定核心链失败' }
& $taskPython -X utf8 -B (Join-Path $taskToolDir 'freeze_inputs.py') --freeze --candidate-sha256 $taskR3Sha
if ($LASTEXITCODE -ne 0) { throw '冻结失败' }
& $taskPython -X utf8 -B (Join-Path $taskToolDir 'freeze_inputs.py') --check --candidate-sha256 $taskR3Sha
if ($LASTEXITCODE -ne 0) { throw '冻结核对失败' }
```

本任务不运行上述未来步骤，不构造通过回执、不运行单测/Git/设备/生成/编译，不把静态0等同于候选可执行或SR修复。正式r2审查固定引用、静态控制流、来源及实际检查边界见PINS、CONTROL-FLOW.md和RESULT.md；最终新封存摘要由交接消息给出。
