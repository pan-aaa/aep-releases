# route r2：R1/P2 与 R2/P2 最小返修

R1、R2源码修订已实施并完成静态/真实旧日志兼容核对。root已转达53de对原1925完整审exit0收束，除R1/R2无新增阻塞；现按明确授权封存本增量，交固定pins正式增量复审，不代表route整体获批。

## 最小差异

完整差异为R1-R2.patch，CHANGES.json固定四文件前后SHA；只涉及两个Java各一行、导出器一行、schema两处说明。

- R1：PlaybackSourceFollower.acceptsOem三参重载的!active()早退，把尚未扫描的sessions/playing从0/0改为-1/-1。exporter inactive_facts同步要求-1/-1，schema明确尚未执行权限/会话扫描。follower=0、external_selected真实入参、原return false及原业务执行顺序保持。
- R2：OemMetadataSnapshot.traceGate仅在明确的ROUTE_HOLDER_GATE事件继承同步replay source；INFO_GATE已传入source直接原值通过，含负int32。没有用合法int32值充当通用未知哨兵。现有null、未读取和读取失败分支继续传0；未改SourceRuntime、反射或allowOemMetadata调用。

R1.patch、validation/R1-RESULT.json、R1-DEPENDENCY.json及inputs/FINDINGS.md为R1中间阶段记录；最终复审以R1-R2.patch、CHANGES.json、validation/RESULT.json及inputs/FINDINGS-R1-R2.md为准。

## 已验证

原route SEAL `1ba7e1b7c0faddd61dbe2881ad5bcee8dba94c677767f5966f58de92337b75af` 的1925文件逐项摘要相同。原封存没有写入。r2只从该候选复制待修前像、helper和独审finding，不读取/改写当前生产；root已融合七源的状态不回退。

四文件修改可通过逆向精确替换完整还原原前像，除此无其它源码/字段变化。静态核对早退在权限/会话扫描之前；SourceRuntime.routeOemDecision的follower=0及actual external入参保留。原SourceRuntime.allowOemInfo整文件不变，getSourceType调用一次、allowOemMetadata(id)一次，查询→门槛→trace顺序保持。R2非Holder分支直接使用source，故负int32不再被改写；这是源码证明，未构造样本验证。

Python AST语法检查通过，F10 helper与原候选字节相同。实际已有F10+同窗口events.log运行exporter exit0，music_route接受0、拒绝0、输出1333字节；同helper接受原tag music_follow全部483行，拒绝0。输入路径、SHA、命令及逐项结果见validation/RESULT.json。

## 边界与融合

没有真实inactive或负source新tag正例，未执行应用/设备/合成样本/单元测试，也未重新Java生成、完整APK或独立SDK/宿主ABI/API28 strict验证。此返修仅提供精确源增量；不能复用原生成SHA宣称修订后DEX已编译。root正式接收时应在当前树应用已获审route增量及此修订，再对当前完整源统一生成，禁止用本目录或原隔离整树覆盖生产。

原1925完整审已收束，本增量正式复审及最终当前树45/197统一生成、SDK/host/API28验证与整版审由主会话安排。未声明mainMayIntegrate=true。
