# Standards（规范）

固定对象为 `search-candidate-diagnostics-r2-20261112` 的三份外部摘要和 657 文件封存；原候选及 V2.0.21 生产输入用于比较。遵照本次委托，由本人分别审查两个轴线，不新建代理、不使用 Git、不出包。

前续规范盘点未发现适用的 AGENTS.md、CODING_STANDARDS.md 或 CONTRIBUTING.md；继续采用已读取的 app-enhance/SOP/smali 指引、code-review 的 Fowler 基线和本次委托的明确限制。未重新执行无关的严格供词 owner 工作。

未发现需要登记的规范硬违例或坏味道问题。r2 的业务候选文件集与原候选完全一致，仅 HistoricalLyricsClient、SearchCandidateDiagnostics 和主离线导出器三份内容变化。生成 owner 集合仍为 171 项，较原候选只变化两个类；OfflineMusicDiagnostics 的新增阶段/队列接线和独立 v6 解析器保持相同摘要，并已按当前源码再次检查。

新增 catch 仅包裹诊断调用及其失败回报，没有吞掉选歌业务区的异常。原队列/日志预算、线程数量、异步数值快照和枚举追加方式符合本次范围。Java/Python 的协议校验是跨运行时边界，未据此要求抽象重构或扩大改动。

规范轴：硬违例 0，需单独登记的启发式问题 0。
