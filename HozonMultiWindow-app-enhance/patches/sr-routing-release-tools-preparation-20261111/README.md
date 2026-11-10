# V219 SR 路由与父链诊断工具候选

本目录只准备供主线审查的工具。尚未应用生产、生成 Java 对应 smali、编译、出包或操作车机；当前车1仍为主线已启用的 V218。本候选不能作为 SR 无渲染已修复的证明。音源跟随的既有修复已经随 V218 上车，实际效果由原分析会话沿新日志核对，本工具不再次修改音乐逻辑。

依据为 `E:/muwindown/specs/enhancement-roadmap/spec.md`、同级 `map.md`，以及工程内的最小集成清单、主线准备和独审。准备独审固定 SHA256.json 为 `07dd189a4e662149021ee590cddcdd8e5a66365ef6e70d3fd108191a6a6d0ee5`；最小清单为 `ae97740b59b35bc919097eceeeee7b608cdc0d6ec468df09d24abdd8cbd94736`。全部来源摘要见 PINS.json。

## 接收对象与边界

仅应用已独审准备目录 `patches/sr-routing-mainline-preparation-20261110/proposed/` 的精确八份字节：两离线脚本、四个宿主、两份 Java。宿主以准备前像和逐方法重建验证后接收，保持 9 个选中方法、12 个新增助手及 114 个未选方法的边界；不拿原候选整文件覆盖准备稿。

当前基线是 V218 的验证专用冻结，14,634 项输入、inputset `69eaa971c9efb95422e3a7e2b09294a2ee8d9c3c65355c71e1f9296f92446a85`；不是较早的应用冻结 inputset。八个目标的前像/新增缺席、全部生成前像、来源封存、历史前像和实际 `.class` 声明在未来应用时重核。现有 81 个 OEM 受保护类及生成配置原样保留。

整个功能生成链从 35 份 Java / 136 类增加到预期 36 份 Java / 144 类；受影响 SR 族共 21 类，其中 9 类字节相同、4 类更新、8 类新增。必须通过现有 `scripts/regenerate_features.py --install` 完整生成，不能手抄候选 smali 或替换整份 DEX。生成集合、每项摘要和描述符均须与受审闭包相等；不等时保留失败材料并重新评审，不放宽条件。当前扫描只证明 smali 源的声明，二进制 DEX、最终签名 APK/AEP 仍须正常发行核验。

`release-plan.previousRecord` 始终保持 `out/multiwindow-05.33.33-20261106-185723972.json`、SHA256 `edadec5523b5713ceb852b4bbc212d661ae00ad60600dab8bdbb76868a35e39f`。它是累计精确变更/历史宿主合同的真实基准，不能改成 V218。现有可信 beforeFile 永不刷新；`MainActivity$12.smali` 尚无单列历史前像，只有其当前值仍等于该历史发行输入时才在 execution/historical-preimages/ 新建快照。

本轮生产元数据仅更新 `metadata/aep.json` 的诊断描述，以及 `metadata/release-plan.json` 的版本、待审标记、生成报告和精确累计 allowlist。应用和收尾保持 `reviewed=false`，沿用产品版本、包名、增强 ID、兼容和激活模式。描述标题为 `【增强修订】V2.0.19（SR路由与父链诊断）`，不声称 SR 修复。

## 主线审查后的精确执行顺序

所有 Python 命令固定解释器 `E:/WorkBuddy/resources/vendor/python/python.exe -X utf8 -B`，当前目录必须为 `E:/muwindown/HozonMultiWindow-app-enhance`。先独立核对本次交付的 SHA256.json 摘要，与交接消息中的具体值相等后，才把该值赋给下列参数。不要仅信任可改写的 SEAL.json，也不要在工具审查前运行应用入口。

```powershell
Set-Location -LiteralPath 'E:/muwindown/HozonMultiWindow-app-enhance'
$taskToolDir = 'E:/muwindown/HozonMultiWindow-app-enhance/patches/sr-routing-release-tools-preparation-20261111'
$taskPython = 'E:/WorkBuddy/resources/vendor/python/python.exe'
$taskCandidateSha = (Get-FileHash -LiteralPath (Join-Path $taskToolDir 'SHA256.json') -Algorithm SHA256).Hash.ToLowerInvariant()
& $taskPython -X utf8 -B (Join-Path $taskToolDir 'verify_delivery.py') --manifest-sha256 $taskCandidateSha --preflight
if ($LASTEXITCODE -ne 0) { throw '候选验封或基线检查失败' }
```

