# V219 同一成品完整复验方案（待正式批准）

本文件只是后续执行方案。本候选阶段没有应用工具、建立批准冻结、重新出包、重新签名、运行完整验包、比较 V218 成品或操作设备/Git。候选局部比较通过不改变原失败状态。

## 固定对象

- 工作根目录：`E:/muwindown/HozonMultiWindow-app-enhance`。
- Python：`E:/WorkBuddy/resources/vendor/python/python.exe -X utf8 -B`，禁止 `-O`。
- 原 buildId：`multiwindow-05.33.33-20261111-022802529`。
- 原审计：`.work/release-20261111T022726137`；原完整审计树 22,517 文件，摘要 `eb16f67140149e48b0c93e5103e9d730adec0132a5426191a4ab87dc524141a5`。树摘要算法为相对路径→SHA-256 映射，按 key 排序，JSON separators 为逗号/冒号，UTF-8，无末尾换行。
- 原应用冻结：`patches/sr-routing-release-tools-preparation-r3-20261111/execution/FREEZE.json`，SHA-256 `fb36ce22638eb083b0c74b6d7e447c65dab0c0489924dae42b7a9c6c69b2772e`。
- 原失败清单：`patches/v219-sr-routing-diagnostics-release-20261111/FAILED-SHA256.json`，SHA-256 `a80ee43af5227f49cc82978b0169385bfd1cb1570145ab16c7d53e536e3c6d19`。原失败回执、seal、输入快照、审计和原 build0/final1/entry1/driver1 永久保留。

四件成品必须保持原名、字节数、SHA-256，以及原构建回执中的路径和列表：

| out/ 文件 | 字节数 | SHA-256 |
| --- | ---: | --- |
| multiwindow-05.33.33-20261111-022802529.apk | 207300614 | 950baec6ca30e1ea9da466b1f5517efdb6456a0ad687e5b3014e851df8ec2aec |
| 多窗口桌面-哪吒 L（EP32）-V1.3.1-2026-1111-0228.aep | 207314449 | 42a02fdcda41a1248991f1e2b4c0f2c56b4f6dabc6a096b1b6ccc95adb31f672 |
| multiwindow-05.33.33-20261111-022802529.json | 2165491 | a456d3dd88b51f71f4800013eb6fb907b98c80a5dab8dcf3e512ce86579910ce |
| multiwindow-05.33.33-20261111-022802529.aep.json | 1228 | a819e37ebbd6300147c9aba40b7a28caca1e74443fca70ddfa165577773d9670 |

## 1. 主线独审及正式批准

先独立审查本目录已封存的精确候选、统一 diff、184 类/1,631 方法比较、结构及范围检查、前后输入状态和来源绑定。审查覆盖 standards/spec/tools 三轴，并具体核对新 V219 gate 的调用接口、路径约束、证据冲突处理和拒绝路径。当前 gate 只做静态检查，没有构造假批准回执动态执行。

正式批准须绑定本目录 `SHA256.json` 的实际固定摘要，不能用可变的“最新版本”。批准的生产变化仅为 `CANDIDATE.json.changes` 中两份文件：

- `scripts/verify_release.py`：`8e06c046d8e4439c2e0b5c6b1b7634d1f40f3306e9e8ad0a0aeb7748010ba4de` → `c67a6ffa0c381e15bc3d65790064e0b291bc698f1a14f2f9200eca0160bb8073`。
- `scripts/reverify_release.py`：`1c8a75095ccb715518d1c02b046db266047f99940e4e8b5a78a8fb08290befdf` → `dd2e72ff06e1d08dd6d3257c6ab22bb31c187b33e257062ffd855f2f5400f932`。

只有正式批准后才能把这两份候选原样应用到生产脚本。`metadata/build-baseline.json` 摘要必须仍为 `34c0d15d6834e9f561ac93b6478a8b0c988d2fceed96d3925b4bf9bd0da83629`，其中历史 `normalizedSource` 和其他输入全部不变。应用前后逐项证明 changed-set 恰为两文件。

## 2. 新建独立批准冻结

批准后新建 `patches/verify-const16-v219-20261111/FREEZE.json`，不覆盖原应用冻结或失败材料。schema 与候选 `validate_v219` 严格一致：

