# V218 r2 验证器独立审查

结论：Standards、Spec、Tools三轴均通过，未决发现各0。仅批准本次固定r2两份验证工具作为待主线接收的verification-only修订；未证明完整最终验包、续验或设备结果通过。正式消费文件为 `REVIEW-RECEIPT.json`，含14634项完整投影inputs，直接遵循 `REVIEW-CONTRACT.json`。

日期：2026-11-10（Asia/Shanghai）。审查固定点为候选目录清单SHA256 `229a153ca176c6416b69bbaab92d52c93f67d9ea84a98774af543465d02e9756`，441文件、372来源；`CANDIDATE-r2.json` SHA256 `17c465ebec413bf49e38dad718387f01b125dd8c45dfcb454b942a8a3d53aacb`。原candidate和本目录preparation快照都是历史准备材料，正式判断仅针对 `candidate-r2/scripts/`，不混用r1。

正式两文件：`scripts/verify_release.py`，旧SHA256 `44d8f281090081749cb5bf414e8e8180d588dbb9aeef4a4191ea714c6ea798e8`，新SHA256 `8e06c046d8e4439c2e0b5c6b1b7634d1f40f3306e9e8ad0a0aeb7748010ba4de`；`scripts/reverify_release.py`，旧 `19247aedba98a26aae752f467967715256d830a292fa83fddf5e36692316eca8`，新 `1c8a75095ccb715518d1c02b046db266047f99940e4e8b5a78a8fb08290befdf`。行号引用本目录 `formal-inputs/candidate-r2/scripts/` 对应完整文本。

## Standards（规范）

通过，0项发现。依据本轮限定、`docs/release-tools-implementation.md`、app-enhance的SKILL/SOP以及冻结的旧验证器逐hunk审查；已检索的父/项目AGENTS及docs/scripts规范名未发现额外文件。按明确约束不创建代理、不运行Git、单测、编译、完整构建或设备操作，两轴由本会话分别完成。工具仅读取实际材料、执行已核对的只读check、做Python纯文本函数的内存解析；所有新增证据只写本独占目录。

verify的全部既有文本在移除唯一wrapper插入后相同；原metadata内normalizedSource摘要不变。reverify移除单一精确V218分派和新增 `validate_v218` 后，整个module AST完全相同，原文本除插入边界空行外相同。因此旧V212/V213分支、inventory、tree_digest和run未改，不是只检查几个被选函数后推断“原样”。31个新增require条件的源行保存在 `V218-GATE-SOURCE-ANCHORS.json`。修订保持现有命名/代码风格，无额外抽象、业务功能或允许列表扩展；启发式坏味道没有形成需要修正的发现。

## Spec（规格）

通过，0项发现。verify:55–72先调用原historical normalizer，保留padding，然后仅对整个输出行满足 `^(const/4 [vp][0-9]+, )(-?(?:0x[0-9a-fA-F]+|0|[1-9][0-9]*))$` 的情况做替换。保留前缀含opcode/register，值按明确10/16进制解析，并在替换前要求-8..7；不取模、不截断、不通过mask把越界值变成合法值。负号进入整数解析，-0x8是-8，0x8/0xf是正8/15且会抛ValueError。签名原样传入historical normalizer，未改方法描述符或异常处理。

不匹配的写法不被归一化，继续旧的逐字比较：例如大写0X前缀、加号、未知后缀、额外操作数、其他opcode等不会由新增层取得等价关系。完全相同的未知原文仍只是历史文本相等，不能宣称该层认证了任意smali语法。真实3816条const/4均满足已知形状，未出现未知写法；本轮没有制造输入或运行单测。完整行锚定和前缀保留阻止新规则误改const-string内容、标签、指令内局部文本；注释、字符串转义/标签已有canonical_smali流程保留原合同，未被新层改写。对于越界或未知表示，本次修订不新增接受关系，不放宽错误。

独立重构原verify的实际源路径集合（日志生成依赖、固定宿主、BaseApplication/App、功能生成清单和allowedChanges），得到175类、1579对方法；源与最终方法集合精确相同。逐方法比较时，仅三处原来不等：sPositionRequest的1/0x1、sPositionLayout的3/0x3、sPositionTerminal的2/0x2。wrapper后全部相同，原padding每对保留。102496条归一化输出行中3816条const/4（含192条负数）按同寄存器/数值规则处理，98680条其他行逐字未变。真实数据中3813条十六进制拼写被转为十进制；两侧一起规范化，没有仅为三个方法开特例，也没有更改异常表、分支、payload或其余常量。

