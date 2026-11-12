# V223 发行元数据准备计划

> 执行者：本目录仅为 root 串行应用和后续整版审查提供候选。用户已限定不创建代理、不改生产、不完整构建；本计划不启动这些动作。

**Goal:** 准备保持 reviewed=false 的 V2.0.23 发行元数据候选和逐版说明，待最终业务输入固定后由 root 审查应用。

**Architecture:** 先保存两份真实生产元数据的原字节和必要门禁脚本摘要；说明候选保留完整 V222 描述尾部。最终业务 generation、SDK/宿主验证与业务快照固定后，prepare_metadata_candidate.py 重新核算 1857 累计白名单，只写本目录 materialized/。root 另行应用、实际契约核对、整版审查、批准及新冻结，唯一 builder 后续再获授权构建。

**Tech Stack:** 固定 Python `E:/WorkBuddy/resources/vendor/python/python.exe -X utf8 -B`；既有 release_contract.py；JSON 和 SHA256；不新增第三方依赖、单测或模拟输入。

**Spec:** 2026-11-13 本会话 root 正式委派及补充：业务最终 generation/validation/source snapshot 足以物化候选，不强制先有整版批准，避免审查与元数据互锁。

## 固定约束

- 仅写 `patches/v223-release-preparation-builder-20261113/`。没有 apply、批准、冻结或 build 子命令。
- previousRecord 保留 `out/multiwindow-05.33.33-20261106-185723972.json` 及原 SHA，累计门禁不改为 V222。
- 用户说明的相邻基线为 V222 / `multiwindow-05.33.33-20261112-184419814`；最终成品比较必须另做。
- release-plan 只允许 reviewed、enhancementRevision、allowedChanges、featureGeneration 四个顶层字段变化。reviewed 始终 false；product V1.3.1、loggingGeneration、target、激活及资源合同保持。
- aep 只允许 description 变化，原第 3 行起的完整 V222 尾部逐字节文本保留。稳定 enhancementId/package `com.hozonauto.multiwindow`、VIN、作者/证书、兼容、Manifest、权限、资源、SO 与 Android 版本保持。
- 45 个最终编译源、197 个生成类只作本次预期集合规模，正式路径及 SHA 必须由 root 新收据给定；绝不使用 V222 171 类或 Car1 途中报告冒作最终。
- 无业务正例、出包或实车效果承诺。不会重复业务研发或独立审查。

## 步骤和文件

1. [x] 读取当前元数据、唯一发行入口、1857 累计合同、V222 接收和逐版说明规则；核对 root 给出的业务范围。
2. [x] capture_preimages.py 实际 exit0，已保存 `before/metadata/` 两份原字节、门禁脚本快照和 `INPUTS.json`，共13项真实输入；已生成 description-only 的 `preview/metadata/aep.json`。
3. [x] verify_preparation.py 实际 exit0，已做 Python AST 语法核对、实际 `--help` 和前像/预览复核；未运行物化、应用、编译或业务模拟。
4. [x] 已交 `ROOT-BINDING-CONTRACT.md`。root 在最终验证通过后提供真实外置绑定收据及 SHA；仅固定业务输入，不要求整版已通过。
5. [ ] prepare_metadata_candidate.py 仅在 root 后续执行时物化。核对可信原元数据、最终 generation、真实 validation/ABI/readback/host input、完整业务快照及源/stub/工具绑定，再重算全部累计差异。
6. [ ] 旧白名单行保留可信 1857 beforeFile；新增类以原发行不存在为 before=null。新增既存宿主若缺可信前像必须停止，root 可在外置收据提供明确路径及匹配原发行 SHA，不能自动取当前文件为前像。
7. [ ] 候选在内存中通过既有 check_changes/check_feature_generation/check_historical_hosts/verify_versions。重新核对输入后，一次写入 materialized/ 两元数据、精确 diff、原外置收据和来源摘要、独占 MANIFEST/RESULT。
8. [ ] root 独立审查候选及精确差异后自行应用。应用后重算真实生产 inventory 并实际核对契约，再做整版审查；整版接收后 root 才可 reviewed:false→true 并建立新冻结。
9. [ ] 后续唯一 builder 开工前，另按正式冻结授权运行新 freeze_inputs.py --check；检查同次完整构建及最终全 DEX/非 DEX/SO/身份/指定入口/AEP 自检与独立结构，构建后再核冻结。唯一入口仍为原 scripts/build_release.py，本准备不调用。

## 累计合同生成规则

以已固定 1857 发行记录的 inputFilesSha256 为原始哈希，以最终 target/decoded 完整文件集合为 after。任何删除都拒绝；旧白名单不得无解释消失；非 smali 新差异或旧资源变化超出已存在的两项 XML 合同时停止。所有改动的 smali 使用既有 parse_methods/method_delta/outside_methods 精确重算，after SHA 取真实生成安装文件，不按文件名或版本推断。

`featureGeneration` 仅写 root 已固定最终 report 的项目相对路径和实际 SHA。所有 197 类必须源生成/安装同字节；45 源必须与业务快照一致。actual host inputs 覆盖生产 smali 完整集合；197 类 validation 只接受五条实际命令均退出0、strictDebugOnlyReadbackEqual、actualTargetUnchangedDuringValidation 和空 ABI/读回错误。

候选物化不是整版审查。驱动既不要求也不伪造整版批准；只接受 root 对最终业务输入的固定收据。已有候选/分项独审可作证据引用，其通过不能被写成整版运行通过。

## 构建前存储与失败策略

V222 曾因 E 盘满在最终核验失败，恢复后用原成品续验，原未知退出码保持。下一次开工前须记录当前可用空间与本次完整构建峰值需求；预留工作副本、新旧全 DEX 回提、AEP 临时载荷和审计空间。沿用 root 已管理的迁移与 junction，不在 builder 中自动清理或迁移历史。

任何前检、生成绑定、完整入口或最终核验失败都保留真实日志，不修改门禁、不自动重试、不重新签包或用其他成品替换。缺少最终 source snapshot/validation 时只交准备材料，继续等待，不请求提前构建。
