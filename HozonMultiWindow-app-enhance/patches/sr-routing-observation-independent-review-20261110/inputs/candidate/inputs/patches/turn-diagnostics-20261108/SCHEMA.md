# turn_diag v1 读取合同

本候选沿现有F10记录系统诊断，未增加独立采集入口，也未改导航线采集开关。只有下一包实际集成后才可能产生记录。本目录当前没有实车记录。

每行固定27字段。`process`为PID及首次诊断初始化的单调时钟，`thread`为观察线程ID；`wall_ms`和`mono_ms`在入队时取得，`write_mono_ms`为后台提交F10前的时间。`source_time_raw`保留原始属性timestamp，单位未核实，禁止当成毫秒比较。初始化首次有短临界区和固定数组分配；后续诊断锁采用tryLock，竞争即丢弃，不在该锁内写文件。首次后台线程启动及整体CPU/GC扰动仍需运行验证。

`identity=property_tuple`表示记录了实际property/area/status/timestamp/value。它不是新的唯一事件ID，相同tuple可能重复或被原缓存重放。`identity=unknown`表示接口没有属性事件身份，尤其主线程切卡各阶段；禁止根据最近告警或相邻时间生成因果边。`status/value/source_time_raw=unknown`不能当作0。

固定白名单11项：0x26400826、0x21400825、0x21400827、0x214008c0、0x214009f2、0x214008e1、0x21400c14、0x26400c15、0x21400c0b、0x21400c0c、0x21400c58。仅原有订阅或调用触及时才观察，不读取车端额外属性或新增订阅。原Integer值直接复制；桥的字符串只接受最多11字符且可解析的32位十进制整数，其余为unknown，不复制原正文。

| stage | detail含义 |
| --- | --- |
| subscription_list | property=0时为原数组长度，null为-1；具体白名单property为存在1/缺少0。长度大于256或null时缺少结果为-1，已在前256项找到仍为1 |
| subscription_post | 原Handler.postDelayed返回0/1，不是注册完成 |
| registration_lambda_enter / registration_start / registration_lambda_return | -1，无属性身份；依次为进入既有lambda、即将调用注册代理、代理正常返回 |
| manager_available | 0/1为原manager读取结果是否非null |
| register_call / register_return | 前者-1；后者原registerCallback布尔返回0/1。没有返回记录不能自动推断拒绝或异常 |
| registration_exception | -1，仅原有CarNotConnectedException catch已进入；其它未记录异常保持未知 |
| service_connected / service_disconnected | -1，既有listener收到连接/断开回调，不证明自动重订阅 |
| service_event / helper_event / queue_poll | -1，实际接缝已进入；仅白名单事件 |
| map_presence / switch_map_presence | 原map为null0/非null1 |
| map_size / map_member / switch_map_member | 原size结果或containsKey布尔结果 |
| sr_gate / unity_initialized | 原canSendData2Unity/isInit返回0/1；没有第二次读状态，不凭false猜具体暂停原因 |
| switch_decision | 位1=原alert flag，位2=原PDC flag，位4=listener非null。是原分支已计算操作数，未重新实现告警判断 |
| switch_call / switch_return | 原onSrCardSwitch布尔参数；后者仅同步回调返回，可能只是完成投递 |
| card_dispatch / card_dispatch_return / card_execute | 原boolean参数0/1，事件身份unknown；分别为回调进入、runOnMainThread返回、实际lambda进入。同步直跑时execute可能早于dispatch_return |
| card_fault / card_ep40_41 / card_ep32 / card_view | 原判断或原findView返回是否非null；不是再次查询 |
| card_page_return / card_hide_return | 原setOverridePage页索引或faultViewHide参数，只证明调用返回 |
| queue_thread / queue_add_return | 原线程字段是否非null或Queue.add原布尔值。非null不保证线程存活 |
| bridge_schedule_call / bridge_schedule_return | 即将调sendData2Unity/正常返回，detail=-1。后台任务可能尚未执行 |
| bridge_call / bridge_return | 即将调SendObjToUnity/正常返回，detail=-1。没有Unity消费或画面回执 |
| property_error | 原onErrorEvent(property,area)，detail=-1，不擅自解释错误码 |

原始线程、属性、时间与具体area全部保留；内部固定计数槽仅区分area=0/1/4/其他，重复判断仍比较精确area。去重比较value/status/detail/identity，忽略重复事件timestamp；同状态5秒内抑制，新状态优先尝试入队。队列64项、全局16项/秒、突发64项；以上均不保证每次转变完整记录。

`observed`是进入诊断的累计计数；`suppressed`是相同状态被抑制次数；`lock_dropped`、`rate_dropped`、`queue_dropped`、`capture_failures`分别表示锁竞争、总预算、队列或入队异常、捕获/后台异常。它们在后台写前读取，为进程累计量，不是该条事件的属性。首次State初始化若失败只能静默放弃，尚未建立计数器；不能声称覆盖OOM或全部类装载失败。

`io_failures_before/lock_contentions_before/rotations_before`来自现有F10计数器，仅写调用前快照；F10吞掉写失败，因此该条自身不是落盘确认。后续成功记录才能见到先前计数变化；进程退出前的尾部丢失可能不可知。`rendered/audio/side_view`始终unknown。

导出器流式读取本地F10，将合法固定字段写到新JSONL，不联网、不复制无关正文、不建立因果边。输出必须是新文件。用法：固定Python `export_turn_diagnostics.py --input <F10文件> --output <新jsonl文件>`；可重复--input。真实日志回放、性能和端到端执行未验证。
