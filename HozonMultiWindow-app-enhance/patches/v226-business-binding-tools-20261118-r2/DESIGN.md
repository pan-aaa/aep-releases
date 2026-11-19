# r2窄修订：组合生成接收接口

2026-11-19。v1原件保留在原目录及本目录history/v1-current；仅修正真实生成接收summary接口，详见REPORT.md。下文沿用原设计，其历史数量和观察不冒充本轮重新执行结果。

# V226最终业务绑定聚合草案

本目录为审阅草案。唯一候选入口 `finalize_business.py` 本轮未运行，也没有导入其模块或调用其函数。仅准备源码、schema、实际历史证据目录与root使用说明。已接收的 `patches/v226-release-preparation-20261118/` 全45文件在本轮开始按实际字节固定，任何文件均未改写。

## 输入和输出

root未来提供一份符合 `REQUEST.schema.json` 的真实请求，以CLI path/SHA显式绑定。请求固定最终CONTRACT、16个最终角色、root定稿descriptionPrefix、两轴聚合工具审查和额外说明/schema证据。没有可默认的旧generation、NULL模板或“预计数量通过”分支。

候选未来仅排他新建组合integration目录的四个证据文件：

- `PRODUCTION-SNAPSHOT.json`：实际生产库存的业务子集，每项bytes/SHA；全部shipping Python和metadata、最终generation源/输出/config/生产host contracts。没有docs或外部工具路径混入生产snapshot。
- `V226-METADATA-BINDING.json`：六个真实path/SHA角色、非空evidence、稳定root/修订、businessInputsFinalized=true、productionReviewed=false。所有runtime、现场根因、跨源根治、批准和build声明均false。
- `ROOT-PARAMETERS.json`：现有 `_v226_inputs.py` 要求的**精确字段集合**，固定相同integration、实际最终metadata前像、外部prefix、reviewDirectory、固定materialized目录、actual累计数与delegate角色。
- `BUSINESS-BINDING-RECEIPT.json`：本入口实际输出与范围；不赋sourceCommit，不宣称整版已审、metadata已应用或发行已批准。

输出摘要来自实际编码的输出字节，并排他写后逐字回读。输入摘要来自实际文件读取及期末重读。若未来写入中断，可能留下部分排他输出；本工具不冒称四文件原子事务，也不删除或覆盖已生成文件。root应保留失败现场、定点判断并另行处理，不靠删除收据重跑。

## 最小校验边界

1. 接受固定 `coldstart-intent-mainline-20261118/CONTRACT.json`、frozen=true、pendingDecisions=[]，C02固定r2 seal `d5a6348b81a64d69662dc9039a903eb27a44ada1e206e56ce3faf71d47dcf676`；逐项核封存树、候选五文件及当前production源。CONTRACT-DRAFT、r1及拒绝的C01 v1不接受。
2. C01实际APPLICATION与C02 APPLICATION的beforeGeneration相等；未来真实生成必须为一次生产生成执行、passed/installed/inputsUnchanged且非stubInDex，与旧beforeGeneration不同。source/class及最终库存/累计/历史保护等数量从实际固定CONTRACT读取，再与报告、plan和实际库存交叉核对。没有硬编码预计14734/48/209/250作为结果。
3. C02 source/tool两轴需精确候选、零P1/P2/P3及必需候选/工具覆盖。generated两轴必须accepted、同一新generation并覆盖实际报告、GENERATED-DELTAS、validation/ABI/host/readback；按standards/spec顺序实算两份真实GENERATED-RECEPTION的path/SHA/bytes，连同当前execution SHA及CONTRACT SHA构造完整expected_summary；root汇总与INTEGRATION.generatedReviewReception都必须逐字段精确相等。
4. 真实验证继续要求原五个命令标签/退出0、SDK6270、实际host map、严格readback、ABI空错误和实际candidate-host.dex摘要。最终原发行合同 `check_changes/check_feature_generation/check_historical_hosts/verify_versions` 只读复用，不运行生成、Java、组装或build。
5. root最终完整库存须与当前实际库存相等；相对CONTRACT基线的路径增删与修改集合精确相等，且只包含已应用源/脚本、已受审生成类和plan。Pan1857累计合同、250等实际数量和14等历史保护以真实合同/结果交叉核对，三处无关dirty逐项保留。
6. generation源/输出/config/driver/stubs/host contracts/classInputs/DEX/生成脚本均实读。绝对工具依赖由原 `check_feature_generation` 实读验证；它们不伪装成项目内evidence路径。生产与evidence在输出前再次重哈希，不用前次缓存冒充后检。

## 历史证据聚合的含义

`HISTORICAL-EVIDENCE.json` 当前52份真实文件分为v10、11/18 closed Binding首轮、Browser/Neta第二轮、C01已应用源码、发行准备范围接收、各轴真实结果和shipping合同/说明。目录实际pin其文档字节和明确的原状态字段，不创造统一的“全已验收”状态。它不把历史审查视为最终整版接收。

历史source/tool/generation审查的inputPins可能记录合法应用前的生产字节；最终finalize也会合法更新plan。聚合入口因此只再次实核必需的不可变候选/工具/生成验证载荷，以及它们的真实审查结果文件；不对全部历史live inputPins重新套用当前值，也不声称本轮重跑过旧审查。当前生产由最终报告、完整实际库存和原合同独立约束。

不可变evidence不直接pin `metadata/release-plan.json` 或 `metadata/aep.json`，这两项通过PRODUCTION-SNAPSHOT与ROOT-PARAMETERS.metadataPreimages绑定。否则后续合法metadata应用/唯一reviewed转换将被旧evidence摘要误拒绝。旧metadata前像在已接收准备目录的只读副本仍作为历史资料受pin。

schema与独立导出器处理分开：所有shipping scripts进入生产snapshot；人类可读schema、运行边界说明进入evidence。`musicDelegateSchema`与`musicDelegateExporter`都绑定实际 `scripts/export_delegate.py`（它声明并校验字段），兼容现有loader和snapshot门禁，不遗漏独立music_delegate出口。新 `export_selection_intent.py` 随固定CONTRACT新增到最终库存和snapshot。

## 与现有loader的对应

| loader要求 | 本候选输出 |
| --- | --- |
| scope/root/V2.0.26、精确参数字段 | 固定参数scope、root及revision，源码只构造现有字段 |
| integration内V226-METADATA-BINDING | 固定组合integration目录，不移动validation |
| 六角色严格path/sha256 | binding输出剥离请求中可选bytes，只保留两字段 |
| 同目录实际validation/host/ABI/readback | 16角色路径强约束，同一validation-candidate |
| 完整源/生成/config/builder/exporter/delegate snapshot | 来自实际完整生产库存的对应子集 |
| 非空requiredEvidence且为binding.evidence子集 | 使用同一实际evidence列表 |
| expectedCumulativeWhitelist为真实正整数 | 原exact check_changes通过后len(cumulative) |
| 外部真实UTF-8/LF prefix | 必须由root另行提供，不写已接收准备目录 |
| reviewed=false、Pan1857保持 | 只读检查当前未审批V225 plan；不写metadata |

本草案不调用旧finalize_business，不重写完整build，不准备sourceCommit猜值。root后续实际提交后，由原新冻结driver的Git读取形成sourceCommit。
