# 下一阶段音乐功能合包准备

2026-11-08。唯一生产工程保持 `HozonMultiWindow-app-enhance`。本目录是主线候选和接收检查目录，不是第二个工程，不启动完整发行、不连接车辆、不运行单元测试。

当前 V2.0.9（171839487）完整发行入口及最终检查 exit 0；实车相同 APK 摘要已有网易卡内三行歌词。用户最初未操作、未切歌切源，等待后自行出现。首次空白时间线缺失，因此不改退避、身份或播放样本门槛，不将网络、输出或 isShown 单独认定为剩余根因。

初始预检先校验已封存 offline-diagnostics 和 picker-delta 的全部文件、原始 Java、宿主精确方法及编译收据，再在本目录按共同基线合并两个候选。公共 SourceAvailability、SourceRuntime 逐修改区间合并，保存规范化差异；RoadTestLog 仅增加后台诊断计数入口与卷创建计数。该预检完成后，协调明确释放 V2.0.9 发行锁，要求立即实际合入；后续生产写入由 THAW.json 记录。旧 V2.0.9 freeze 原件保留。

主线接收复核发现两个需修正的候选问题：离线导出的分组遗漏 connection，会混合相同选择下的不同重连；SourceRuntime.allowOemInfo 的诊断改动删除了 externalSelected 的早返回，增加了外部选择时原本不会执行的反射。将在主线候选修正，保留封存交付原件。其它诊断覆盖缺口继续明列，不把有限日志当完整业务验收。

实际合入后，用现有固定工具链重新生成所有功能类和日志类，再做组合真实 ABI 与隔离 smali 汇编；不复用任一旧候选 DEX。下一阶段预留 V2.0.10；旧 picker apply 脚本仍绑定 V2.0.8，本次由 apply_sources.py 绑定 V2.0.9 精确基线执行。

用户随后要求将尚未启动的本次包扩为“目前最新已实现的全部功能”，覆盖只含＋及诊断的旧阶段安排。旧阶段未执行完整发行、未生成FREEZE；其审查与收据保留在pre-third-party，旧审批已标superseded。最终三方DELIVERY的9改2新Java已核全部生产before和编译输入后合入，见EXTENSION.json；未复用候选DEX，未覆盖closure依赖。新增ExternalLyrics经验检索、SourceCapabilities能力状态与Browser失败后的已有授权唯一同包系统会话路线，同次统一生成88类。

离线导出器同步新增3个stage与9个reason，旧顺序保持；已从生产Java与Python权威字段做精确对账（31 stage、26 reason），没有伪造日志或运行单测。新增动态音源按已注册目录包身份区分，最多额外64源并记录超限。

网易首次空白仍按用户要求暂缓；当前包纳入已完成的三方经验适配，不把它说成严格源端供词或汽水实车拒连已修。签名APK/AEP最终检查由原唯一builder在新FREEZE后执行；设备与画面由原验收线处理。
