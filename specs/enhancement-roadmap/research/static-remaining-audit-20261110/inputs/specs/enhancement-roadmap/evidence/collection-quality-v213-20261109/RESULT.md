# V213 有界尾片质量复核

按session/generation/seq从现有尾片去重43条。最新fab4会话19条，valid=true 5条，worker_overlap=true 13条；这些重叠样本的有界诊断中可见多个线程和activeWorkers>1。并发证据不是输出错误的证明，但表示当前关联合同无法排除并发污染，不能删除重叠失效门槛。

所有样本诊断环均有历史overwritten/omitted，片段还可能始于截断JSON；unparseableFragments单独计数，未把缺失记作有效。尾片不是随机抽样，不能外推全文件或全行程有效率。当前没有改调度或采集质量判定。

下一取证点：沿真实Runnable入队/运行→ThreadLocal输出捕获→桥调用返回，核对全局/静态共享输出是否被不同工作线程覆盖。仅观察输出发送返回不证明Unity接收或渲染。现有诊断可支持这一轮分析，暂不为此增加日志或重出包。

静态接续：确认原链为cached线程池并行处理，复用mEnvironmentData/mSrData；桥方法虽然生成JSON，但实际后台任务仍持有原对象引用，之后才转交注册消费者。因此ThreadLocal不能证明输出隔离，worker_overlap失效门槛仍有依据。尚未证明实际污染或Unity消费时刻；详见SHARED-OUTPUT-PATH.json。未改调度、生产或设备。
