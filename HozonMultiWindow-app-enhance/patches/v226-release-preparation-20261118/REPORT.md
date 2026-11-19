# V2.0.26 发行准备交付

2026-11-18，Asia/Shanghai。结论：已形成可审的两份V2.0.26 metadata预览、精确diff、五份最小适配脚本及可复现适配入口；**尚未绑定最终成员修补后的生成/库存，不可批准、冻结或启动完整构建。** 这不是只有待办的建议稿，也不是整版接收或运行通过声明。

主线唯一生产/Git写者为 `01a1de30-b0e5-7c60-a4f1-314b6aa48cb0`；原唯一完整builder为 `01a1b52c-b023-7ea1-a393-445e36c96569`。本worker仅写本目录；未操作生产target/scripts/metadata/out、Git、共享日志或旧冻结，未运行完整APK/AEP、生成器、单元测试、模拟事件、设备/ADB或网络，也没有新开聊天/子代理或向其他任务发送消息。main `0bcf341563d84ad79a576a89b377c23f198d4e15` 是root提供的基线，本worker未查询Git。

## 实际交付

| 对象 | 作用和状态 |
| --- | --- |
| `PLAN.md` | 范围、最小适配设计、主线执行顺序 |
| `candidate/metadata/aep.json` | 实际V2.0.26 AEP说明预览；只改description，历史正文保留 |
| `candidate/metadata/release-plan.json` | 实际V2.0.26 plan预览；只改enhancementRevision，reviewed=false |
| `diffs/aep.json.diff`、`diffs/release-plan.json.diff` | 两份实际前后字节差异 |
| `freeze_inputs.py`、`_v226_inputs.py` | 新目录driver/helper候选，保留原批准/冻结/check门禁，未执行 |
| `capture_preimages.py`、`prepare_metadata_candidate.py` | root最终业务输入到位后的只写本目录材料化入口，未执行 |
| `seal.py`、`prepare_driver_checks.py` | 后续真实准备证据和候选seal入口，未执行；不是release FREEZE |
| `ADAPTATION.json`、`sources/`、`diffs/*.py.diff` | 每个原脚本实际字节、SHA与逐处替换次数、脚本差异 |
| `adapt_v225.py`、`preview_metadata.py` | 可复现适配/metadata预览，支持无写入 `--check` |
| `INPUTS.json`、`ORIGINS.json` | 实际读到的53份输入及源脚本摘要；不是完整生产库存；r2已追加固定，v1仅作拒绝历史 |
| 三份 `*.template.json` | root参数、业务binding、最终五pin的明确待填输入；null/空证据会被原门禁拒绝 |
| `STATIC-CHECK.json`、`ADAPTATION-AUDIT.json` | 本轮实际静态检查结果，明确未执行发行候选 |
| `ROOT-HANDOFF.md` | 可直接使用的捕获/材料化命令、root应用助手最少替换点、最终收据schema与批准顺序 |

实际候选SHA256：

```text
candidate/metadata/aep.json           0e9392c6cfdfb8314b12522a4075d02b19809a220bae5cd6d3205a699523558a
candidate/metadata/release-plan.json  1d969d4124dff5dfb2d85e5af129426aebafb57f6d19cdcd62197614269aa9e2
freeze_inputs.py                     63968eaf3b9a4b818c67b263f0fd74bf935b9c5e1c4960ab5d20f9ee58fb94b8
_v226_inputs.py                      03d871d8e5e0000b9ca52c1b07543987160131435198aa470dea0eb49ab891ba
```

以上metadata预览仍引用原 `feature-generation-2dmdukg6` 和当前累计行，**不能直接复制到生产作为最终版**。最终材料化会根据受pin的真实新报告重算allowedChanges的after、原宿主method/outside摘要，调用原check_changes、check_feature_generation、check_historical_hosts和verify_versions；最终输出排他写入独立 `materialized/`。

## 版本、身份和说明

产品 `V1.3.1`、target `ep32-2.0.0`、包名/稳定增强ID `com.hozonauto.multiwindow`、schema、VIN激活、offline标签和compatibility全部保留。previousRecord继续固定Pan1857 `multiwindow-05.33.33-20261106-185723972` / `edadec5523b5713ceb852b4bbc212d661ae00ad60600dab8bdbb76868a35e39f`。没有读取或修改作者凭据；普通更新作者公钥保持要求写入说明。

本版prefix实际包含v10/stage58暂停边界诊断、11/18的ExternalLyrics closed Binding重建、Browser attach后严格seed补交、NetaControls合法真实callback重建，以及当前尚待合入的成员意图r2两方法修补。成员restore=null保留managed_apps_v2原JSON；saved/catalog signer不等也保留但不join；仅真实Add可更新异签同包记录，新增/替换身份的安装检查失败须在prefs写前return。真实merge后才可能重建实际成员，不新增轮询；同签名重装后可能恢复旧加入意图的语义变化明确披露，原身份门仍独立成立。

