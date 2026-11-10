---
tags: [wayfinder:task]
Status: closed
Claimed by: coordinator（实现与发行）；parallel-20261107/verification（独立验收）
---
# 确定构建参数化与最终DEX门禁改进

Blocked by: 01 确认本会话范围与采集交互边界

## 问题
如何移除build_release.py、verify_release.py对历史发行、版本和生成目录的硬编码，同时不削弱当前校验？

## 调查与决策产出
盘点固定Python/JDK/SDK及工作区专用工具配置、恢复适配和摘要锁定；区分应参数化的发行输入与不得随意改变的作者/增强身份、兼容条件和原件基线。检查重复验收目录恢复策略，保留失败现场及cleanup=retained边界。
核查现有G7寄存器写入范围、G8布尔字段读取门禁；检查invoke参数槽数、宽寄存器、访问性及执行路径覆盖（历史G9/G10不能直接宣称已存在）。最终签名APK全DEX检查、精确五日志类生成闭包、六宿主方法保护、运行库和原厂SO差异、签名对齐、AEP create/structure分别留证据。

## 决策验收
形成配置项/固定断言清单、最小改动方案及验证办法。Java权威源生成，宿主逐方法合入；不得刷新快照掩盖差异、不新增运行单元测试、不凭脚本存在称执行通过。此工单不授权重新构建或出包。

## 2026-11-07 实施进展

后续用户请求已授权本地实施与采集出包，覆盖上面的历史授权边界。发行输入已提取为显式 release-plan；受控 Java 全闭包生成、精确文件/方法允许清单、原历史快照保护、全部 DEX 与非 DEX 载荷对账已实现。静态检查覆盖寄存器、invoke 槽数/wide、boolean opcode、成员访问与 move-result；完整 ART 数据流与反射运行仍非静态工具可证明。详见[工具说明](../../../HozonMultiWindow-app-enhance/docs/release-tools-implementation.md)。

采集版 `multiwindow-05.33.33-20261107-103420406` 完整打包退出0，原后处理会话中断后对同一产物调用原验证器恢复，11:07:45最终核验退出0。三个DEX 11114类、四宿主七方法/八新增类、非DEX载荷零差异及身份/SO/旧日志断言通过，见[发行证据](../evidence/collection-v204-release.json)和[交付记录](../../../HozonMultiWindow-app-enhance/docs/collection-package.md)。不将恢复终态伪称原完整入口正常退出。独立验收会话已获最新调度恢复，尚未完成，继续open跟进；未执行单元测试或设备操作。

## 最终采集候选更新

1034候选被后续快照配额P2替代。已修复并由独立源码复核关闭；当前111940565唯一完整构建入口于2026-11-07 11:44:19正常退出0，构建与最终全DEX/AEP核验均0。路径及摘要见[交付记录](../../../HozonMultiWindow-app-enhance/docs/collection-package.md)与[证据](../evidence/collection-v204-release.json)。

2026-11-07 独立终审完成：同一1119包的全部DEX、源码/生成/成品、允许改动、旧日志、原SO、签名/对齐、运行库入口及AEP结构通过；配额P2已在最终DEX关闭，见[独立摘要](../evidence/collection-v204-independent.json)。本工单的构建参数化与最终门禁实施范围闭环，状态改为closed。ART、实际导入及各功能运行仍未验证，分别随功能工单推进，不把工具工单关闭解释成实车通过。
