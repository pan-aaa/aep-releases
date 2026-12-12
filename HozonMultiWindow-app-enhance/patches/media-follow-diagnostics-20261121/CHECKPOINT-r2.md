# D1 r2 检查点

已完成：157项实际前像冻结；D1四份Java改动/一个新helper、两宿主三方法候选；原业务源码/宿主指令移除诊断后的投影一致；r1隔离官方SDK编译/D8成功且未安装。1024最终行预算检查已改到追加queue_drop之后。以上不代表独审通过。

已落源码的r2：取消时间回收，四槽仅真实终态释放，满槽拒绝新链；短标量锁、原16槽队列锁外格式化，最后四条损失seq/类别/原因同锁完整写入及快照读取。reason13不闭链且另保留worker_early，replay失败闭链。remaining/fresh/staleReason在新增观测前采样；metadata finally在原Packet采样/发布和退出原monitor后执行。增加实际selected/真实snapshot seq/parent、原root/follower分支观测与correlation_only公共投影。移除controller引用匹配，PlaybackSourceFollower已恢复冻结原像，旧token状态明确unknown，不新增token/getter/扫描。新完整music_chain上界968字符（ROW-BUDGET.json），不是旧930。

正在做：最终实际源码隔离SDK/D8生成。静态投影已重跑exit0：3份Java改动、1份新增、2宿主3方法，157生产前像仍一致。沙箱拒绝临时classes目录后按工具规则请求提升，仅重跑独占候选生成。历史两份成功生成均已过期，不能冒作本次r2证据。

剩余：逐项响应行号；固定最终源码SHA；最终实际版本重跑隔离生成；两宿主API28汇编、DEX回读handler/真实ABI核对；HANDOFF.md/DELIVERY.json及空间/丢失说明。旧生成证据不作r2验收，不改生产、Git、业务分支/排程，不混C1，无设备/测试/合成事件。

r2最终SDK/D8报告 generation/f-fpbdswct/report.json，9命令exit0、installed=false。宿主validator第一次因沙箱不能读报告exit1（validation-r2/REPORT.json）；提升重跑validation-r2-elevated1于validate_candidate.py:79 exit1：adapter['path']冻结为Windows反斜杠，期望用as_posix，字符串比较失败。仅将同一相对Path转as_posix后仍保留等值断言及其余SHA/require，未删除检查，失败报告保留。正在按r3独审三个定点继续，不称宿主已通过。
