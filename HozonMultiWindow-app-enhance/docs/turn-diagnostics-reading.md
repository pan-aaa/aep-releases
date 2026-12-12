# 转弯与盲区诊断读取

本说明对应`turn_diag v1`，用于回答“信号和分支实际走到哪一步”。完整包通过与设备上实际运行是两项检查；分析前应核实运行APK摘要，并保留原始F10或原始系统logcat及自然场景时间。无需为取得日志制造告警场景。

## 导出已有本地日志

在电脑上使用固定Python及生产导出器，`--input`可以重复，`--output`必须为不存在的新文件。以下占位路径替换为已回收的文件，不会连接车辆：

```powershell
& 'E:/WorkBuddy/resources/vendor/python/python.exe' -X utf8 -B 'E:/muwindown/HozonMultiWindow-app-enhance/scripts/offline_turn_export.py' --input '<已有F10或系统logcat文件>' --output '<新的JSONL文件>'
```

输出包含边界声明、每条观察的输入文件编号与原行号、阶段计数及拒收原因；原日志保持。`MWEnhance/module=sr/event=turn_diag`仅接受单片记录，多片日志必须先完整重组。导出器不复制无关正文，不依据相邻时间自动连接事件，不推断成功显示。

## 怎样判断分支执行情况

| 实际记录 | 可以确认 | 不能据此确认 |
| --- | --- | --- |
| `subscription_list`指定property的detail=1 | 该次原订阅数组已观察范围中含该属性 | 车服务已接受注册或能够返回事件 |
| `register_return`的detail=1 | 原注册调用返回true | 后续持续连接、事件覆盖和重连恢复 |
| `service_event` / `helper_event` | 该接缝观察到白名单属性tuple | 所有事件都被记录或当时需要告警 |
| `sr_gate`的detail=0 | 同次原显示门控返回false，实时路径在门控处返回 | 究竟由暂停还是非SR状态导致；须结合已有门控日志 |
| `switch_decision` | 原逻辑实际计算的告警位、PDC位及listener存在位 | 声音、全景自动拉起或Unity已经显示 |
| `card_execute`及`card_fault/card_ep32/card_view` | 主线程切卡lambda及原判断确实执行 | 这条异步回调必然属于附近某个LCA事件；其身份是unknown |
| `card_page_return` | 原选页调用正常返回 | 动画、可见像素或声音完成 |
| `queue_add_return` / `queue_poll` | 原入队返回事实 / 原出队接缝被观察 | 无丢失、有序消费或队列延迟达标 |
| `bridge_return` | Java桥调用正常返回 | 桥内部接口实际执行、Unity消费或渲染完成 |

LCA切卡原条件包含property `0x26400826`、area=1或4、整数值=1，以及原显示门控、故障卡优先级和车型/视图条件。area数值未核实左右合同，保持原数值；转弯动作本身不等于LCA告警。侧视自动拉起、盲区声光告警、桌面车模/周边提示必须分别验收。

## 时间、缺行与计数

`mono_ms`和`wall_ms`为观察入队时刻，`write_mono_ms`为后台交给F10前的时刻；原车属性`source_time_raw`单位unknown，不能直接换算为毫秒延迟。`process`用于区分进程诊断实例，不能跨重启直接比较单调时钟。`property_tuple`不是唯一事件ID，也可能被原缓存重放；`identity=unknown`不补造身份。

同状态5秒抑制、16项/秒预算和64队列会使记录不完整。先查看`suppressed/lock_dropped/rate_dropped/queue_dropped/capture_failures`及对应出口的适用计数，再解释某阶段缺失。历史F10保留旧计数字段；主线logcat保留`ssLogcatCountersBeforeDispatch`的`before_dispatch/non_atomic`八字段，属于进程累计快照，不是当前事件送达或系统全局健康证明。隔离候选ABI不可读时使用`not_exposed_by_abi/not_available`九字段，两个system计数为`unknown`且`sink_counters_available=false`。导出分别保留两种语义，不以旧文件锁/轮转零值代表logcat无丢失。没有后续记录时，尾部丢失可能无法确认。

`rendered/audio/side_view`始终unknown。没有记录可能是未发生、订阅缺失、门控、抑制、丢弃或回收窗口不覆盖，不能只凭缺行判定根因。F10沿既有系统诊断，导航采集开关关闭不会同时关闭F10；导航样本有效性、停止和持久化另按原采集合同检查。

原F10精确40阶段/27字段、数值解释及预算见[读取合同](../patches/turn-diagnostics-20261108/SCHEMA.md)，同包验收见[验收边界](../patches/diagnostics-next-20261108/ACCEPTANCE.md)。OEM回调旁路新增5阶段、受限字段及双版宿主接收边界见[主线诊断接收记录](../../specs/l121-ego-light-sr-recovery/MAINLINE-DIAGNOSTICS.md)。这些文档和静态检查不替代实车负载、消费者及画面证据。
