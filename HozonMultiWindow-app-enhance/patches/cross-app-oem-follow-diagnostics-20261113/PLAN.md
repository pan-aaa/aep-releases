# 跨应用/OEM跟随最小诊断计划

授权：2026-11-13 root delegation。仅在本新独占目录写入，旧 car1-neta-update-coldstart-followup-20261112 的2322封存不变。无生产修改、Git、设备、播放器命令、模拟事件、执行应用、完整APK或单元测试。

## 固定依赖

先冻结当前 root Car2 的45源/197类和生成配置。其五个媒体源文件目前仍匹配旧合法更新候选的前像；将经 SHA 核对的旧候选五文件后像合入**本隔离工程**，得到“Car2 + 合法更新候选期望后像”的明确依赖基线。保存生产冻结清单、后像依赖清单、生成回执；补丁只相对此依赖基线新增诊断，不交旧整树覆盖主线。旧候选是否可整合仍由独审决定；若独审改变接口，依赖须显式重基。

## 真实数据与调用链

1. 实际V221 `$5.onMediaSourceChanged(controller,sink,id)` 已调用 SourceRuntime.onOemSourceChanged。此处为每条真实通知分配进程内饱和序号，记录入口及被后来的通知替代；保留原有 latest/pending 行为。
2. deliverPendingOem 使用同一通知序号，记录过期、显式选择世代变化、root变化、follower不活跃、pending被替代、catalog/joined拒绝、latest拒绝、acceptsOem拒绝、followOem结果、提交。把复合短路拆成语义相同且每个原谓词只调用一次的分支，原执行顺序、返回与副作用不变。
3. acceptsOem 使用该通知序号输出本次真实 reason/sessions/playing/externalSelected 与通过/拒绝；不重新扫描，不跳过空state/冲突，不替代其返回值。
4. 公共扫描 NOT_JOINED 将同一轮实际候选 Watch.uid、catalog是否命中、external是否求值/为真、joined是否求值/为真随 Sample 携带到日志。未求值记-1，绝不补查或把source0映射成网易。
5. followPublic 对同选意图、门槛拒绝、复用现有绑定、开始/完成提交分别给固定数字原因，解释 CONFIRMING 后未PUBLIC_BOUND的真正返回路径。仍沿原控制流，诊断不调用任何播放/连接方法。
6. 元数据仅在 OemMetadataSnapshot.dispatchNative/deliverNative/invokeCallback 的真实路径增加入口/拒绝/回放结果。native包有自己的序号，parent=0；snapshot回放若来自精确Request.notice才记录parent=notice序号，不按id或时间推断父子关系。
7. SourceRuntime.allowOemInfo 与 renderExternal 的现有实际 gate记录接收/拒绝；只在同步真实元数据回放上下文里关联序号，异步到达或其它UI刷新记parent=0且不声称因果链闭合。第一版不改宿主smali；若现有接缝不足以定位延迟Holder路径，将其作为明确诊断边界交付，不先扩大改动。

## 数据与日志预算

独立 F10 tag `music_route`、schema v1，不使用 OfflineMusicDiagnostics stage47..56。固定数字字段包括：v/pid/mono_ms、flow/seq/parent、event/reason/source、selection/connection、captured选择世代、explicit/card世代（仅真实已捕获或当前主线程；未知-1）、uid、catalog/external/joined、sessions/playing、flags、count/suppressed/dropped。source是进程内真实id，不是包名；不记录歌名、歌词、媒体ID、VIN、token字符串或对象地址。

序号进程内从1递增并饱和于Long.MAX_VALUE；不作为权限和新鲜度判断。采用固定容量数组统计event/reason，5秒同类限流；再加全局每10秒最多24行的预算，超额计suppressed。单行最多1024字符。复用旧合法更新候选的单线程容量16日志队列，异步落盘；满队列只累计dropped。所有诊断调用最外层吞掉诊断异常，标量捕获不影响业务异常/返回；不引入按包名/序号增长的Map。

严格离线导出器仅接受tag+完整数字字段，拒绝重复/未知字段、非法枚举、范围不符和不可能的行内关系；保留来源文件索引/行号，异常不复制原文。按pid+flow+seq分组，输出已观察到的阶段、终点和缺口；受限流/采集缺失影响时只列“未观察”，不推断业务未执行。跨进程不连序号。

## 实施及验证顺序

1. 冻结45/197，应用旧合法更新候选期望后像，完整生成依赖基线。
2. 先改四个现有Java类：FollowDiagnostics、SourceRuntime、PlaybackSourceFollower、OemMetadataSnapshot；不新增宿主接缝。目标保持45/197，实际数量以生成结果为准。
3. 严格schema/导出器与逐方法差异；逐一说明每个业务谓词/返回仍等价，Strict/lease/all-state/NOT_JOINED/OEM代码未被绕过。
4. 真实android.jar全部源编译、D8 min28、生成器现有宿主合同/类型闭包/静态与读回。仅已有真实F10离线分析，V221没有新tag，应为0新行；不构造可执行模拟事件或宣称候选运行通过。
5. 完整独立SDK成员/宿主反射ABI/API28 strict专项如未执行，分别写未执行。报告字段预算、受限流影响的可观测边界、精确依赖与root整合检查，封存后送root独审。本交付是诊断候选，不是跨app修复。
