# B：日志隔离证据工具接手检查点

当前状态：implemented_pending_seal_readback_and_mainline_handoff。2026-11-10 主线新委派，本会话（累计集成责任线）成为 B 唯一实施责任线，原 queued 责任已移交。已先登记接手再实施。r3 累计已由 finalaudit 独审及主线接收，本任务未重做或改动既有封存、生产或 V217 发行。

已完成CASES九场景、55个来源锚点、schema、只读verifier、README/RESULT、六份必要原字节来源和真实CLI/失败记录。实际两轮各7个CLI子命令：结构0、证据缺证3、拒收2，九场景行为均未验证；真实隔离运行及计时样本0、性能阈值unknown。记录器R2汇总失败exit1已保留，只恢复既有真实输出，未重跑子命令。六份原来源结束回读一致。独审待后续安排，04不关闭。

本CHECKPOINT在封存前最终更新；接下来只运行本目录seal作者脚本一次并只读verify_seal，向主线交SHA与收据。最终只读回验结果以主线交接消息为准，不回写已封存目录。无后台/长时进程。

本次只写本目录；读必要合同、旧静态收据和生产 RoadTestLog/SrLogStore，固定精确来源。交付九场景 CASES.json、证据包 schema、只读 verify_logging_evidence.py、README、RESULT、真实 CLI 命令/失败记录及 seal。只做语法/结构审阅与实际 CLI 接缝验收，不新增/运行单测，不制造运行材料，不编译完整包、使用设备/网络/故障注入/Git/新会话/代理，不修改 writer，不关闭 04。性能阈值 unknown，缺真实运行材料保持未验证。独审后续另安排。

接手时读取失败：首次沿旧累计工程根查找本目录得到路径不存在（exit 1）；随后定点读取本工作区 specs 下正确 CHECKPOINT 成功。没有在错误位置创建文件。以下原排队记录保留为历史。

状态：queued，尚未实施。2026-11-10 主线明确要求立即释放非紧急并发，优先SR紧急线和出包；不是取消B。待主线重新调度后从此处续作，不自行等待或唤醒其他会话。

唯一可写目录：E:/muwindown/specs/enhancement-roadmap/research/logging-isolation-evidence-next-20261110/。

已完成的仅为有限只读准备：已读 static-remaining-audit-20261110/REPORT.md 建议B（51–58行）、research/13-logging-isolation-contract.md、tickets/04-logging-reliability.md，以及生产RoadTestLog.java与SrLogStore.java的现有合同。适用祖先AGENTS逐个显式路径检查未找到文件。已读app-enhance/SOP及流程技能；未新增核验器、schema、场景材料或运行环境。本CHECKPOINT是本轮此目录的唯一交付。

已确认范围：九类场景为容量/旧卷、UTF-8、墙钟回拨/同名、年龄边界、锁、写失败恢复、路径检查、生命周期和I/O时延。只读显式证据目录，核schema、路径边界、摘要、必需材料、F1/F10受管预算和原始计时分布；静态收据不能自动成为运行通过，缺运行材料必须未验证/缺证。

关键合同：F10旧固定名mutwindown_1.log/mutwindown_2.log不受管且不计新卷预算；F1匹配sr_full_log_[0-9_-]+.txt的旧卷仍受管。每卷10,000,000B，F10最多2卷、F1最多5卷；F1仅追加时严格超过259200000ms清理，等于边界与未来mtime不算过期，F10不做年龄清理。单条UTF-8预算F10为32768B（恢复摘要占同条预算，卷头另计）、F1为262144B。F10从新到旧找任一可容纳卷，F1只尝试最新卷。性能阈值unknown，仅报告样本数/p50/p95/p99/max；不能宣称TOCTOU、断电持久性或同步I/O延迟已解决。

待完成：

1. 在本目录固定必要合同、源和既有证据的准确摘要/行号；不重盘大目录。正确旧静态收据路径为 specs/enhancement-roadmap/evidence/logging-contract-20261108/receipt.json，本轮尚未读取。最初误写logging-static-contract-20261108路径得到不存在错误，没有创建或修改该路径。
2. 制作CASES.json（9/9合同锚点、所需环境/Java/DEX来源/命令退出码/前后清单与哨兵摘要/计时/恢复证据/未知边界）。
3. 制作证据包schema、verify_logging_evidence.py及准备说明；明确可机械确认与人工/运行未验证的区别，禁止以材料齐全自动推导行为通过。
4. 仅做语法、结构审阅和CLI验收；若有真实已有材料，显式固定后离线回放。不能制造故障、锁竞争、写满、计时样本或虚构运行日志，不能新增/运行单元测试。
5. 自审、记录真实命令及失败、封存，交主线独审接收；不自行关闭04工单。

本轮无后台/长时命令待收尾；未启动编译、完整包、设备、网络、单测、故障环境、Git、新会话或子代理。没有修改生产writer/scripts、冻结、V217输入或其他人的材料；没有删除任何材料。主线V217正在原唯一builder独审，继续保持隔离。
