# V223 冻结驱动候选

本目录仅准备候选并封存；`SEAL.json` 是候选封存，**不是发行 `FREEZE.json`**。未运行 approve/freeze/check/build，不写生产或 Git。root 正在应用 metadata 时，本准备不重复物化、不做全量生产扫描。最终独审未完成，不能声称发行门禁已通过。

固定工作目录：`E:/muwindown/HozonMultiWindow-app-enhance`。Python：`E:/WorkBuddy/resources/vendor/python/python.exe -X utf8 -B`。

## 沿用与适配

原模板为 `patches/search-diagnostics-release-freeze-20261112/freeze_inputs.py`；原字节及六份输入来源记录在 `sources/` 和 `ORIGINS.json`。生产门禁、原模板和原唯一构建入口均不修改。新驱动保留 approve → freeze → check，分别要求：

- 原 `load_plan` / `check_changes` / `check_feature_generation` / `check_historical_hosts` / `verify_versions`；原方法覆盖与 `outsideMethodsBefore/AfterSha256` 全部保留。1857 previousRecord 不变；新累计白名单从实际候选及 metadata 应用收据相互核验，不硬编码旧212或新238。
- 固定最终45源/197类 generation `206a192a…`、validation `d9500409…` 和业务绑定 `2d5b7f31…`；实际宿主输入、SDK/host静态ABI、严格回读及所有根收据摘要一致。
- root 已应用的两 metadata 与独占物化候选逐字节相等，完整库存、业务快照及精确两 metadata 应用差异一致。业务快照保留原247项keys，不含aep.json，不要求它变成完整库存；两份metadata均在FINAL-RELEASE-INPUTS、APPLICATION及物化候选逐项绑定。247不硬编码；由实际快照核对完整集合。批准只把 reviewed=false 改 true，批准后完整库存与批准前仅该文件不同；冻结/后检仍验证精确批准字节。
- 最终独审使用真实 list MANIFEST，并核对每行路径、bytes、SHA、完整载荷集合，以及 RESULT 的 standards/spec.openFindings、independentAuditExitCode/manualReviewComplete 等字段；不使用旧 V222 的 findings/mayApproveNewFreeze 假 schema。
- 全量输入集合、证据、reviewed转换和唯一 builder `01a1b52c-b023-7ea1-a393-445e36c96569` 保持；全部模式拒绝漂移，不自动修改白名单、生成、重试、构建或部署。

完整库存与证据复核最多8线程读真实字节；未缓存上次摘要。实际路径筛选/键/排序与原 inventory 一致，`check_changes` 显式接收本轮完整decoded映射，避免其再次串行读取同一全集；契约前后重新完整摘要并要求等值。等价说明见 `INVENTORY-EQUIVALENCE.md`。本准备没有运行全量库存、并行性能测试或发行门禁；这些仍需整版独审及后续真实执行。

## root 最终提供的固定文件与摘要

以下三个文件路径已固定；尚未形成时不能通过，不填猜测SHA或数量：

- `patches/music-route-mainline-root-20261113/METADATA-APPLICATION.json`
- `patches/music-route-mainline-root-20261113/FINAL-RELEASE-INPUTS.json`
- `patches/music-route-mainline-root-20261113/FINAL-PRODUCTION-SNAPSHOT.json`

最终独审固定目录：`patches/final-media-fusion-production-independent-review-20261113/`。

最终 `ROOT-PINS.json.files` 必须绑定上述三个文件，以及本候选 `freeze_inputs.py`、`MANIFEST.json`、`SEAL.json` 的工程相对路径和实际SHA。最终 `RESULT.json` 必须在独立审查本候选（含并行全集等价）后记录 `freezeDriverReviewed=true`。候选三个文件缺一或摘要不同、未明确审过driver均拒绝approve。ROOT-PINS本身由最终SEAL的rootPinsSha256固定，不能在独审后补改。

真实 RESULT 必须满足 standards.openFindings=0、spec.openFindings=0、independentAuditExitCode=0、manualReviewComplete=true；releaseApprovedByReviewer/runtimeVerified/fullReflectionAbiVerified/crossAppOemFixed/newApkBuiltByReviewer 均false。AUDIT与METADATA-STATE及完整独审生产输入也须一致。严格Owner基础静态纳入不等于启用严格供词，诊断增加不等于跨应用故障已修复。

