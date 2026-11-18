# 第二轮媒体恢复修补与静态验收

2026-11-18。继上一轮关闭歌词Binding重建修补后，本轮继续定点追踪Browser断开恢复、吒友控件、暂停状态机及视图生命周期，新增修补两项静态可达缺陷。

- **暂停会话的恢复凭据遗漏**：异步Browser连接时先交付空seed，成功attach后没有补交；后续非销毁失败返还观察权时，同一合法token已暂停便被误当新token拒绝。现在成功attach经原route/stamp/CardLease/holder门补交严格seed，保持身份、权限、唯一token、销毁失效及新token必须PLAYING规则。
- **吒友控件单独关闭后持续未知**：一次独立读取失败可关闭NetaControls，而Browser继续有效；原对象只能等重新attach。现在后续真实metadata/playback callback通过原valid后，可重建已关闭且未收到sessionDestroyed的控件实例，完整重新准入。旧pending/nonce/状态不转移，收藏/模式变更仍须原点击门；被动对账不注册或重建，旧S01回调静默限制保持。

暂停状态机和视图两路未发现新增静态可证缺陷；已追踪Held恢复、同曲缓存回投、绝对进度投影、metadata清除、pre-draw重投、detach/reattach租约和seek归属。没有放宽精确暂停位置、ingress或隐藏rest资格，也没有据此关闭现场问题。

规范、规格两轴分别完成源码、工具、工具修正及实际生成接收，P1/P2/P3均为0。原生成器实际执行一次并退出0：48源、209类；10类字节变化中只有5类有列明的执行/新增方法变化，其余为精确桥接重编号或调试位置。新增一字段、三业务方法及两个编译器bridge均按白名单核对，其余类/字段/方法保持。

真实11314宿主定义、6270SDK定义无ABI错误或未解析继承成员；五个API28命令均退出0，209类严格回读一致，验证期间生产未变。生成报告`.work/feature-generation-2dmdukg6/report.json`，SHA256 `56672ce6f561c8aa673cfbf24d32763fb31df1610b9aa35e3940f1f868b1ccb0`；选定闭包DEX SHA256 `342d276a9800729bf22204ee9d7ff929552bb0d11c13c4a8787d392867879787`。

差异检查器首次执行因协调者把默认`.registers`误写为`.locals`预期而退出1。保留两份工具前像后，仅修正两条精确寄存器声明，经两轴增量审查并重新执行exit0。没有重跑生产生成器或改写失败断言的保护范围，详见CHECKER-REPAIR.md。

最终14733项完整生产输入中仅3份Java、10份生成smali和release-plan变化。累计250项允许变化、14项历史保护及原宿主覆盖合同通过；三处原有无关dirty保持。release-plan只更新生成绑定与相应累计摘要，保留reviewed=false、版本及发行状态。

本轮静态实施、审查、生成和集成验证完成。两车离线，尚未执行新源码的完整APK/AEP构建或实车验收；不能把这两项静态缺陷认定为两车现场根因。歌词空白/暂停保留/滚动平滑、吒友请求回复及metadata确认、自然冷启动/跨源/专辑消歧和SR回归仍等复发日志、事件区间或后续实际运行验证。当前不重试ADB、不索要现时日志、不运行单元测试、不合成车辆事件。

证据：[计划](../patches/media-recovery-round2-20261118/PLAN.md)、[候选差异](../patches/media-recovery-round2-20261118/candidate.diff)、[生成差异](../patches/media-recovery-round2-20261118/GENERATED-DELTAS.json)、[宿主与回读](../patches/media-recovery-round2-20261118/validation-candidate/REPORT.json)、[最终集成](../patches/media-recovery-round2-20261118/INTEGRATION.json)。