已读取 `patches/coldstart-closeout-20261118-r2/REPORT.md`、实际候选、diff和VERIFY，并实际计算候选SHA为 `cf6cfb2bae53e21933bd1adf74be2579036016b5e820c79ae4869c20dcec5a14`。它只改members/membership。v1单方法候选已因跨签名继承及显式Add不更新身份缺口被拒绝，不得集成。root更新通知时状态为r2规格与工具审0项、规范仍复核、未应用生产/未新生成；本worker没有重跑这些审查。随后末次实际重哈希发现生产SourceDirectory已由捕获前像 `55aee1a4c3a33806f8818915997fe8e0d000da47312c8a454e50903055bb2511` 变为上述r2摘要。此为并行推进的真实字节观察，正式应用/最终规范接收/新生成报告本worker仍未读取，不据此补写它们为通过。

`patches/coldstart-selection-intent-20261118/` 正评估selected_key/ordered_keys临时不可见被fallback永久覆盖，可能同轮另有候选。此为root通知的开放调查，本worker尚未读到该目录正式REPORT，不臆造其结论。说明和INPUTS已标记最终业务集合开放，不能提前固定最终生产pins或把选源/顺序恢复写成已实现。

说明明确实车待验，不宣称匹配、多源或冷启动根治；V223已有保词/滚动/吒友能力和V225专辑消歧不重复计新增。旧V225说明正文逐字保留且标为历史，避免旧V224比较/运行状态被误读为V226现状。root成员r2最终接收及选源调查范围决定后需在自己的定稿prefix中更新实际状态，再以真实SHA绑定；具体改点在ROOT-HANDOFF中给出。

## 旧证据适用范围

实际读取 `specs/enhancement-roadmap/spec.md` 和 `map.md`、app-enhance/SOP/AEP/metadata、release-closeout及coldstart-closeout报告、当前metadata和旧V225driver/完整整版收据。spec/map要求稳定身份、Java权威受控生成、唯一发行入口、最终签名APK检查、无单测及按真实证据逐项验收；没有据阶段通过关闭全地图事项。

当前实际metadata plan SHA为 `9bbe6aa3b6aa8ad17b5940c66d65364b4be12d638f2101232f6e16f26f0bf5c7`；旧生成报告SHA为 `56672ce6f561c8aa673cfbf24d32763fb31df1610b9aa35e3940f1f868b1ccb0`，实际报告含48源/209类，当前plan含250项。14733输入、11314实际宿主、6270SDK、严格回读及五命令0来自已读取的第二轮INTEGRATION/收据；本worker未重跑这些命令或完整生产库存。

旧V225 FREEZE实际SHA为 `0ea1410164ec62bf09ecc3400f84572fe14ea3efd591c63bf01e0981299cd48f`，其完整输入14729；旧整版RESULT只覆盖47源/207类/248项，其两轴开放0不覆盖本轮新组合。旧批准收据、FREEZE和成品均保持原样，没有原地approve或删除重建。

相邻V225接收收据实际SHA为 `b83cc12d0d998ea45988f8172eeab452ba81532afb436be15efe72828e57d179`；该收据指定buildId `multiwindow-05.33.33-20261115-191709351`。对应实际读取的record SHA为 `18e32326bb7d89a37c2421f25679b386d76af37ae6f7f1fbff063c39a2312fd1`，大小与receipt相等。这里只核receipt及record，未重新哈希旧APK/AEP载荷，未生成相邻成品比较结果。

## 仍然真实存在的硬阻断

1. **最终业务集合和成员r2正式接收尚未提供。** 被拒绝的v1单方法候选不是最终修补；有效候选为r2的members/membership两方法。规范最终回执、正式应用和新生成收据仍待root提供；末次观察生产Java字节已等于r2，不能替代这些收据。选源/顺序fallback调查也可能追加同轮候选。root先确定最终集合，不能把某一源文件相同当作完整生产组合已接收。
2. **最终生成与真实静态核验未提供。** 新generation路径/SHA、安装状态、全源/输出/工具连续性、真实host map、SDK/ABI、API28 strict回读及五命令收据必须来自root最终结果，不能固定旧2dmdukg6为V226终版。
3. **最终累计合同和全库存待绑定。** 当前250项/14733输入不是新最终pin。模板的expectedCumulativeWhitelist为null，捕获和材料化后均要求精确相等；原集合/方法/outside/14历史保护门仍在。最终生产snapshot不得遗漏schema/exporter或把docs混进生产库存迁就结构。
4. **metadata仍未正式应用。** 新business binding、定稿prefix、实际前像SHA、materialized后像及应用收据、FINAL完整库存/snapshot尚不存在。本目录当前候选不能代替上述材料。
5. **driver及整版尚未独审/正式候选封存。** 本轮AST检查不等于Standards/Spec最终接收；未来必须满足manualReviewComplete、freezeDriverReviewed、零未决和审查期生产不变。尚无正式RESULT/MANIFEST/SEAL、REVIEW-RECEIPT或FREEZE；没有伪造它们。
6. **五个最终批准pin及提交未产生。** 分别为metadataApplication、finalReleaseInputs、finalProductionSnapshot、reviewResult、reviewSeal的实际SHA。原83个driver require及五pin门保留，模板null不能通过；reviewed一直false。root精确提交后真实sourceCommit才能进入新FREEZE。
7. **完整候选和运行交付仍待完成。** 本worker没有批准builder启动。原默认完整入口、最终APK/AEP核验、四成品、同冻结前后检、相邻V225成品真实差异和自然装车验收均不能由本轮静态检查替代。

