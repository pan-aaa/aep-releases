# V219 r2 gate 独立审查

固定候选 manifest：c4fbbcfc0e049b5d7e156f81b6fe8db55687387f63c1c1ea2ed41dece642980b。
结论：规范、规格、工具轴各 0 项新发现；通过本次限定的工具修订独审。旧 r1 的 GATE-CONTRACT-001 及真实失败原件保留。完整 gate 的正式前检尚未执行，不能由本报告推断其退出 0，也不能推断发行接受、救机恢复或音源跟随恢复。

## 规范

按 app-enhance SOP 保持生产单写、固定候选、历史证据、失败审计和四个成品。仅新增 r2 路由、单一历史证据 resolver、完整 r2 gate；删除这三个新增节点后，旧 r1 全模块 AST 完全相同，公共 run 及历代路由保持。最终 verifier 沿用 c67a 字节和 70 条断言。r2 gate 采用与 r1 相同的审计、产物、输入、保护规则，新增精确绑定。为保持旧 route 不变而复制冻结专用 gate 是明确的兼容约束，不作通用重构。

## 规格

基于实际当前 r1 生产库存，r2 增量只能是 scripts/reverify_release.py 的 dd2e72ff… → c78a6621…；相对原应用冻结仍恰两份工具。历史逻辑 evidence 共 1253 行，保留全部原摘要及一对一物理见证。仅有的冲突 scripts/reverify_release.py 映射到旧 d20 固定候选 manifest 内真实 before 文件，不能扩展到其它路径。其余 1252 行路径不变，9 个原 evidence/input 交集中其余 8 个同值行继续实际校验。生产路径在原 protectedHashes 中单独换为精确 after，始终受保护。

完整新 gate 从入口检查 r2 精确 freeze 路径，绑定原应用冻结、r1 冻结、真实 precheck 失败、具体候选、独审 inputs/changes/历史见证、方法比较及四个原成品；其后合并 resolver 的历史物理证据、新 receipt、新 review、mandatory 和全部候选载荷，逐项检查冲突和实际字节，再检查库存稳定。无宽泛豁免或跳过摘要检查。

## 工具与真实数据

本会话 fresh 验候选 exit0，chunk cf2d08。独立 inspect_actual.py 实际 exit0，session87218/chunk36703e：生产输入14645、原保护14648、历史逻辑/物理1253、同值生产交集8、实际证据/保护交集14，原失败表达式仍 false，解析后冲突0。现有真实合并证据2144条（immutable artifacts892条），逐项实际比对；四个签名成品按原 receipt 大小和摘要重读。ACTUAL-MAPS.json 包含完整1253覆盖与全部交集，非仅作者报告或符号检查。PROPOSED-INPUTS.json 是由真实 r1 库存与具体候选字节导出的拟议输入图，不是批准冻结。

审查具体新 gate 全文及 r1→r2 逐节点差异；旧审计递归文件集和22517文件树摘要由主线正式完整前检执行，本会话未跑该 gate、未扫描该树、未新增/运行单测、未构造批准冻结。没有对未来命令退出码作预报。封存后 verify_review.py 会将实际本次 REVIEW、全部真实新载荷及 seal 一并纳入映射冲突核对，防止重复 r1 遗漏。

## 主线执行

先独立验本目录 manifest/seal，再运行 apply_and_freeze.py check（只读）。主线接收后使用同样固定摘要运行 apply 分支：完整应用前校验已在 mutation 前完成；精确只替一文件；重新算全库存后创建新 patches/verify-const16-v219-r2-20261111/FREEZE.json。旧 freeze/seal、verifier、baseline、业务输入均未被本会话写入。执行事实只写新执行目录，不污染本已封存 review。执行目录存在即拒绝重试；失败保留具体状态。工具不调用发行入口、不构建、不重签、不做设备操作。

应用成功后主线必须实际运行新生产 reverify_release.validate 的完整前检并取得终态0，再按新绑定比较器/driver合同续验。原 r1 比较器硬编码旧freeze及candidate，不能直接复用。生命周期＋缺state组合与 exporter 部署候选另排独审，不属于本 gate 批准范围。

本次仅写独占 review 目录；没有生产写入，releaseAccepted=false。
