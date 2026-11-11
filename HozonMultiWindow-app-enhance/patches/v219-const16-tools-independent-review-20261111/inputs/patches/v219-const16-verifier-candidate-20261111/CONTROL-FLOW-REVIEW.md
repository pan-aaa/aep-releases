# 候选来源与控制流核对

本轮范围是 const/16 验证规则和既有同成品续验入口的候选准备。原 V219 实际构建成功，最终验包首次在 MainActivity$10 的 lambda$onSrCardSwitch$0$MainActivity$10(Z)V 比较失败；最终验包、完整入口、driver 的 exit1 保留。18 组十/十六进制差异涉及 5 个方法，不能把原失败改写为成功。

生产工具实际为 build_release.py → reverify_release.run → verify_release.py，工程没有 verify_release_tools.py。第二份候选对应真实 reverify_release.py。生产入口当前尚未替换。

verify_release 候选只新增一个严格正则与 normalized 内的 elif 分支。历史 normalizedSource 原样调用后，原 const/4 分支仍原样执行；仅规范化后的 const/16 行进入新分支。完整行、寄存器格式和字面格式先 fullmatch，再 int，再检查 -32768..32767，最后只替换为同值十进制。裸 const/16、无效操作数、额外尾部和补码回绕写法不能原样溜过，即使两侧同样非法也先抛错。0xffff 与十进制 65535 超出允许值；不做掩码、截断或回绕。其他 opcode、寄存器、行顺序和方法 padding 不变。

reverify_release 候选只新增专属 FREEZE 路由及 validate_v219 函数。原三个历史续验路由和所有公共函数，尤其 run，AST 保持一致。新 gate 静态检查为：固定原冻结/原失败 → 完整输入及恰好两工具变化 → 正式冻结与独审绑定候选 seal → 全体候选载荷及比较证据 → 原审计完整文件集合和摘要、失败终态 → 原计划及四件固定成品 → 证据映射冲突检查 → 受保护输入合并 → 末尾再次检查输入。公共 run 仍创建新审计，完整调用验包，再执行后置 gate 和 out/保护摘要检查。

STRUCTURAL-AND-RANGE-AUDIT.json 的实际 AST 检查确认删去新增 const16 assignment/branch 后与原 verifier 完全相等，原 70 条 assert 保留；删除 V219 路由/函数后与原 reverify 完全相等；新 gate 全局读符号均可解析。检查还读取了本地真实冻结 corpus 的 1,812 条 const/16，值域为 -21146..24576，没有非法/越界真实样本。非法值拒绝结论来自精确源代码和控制流核对，没有构造单元样本。新 gate 没有通过伪造批准回执动态执行；正式应用前仍须主线独审。

FROZEN-METHOD-COMPARISON.json 绑定原失败封存、原签名 APK 的全部三项 DEX 和四成品，读取完整 184 类/1,631 方法。原规则重现 5 个方法/18 对差异；候选 0 个方法差异，1,626 个原匹配方法保持匹配，其他规范行变化 0，字段/类元信息和方法集合保持一致。实际有 1,794 条带十六进制写法的真实行改为同值十进制；这与 1,812 条真实 const16 总数及 18 组原两侧差异分别是不同统计项。本地 source/final 共 368 个快照逐项绑定固定失败清单，比较脚本只执行 AST 提取的函数定义，没有执行最终 verifier 顶层。

先前二进制只读比较覆盖已有 combined DEX 与真实 final DEX 的 1,613 个方法，已解析指令、寄存器、跳转和 try 差异为 0。另 18 个启动方法不在 combined DEX，只有源/最终文本比较证据。原 code_item 因引用池索引及 debug 偏移不同不宣称逐字节相等，也没有验证 debug program 或设备运行等价。来源/API/JAR/工具和报告摘要另列 SOURCE-PINS.json。

STATE-BEFORE.json 与 STATE-AFTER.json 核对全部 14,645 生产输入、原完整审计、四成品摘要及 out 全部文件 size/mtime。本目录的新证据不属于生产输入库存。候选 seal 之后的验封只读，不写日志回本目录。

结论严格限于候选源码结构与真实冻结样本比较。未应用候选、未重新构建/签名、未完整最终验包、未完成实际 V218 成品比较、未操作 Git/设备；releaseAccepted=false。
