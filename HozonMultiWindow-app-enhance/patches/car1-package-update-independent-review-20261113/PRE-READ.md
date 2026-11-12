# 包更新恢复候选预读

2026-11-13，Asia/Shanghai。Car2正式生产独审优先；本文是等待其固定终态期间的只读预读记录，尚非完整候选审查或批准。未写RESULT、MANIFEST或SEAL。

## 输入和字节核对

外部SEAL摘要 `0d99259cdb5b5b5e0e1ed7ab44959474d7c774dc3bc9a2c831759a1bf5d0583a` 重算一致，2322项载荷逐项大小/摘要全部相等，共67,321,542字节。实际额外文件仅根SEAL.json/SEAL-VERIFY.json与inputs/r2内同名两份封装；未把未列入清单的内层封装当作已绑定载荷。

五个Java前像仍等于当前生产与候选baseline，五个后像等于CHANGES/INTEGRATION摘要；46个Java文件集合不变，其中44份feature编译源，另两份logger按原规则排除。独立重算完整patch文本相等；patch本身采用CRLF，故本项只主张换行规范化后的文本相等，不主张原始LF重建字节相等。

实际候选44编译源、194生成及已安装副本逐项摘要与最终报告相等；九条报告命令退出0，生成差异16类。最终候选报告摘要 `60414df9330a803f557f1da97732b00cfd0d679e21cda53d8dce19a6a093889b`。五文件旧Strict调用序列精确保持：Browser3、FollowDiagnostics0、Follower0、Owner7、Runtime12；StrictAppSelectionOwner.java及OfflineMusicDiagnostics.java相对baseline未变。没有重跑编译、导出器或任何应用。

## 预读中确认、待正式路由的问题

### E1/P2：身份导出缺少资源预算

`export_music_identity.py:41` 起export对任意多个输入逐个read_bytes，再decode/splitlines完整复制，inputs/rows/rejected列表均无数量上限；单行及整数文本也无读取长度界限。大量轮转日志、长行或重复输入可造成无界内存和输出，无法沿用同工程既有严格导出器的32文件/40MB/8192行/2048字节边界。修订应使用显式预算和有界读取/拒绝统计，不复制拒绝原文，不因本问题改生产writer或权限。

### E2/P2：合法F10恢复摘要被当作非法schema

实际生产`RoadTestLog.java:152`–163在写入故障后第一次成功写入时，为当前日志行追加固定`ssLog_recovered`摘要，含failures、lock_contentions和last原因。新exporter的parse_line在17行直接取v=之后全部文本，18–21行只准固定数值字段，因此合法恢复后缀会在19行留下非空字符而拒绝整行；main随后返回2。新身份诊断正需要保留故障后恢复证据，不能丢弃这个既有合法封装。

修订应严格识别真正的F10行封装和已知恢复后缀，再解析固定身份字段；未知/重复/畸形后缀仍拒绝，保留恢复计数。不能用任意split丢弃未知尾部来放宽语法。本预读通过真实writer与parser源码的可达分支确认，未构造日志或事件运行样本。

## 仍待完成

核心恢复逻辑已预读：packageRecheck仅由所选包通知置位；复核保持原UID、firstInstallTime和固定单签名；只推进稳定至少150ms的新lastUpdateTime，提交前invalidate；pending时cardDelegated提前返回；Proof/Seed/Browser/Follower传递首次安装锚点。完整规格审查、独立编译证据审计和最终接收尚未完成，不能用这些预读事实代替结论。

作者已明确未执行独立SDK成员继承、完整宿主反射ABI及API28 strict专项；由root融合Car2 45/197后验证。旧日志无music_identity正向记录，隔离编译不证运行恢复。跨应用/OEM切源、漏收广播、重装/换UID/换签名的自动接收均不在此候选修复范围。
