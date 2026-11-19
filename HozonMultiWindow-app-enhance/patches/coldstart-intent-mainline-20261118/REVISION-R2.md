# 固定 C02 r2 的最终工具合同

2026-11-18。root 已给出固定 r2 seal 与五候选摘要，最终 CONTRACT.json 只接受 `patches/coldstart-selection-intent-20261118-r2`，不接受 r1。独立重算 r2 SEAL.json 为 `d5a6348b81a64d69662dc9039a903eb27a44ada1e206e56ce3faf71d47dcf676`，43 个被封存文件的大小和SHA256均匹配。

r2 的 SourceDirectory SHA256 为 `1e57851f43d825267004f455c79696582477feabeea0e663c6a99779bdcf6079`；其余四候选摘要沿 root 本轮固定值。SCOPE.json 明确：C01 members 整方法保留；membership 只改 OEM 声明分支，前缀及 external 分支保持。OEM 分支从已保存 oem_members_v3 建声明集合，只有该键缺失时才从实际目录初始化。没有新增 helper。因此精确生成符号合同沿草案清单：SourceDirectory新增一字段/七方法（含persist新签名）、删除旧persist、改变四现有方法；SourceRuntime改变五现有方法；FollowDiagnostics新增八字段/intent，改变clinit；无类增删、其他字段方法不变。

原 CONTRACT-DRAFT.json 和 TOOL-DRAFT-PINS.json 保持原字节，其“尚未固定”描述是历史草案状态，不是本轮最终状态。common.py 原草案逐字保存在 history/draft/common.py。最终仅修改 common：C02路径切到r2；固定候选目录名；要求封存树精确相等而非只检查已列文件；将 C01-RECEIPT-PINS.json 加入两轴工具必须覆盖的输入。其余五执行脚本未因本次冻结改写。TOOL-FINAL-PINS.json 固定最终工具、合同、修订说明和保留的草案证据。

归档过程有一次可避免的时序错误：初始归档命令返回仍运行的session后，common修改已先完成，归档的旧摘要断言因此失败，未写任何历史副本。随后只用本次四个确定编辑的逆替换恢复完整旧字节，重算为原TOOL-DRAFT-PINS记录的 `ee238322c75722a450a29997dbdae99675d0fdc924cf016bb5e64190713e313f`，才排他写入history/draft/common.py。该副本是经原摘要核验的字节恢复，不冒称修改前那次命令已完成归档；无生产文件受此过程影响。

CONTRACT.json 的 frozen=true 仅表示执行合同输入已固定，不等于候选/工具审查已通过，不改变 reviewed=false。apply 仍需两轴 RESULT/TOOLS-REVIEW 无问题并覆盖精确最终输入；finalize 仍需两轴真实生成回读和 root 汇总。本 worker 未运行任何集成入口、生成器、实际宿主/SDK验证、单测或合成事件。

fixedInputPins 在 apply/generate/inspect/validate/finalize 的入口处核对，包含 release-plan 前像，因为截至 finalize 写入之前该前像必须不变。finalize 只在入口调用一次 contract；所有输入/历史/累计检查完成后写出新 release-plan，再直接核对新摘要并记录最终库存，不在合法写入后重跑 contract。收尾后的收据阅读无须重新执行任何入口。若要重新集成或修改最终合同，必须另立修订，不可为合法的新 metadata 更新旧前像 pin。

r1 历史缺失按 r2 R1-AUDIT.md 保留：首轮 SEAL/VERIFY/RESULT 原字节和准确首轮时间曾被覆盖，不能从当前快照补回。r2保存的是“当前可取得r1”的20文件快照，不代表首轮完整原件。最终合同固定 r2 seal，因此该审计及历史材料随封存一起固定；本轮没有将r1标记已验收，也未改动r1/r2封存目录。
