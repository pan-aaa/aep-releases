# V218 最终方法差异独立定位

**根因为核验器没有统一 `const/4` 整数的进制写法；当前失败不是已证实的应用编码变化。** 原验包首轮完整比较范围 175 类／1,579 方法实际扫描只有 3 处差异，均为同一 opcode、同一寄存器、相同有符号 4 位整数的十进制／十六进制写法。其余规范化文本，包括指令顺序、寄存器、调用目标、标签边界、异常类型／范围／处理器均相同。

| 方法 | 源码 | 最终签名 APK 回读 |
|---|---|---|
| CardScrollLayout.sPositionRequest()V | `const/4 v0, 1` | `const/4 v0, 0x1` |
| CardScrollLayout.sPositionLayout()V | `const/4 v0, 3` | `const/4 v0, 0x3` |
| CardScrollLayout$FlingRunnable.sPositionTerminal()V | `const/4 v1, 2` | `const/4 v1, 0x2` |

原 normalizer 从冻结的 `metadata/build-baseline.json.normalizedSource` 按现有方式装载，其依赖 `canonical_smali` 读取自真实工具。它已处理 `.locals`／`.registers` 和标签重编号，仍保留整数的原字面进制，所以三处比较失败。独立重现保留在 `RESULT.json` 及 `methods/001..003.*`。没有通过删 catch、标签、寄存器、常量或跳过方法消除差异。

## 真实 DEX 证据

APK SHA256 为 `2395cecf4729b7f77d30dd5f575c28798318eb3ca7a97eaae4c19fb862d7a00e`。直接核其 ZIP `classes2.dex` 与既有提取文件、发行 record 的摘要相等：`23ee85f62875d8920b593588b8dabe7935bf600c8e38ac32f0ff12d52f73bc02`。独立解析该 DEX 的表和所选 code item，验证 header SHA1／Adler32；没有执行目标代码、重新提取或调用 Java 工具。

- Request／Layout 的编码分别以 `1012`／`3012` 开头，均为 v0 上的 `const/4` 值 1／3；registers=2、ins=1、outs=2，随后 `invoke-virtual` 均解析为同一 `sPosition(I)V`。try `[0,4)`，Throwable handler 位于 5，正常 return、move-exception 与异常 return 保留。
- Terminal 的字为 `2054 <field> 2112 206e <method> 0010 000e 000d 000e`；registers=3、ins=1、outs=2。字段准确解析为 FlingRunnable.this$0:CardScrollLayout，`2112` 为 v1 上值 2，调用接收者／参数为 v0／v1；try `[0,6)`，Throwable handler 7。
- 完整地址、索引、code units、字段与异常表见 `DEX-METHODS.json`、`DEX-TERMINAL.json`，源／最终方法的行号和全文见 `RESULT.json`／`methods/`。

## 正式候选及验证

**仅接收 `CANDIDATE-r2.json` 和 `candidate-r2/scripts/`。** 未带 r2 的 candidate／CANDIDATE.json 是准备阶段历史，保留不接收；`diffs-r2/` 是最终精确 diff。

1. `verify_release.py` 在原历史 normalizer 后增加局部包装。仅完整匹配 `const/4 [vp][0-9]+, <合法十进制或0x整数>`，解析真实整数并强制 `-8..7`，输出规范十进制；opcode 和寄存器原文保留，其他行逐字保留，原 padding 结果保留。`metadata/build-baseline.json` 及其历史 normalizer 字节不变。
2. `reverify_release.py` 只增加精确 V218 freeze 路径分派和 `validate_v218`，历史 V212／V213 分支及 run／inventory／tree_digest 均保持。新分支固定原 V218 freeze 完整 SHA、原失败 audit／buildId、四原成品名称／大小／SHA、两工具精确 delta、前像、原保护图与旧／新证据。另强制三轴零发现的 verification-only 独审与投影输入一致。
3. 原失败树硬钉为 `a287a12d751d62580451b19c026b6689e487208e06dfb92e3cada8448bd5c903`／22,505 文件，固定 builder 的 TREE／FILES 两收据 SHA 与 245,096,516 字节；未来实际续验时仍重算并比较完整树。当前直接验证 builder map 的算法与其摘要，并核本次消费的 181 个 audit 来源在 map 中一致，没有再遍历全树。

最终候选真实复验 `verify-final-r2` exit 0：1,579 对全部一致，3 个原失败全部消除；3,816 条真实 const/4 行及 102,496 条规范化行逐行核对，所有非 const/4 行和异常表行保持，原 padding 结果保持。现有 reverify 函数的 AST 对账仅允许 validate 新增一次精确分派，其余相同。候选摘要：

- verify_release.py：`8e06c046d8e4439c2e0b5c6b1b7634d1f40f3306e9e8ad0a0aeb7748010ba4de`。
- reverify_release.py：`1c8a75095ccb715518d1c02b046db266047f99940e4e8b5a78a8fb08290befdf`。

较早一次本地复验因诊断脚本移除插入块时多保留一行空白而失败，日志原样保留。只修正本目录诊断脚本的精确插入反向重建；候选未为此改变。随后真实复验及最终 r2 复验均 exit 0。没有新增或运行单元测试。

## 交接与限制

独审输入／新冻结的精确字段和命令见 `INTEGRATION.md`、`REVIEW-CONTRACT.json`、`PROJECTED-INPUTS.json`、`VERIFICATION-FREEZE-DRAFT.json`。草稿 frozen=false、independentReview=null，不是可执行冻结，也没有捏造审查通过。

首轮比较范围来自原 verify_release.py 的 paths 构造，即 175 类／1,579 方法；**后续上一签名 APK 全类／preimage 对账、最终静态门禁、完整 AEP 核验等不在本次执行范围，仍由同成品完整续验运行**。没有用本轮局部等价结果冒充整个最终验包通过。

当前原完整入口仍 exit 1（build 0，final verification 1），四成品未放行。未改生产、共享脚本、metadata、旧冻结、原 audit 或成品；未 Git、设备、构建、Java／smali 编译、全包提取、续验、新代理。SR 恢复和实车运行均未证明。
