# V219 SR release tools independent review

结论：**changes_required**。固定候选 `264cc9ee91e56ee3f32ccc1f56d8e9a65631bf72fcb80b4c901f90ca4eed5f4c` 有一项 P2，阻断整套工具接收。没有提前接受返修版本，也没有运行任何生产入口。

审查目录：`patches/sr-routing-release-tools-independent-review-20261111/`。候选目录：`patches/sr-routing-release-tools-preparation-20261111/`，24 个 payload 文件，2,504,198 字节。固定基线为 V218 验证冻结 `0e447f595fa4a112f18778c88685fa8ef214d17431c5977b0dadb62d2242b2ed`，已接受的源准备独审为 `07dd189a4e662149021ee590cddcdd8e5a66365ef6e70d3fd108191a6a6d0ee5`。

## Standards

0 项独立规范发现。本轮按 `code-review`、`app-enhance` SOP/smali 规则和明确委托审查；用户明确要求本会话完成并禁止新代理，因此没有使用技能默认的并行子代理。没有执行 Git 命令。

工具沿用固定 Python、既有 release_contract、中央 Java 生成和组合验证入口；宿主按已审准备字节重建，历史前像不刷新。作者的 AST、自检和只读前检不是独立生产接收。以下报告绑定缺口在 Tools 轴报告，避免跨轴重复计数。

## Spec

0 项独立规格发现，当前范围仅静态工具审查。8 个直接目标与已接受源准备一致；9 个选中方法、12 个新增助手、114 个未选方法的边界独立重核。元数据投影保留产品、包名、增强身份和原兼容条件；V2.0.19 标题及新增描述明确为 SR 路由/父链诊断，正常应用/收尾保持 `reviewed=false`。

14,634 项生产输入与固定 V218 验证冻结一致，inputset 为 `69eaa971c9efb95422e3a7e2b09294a2ee8d9c3c65355c71e1f9296f92446a85`。历史 `previousRecord` 仍为 `out/multiwindow-05.33.33-20261106-185723972.json`，摘要 `edadec5523b5713ceb852b4bbc212d661ae00ad60600dab8bdbb76868a35e39f`；所有旧 beforeFile 与该记录对应。未来新增 MainActivity$12 前像的当前字节确实等于该历史输入，工具要求相等后才可快照。

## Tools

### SR-TOOLS-001 / P2 — 审批/冻结未持续绑定真实组合报告

需求来源：本次委托要求“report 实际绑定/失败停止”“不可变 artifacts 映射”“不提前批准”；候选 README 的“随后的独立生产审查与冻结”也要求审查绑定完整输入和真实 production-verification 回执。

固定文件 `patches/sr-routing-release-tools-preparation-20261111/freeze_inputs.py` SHA256 为 `a5fc0b7279ba609b7fd34369392ffde95013a7e3cac874cb4e18b7b3d8bb881e`。

- `finalize_production.py:25`—`:33` 会校验组合 pointer、generation 绑定、静态错误、命令退出及其 inputs，`:91`—`:96` 把组合报告路径和原摘要存入 production-verification。这是已有真实绑定的起点。
- `freeze_inputs.py:48`—`:50` 在 approve/freeze 前重核 generation 报告；**整份文件没有读取 `receipt['combinedVerification']['sha256']`**，也没有重核组合 pointer、组合报告自身的 inputs 和组装 DEX 产物。
- `freeze_inputs.py:74`—`:75` 只禁止 artifacts 路径落在生产库存中，再迭代其映射。空映射或省略核心组合报告均被接受，没有必需项检查。这里不需要伪造三轴审查；一个真实的最终独审即使固定了 production-verification 和完整生产 inputs，只要 artifacts 未覆盖组合报告，也留下缺口。
- `freeze_inputs.py:93`—`:100` 先扫描当前 execution，随后用无冲突检查的 `dict.update` 叠加来源和审查 artifacts，最后直接把组合报告路径的**当前** sha 写入 evidence，未与 production-verification 的原 sha 比较。
- `freeze_inputs.py:30`—`:39` 的 `--check` 只比当前库存与所给 freeze inputs，并绑定 freeze 当时采集的 evidence；它不重连 production-verification 到组合报告，也不重核该核心报告的状态/输入/产物。因此先前错采的新摘要在 `--check` 中仍可自洽通过。

静态可达场景：finalize 完成后，`.work/.../report.json` 中的组合报告发生变化，生产 inputs、production-verification、最终独审回执均未变化；若独审 artifacts 没列该报告，approve 和 freeze 所有现有报告门禁仍允许继续。freeze 采集变化后的组合报告摘要，`--check` 仅证明这一新快照未再变。最终生产审查是必要的人类/代理工作，但不能替代工具已承诺的原始报告摘要绑定。