五个真实SHA通过批准命令参数传入（小写64位hex）；不把未来摘要编进驱动，避免独审后改代码。批准后这些值进入REVIEW-RECEIPT，freeze/check从同一收据重核。保存的不可变证据不包含会合法改变的live reviewed=false plan；其原字节由物化候选和审查完整库存固定，live plan只允许精确reviewed=true字节。

## 未来命令，当前禁止执行

root取得最终独审 RESULT/SEAL摘要及三份metadata收据摘要后，才可执行；占位值须替换为实际摘要：

```powershell
& 'E:/WorkBuddy/resources/vendor/python/python.exe' -X utf8 -B 'E:/muwindown/HozonMultiWindow-app-enhance/patches/v223-release-freeze-20261113/freeze_inputs.py' --approve --metadata-application-sha '<ACTUAL_METADATA_APPLICATION_SHA>' --final-release-inputs-sha '<ACTUAL_FINAL_INPUTS_SHA>' --final-production-snapshot-sha '<ACTUAL_FINAL_SNAPSHOT_SHA>' --review-result-sha '<ACTUAL_REVIEW_RESULT_SHA>' --review-seal-sha '<ACTUAL_REVIEW_SEAL_SHA>'
```

root确认仅reviewed转换、提交获审生产后，再执行新冻结及核验：

```powershell
& 'E:/WorkBuddy/resources/vendor/python/python.exe' -X utf8 -B 'E:/muwindown/HozonMultiWindow-app-enhance/patches/v223-release-freeze-20261113/freeze_inputs.py' --freeze
& 'E:/WorkBuddy/resources/vendor/python/python.exe' -X utf8 -B 'E:/muwindown/HozonMultiWindow-app-enhance/patches/v223-release-freeze-20261113/freeze_inputs.py' --check
```

唯一builder须另获root启动授权，先只读检查可用空间，保存新FREEZE/批准收据及实际sourceCommit、inputSet/count、命令、时间、session/PID、stdout/stderr；同一新冻结前检成功后，仅运行原完整入口一次，再对同一新冻结后检：

```powershell
& 'E:/WorkBuddy/resources/vendor/python/python.exe' -X utf8 -B 'E:/muwindown/HozonMultiWindow-app-enhance/patches/v223-release-freeze-20261113/freeze_inputs.py' --check
& 'E:/WorkBuddy/resources/vendor/python/python.exe' -X utf8 -B 'E:/muwindown/HozonMultiWindow-app-enhance/scripts/build_release.py'
& 'E:/WorkBuddy/resources/vendor/python/python.exe' -X utf8 -B 'E:/muwindown/HozonMultiWindow-app-enhance/patches/v223-release-freeze-20261113/freeze_inputs.py' --check
```

此列表是顺序要求，不能把三行作为失败仍继续的批处理。新构建不使用 --verify-existing-audit/--verification-freeze。保留build与final verification各自真实退出码、最终签名APK全DEX及真实合同、AEP create/独立structure和同build-id四件的size/SHA。AEP两种检查范围分别记录，不声称envelope、所有组件或实车通过。旧V222四件和首次未知退出码原样保留。失败或空间不足即停止，保留真实审计；不改门禁、不自动清理/迁移/重跑/重签/替换，不安装/导入/重启/上车/推送。

## 准备自证与封存

本准备仅运行一次 `verify_candidate.py`：保存六份真实源字节、重新摘要物化清单、AST解析本候选及真实 `freeze_inputs.py --help`；不执行任何发行模式、不运行单元测试/模拟事件、不扫描运行中的生产全集。之后 `seal.py` 排他创建候选RESULT/MANIFEST/SEAL，并独立执行 `seal.py --check`。精确退出码与摘要由实际终端记录及封存回报提供。

仅 `REVIEW-RECEIPT.json`、`FREEZE.json` 是明确排除的未来输出；其它载荷与driver在审查后不可修改，root执行日志应写在root的执行证据目录。任何候选修订须重新封存、重新独审绑定，不能事后改代码再沿旧审封批准。
