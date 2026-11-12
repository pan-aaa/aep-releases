# Owner r3 主线集成

2026-11-12。接续已独审 r2/r3，仅由主线写生产。V222 已接收成品及原冻结保持历史原样，本轮改动属于后续发行，尚未批准发行。

已重新校验 r2/r3 完整 manifest、独审 RESULT 和 V222 的 14679 项冻结输入。实际生产差异见 PREPARATION.json 与 diffs/；12 个目标为七 Java、两个已审 QQ 合同依赖、三个诊断工具。QQ 类仅提供合同依赖，没有注册严格歌词 provider、调用服务绑定或宣称已完成源端供词。

apply_sources.py 已实际执行并保存全部生产前像，发行 reviewed 已置 false。统一生成 .work/feature-generation-7ou7p3ud/report.json 成功：44 个真实 Java 来源、194 个功能类，inputsUnchanged=true、stubInDex=false，已安装生成类。

verify_offline.py 实际回放留存实车日志成功，14 个既有事件输出及健康导出逐字节一致；新 v7 实车行仍为零，不构成运行时身份、正向日志落盘或 QQ 授权验证。

实际宿主与 SDK ABI、API28 汇编和严格回读已实际退出 0，validation-candidate/REPORT.json 为 passed，194 类严格回读相等，组装 DEX SHA256 为 22c8d0565ae81fede52f43f04f4910c93e5042f002057d7be475f66964438df0。原独审已检查实际生产差异，规范0/规格0，RESULT b4a066668a083ea5b83d98742ba2667da03f6df7f4156c959dfe3a3cd972a877。root receive_review.py 实际退出0，重核14载荷、18固定pin和14706生产输入一致，接收见 PRODUCTION-REVIEW-RECEPTION.json。允许继续最终融合，不是整版批准。后续仍需车2候选独审和融合、发行元数据、整版终审、新提交冻结和唯一 builder 完整验包。下一版以 V222 为更新对比基线。

车1只读连接及拉取日志成功，原始资料留 .work/car1-bug-followup-root-20261112T2103/。实际导出 1287 条事件、53 条旧搜索诊断与 614 条健康记录；健康导出拒收 1 条，保留待分析，不能将整批称为无错误。事件可见时间截至 20:50:08.967，健康截至 21:02:57.288（2026-11-12 +08）。最新选中为 app:cn.manstep.phonemirrorBox，记录缺媒体信息及 selected_observation/identity；没有 v6 正向候选行，不足以消除候选不唯一。未更换设备包、未重启、未操作播放器。

车2定时空行邻句与纵向过渡已交原歌词作者会话独占实施，不混入本目录，也不视为已修复。候选不唯一仍需真实候选差异证据。本次集成不能替代全部 bug 的验收。
