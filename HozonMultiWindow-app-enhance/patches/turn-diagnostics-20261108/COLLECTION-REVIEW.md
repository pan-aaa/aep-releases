# 采集阶段诊断候选顺序接收复核

2026-11-08，主线在工单13候选通过后顺序读取几何线封存交付，未改原交付或生产。来源 `specs/enhancement-roadmap/parallel-20261107/geometry-lcc/collection-diagnostics-candidate-20261108`；最终源为candidate/，最终验证为COMPILE-REPORT-FINAL.json及compile-final/。首次compile/仅历史。

封存manifest SHA256 `6278bcd3f57146f2785d6ddf28080376ba74d165f927ece99319d2b55923131f`，115文件已由本线逐项复算摘要一致。最终报告10实际命令全0、7类79方法/662调用/139布尔字段/785宽值检查0错误0未解析，汇编前后完整smali一致；宿主及按钮14处直接ABI已有收据。三份Java before仍为当前生产，NavLogStore不变。静态验证结果不代替运行时序/GC或设备API验收。

规范复核：只增加NavCollector固定256×15事件环、64活动槽与写收据，NavSnapshot只增加诊断token和原JSON预算检查后的有界附加字段；没有改宿主或RoadTestLog，和工单13方法无写入交叉。附加最大6144 ASCII字节并受原16384样本/512健康总上限约束；放不下保持原记录，计数可见。源代码逐差异检查保留原采样、activeWorkers/overlapEpoch位置、完整original.run调用及原异常传播、状态/持久化/停止/写前写后屏障、valid公式与健康判断。

规格复核：全部准入包装worker包括未抽样同伴有token；同线程重入深度与未知活动数有标识，活动槽溢出时不把未知子worker输出关联到父token。existing CURRENT生命周期未重构。original区间包含已有输出复制；没有共享对象具体写入时段、异步桥实际执行或Unity回执，所以不能用区间重叠声称已定位共享数据破坏。write数组是最近sample收据，非正在编码样本的确认；停止后不额外写递归收据，尾部证据可缺失。

两轴未发现阻止进入统一候选集成的问题。剩余边界为LOCK时序扰动、数组分配失败、GC、嵌套/64槽溢出/截断、原异常与停止恢复、真实记录质量；保持相关工单open。受控生产迁移仍需新范围/生成/组合ABI/独立发行检查；不复制现成DEX，不重写V2.0.10冻结或产物。
