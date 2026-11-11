# V219 const/16 两工具候选独立审查

日期：2026-11-11，Asia/Shanghai。范围仅为固定验证工具候选、真实冻结方法样本和 V219 专属同成品复验 gate；不表示最终发行或救机已通过。正式三轴结论以同目录 REVIEW.json、AUDIT-RESULT.json 和固定封存为准。

候选 SHA256.json 固定为 20a3a4f291338185a386642ebc36bad215466c392d42d69ca8d92fe3784368d2，共 405 载荷、16,627,183 字节。只允许两份工具变化：

| 路径 | before → after SHA256 |
| --- | --- |
| scripts/verify_release.py | 8e06c046d8e4439c2e0b5c6b1b7634d1f40f3306e9e8ad0a0aeb7748010ba4de → c67a6ffa0c381e15bc3d65790064e0b291bc698f1a14f2f9200eca0160bb8073 |
| scripts/reverify_release.py | 1c8a75095ccb715518d1c02b046db266047f99940e4e8b5a78a8fb08290befdf → dd2e72ff06e1d08dd6d3257c6ab22bb31c187b33e257062ffd855f2f5400f932 |

原应用冻结固定 fb36ce22638eb083b0c74b6d7e447c65dab0c0489924dae42b7a9c6c69b2772e；原失败清单固定 a80ee43af5227f49cc82978b0169385bfd1cb1570145ab16c7d53e536e3c6d19；此前失败独审清单固定 1de5ca9b95f571f78dc3c440543ac4a00faebd17ff5970e28ddec3365f36c7d0。这些原件未修改。

## Standards

独立核验固定候选的精确载荷集合、逐文件摘要、before/after、统一 diff 和实际未应用生产库存。移除 verify_release 唯一新增 const16 assignment/branch 后 AST 精确等于旧版；原 70 条 assert、const/4 路径、历史 normalizer 和其余源码保留。移除 reverify_release 的 V219 route/function 后 AST 精确等于旧版，全部历史路由和公共 run 保持。新增 gate 的全局读符号均有真实提供者。

遵守 app-enhance/spec.md 的不建或运行单元测试、保留旧失败与独立证明、保持身份与摘要断言和唯一完整发行链约束。独审没有运行候选顶层、动态 gate、批准、冻结、最终验包、构建、签名、设备或 Git，只写本独审目录。

## Spec

独立从固定快照提取纯函数定义，重新计算全部真实 184 类/1631 方法，不导入或执行 producer。旧规则仍重现 5 方法/18 组同值 const16 拼写差异；候选全部方法匹配，原 1626 个匹配方法保持匹配，方法集合/类字段/元信息不变。两侧真实 const16 总数 1812，值域 -21146..24576，其中 1794 条十六进制行转换成同值十进制；其他归一化行变化0，padding不变。逐方法原/候选摘要、所有转换行和闭合18组均独立重算，并与候选完整报告逐项相等。

本候选关闭已确认工具问题 CONST16-001 的范围：只解释同 opcode、同寄存器下相同合法 signed16 的拼写。没有改变业务源码，不表示全部最终验包后续阶段必然通过。此前已有组合/最终 DEX 1613 方法对照的覆盖与18启动方法缺口保留，debug程序、ART和设备等价仍未证明。

## Tools

详见 GATE-CONTROL-REVIEW.md。专属 route 精确选择V219冻结；原应用/失败/四产物锚点固定，inventory与inputSet相符且恰好两工具变化；candidate→review→freeze的输入、变化、buildId/baseFreeze和候选摘要完全绑定；三轴零发现与五项必需proof强校验；候选所有载荷保护、证据同路径摘要冲突拒绝、原审计完整集合/原退出码和四产物原摘要保持。公共run完整验包后再次validate和out/protected检查，拒绝失败或漂移。

const16 整行 fullmatch、合法字面解析、signed16范围断言后才能输出同值行；裸/非法/越界先失败。无取模/截断/掩码或放行兜底。独审用精确 AST 与控制流证明拒绝边界，不制作伪批准或合成单测来动态执行 gate。

独立重新读取完整实际未应用生产库存14,645项和原审计22,517文件；原树摘要保持 eb16f67140149e48b0c93e5103e9d730adec0132a5426191a4ab87dc524141a5，四产物和out历史状态保持。实际命令、退出码、stdout/stderr见 commands/independent-tools-audit/；审计结果见 AUDIT-RESULT.json。

## 回执和后续边界

REVIEW.inputs 明确是候选应用后的虚拟完整库存：以实际原冻结14,645项为基，仅用两份候选 after摘要替换。ACTUAL-UNAPPLIED-INPUTS.json 保留实际未应用库存，VIRTUAL-APPLIED-INPUTS.json 保存该推导结果；本次没有应用生产，也没有构造批准冻结。正式应用后 gate 才将这个不可变虚拟结果与实际current逐项比较，禁止事后刷新独审输入。

回执为 status=passed、verificationOnlyReview=true，只表示本次工具审查通过；finalReleaseReview=false、releaseAccepted=false。主线接收固定seal后才能自行决定正式批准/应用/新独立冻结/同一成品完整复验和独立V218成品对照。旧失败审计、原应用冻结、正常生产独审和四原产物必须保留。完整复验、V218成品对照、AEP full信封、设备、SR根因和恢复均没有本次通过结果，真实新增正样本0。

本审查封存后的只读入口是 verify_review.py，必须显式传入正式接收消息给定的 --expected-sha256。默认只核不可变快照/绑定，不把批准后的两工具应用视为历史快照漂移；需要核当前仍未应用时，另加 --check-current-unapplied。