同路径覆盖审查：四次 evidence 写入均缺乏统一的“相同路径必须相同摘要”合并契约。候选来源检查和 artifacts 的即时 bind 能阻止部分普通冲突，并不修复上述遗漏或最后一轮从当前报告重新采摘要的路径。不能把所有 update 都认作已证实可绕过的第二个漏洞；本报告将它们作为同一项核心证据绑定缺口的修复范围。

修订要求：另出新目录和新 seal；在 approve/freeze/--check 共享一套核心报告核验，使用 production-verification 固定的摘要验证 generation/combined/pointer 和所需实际输入/产物。最终独审 artifacts 必须非空并包含指定核心回执/报告的固定摘要；所有 evidence 合并对同路径不同摘要立即失败，禁止从当前文件重采摘要来覆盖受审锚点。修订仍需独审，旧候选及本次 findings 保持原样。

这是一项静态源行和可达路径证明。按主线明确要求，没有构造审批回执、执行 approve/freeze/--check 或运行动态故障注入。

### 其他工具范围

- `common.py` 的相对 POSIX 路径、根目录/链接检查、固定 Python、候选摘要和来源摘要检查已逐项阅读。6 份来源 payload 清单独立重哈希；本轮独立快照 87 份固定来源，另补充 29 份准备/规范来源。
- apply 的生产写入限于 8 个准备目标及两份元数据；execution 用排他新建，已有完整或部分 execution 都拒绝重跑。原 beforeFile 不重写。read-only review 未产生 execution。
- 预期从 35 Java/136 类增加为 36 Java/144 类；受影响族 21 类，9 不变、4 更新、8 新增。独立核对了全量路径、摘要和 descriptors 预期；中央生成脚本保留固定 OEM/SDK 工具、stub 隔离、生成闭包及安装保护。
- 实际读取三个 smali 根共 11,241 个 `.class`，全部描述符唯一；136 既有生成描述符位于预期路径、8 新描述符缺席、相关族无额外声明。81 个 OEM 保护类摘要一致，无生成族伪装 OEM。这是源声明检查，不是最终二进制 DEX 验收。
- 独立重建累计 ABI 范围，共 282 scope entries，既有方法范围未缩小；组合入口额外选中完整 144 类生成集合及既有日志类。适配后的完整旧验证器源文本独立重建、AST 通过，SHA256 `b8ec49a42a2692c86d724ddefc75b156da364efb6b55e00e79038561d65ea32d`。既有继承成员、宽槽、SDK/OEM ABI 和汇编检查保留；实际设备 SurfaceView 声明按固定摘要接入，ART 访问仍未验证。
- PowerShell runner 从真实进程退出和末行 JSON 读取 generation/combined 报告，非零即停；不按通配符挑最新报告，顺序止于待审收尾。后续批准/冻结/发行仍是独立步骤。
- generation/combined 的真实二进制描述符枚举在未来中央生成/汇编入口中执行。本轮仅阅读这些实现，没有生成、汇编或据此报告二进制通过。
- execution 被候选 seal 明确排除；正常工具运行只把新回执/前像写入 execution，组合验证在既有 `.work` 流程写临时材料。候选源、既有来源 seals 和 V218 seals 未被本轮修改。

## 真实验证与边界

独立 `audit_tools.py` 通过 record.py 运行，实际 exit0，工具 chunk `784c14`；stdout/stderr/argv/退出码保存在 `commands/independent-tools-audit/`。exit0 表示只读审查资料核对完成，**不表示候选通过**；结果明确 `completed_read_only_audit_changes_required`、blockingFindings=1。补充静态审查 `supplement_review.py` 实际 exit0，chunk `796807`。不重复执行主线已完成的 verify_delivery --preflight；主线回执 exit0/chunk `8af1ea` 仅记录为来源事实。

上一轮审查曾因 429 Too Many Requests 重试耗尽中断，属于环境限流，不是代码检查失败。本轮从原候选和现有证据继续。早先一次资料枚举使用过宽的 smali glob 导致输出截断，随后改为限定来源和独立审查脚本，不使用截断输出证明通过。工作区及工程相关路径未发现适用 AGENTS.md；未执行 Git。

本轮唯一写入路径是此新独审目录。无候选导入执行、生产应用、Java 生成、编译、汇编、整包、单元测试、设备操作或新代理。没有新增实车样本；SR 根因、恢复和救机仍未证明。最终 APK/AEP/签名/多 DEX 验收尚未执行。

Standards 0；Spec 0；Tools 1（P2）。主线已接受阻断旧 `264cc9ee...` 候选并安排作者另出 r2；本报告不预先接受该修订。
