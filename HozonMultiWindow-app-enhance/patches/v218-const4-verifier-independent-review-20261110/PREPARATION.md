# V218 const/4 验证器独审准备

状态：`prepared-awaiting-mainline-seal`。此目录由本审查独占；本阶段没有通过结论、独审回执或续验许可。预读的是活候选，下面的快照只记录预读时的字节，不替代主线最终seal。最终候选及原失败审计树固定后，必须按主线交回的摘要重新绑定并审查，任何差异都重新核对。

主线后续指定正式目标为 `CANDIDATE-r2.json` / `candidate-r2/scripts`，预期两文件摘要记于 `FORMAL-TARGET-PENDING.json`。旧 `candidate/scripts` 及本目录初次预读快照仅作历史材料；r2最终seal尚待交回，作者所报1579对/3816条const4/102496行和三处DEX核验尚未在此独立认证。最终 `REVIEW-RECEIPT` 必须直接匹配最终 `validate_v218` 三轴及current inventory字段合同，不能把旧预读目标或作者报告替代正式审查。

## 固定任务和边界

来源：主线聊天 `01a1b16b-8c6a-7ee3-92f2-d395f939e163` 的本轮委派。唯一发行是V218：buildId `multiwindow-05.33.33-20261110-204843727`；原失败审计 `.work/release-20261110T204757016`，buildExitCode=0、finalVerificationExitCode=1。既有独立调查报告175类、1579方法，仅3处const/4十进制1/3/2与最终0x1/0x3/0x2的表示差异；这是待正式绑定的既有材料陈述，本准备不重新运行扫描或认证最终DEX。

候选所在：`patches/v218-final-method-mismatch-independent-20261110/`，允许修订仅 `scripts/verify_release.py` 与 `scripts/reverify_release.py`。应用输入、历史 `metadata/build-baseline.json` 的normalizedSource不变；不通过扩展允许列表掩盖错误。V218基础FREEZE预期摘要 `d0b9a58e811bdd91a19fd81311bf9d1b54ed267bf1d992f88f528a11e28a0018`，正式审查还须核对主线最终固定点。

唯一可写位置是本目录。生产、候选、旧封存、失败审计和产物均只读。本轮禁止设备、Git、编译、完整构建、同成品续验、单测、新代理；不调用或导入任何候选/发行脚本。规范、规格两轴在当前会话分别记录，工具轴只记录实际允许执行的检查。SR前项已正式接收，本目录不重复它。

## 规范轴待核项

成文依据：`docs/release-tools-implementation.md`、app-enhance skill及其SOP、本轮用户约束；已检索的项目/父目录AGENTS、docs/scripts的AGENTS/CODING_STANDARDS/CONTRIBUTING未找到匹配文件。项目文档要求唯一发行入口、最终签名APK为准、精确变更集合、保留旧证据与断言、不得由失败结果自动放宽白名单；skill要求不新增/运行单测、未验证事项明确标识。用户本轮禁止Git和构建等动作优先于skill的一般流程，不因此请求重复授权。

检查每个diff hunk的必要性、清晰度、异常行为、路径/摘要处理和证据来源；区分硬性规范问题与启发式代码坏味道，不把命名或重复结构的偏好升级为门禁。旧V212/V213路径以固定preimage逐段核对，不能借新分支改变旧合同或错误处理。

## 规格轴待核项

1. const/4仅统一同opcode、同register、相同signed nibble数值的十进制/十六进制写法；保留opcode/register和历史normalized结果其他所有行及padding。范围严格为-8..7，负数按有符号含义核对，不能取低4位或截断。
2. 对越界及未知写法逐条说明拒绝或保持不等从而拒绝的路径；不能把未识别输入默认为等价。检查正负号、前导零、大小写/后缀、空白、额外操作数及其他const opcode的处理边界。字符串、标签、注释、payload数据和异常表不受新增规范化误改。
3. V218续验入口必须精确匹配指定repair FREEZE路径、V218原FREEZE摘要/版本/owner、唯一buildId和原失败audit。current输入清单及摘要、exact两文件delta、before/after摘要一致；历史metadata normalizer、Java、资源、身份、生成类、计划和其余应用输入不变。
4. 新独审须绑定实际最终候选字节、baseFreeze/buildId/inputs/changes，并分别具备规范/规格/工具结论；evidence、review artifacts及原证据逐项摘要可验证，不可指向生产活文件来冒充不可变证明。固定原auditTree、原失败状态与invocation/plan、四个原始artifacts的名称/大小/摘要。
5. 保留protected原映射，只有两份验证器的old→new值可替换；其他项原样核对。新旧FREEZE、独审和evidence在续验执行期间继续受保护；错误退出仍为失败。原审计树、成品和本轮审查材料不被候选运行写回。
6. V212/V213既有函数、入口路径、合同、断言与执行行为不变。检查共享run路径是否仍执行原有前后保护、环境隔离、历史产物检查及退出码传播。

## 工具轴与等待条件

本准备仅使用固定Python `E:/WorkBuddy/resources/vendor/python/python.exe -X utf8 -B` 做明确文件的读取、字节快照、SHA-256和纯文本diff记录；未执行候选函数、旧normalizer、DEX解析器、测试或续验。既有DEX/扫描报告作为来源材料保留，不冒充本审查已亲自验证的结论。

原失败审计树固定值已由主线交回并绑定：`AUDIT-BASELINE-PINS.json` 记录树文件SHA256 `1466b4576c4f388f34f4f8b67409f35fceb80f0666a29e3ffda783b5ecbca228`、完整映射SHA256 `334eaf9548fe6ad10a364b48be457ad220485f9821e35776a3d7b0669aaafb40`。本会话实际重算映射的canonical摘要为 `a287a12d751d62580451b19c026b6689e487208e06dfb92e3cada8448bd5c903`，条目22505；总字节245096516来自出包会话树记录，本会话未重新遍历全audit。已预读的entry/build/verify-console三个失败快照也与固定映射逐项匹配。此绑定未改变原audit或成品。

正式开审仍需主线提供最终候选seal/清单独立摘要、候选嵌入规则与真实DEX核验最终证据。收到后先核对封存和固定点，再在允许范围完成两轴及工具复核。`PREPARATION-PINS.json` 只记录预读快照，明确 `authoritativeForApproval=false`；不生成 `status=passed` 回执，不消费活候选作通过。
