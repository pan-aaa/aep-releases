# V225 统一应用脚本独立只读审查

2026-11-15。固定审查对象为 `patches/v225-mainline-integration-20261115/apply_mainline.py`（SHA-256 `a736d29af77c48d2b5ed3deb7d010b9b8ef4f7e286e3f574cb0e3d372795738f`）及 `APPLICATION-CONTRACT.json`（`ddafccca32ba8d59bd75de1952986c0bbdd8dedd283b515b5c11a180f1910f1c`）。Standards 与 Spec 均未发现 P1/P2；结论限定为这两个固定输入及其当前实际来源可执行统一应用。

本子任务没有运行应用脚本、生成器、单测、模拟事件、设备操作或 Git 写入；写入仅限本审查目录。遵照父任务明确的不再派生代理约束，由同一个独立审查者分轴完成。适用父链未找到 AGENTS.md，定向规范搜索未找到 CONTRIBUTING/CODING_STANDARDS。规范依据为 app-enhance/SOP 的封存、前像、单一生成器与不把静态证据写成运行通过的边界，另参考 code-review 的坏味道判断基线。

## Standards（规范）

发现：0；P1=0，P2=0。

实际重算 COMBO 的 1,563 项/53,570,920B、CROSS 的 1,543 项/50,811,853B、ALBUM-r2 的 519 项/32,281,031B：SEAL、MANIFEST、RESULT 和每项载荷摘要/大小均吻合，路径均留在各自封存目录。生产 V224 FREEZE 的 14,724 个前像全部吻合。审查共绑定 18,363 个实际输入，并在结束时再次重算全部绑定输入，未见漂移。

应用控制流第49—53行先核固定封存及全部生产前像；第91—104行核原 plan、四份独审计数、每项存在/缺失前像与来源后像；第105—114行拒绝已应用标记或已有备份目录，并先备份原 plan 和所有既有目标；第115行才令 reviewed=false，随后核其唯一预定摘要并逐项复制/核后像。没有删除、生成器执行或 smali 复制。中断后已有备份/前像变化会拒绝重跑，恢复须由 root 根据实际状态处理；本审查未执行故障注入或恢复演练。

## Spec（规格）

发现：0；P1=0，P2=0。

独立按脚本实际范围比较候选的49个 Java 路径、4个指定脚本和4份文档，重新推导出的全部差异逐项等于合同：9 Java、4脚本、4文档，共17个唯一目标。r2既有生成报告的47源是另一计数口径，不替代这里的49路径枚举。各来源均与其封存 MANIFEST 实际载荷一致。新导出器 `export_delegate.py`、`album_tie_export.py`，及 delegate/album schema、CROSS DIAGNOSTICS/MEMBERSHIP 四份新文档均有精确落位；没有覆盖旧 schema 或旧封存。候选 `regenerate_features.py` 不在落位集合；生产原生成器摘要仍为 `0e342581d339d355054b6d896626c75c0d16b9f590218dd24303fdfd603ae260`，本审查没有运行它。

当前 plan 与 `V224-PLAN-BEFORE.json` 字节相同，唯一 `"reviewed": true` 替换为 false 后，JSON 对象仅改变这个布尔值。前/后摘要分别为 `cba34fc531c6a7471f87f4184827c784d748733838419384b93341d551a79d3d` 与 `cd8bc68b29dd950982c0a7891f7b38387d72ccf8e89690d58d3d857802cf4a2a`，均等于合同。

四份实际独审均已落盘且 P1/P2=0。CROSS 两轴绑定 `70072553f024a291727994434c44c6f9539f8cb3a14d62ec05bff0b04e44ca19`，ALBUM-r2 两轴绑定 `ca53b606496bdfb2d343a0067012c7bff1b6e5201efcc67679faf56858c17f9e`，与实际封存一致。实际报告摘要及状态见 STATIC-VERIFICATION.json。脚本 `require_review` 自身只检查计数；本结论依赖本次已完成的实际身份匹配，以及 root 在应用前记录同一报告/SEAL 摘要。以后替换报告、合同、脚本或候选均须重新核对。

本结论不批准发行，不代表生成/整版审查/最终包或运行验收通过；统一应用后原生产生成器单次生成和整版独审仍属后续工作。没有新 v9 自然运行证据，也没有改变既有运行验收边界。

两轴总结：Standards 0项，Spec 0项；均无 P1/P2。全部实际摘要与逐项合同证据见 INPUTS.json、STATIC-VERIFICATION.json。
