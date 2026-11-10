# 日志隔离 r2 独审结果

审查通过：规范 0、规格 0、工具 0 项发现。固定候选 42 payload / 279655 B；候选 seal 与工具摘要保持主线交接值。旧失败 REVIEW 和原始材料只读保留。

B-SPEC-001 已由静态数据流审查关闭：只有 before 声明完整、捕获命令成功、stdout/stderr 引用/角色/实体有效、各受管普通文件具有匹配完整捕获时，才进入原选卷比较。实体字节由入口、使用及最终摘要复核绑定。缺证保持 missing/unverified；错误角色、实体或摘要仍 Invalid 拒收。after.complete 不能替代 before，也不会阻断足够 before 已可确定的比较。非受管文件缺字节仍保留原 missing。

精确 diff 与独立 AST 核对均只改变三个方法，原选卷模型和其他独立约束保持。F10 旧固定名豁免不套用 F1；容量、哨兵、严格年龄、UTF-8、失败、路径和计时等既有检查保持。一个既有边界仍在：整个 after artifact 缺失时，run() 不调用 analyze；本轮没有扩大修改这一旧行为。

实际完成 11 次只读 CLI：两次固定 seal、help、定义检查、既有 not_run 静态包结构 exit0 / 证据 exit3，以及无效控制元数据 exit2。原始 argv、起止时间、退出码、stdout/stderr 与摘要已保存；作者既有 8 条 CLI 记录亦逐条重核。九类场景无真实隔离运行，计时样本为 0，没有执行新选择分支或动态复现。行为/性能继续未验证，性能阈值 unknown，工单04 open。

未修改候选、生产、既有封存或工单；未做设备、网络、Git、writer、故障注入、单元测试或发行操作。本结论只接收离线工具的精确静态修复，不是生产应用或出包批准。

封存后从 E:/muwindown 以固定 Python 运行本目录 seal_review.py audit --sources --expected-seal-sha256 <SHA256.json实际摘要>，可独立只读重算本审查与显式来源。摘要及实际封存终态见 SEAL-RECEIPT.json。
