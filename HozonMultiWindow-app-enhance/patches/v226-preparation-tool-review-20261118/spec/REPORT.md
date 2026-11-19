# V226 准备工具规格轴独立审查

审查日期：2026-11-18。审查者：`coldstart_member_spec_review`。项目基线采用 root 提供的 `main 0bcf341563d84ad79a576a89b377c23f198d4e15`，本审查未查询 Git。

**结论：接收为准备工具与元数据预览，`acceptedForPreparationOnly=true`；P1=0、P2=0、P3=0。** 该结论不批准最终业务组合、生产元数据应用、reviewed=true、批准、冻结、构建或实车效果。输入路径、字节数与 SHA-256 见本目录 `RESULT.json`。

## 范围和方法

审查 `patches/v226-release-preparation-20261118/` 的候选工具、参数模板、来源快照、说明、差异和元数据预览，按 V2.0.26 唯一新发行链的规格核查。只进行文件读取、文本与 JSON 比较、SHA-256 计算；未执行作者或 root 脚本、目标 Python 工具、生成、校验命令、测试、构建、设备或网络操作，未修改生产文件。

独立重算 `ADAPTATION.json` 中五个派生文件：真实 V225 原文件摘要、目录内来源快照摘要、每处替换次数、逐处替换后全文及候选摘要全部匹配。五个文件为 `freeze_inputs.py`、`_v226_inputs.py`、`capture_preimages.py`、`prepare_metadata_candidate.py`、`seal.py`。交付清单所列文件的实际摘要和字节数也全部匹配。这里的静态重算不把作者的 `STATIC-CHECK.json` 当作最终运行收据。

## 规格核对

1. **元数据预览保持发行身份。** 独立比较前后 JSON，键集合完全相同；`release-plan.json` 仅 `enhancementRevision` 改为 V2.0.26，`aep.json` 仅 `description` 改变。`reviewed` 仍为 false。产品 V1.3.1、稳定增强 ID 与包名 `com.hozonauto.multiwindow`、作者、兼容条件、VIN 模式、target 和 Pan1857 previousRecord 均由未改字段保留。description 等于实际 prefix 加原说明前两行之后的完整历史 tail，未重写历史内容。

2. **准备与最终材料化分开。** 初始 `before/`、`candidate/`、`INPUTS.json` 只是观察和可审预览。root 最终输入经重新捕获写入独立 `final-before/`、`FINAL-PREIMAGES.json`，最终候选只能材料化到固定的新目录 `patches/v226-release-preparation-20261118/materialized/`。捕获与材料化拒绝已有终态输出，不覆盖旧准备材料；材料化本身不应用生产元数据。

3. **模板空值不能成为可批准输入。** `_v226_inputs.py` 对正整数 `expectedCumulativeWhitelist`、真实 path/SHA、JSON 重复键、安全相对路径、固定工具环境等设门。业务 binding 必须已完成真实业务输入且 `productionReviewed=false`，必须提供实际新 generation、同代 validation、完整 source snapshot、actual host map、ABI、严格 readback 和非空 evidence。generation 的真实安装、输入未变、无 stub、类集合与 DEX 对应、SDK 6270 及五条原校验命令要求仍保留。模板中的 null 和未完成状态不能通过这些条件。

4. **最终材料化持续绑定当前文件。** `prepare_metadata_candidate.py` 重新核对 source snapshot、完整 host 库存、生成类/DEX 和可信原像；不允许未列明资源、native 或 Manifest 变化及文件删除，新增 smali 原像须与累计基线相符。累计 method/outside 摘要重算之外，仍要求运行原版本、变更、生成和历史宿主校验。材料化前后的完整库存必须一致，并再次验证绑定证据。I/O 中途失败可能留下本目录未完成输出，但不能据此获得通过清单、封签或批准。

5. **批准和冻结保留真实整版门槛。** `freeze_inputs.py` 保留完整新鲜库存检查、真实 metadata 应用及仅两项元数据变化检查、最终库存与 snapshot、整版独立 Standards/Spec 零发现、manualReviewComplete、freezeDriverReviewed、真实审查 manifest/seal 与 root pins 等要求。metadataApplication、finalReleaseInputs、finalProductionSnapshot、reviewResult、reviewSeal 五个最终 pin 必须实际提供并匹配。approve 仅在验证后写 reviewed=true；freeze/check 使用同一批不可替换的批准输入，新 FREEZE 位于 V226 新目录。V225 FREEZE 未被当作 V226 的冻结结果复用。

6. **比较基线与说明符合当前证据。** 相邻成品比较固定为已接收 V225，累计合同继续固定为 Pan1857。v10/stage58 明确是暂停边界诊断；11 月 18 日三项恢复修补与 C01 R2 的语义及待验限制均有说明。没有将匹配、多源或冷启动宣称为根治，没有把 ACK 视作控制成功。C02 `selected_key`/`ordered_keys` 仍开放，最终组合仍未接收。交接要求 root 依据最终事实提供独立定稿 prefix，并提供新 generation、完整库存和整版接收证据。

## 接收边界

本次审查发现列表为空。SourceDirectory 生产文件向 C01 R2 漂移是 root 已说明的预期合入过程；作者初始 INPUTS 中的旧观察及其后补充的观察状态，均不构成最终生产接收。此处不绑定一个假定不变的 SourceDirectory 生产摘要，也不接收尚在处理的 C02 或最终整版。

root 进入最终发行链时，仍须把最终真实业务集合、新 generation/host/ABI/readback、完整库存、metadata 应用、整版独立双轴与 driver 接收及五个批准 pin 交给现有门槛重新核验。本报告不能替代其中任何一项，也没有产生实际运行、构建或实车成功声明。
