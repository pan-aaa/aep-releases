B 日志隔离证据工具独审未通过：Standards 0、Spec 1项P2（B-SPEC-001）。

verify_logging_evidence.py:375–376 的 preexisting_volume_choice 未受前置清单完整性保护。inventory()接受complete=false并记录缺证，但选卷分支仍从不完整managed_before计算expected，再把实际selected_volume不同记为violated，最终failed_observation/exit4。前置清单若只列较旧可容纳A、漏较新可容纳B，实际writer正确选B也可能被误报。只有足以确定候选集的完整有效前置清单/捕获依据才可作选卷结论；不足应缺证/未验证，其他独立可证检查保留。详见FINDINGS.json/FINDING-TRACE.json。这是静态数据流发现，未伪造run/日志复现，未修候选。

已读九场景、55锚点、schema与全verifier/两Java。确认F10固定旧名豁免、F1匹配旧卷受管、成功路径预算、严格>三天及未来mtime/容量原因区分、完整UTF8和行边界/恢复摘要、未知性能阈值等现有范围。含运行数据分支没有真实材料，静态审读不算运行通过。

同摘要副本保持HERE依赖布局，显式bundle根只在本独审目录。10次实际CLI均预期：help/definition/真实静态structure退出0；同静态证据退出3，九场景缺运行、0run/0timing，behavior/performance均unverified；父路径、缺清单、静态收据直接充包、摘要错、captured无run及额外字段均退出2。执行器exit0。未执行writer、制造故障/计时/日志、单测/设备/网络/Git/新会话代理或编译。

作者seal只校列出的53载荷361173B，不发现未列文件；完整候选目录==53列（排seal自身）与六原来源/快照由主线独立核过，本会话固定实际消费副本并保留这一区别。作者R2七条子命令后汇总失败、从旧输出恢复均原样保留且未重复算运行证据。独审helper首次把支持关键词集合误要求等于实际出现集合退出1，已保留原稿/失败并改为子集后实际退出0；这是审查helper错误，非候选新finding。

旧候选、生产、metadata、A/V217封存均不动。工单04继续open；B修订由主线另线安排。本正式failed独审封存后等待主线接收，再转SR紧急独审。
