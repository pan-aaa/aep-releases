# V224 冻结驱动候选

本目录只准备脚本、来源和审查载荷。候选 `SEAL.json` 不是发行 `FREEZE.json`。当前不执行 `freeze_inputs.py --approve/--freeze/--check`，不修改生产或 Git，不扫描完整生产库存，不运行完整构建。最终批准和冻结仅由主会话执行；唯一完整构建者仍为 `01a1b52c-b023-7ea1-a393-445e36c96569`，须另获启动授权。

固定 cwd 为 `E:/muwindown/HozonMultiWindow-app-enhance`，Python 为 `E:/WorkBuddy/resources/vendor/python/python.exe -X utf8 -B`。

## 原码与本轮变化

基于上轮整版独审已绑定的 `patches/v223-release-freeze-20261113/freeze_inputs.py`，源 SHA 为 `e2127a1b424dad5842650b4c60e2641cf7deb4d93e1587b509fa2d4865f2ed49`。原驱动、两份准备助手、五份当前受控发行脚本及上轮独审来源文件保存在 `sources/`，由 `ORIGINS.json` 固定。三个 `.diff` 是精确文本差异。

`AST-ADAPTATION.json` 列出驱动全部 25 处常量值变化。25 个函数、语句、调用、分支和运算符结构均不变；只替换本轮路径、版本、固定摘要及 45→46、197→205。`verify_candidate.py` 增加来源审查绑定、常量差异复核与本轮实际文件值核对；`seal.py` 只替换本轮版本和计数。没有新增发行入口或取消门禁。

| 绑定 | 本轮固定值 |
| --- | --- |
| I | `patches/oem-package-diagnostics-mainline-20261113` |
| V | `patches/v224-production-independent-review-20261113` |
| C | `patches/v224-release-preparation-20261113/materialized` |
| revision | `V2.0.24` |
| generation | `.work/feature-generation-_ir66ndk/report.json` / `c68fa6c80b7d3622080d4a805d9145f2f0c2c8fd341504bec09811b646e4ceb6` |
| validation REPORT | `e2adb86874fa116b78f89b5e46afb7ef1e2519d518361fc5d3d5556f60c85a50` |
| business binding | `2671f0d56be1158a7a2ad01f83f2ac9328deb3ecf4ce0b1eb5d98c2bfbe1751e` |
| 实际输入 | 46 源、205 生成类、246 累计行；REPORT 宿主 11310、SDK 6270 |
| 累计 previousRecord | `multiwindow-05.33.33-20261106-185723972`，原摘要不变 |
| 相邻说明基线 | V223 / `multiwindow-05.33.33-20261113-034027526` |

246 来自已固定物化候选及实际计划；发行驱动继续互核候选、应用收据和计划的真实长度，不以旧数值代替实际合同。宿主和 SDK 数量来自固定 REPORT，驱动不新增手写宿主计数。

## 保留的发行门禁

原 `load_plan/check_changes/check_feature_generation/check_historical_hosts/verify_versions`、1857 方法及非方法摘要、真实前像、全部生成依赖、宿主／SDK ABI、五条实际命令 exit0 和严格回读均保留。两份 metadata 必须与本轮候选逐字节对应，应用前后完整库存只能有两份 metadata 差异；批准时仅允许精确 reviewed=false→true 字节转换。

完整库存仍最多 8 个读取线程，每次重新读取真实字节，契约前后再次完整摘要且集合一致。路径、排除项、键排序及原契约 current 参数范围沿上轮不变，见 `INVENTORY-EQUIVALENCE.md`，该文件与原版逐字节一致。本次准备不执行全集扫描，不声称本轮已运行批准、冻结或库存性能验证。

独审仍使用真实 list MANIFEST，逐行核路径、bytes、SHA 及精确集合；RESULT 的双轴 openFindings=0、independentAuditExitCode=0、manualReviewComplete=true、freezeDriverReviewed=true 必需。AUDIT、METADATA-STATE、完整独审输入和 ROOT-PINS 必须对应同一生产组合；运行、跨应用修复、反射完整验证和审查方批准等标志继续为 false。

本轮独审 SEAL.scope 约定为 `oem-package-diagnostics-production-and-v224-metadata-independent-review`。其余 schema 与上轮保持，ROOT-PINS.files 必须绑定本目录 `freeze_inputs.py`、`MANIFEST.json`、`SEAL.json`，以及 I 目录的 `METADATA-APPLICATION.json`、`FINAL-RELEASE-INPUTS.json`、`FINAL-PRODUCTION-SNAPSHOT.json`。不以口头通过或未绑定驱动替代最终独审。

## 准备验证与未来执行

准备阶段依次执行本目录 `verify_candidate.py`、`seal.py`、独立 `seal.py --check`。前者只捕获实际来源、重核物化载荷、解析 AST 和运行真实 `freeze_inputs.py --help`。具体退出码及摘要见终端与 `PREPARATION-CHECK.json`。没有单元测试、模拟绑定或设备操作。

未来主会话拿到三份实际 metadata 接收文件、最终独审 RESULT/SEAL 的五个摘要后，才执行以下命令，尖括号值必须替换为真实摘要：

```powershell
& 'E:/WorkBuddy/resources/vendor/python/python.exe' -X utf8 -B 'E:/muwindown/HozonMultiWindow-app-enhance/patches/v224-release-freeze-20261113/freeze_inputs.py' --approve --metadata-application-sha '<ACTUAL_METADATA_APPLICATION_SHA>' --final-release-inputs-sha '<ACTUAL_FINAL_INPUTS_SHA>' --final-production-snapshot-sha '<ACTUAL_FINAL_SNAPSHOT_SHA>' --review-result-sha '<ACTUAL_REVIEW_RESULT_SHA>' --review-seal-sha '<ACTUAL_REVIEW_SEAL_SHA>'
```

批准后由主会话核实唯一 reviewed 转换、完成获审生产提交，再单独执行本驱动 `--freeze` 和 `--check`。唯一 builder 另获授权后，对同一新 FREEZE 前检成功才运行原 `scripts/build_release.py` 一次，并进行同一冻结后检。任一步失败即保留真实结果并停止，不能自动重试、改门禁、清理或重签。

只有未来 `REVIEW-RECEIPT.json` 和 `FREEZE.json` 为排除的运行输出；其余候选载荷封存后不得修改。执行日志写主会话证据目录。新诊断实际正样本仍为 0，跨独立应用跟随未修复；完整构建和实车结果另验。
