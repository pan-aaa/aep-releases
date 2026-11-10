# Unity接收合同与车2网易诊断接收

2026-11-08，主线在当前工作区重新读取两条已完成会话的报告并验证封存。实际运行[接收脚本](../evidence/receive-static-followups-20261108.py)，319项封存/收据检查通过，其中再次调用Unity只读核验器得到1896项通过；[机器收据](../evidence/static-followups-20261108-receipt.json)保留命令、时间和边界。没有执行新的设备命令、修改设置或启动应用。

## Unity合同

[定点报告](../parallel-20261107/geometry-lcc/unity-receiver-contract-20261108/RESULT.md)已将ADAS_SIGNAL和ENVIRONMENT_DATA绑定到真实action比较及分派。前者读取canData，逐项取得mPropertyId/int、mAreaId/int、mStatus/int、mTimestamp/long、mValue/String并转JSON；后者传envData对象给对象监听器，不能混写成统一JSON通道。

SR.CarPropertyValue到ADASSignal的短转换只搬运propertyId、areaId和value，没有读取或传递status/timestamp。这仅限定该转换，不证明全部上下游没有质量检查，也不证明本车存在异常。SP_Pilot的On/Off/Pause/UpdateNNPState已绑定虚调用槽；实际实例类型、材质和画面继续未知。当前Java已满足本轮证明的外壳合同，必要生产diff为0。工单07/12继续open，原几何会话接续追踪对象监听器后的环境消费，不发送未知字段或修改SO。

## 车2网易标记

[只读调查](../parallel-20261107/verification/car2-netease-source-20261108/RESULT.md)确认车2实际挂载V211，网易在user0已安装启用。安装标记先前为null，22:15再次读取为1；22:13:59桌面初始化日志记录value=1。标记变化来源未知，本线与执行会话均没有写设置，不能据此认定用户或某个组件执行了写入。

桌面init/observer在OEM、V210、V211的实际APK逐方法相同；source8仍受严格等于1的门控。语音适配器的打开网易分支也要求等于1，否则返回install，其他语音路径可能有不同条件；没有当时具体语音入口日志，不把所有语音操作归为同一根因。原厂商店存在写0/1的相关路径，但没有历史删键审计，不能追溯此次null的责任主体。

现有F10缺少安装标记到source8过滤的完整边界。按用户诊断优先规则，已交原builder在新候选目录补固定枚举的本地有界诊断，不改门控或设置、不添加周期PM探测。需与汽水候选的新增reason和导出器统一合并，再由主线完整生成、审查与出包；当前不宣称卡片或语音恢复通过。

## 独立审查

[上一阶段独立审查](../parallel-20261107/verification/static-receipts-review-20261108/RESULT.md)已完成：Unity接收范围规范/规格均无已确认问题，136项独立检查通过；网易条件Sampler在既定范围无已确认功能问题，但7份方法快照重复CR换行形成1项P3证据格式问题。真实源端reader、合法传输和生产端点仍缺，不能注册严格适配器或称严格歌词闭合。该审查不覆盖本次新增接收脚本和Unity第二阶段的全部语义。