这些阻断是实际缺失的绑定/接收/运行阶段，不是签名材料缺失、工具缺失或已确认资源不足结论。本worker未泛化推定新的环境故障。

## 验收矩阵

| 场景/阶段 | 必需证据和通过边界 | 当前状态 |
| --- | --- | --- |
| 本目录metadata预览 | plan仅修订、AEP仅description；身份/兼容/Pan1857不变，历史tail精确保留 | 本轮实际静态检查通过 |
| driver最小适配 | 原driver结构与83个require保留；五pin、完整库存、旧冻结不可覆写、reviewed唯一转换 | 本轮文本/AST检查通过；正式独审未执行 |
| 成员r2 null/跨签名/Add | null原行保留不join；saved/catalog signer不等保留不join；只有真实Add可替换异签记录；安装失败prefs不写；主动Remove仍撤销 | r2可审候选，规范最终接收/应用/新生成待提供；v1已拒绝，实车待验 |
| selected_key/ordered_keys | 暂不可见、fallback与后续恢复的持久意图语义按独立调查确定，不能用r2成员修补冒充已修 | 主线另会话评估中，可能追加同轮候选；最终集合未固定 |
| 三项11/18修补 | 合法真实观察重建closed Binding、attach后补seed、真实合法callback重建可重试controls；旧回调不越权 | 既有源码静态接收记录可用；最终V226及自然生命周期待验 |
| v10暂停边界 | 新包真实v10/stage58可导出，语义/开销与实际边界一致；不能用旧日志或人工造样本 | 静态集成已有；真实新样本待验 |
| 合格文档暂停≥35秒再恢复 | 同曲/选择/会话/ingress/host对应日志及真实画面，保词停滚与恢复，seek/切源仍失效 | 开放，未执行 |
| 连续滚动/rest/seek | 至少10次自然相邻换行、rest、seek和过渡中暂停，同窗画面与时钟/索引；日志transition不等于平滑 | 开放，未执行 |
| 吒友循环/收藏 | 同曲同代次request/reply/可信metadata实际状态闭环；一圈及取消收藏；保留源端非原子限制 | 开放，ACK-only不通过 |
| 自然冷启动/静默恢复/A→B→A | 当前挂载摘要/进程起点/实际joined及身份/回调窗口；只证明实际执行分支 | 开放，不宣称根治或声音焦点 |
| 经验匹配/专辑严格消歧 | 真实候选决策；唯一完整专辑精确匹配才选，缺失/冲突/多匹配继续拒绝 | 开放，不制造正例，不放宽规则 |
| 最终签名APK/AEP | 原完整入口回编译、对齐签名、全部DEX/入口/runtime/SO/资源；create自检、独立structure、四成品和冻结一致 | V226未构建 |
| 相邻成品比较 | 最终V226对实际紧邻V225，解释真实classes/资源/assets/SO及签名记录差异 | 待最终签名成品 |
| 导入/挂载/SR回归 | 获授权后真实终态、挂载摘要/进程及画面；既有SR确认只作回归基线 | 本worker未设备操作，V226待验 |

## 本轮实际验证

固定Python `E:/WorkBuddy/resources/vendor/python/python.exe -X utf8 -B`，cwd工程根。实际运行 `adapt_v225.py --check`、`preview_metadata.py --check`、`inspect_preparation.py` 均退出0；接到r2修正后再次检查以最终STATIC-CHECK为准。10份本目录Python源码完成AST解析，五份适配逐字复现；metadata字段范围和历史tail检查通过。53个声明输入重哈希，1项并行漂移为生产SourceDirectory从旧前像变为r2字节，其余52项相同；未把漂移后的生产集合重新定为终版。完整driver控制流AST在仅归一化字符串身份后与V225相同。断言保留：driver require 83→83；loader 38→39；捕获assert 22→22；材料化require 48→49；seal assert 13→13。数量检查只辅助精确diff审查，不单独证明门禁语义正确。

上述助手只做文本、JSON、AST与真实文件摘要检查，没有运行任何候选release mode或功能模拟。初次本地资料摘要输出因把整数当容器触发TypeError，另一次初始适配因某源脚本不含大写V225被严格上下文检查拒绝；均未执行发行或生产写。适配后静态检索还纠正了一处非现存比较文档路径，最终候选、diff和ADAPTATION摘要一致。失败不记为通过，当前成功结果限于STATIC-CHECK声明的范围。

root下一步直接按ROOT-HANDOFF提供的新最终binding与实际pins完成材料化和整版收束；不需要重做本轮metadata预览或复制旧整版审批。
