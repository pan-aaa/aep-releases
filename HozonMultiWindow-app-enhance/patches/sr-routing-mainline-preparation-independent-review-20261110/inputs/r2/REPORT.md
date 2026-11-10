# SR observation r2：补齐原 stage24 的 page index 合同

2026-11-10，Asia/Shanghai。修订针对独审 `SR-OBS-001/P2`：新观察日志的离线消费者漏收一个真实生产点。**本轮只准备三个文件的稀疏修订，未应用到生产；SR 救机、根因和运行时恢复均未证明。** app Owner 研究按主线要求暂停，已采集材料保留在相邻 `strict-app-owner-design-20261110/`。

## 根因和分支更正

完整前像来自固定 manifest `3fa96c5be0fa45423bdff7493536f9fd97003a9f173e25cad676eeaed5730849`，原目录、原封存和独审材料只读。`inputs/base/` 包含全部 787 payload 文件以及原 manifest/seal；`inputs/review/` 保留独审 finding、报告、静态对账和封存索引。795 项来源与完整副本逐项固定在 `SOURCE-PINS.json`。

`MainActivity$10.lambda$onSrCardSwitch$0$MainActivity$10(Z)V` 的真实路径是：无 fault；EP40/41 判断为 false；EP32 判断为 true；`split_float_layout` 存在；原 `CardScrollLayout.setOverridePage(index, true)` 返回。生产前像行 213 调用原方法，215–218 以 `v5=0x18`、原 `v0=index` 调用旧 `TurnDiagnostics.card` 后调用新增 `sRoutePoint`。`v0` 在行 177/182 从原 `v1=1` 或 `v4=0` 汇合得到，是 page index，未转换成谓词。该方法返回也不必然代表其内部写字段，更不能证明像素可见。

`SrRoutingDiagnostics.java:109–114` 将 `originalStage` 原样放到观察 stage15 的 `a`；`originalStage<100` 时 `b` 保留 detail。因此此生产点的合同为 **stage15 / a24 / b page index0或1**。旧 consumer 行 115 只列原阶段20/21/22/37和101/102，旧 schema 同样漏24。若完整记录其他校验和预算均通过，旧代码会在这里 `invalid_stage_fields`，随后 `ObservationScan` 汇总为 `validationClean=false`，IO 主入口行545返回2。这是源码上的确定失配；本轮未制造日志或运行消费者重现。

最初主线口述的“EP40/41 正常分支”已收到明确更正，保留于 `CORRECTION.json`；它没有用于修订。另一个更正是 consumer 精确行号为115，非最初口述118。EP40/41 分支行106的 `faultViewHide(true)` 对应旧 turn_diag stage36，本轮没有把它误写成 stage24。

## 最小修订清单

`REVISION.json` 给出每个完整前像、字节数、SHA256、替换文件和 diff。`delta/` 仅包含以下三个逻辑路径：

| 路径 | 修订 |
| --- | --- |
| `candidate/scripts/offline_sr_observation_export.py` | 为 stage15 单独加入 `a==24 && b∈{0,1}`；原谓词/实参布尔20/21/22/37和缺失值返回点101/102分别保留 |
| `SCHEMA.json` | 更正 stage15 文字语义；增加七个实际原阶段的 `stage15Operands` 机器可读值域，明确24是 page index |
| `write_schema.py` | 同步同一说明和七个值域，防止从旧生成脚本重建 schema 时再次丢失24 |

Java、四份宿主 smali、旧 turn_diag/sr_display/sr_position、IO 模块和先前 build-r4 字节均无修订。消费者的全部 AST 在移除新增24分支后与原文件一致；生成器在移除两个合同字段的变更后 AST 与原文件一致；schema 其余内容结构相等。没有放宽 source/root/request/call/缺失值约束，也未接受其它原 stage、任意整数 page 或101/102的非缺失 detail。

## 实际静态核验

命令收据与完整 stdout/stderr 保存在 `commands/`。先执行基线对账，实际 exit1，失败仅 `point24`、schema 的机器值域和 stage24 语义三项；随后生成三文件修订，实际 exit0；再执行 r2 对账，实际 exit0、97项检查无失败。完整精确修订核验另见 `commands/exact-revision/`。**旧339项作者检查曾漏掉本缺陷，不能当作原候选合同已正确。**

| 生产阶段 | 从固定生产源码取得的操作数 | 对账 |
| --- | --- | --- |
| 1 ingress | source1/3布尔与缺失，source2/4两个布尔，source5原 signed page与force，source6/7缺失 | 原 consumer/schema 一致 |
| 2/3 dispatch | source1–3，原 void dispatcher 返回0或抛出1，call/depth0 | 一致；接受与否未知 |
| 4/5/6 execution | source1–3，a/b缺失；5/6允许 scope admission 失败后的call/depth0 | 一致 |
| 7 enter | source4–7，原 show/ignore、page/force或缺失 | 一致 |
| 8/9 exit/throw | source4返回1–4，5返回1–2，6返回1，7返回1–2；抛出-1 | 一致；合并出口不拆造 |
| 10/11/12 page | source5，实际userMove布尔、实际currentPage signed int、原目标page signed int | 一致 |
| 15 original point | 原20/21/22/37的布尔；**24的page index0/1**；101/102的缺失值 | 基线漏24；r2七点均覆盖 |
| 17 ancestry | phase1字段写位置，phase2独立layout；32 metadata、34标量node、最多24节点、mask/complete/部分读取/可见几何 | 原生产/消费字段族及schema对应，原字节不变 |

`CONTRACT-r2.json` 列出全部 **39 个宿主调用点、11 个生产桥接调用、全部8个 Java emit 形式/2个open形式/2个header形式/2个commit形式、55个静态路由值域分区**，并对照实际 consumer AST 和 schema。signed page 用整个 int 区间核对，未挑选虚构实例值。stage15逐个真实调用点检查，stage17逐字段族和固定源码位置核对；此处的“全量”限定于这份固定候选的静态生产点，不代表任意运行时状态或 ART 数据流证明。

对账辅助脚本使用有界的静态表达式读取；它不 import/执行 consumer，不创建 Observation/日志样本，不执行 Java/宿主。首次未收据化调用遇到辅助脚本将单点值域用于字典索引的错误，tool chunk `ccb78f`、exit1；修正后才得到上述有完整收据的基线失败和r2结果。该辅助工具错误没有被算作产品失败或测试通过，见 `CORRECTION.json`。没有扩展为通用验证框架，其通过不能替代独审、控制流或 ART。

没有新 Java/smali 修改，因此没有重复编译；旧 build-r4 仅作为未变更的历史编译证据保留，未冒充本次执行。Python 仅静态解析 AST，没有消费者运行或单测、没有实际日志/正样本、没有设备、网络、Git、APK发布或安装。上述对账只能证明这次消费者合同修订与固定生产点一致，不能承诺实际导出返回0、完整APK运行、SR根因或救机效果。

## 复审和后续接收

交同一53de独审会话复审，状态为 `candidate-pending-independent-review`。只读复核入口为 `verify_revision.py` 和 `audit_contract.py --variant r2`，都不写文件；`seal.py audit --manifest-sha256 <外部固定摘要>` 逐字节核验全部封存内容与来源。

复审通过后，只能在另一个新候选副本上按 `REVISION.json` 严格核前像并采用三个替换文件，结合原固定候选的生产字节。不要覆盖任何旧封存目录，不要将稀疏 `delta/` 误当完整应用，不要因本次 consumer 修正标记 SR 救机已修复。本目录不含生产应用脚本或部署命令。