新V218续验合同逐项审查如下：

| 保护对象 | 核对结论与源行 |
|---|---|
| 入口及原FREEZE | validate:38–39只对精确repair FREEZE路径分派；155–171固定V218原FREEZE摘要/版本/owner、verification-only/frozen、唯一失败audit和buildId |
| 精确两文件delta | 172–186核current完整inventory、inputSetSha256和exact changes；每文件before/after对原FREEZE及实际current，前像固定；historical metadata额外核对 |
| 新独审 | 187–198先校验review文件摘要，再校验passed、verificationOnlyReview、revision、完整inputs、baseFreeze、buildId、changes及三轴均0发现；本回执逐字段满足该schema |
| evidence/artifacts | 199–203要求新evidence和review.artifacts非空且不与inputs的key重叠；全部原evidence、新evidence及独审artifacts逐项摘要核验，located保持项目相对路径/越界和链接拒绝规则 |
| 原audit树 | 204–215固定树记录及完整映射摘要，固定原auditTree的摘要和22505文件数，并实际重算audit树；本审查独立重算也匹配245096516字节 |
| 失败状态/计划/成品 | 216–242固定build0/finalverify1、唯一buildId及原计划摘要；四份原成品严格名称集合、大小、摘要和真实文件；本审查四份实际哈希亦匹配 |
| protected | 243–252保留原14637项保护图，仅两份工具的旧摘要可替换；其他项仍核原摘要，缺少工具保护即拒绝 |
| 执行期间保护/失败传播 | 254–260合并原/新/独审证据并拒绝摘要冲突；冻结、review和两份树记录均纳入保护。未改的run:294–302在执行后再次validate、查原out尺寸/mtime及protected全摘要；子进程失败或后置保护失败均保留非0终态 |

本审查实际重算14634项现行inventory，与原V218 FREEZE完全相同；在内存里仅替换两工具摘要后，完整map与PROJECTED-INPUTS一致，canonical inputSet SHA256为 `69eaa971c9efb95422e3a7e2b09294a2ee8d9c3c65355c71e1f9296f92446a85`。主线接收后须重验实际inventory等于这个投影；本审查没有把生产文件写成该状态，也没有执行validate_v218。

## Tools（工具）

通过，0项未决发现。实际命令及退出码详见 `TOOL-EXECUTIONS.json` 与 `commands/`：

- `seal.py audit --expected-seal 229a... --sources` 实际退出0：441payload/372source全部核对，写入false。
- `verify_candidate.py r2 --check` 实际退出0：嵌入wrapper在固定真实材料上的1579对/3816const4/102496行全部符合记录，未运行完整verifier。调用前已审阅check路径，封存的DEX-TERMINAL已存在，不进入条件save分支。
- 独立 `run_formal_checks.py` 再由真实发行输入重建175类范围，对wrapper、其他行、padding、完整旧module/旧文本及projected schema检查，实际退出0。另核真实175类方法集合精确相同，未知const/4形状0项。
- 独立struct/table读取classes2.dex，在原signed APK ZIP中核到相同DEX字节，DEX039头的SHA1/Adler32有效；三处实际const/4 raw word为0x1012、0x3012、0x2112，解出的opcode均0x12、寄存器分别v0/v0/v1、有符号值1/3/2；实际invoke、this$0 field、register frame和Throwable区间匹配。没有全量反汇编或构建。
- 原audit逐文件重新哈希，map完整相等，tree摘要 `a287a12d751d62580451b19c026b6689e487208e06dfb92e3cada8448bd5c903`、22505文件、245096516字节；四原成品、实际原inventory也分别重新读取核对。

审查自用DEX读取器首轮错误限定035头而遇实际039头，退出1；已保留初始源码和失败记录，修正为明确支持035/037/038/039头后整个独立核对退出0。这是审查工具边界修正，未修改候选或放松候选错误门槛，不计作候选finding。没有隐去失败或把首次失败写成通过。

规范0发现，规格0发现，工具0未决发现。尚未执行：生产接收、新verification FREEZE生成、真实validate_v218、同成品完整续验、构建、单测、设备与SR恢复。后续仍由主线/唯一builder按INTEGRATION合同另行执行，独审通过不替代它们。
