# 跨应用/OEM 路由诊断：原候选与 r2 正式独立审查

2026-11-13，Asia/Shanghai。沿既有单 reviewer 双轴授权。结论：原 route 加固定 r2 组合可交 root 最小融合，规范与规格开放问题均为0，R1/P2、R2/P2关闭。原 route 单独不可接收；本组合只增加诊断，不构成跨应用切源修复、生产最终验收、整版发行或实车通过。

原候选外部 SEAL：`1ba7e1b7c0faddd61dbe2881ad5bcee8dba94c677767f5966f58de92337b75af`，1925载荷、51,866,797字节。最终 r2 SEAL：`c08aa2454d68cb79e80b6c27a019a4a0762c85e14483b71f463d949d3519c354`，26载荷、179,605字节。旧core、exporter r2及原route封存均保持。原route依赖已接收Car2 45/197与已接收合法包更新五后像，不能按旧194类覆盖主线。

## 规范轴

独立重算所有1925+26载荷及实际文件集合。367份冻结输入分别绑定此前Car2正式快照与已审core冻结合同；五文件依赖后像等于已审core，完整依赖patch及四Java诊断patch独立重建文本相等。47份Java集合不变，只有FollowDiagnostics、SourceRuntime、PlaybackSourceFollower、OemMetadataSnapshot四文件新增诊断。

依赖与原诊断两次真实生成均45源/197类，各九条命令退出0；真实源复制、8份编译合同、197个class输入、197生成文件、最终隔离安装副本、81份保留宿主及工具摘要逐项核对。实际编译/D8输入集合与executedArgv精确转换相等；隔离生成器只含已声明路径适配。DEX头、大小、SHA-1、Adler32和类集合独立核对，无stub混入。差异23类仅限四个修改类族。作者保留的两次inventory驱动失败及79条未独立SDK解析的继承成员边界没有隐藏。

r2没有重编Java/DEX：其两个Java各一个替换经独立正向、逆向文本还原及摘要核对，除修订点外与原route完全一致。原生成成功仅支持原route，不冒称r2已编译。root必须在融合r2后对当前全45源/197类重新生成并验证。

33个writer数字字段由Java字符串逐项提取，与exporter字段顺序/集合精确相等。固定14*128计数/时间数组、计数/seq饱和、每类5秒、全局10秒24行、1024字符payload与共享单线程16队列均已审。无按seq增长的生产Map，不写歌词、媒体ID、VIN、包名、token或对象地址。

helper与已正式接收exporter r2逐字节相同，SHA `dcc642bc2f4d40a4ba76040fa13573b6cd7da3bbb377f2a3bc286e0c93c0745b`。原有读取/路径/文件/行/记录/拒绝/最终4MB预算保留；route摘要最多32组、每组16个stage，0与饱和seq不关联。同文件pid复用仍无法排除；不跨输入文件关联，不按时间猜parent。最终serialize保留硬输出边界。

## 规格轴

新增记录沿真实 notice、pending、拒绝、仲裁、follow返回、native packet、snapshot、callback与info/holder gate接缝取已有标量。原短路求值顺序、次数和副作用按四文件diff逐分支核对，详见CONTROL-FLOW.md。14个完整方法体与Strict旧调用序列精确保持；lease、all-state、unique PLAYING、NOT_JOINED、OEM直达规则和public权限均未放宽。没有新增播放命令或为了补齐诊断重扫业务状态。

同一次NOT_JOINED携带已有Watch.uid与按原顺序求值的catalog/external/joined三态，未知-1；缺Entry的source0不映射包名。当前选择来自同一不可变volatile Stamp，card只在主线程读。notice使用自身seq，Request仅继承其真实notice父序号，native packet始终parent0；同步原callback中的gate可继承精确回放上下文，异步gate独立seq/parent0。invokeTraced仅调用原invokeCallback一次，并在finally恢复新增上下文。回调返回、仲裁接受和followOem true不等于Holder/UI已提交。

真实旧F10的483行以及22:02后378行数字独立重算；CONFIRMING17条，NO_PLAYING205、STATE_MISSING147、NOT_JOINED8、IDENTITY1，PUBLIC_BOUND/OEM_BOUND0。相同selection/connection数字不证明同token，不足以唯一归因selectedIntent或delegated。原恢复/owner接续并非全部写PUBLIC_BOUND；新增诊断没有把日志缺失当业务失败来猜改。

## R1 与 R2

R1/P2关闭：inactive早退尚未扫描时，sessions/playing改为-1/-1，follower0、真实externalSelected入参和原return false保持；严格exporter同支要求两计数-1，schema明确未扫描。没有把“未观测”记录成“零会话/全暂停”。

R2/P2关闭：traceGate只在明确的Holder gate继承同步replay source；Info gate已读取的source直接通过，含完整负int32。null/未读/读取失败继续0未知。SourceRuntime整文件等于原route，getSourceType和allowOemMetadata(id)各一次、原顺序不变。最终R1-R2.patch精确四文件：两个Java各一行、exporter一行、schema两处；CHANGES前后像及正逆替换全部相等。

原/最终导出器真实旧日志收据均退出0，两个实际输入915,529字节、输出1333字节且输出逐字节相同；输入SHA/读取量/完整标记、命令与空stderr核对。已有483条music_follow封装接受且无拒绝。music_route、inactive、负source及恢复尾部正向运行证据仍为0。没有重跑候选代码、设备、应用、合成事件、单元测试、压力测试、编译汇编或完整APK。

## 具体融合边界

只采用R2-EVIDENCE.json的combinedJavaChanges四项最终后像：FollowDiagnostics与SourceRuntime来自原route，PlaybackSourceFollower与OemMetadataSnapshot来自最终r2。新scripts/export_music_route.py与最终schema也来自最终r2；现有scripts/f10_contract.py必须继续保持固定摘要。不能先接收原route当最终状态，不能安装中间R1.patch或旧exporter。

生产进入root的45/197统一生成、完整SDK继承成员/宿主反射ABI/API28 strict汇编和回读、既有日志兼容与生产后像核验后，仍要另做整版最终独审。当前正在进行的核心+exporter融合是已授权推进，不作为本候选漂移。本审查没有重新扫描或写正在验证的生产树。

独立审计自身两次原候选字段抽取断言失败已修正，最终完整原审exit0。r2封存前最后文字修订中曾读取临时8565…摘要，固定摘要检查拒绝该临时版本；接收对象仅上述最终c08aa…，最终r2审计exit0。原失败记录保留，没有删除以替代真实证据。