检查退出0且工具候选经主线审查接收后，用已核对的同一 `$taskCandidateSha` 调用：

```powershell
& (Join-Path $taskToolDir 'run_mainline.ps1') -CandidateSha256 $taskCandidateSha
```

此脚本按顺序调用以下既定入口，每步非0立即停，保留原输出；没有使用通配符挑“最新报告”：

1. `apply_reviewed.py --apply --candidate-sha256 $taskCandidateSha`：所有检查通过后应用八项和两项元数据，保存 execution/RECEPTION.json 与 before-production/。
2. `E:/muwindown/HozonMultiWindow-app-enhance/scripts/regenerate_features.py --install`：真实完整中央生成，精确报告路径取其标准输出末行 JSON 的 report。
3. `verify_combined.py <上一步实际 report> --candidate-sha256 $taskCandidateSha`：沿用固定老验证器，保留原 SDK/OEM ABI、继承成员、宽槽及汇编检查；累计旧范围加入新方法。实际 SurfaceView 声明仍按既有固定摘要提供，未把 SDK stub 冒充实车 API。配套 platform_abi.py / CandidateAssembler.java 为原来源精确副本，位于 support/。
4. `finalize_production.py --generation <实际生成 report> --combined <实际组合 report> --candidate-sha256 $taskCandidateSha`：报告、实际文件、跨 DEX 声明、作用域和历史前像全部核验后写待审计划与 execution/production-verification.json。

执行期间新回执、前像及输出仅进入 execution/，不修改本候选封存或任何 V218 封存。该目录一旦存在，apply 拒绝自动重跑；部分失败须主线先保留现场并审查恢复办法，不能删回执或静默续写。组合检查的既有 .work 临时输出由其原流程创建。

## 随后的独立生产审查与冻结

上述脚本完成仍未批准发行。另由主线安排最终生产/工具独审；审查必须绑定 execution/production-verification.json 的摘要和完整 inputs，三轴 standards/spec/tools 均为 passed、findingCount=0、findings=[]，revision=V2.0.19，finalReleaseReview=true，并有不可变 artifacts 映射。该审查不是本目录作者的自检。

最终审查实际通过并接收后，把真实审查回执的工程相对 POSIX 路径传入 `$taskFinalReview`，分步执行：

```powershell
& $taskPython -X utf8 -B (Join-Path $taskToolDir 'freeze_inputs.py') --approve --review $taskFinalReview --candidate-sha256 $taskCandidateSha
if ($LASTEXITCODE -ne 0) { throw '最终审查未通过，禁止冻结' }
& $taskPython -X utf8 -B (Join-Path $taskToolDir 'freeze_inputs.py') --freeze --candidate-sha256 $taskCandidateSha
if ($LASTEXITCODE -ne 0) { throw '冻结失败，禁止发行' }
& $taskPython -X utf8 -B (Join-Path $taskToolDir 'freeze_inputs.py') --check --candidate-sha256 $taskCandidateSha
if ($LASTEXITCODE -ne 0) { throw '冻结核对失败' }
```

FREEZE.json 位于本目录 execution/，保留真实当时 Git HEAD、输入和证据；freeze 内的 Git 只在未来主线明确执行时读取，本准备任务不运行 Git。随后由主线按现有唯一完整发行入口和新的固定冻结派发给原 builder；本候选不执行构建、重签、出包、推送、导入或重启。

## 本次静态验证

`validation/read-only-preflight.json` 为首次只读前检；最终修订后的只读记录另存 `validation/final-read-only-preflight.json`。Python 仅做 AST 解析及只读前检；组合适配文本只渲染/解析，不执行；PowerShell 脚本仅做语法解析。未新增或运行单元测试。最终验封命令为 verify_delivery.py --manifest-sha256（本次固定摘要） --preflight，其真实退出码另外回报主线。

本任务无新实车样本，SR 恢复、音源跟随效果和歌词稳定性均不在本工具交付中报通过。