- `schemaVersion=1`、`frozen=true`、`scope="verification-only"`、`revision="V2.0.19"`。
- `baseFreeze={path,sha256}` 等于上方固定原冻结，`buildId` 和 `originalAudit` 等于固定值。
- `originalAuditTree={sha256,files}` 等于上方完整原审计树。
- `inputs` 为应用两工具后的完整生产库存；`inputSetSha256` 为同原冻结的排序/紧凑 JSON SHA-256；与原冻结相比恰好两处改变。
- `changes` 精确等于本候选 `CANDIDATE.json.changes`，`artifacts` 精确复制原 `build-result.json.artifacts` 四项，保留全部字段与次序。
- `candidateManifest={path:"patches/v219-const16-verifier-candidate-20261111/SHA256.json",sha256:<正式批准的固定摘要>}`。
- `independentReview={path,sha256}` 指向独立封存的审查回执。审查回执包含 `status="passed"`、`verificationOnlyReview=true`、`revision`、`inputs`、`baseFreeze`、`buildId`、`changes` 和 `candidateManifest`，均与冻结一致。`standards`、`spec`、`tools` 各为 `status="passed",findingCount=0,findings=[]`。
- 冻结 `evidence` 和审查 `artifacts` 是根目录相对路径→SHA-256 映射，不与生产输入重叠；至少审查映射绑定候选 manifest、CANDIDATE、完整 FROZEN-METHOD-COMPARISON、原 FAILED-SHA256 及 FAILED-RELEASE-RECEIPT。实际封存候选全体载荷也被 gate 校验并纳入 protectedHashes；同路径摘要冲突必须失败。

冻结和独审封存后实际只读验封，再执行入口。禁止填造审查通过结果；本轮没有制作该批准冻结或审查回执。

## 3. 一次完整同成品续验

批准后从工作根目录运行既有唯一完整入口，命令为：

```powershell
& 'E:/WorkBuddy/resources/vendor/python/python.exe' -X utf8 -B 'E:/muwindown/HozonMultiWindow-app-enhance/scripts/build_release.py' --verify-existing-audit '.work/release-20261111T022726137' --verification-freeze 'patches/verify-const16-v219-20261111/FREEZE.json'
```

现有 `build_release.py` 分派至 `reverify_release.run`；公共 run 原样新建 `.work/reverify-*` 审计，并重映射 temp/java-home/cache/home 环境。前置完整 gate 先校验原失败树、四成品、完整输入和保护证据；完整 `verify_release.py` 从头运行，结束后再做完整 gate、out 历史 size/mtime 和 protectedHashes 检查。不得向原审计补写 `final-verification.json`，不得调用正常构建、重新汇编业务、签名或替换四件产物。保留独立控制台、invocation 和 entry-result，失败后封存现场，不自动重试。

完整验包必须覆盖真实签名 APK 的全部 DEX、类集合、DEX 归属、184 类源/最终比较、5 个日志类与全部 144 个功能生成项、两处规范日志目录、日志常量命名、调用成员闭包、方控及业务保护、历史 OEM 基线与允许变更、前次发布全部类及方法/字段差异、静态分支/寄存器/异常检查、Manifest/资源/归档白名单、全部原生 SO、运行库入口与签名/对齐/构建记录、包与版本/作者/增强 ID/激活模式/兼容条件，以及 AEP 独立 structure 检查。所有既有断言原样执行，不能以本候选的 1,631 方法比较代替整包验收。

## 4. 对实际 V218 已签名成品做独立比较

只有完整续验 exit0、后置冻结无漂移后，再执行独立审查过的 V218→V219 成品比较。V218 依据为 `patches/v218-same-artifact-reverification-20261110/SHA256.json`，SHA-256 `d2e7ebe0a90c2043e256f781a18ab2230e30956a4335f19ae7c905243c77e5d9`；实际验包审计为 `.work/reverify-20261110T225333-tmjg3s16`，直接封存 11,242 类，保留原有 26 个历史项的传递证明。

原失败目录中的 `compare_v218.py` 假定旧 driver exit0/旧审计已完整通过，而且只提取 `_const4_literal`，不能直接运行。后续须另行准备和独审比较工具，读取新 `.work/reverify-*` 成功审计，抽取 `_const4_literal` 与 `_const16_literal`，绑定两侧实际签名 APK、完整 DEX 集合及各自提取材料。该比较工具不在本候选阶段实现或运行。

比较必须核查两包全部 ZIP 条目、类集合无删除/移位、变化 DEX 的既有 11,242 类整类规范结果、方法/字段/元信息差异及授权范围；新增类集合从原冻结应用输入差异及实际输出推导，不把缺少提取误认为新增。资源/Manifest、10 个 SO 和稳定身份分别比较，并逐项解释预期变化。不能使用此前完整验包中的更旧历史版本比较替代实际 V218 成品比较。四件 V219 产物摘要在比较前后保持相同。

## 5. 新回执、封存及结论边界

完整续验和 V218 成品比较全部通过，且前后输入/完整原审计树/out 历史状态/四成品/候选及审查证据均无漂移后，才可制作新的独立验证回执和清单/seal，实际执行带固定 manifest 摘要的只读验封。保留原失败所有退出码和证据；新回执记录新审计路径、原失败引用、两文件精确变化及所有检查结果。

本地静态/签名/AEP structure 通过仍不代表设备已运行、原音乐焦点问题已实车复现后修复或 AEP full 信封解密已验证。设备安装、推车和运行验收另依主线授权安排。本轮到候选封存为止。
