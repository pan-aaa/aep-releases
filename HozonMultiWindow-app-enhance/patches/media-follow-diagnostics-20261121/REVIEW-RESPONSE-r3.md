# r3 定点响应（生成/宿主核验 pending）

仅r2复审三项。以下路径前缀均为 E:/muwindown/HozonMultiWindow-app-enhance/patches/media-follow-diagnostics-20261121/candidate/target/java/com/hozonauto/netahome/dockcard/media/sources/ 。最终逐项交付会补全部r1/r2索引。

1. P1开放链恢复：RouteChainDiagnostics.java:128 lifecycleGap只标记原生命周期清理之后的关联缺口，不伪造精确被弃置seq或业务结果。SourceRuntime保留已有针对实际读到pending的reason11；新增清理后旁记不修改原锁/竞态。RouteChainDiagnostics.java:133 maintenance由原入口完整返回后的finally/原follower turn调用；先标30秒无阶段进展的gap=1，后续至少10秒且仍无进展才删观测槽，emit时censored=1、terminal仍-1，保留gap/gap_at/stages。生命周期gap=2同样给至少10秒真实终态机会；任何真实阶段先清gap，真实终态照旧优先。入口新链及旧pending替换先处理完才maintenance，避免r1同次入口先回收旧链。无后续入口/turn不主动恢复、进程中止无法补齐，这些不是无损保证。tick健康给open=seq:event:reason:age_ms:gap，slot最多4；恢复仅诊断内存，不触及pending/调度。

2. P2采样：RouteChainDiagnostics.java:35分类计数、seq/kind/cause/cursor同一短锁更新；入口/metadata计数也在同一锁。:145健康任务提交前同锁快照环、cursor、分类计数、入口计数、准入、open；worker不再重读这些值。errors是该锁内对独立异常累计值的原子读取，queue_drop仍是chainWrite时的全局值，含不同时点且不作同窗口因果。F10 ssLog无回执，必须结合既有perf_health的全局drop计数，零D1 loss不代表落盘。

3. P2公共投影：RouteChainDiagnostics.java:107仅reason8实际post-projection成功可消耗4行/固定10秒预算；reason0/拒绝不占成功名额，但计projection_drop并保留最近丢失seq/reason。第5个成功仍可丢，健康明确报告，不宣称覆盖齐全。所有投影仍correlation_only，parent=0。

完整music_chain新上界1006（ROW-BUDGET.json），不是r2的968；包含新增censored/gap/gap_at，最终queue_drop追加后仍有1024检查。源码投影与157生产前像核对exit0，3 Java改动/1新增/2宿主3方法。PlaybackSourceFollower仍与before字节相同；宿主SHA未变，复用的任何证据须绑定该两SHA。最终r3必须重新SDK/D8生成；此文不声称独审通过。
