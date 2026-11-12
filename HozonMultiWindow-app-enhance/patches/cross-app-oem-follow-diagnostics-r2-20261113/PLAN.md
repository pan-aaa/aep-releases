# R1/P2 最小返修计划

授权来自root 2026-11-13委派及原独审FINDINGS.md。仅新独占目录写入；原1925文件封存、其它旧封存、当前已融合7源/45源197类生产全部保持。

1. 固定并逐项复核原route SEAL `1ba7e1b7c0faddd61dbe2881ad5bcee8dba94c677767f5966f58de92337b75af`，复制原候选三个待修文件前像和r2已复用的有界F10 helper。
2. 只改PlaybackSourceFollower.acceptsOem三参重载inactive早退参数：sessions/playing由0/0改-1/-1；导出器inactive_facts相应强制-1/-1；schema注明该分支尚未执行权限/会话扫描。保持follower=0、external_selected实际入参、原return false和业务求值顺序。
3. 校验精确三文件替换、反向还原等于原前像、Python AST语法、未涉及SourceRuntime门槛或其它schema规则。输出最小diff和SHA。
4. 仅用已有真实F10+events.log执行导出器兼容验证，并用原483行music_follow验证同helper envelope；不构造inactive样本、合成行、设备或单元测试。不进行完整生成，不将旧生成回执描述为本增量重新编译证据。
5. 报告已执行与未验证边界；新目录封存交root/53de复审，未获route整体批准，不修改受审原封存。

## R2追加（R1已验证，尚未封存）

root转53de新增R2/P2：traceGate不能把真实负source当未知。只将继承replaySource的条件改为明确的ROUTE_HOLDER_GATE事件；INFO_GATE的已传入source原样保留，包括所有负int32。调用方、原查询和allowOemMetadata次数/顺序/返回不变，null/未读分支仍0。同步更新source字段说明，输出R1+R2完整最小patch和验证；在root转达正式审收束前保持未封存。
