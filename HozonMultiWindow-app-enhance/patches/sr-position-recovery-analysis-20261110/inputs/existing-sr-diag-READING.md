# sr_display v1 读取约定

以下是格式说明，不是伪造的运行日志。本候选没有运行应用或设备。

`process` 复用 TurnDiagnostics 的 `PID-诊断初始化elapsedRealtimeNanos`，是本地诊断代次，不是系统认证的进程启动时刻。`seq` 是此代次内 SR 入队尝试编号，可能因拒绝而有缺口；`mono_ns` 是捕获时单调时间，`wall_ms` 仅供人工定位；`write_mono_ns - mono_ns` 可说明诊断队列等待及写前经过时间，不能当作业务发送耗时。`thread` 为 Java Thread.getId，不是 Linux TID。

`owner` 为16槽弱引用表分配的递增编号，GC 后复用槽会换编号，不用 identityHashCode 冒充唯一性。`owner_epoch` 随 helper init 入口、view init 入口、page attach 被观察而递增；0表示没有可用的该对象进入次数，任务边界令牌不包含此字段并记0。owner/epoch 不等于 native Unity 实例、Activity 实例或相机编号，不跨 owner 自动配对。helper 三个布尔字段依次读取，`snapshot=non_atomic`。

|阶段|param / state_bits / detail 的含义|能确认的边界|
|---|---|---|
|helper_init_enter / helper_init_return|state_bits: initialized=1、paused=2、currentSR=4；其余为-1|Java init 进入、正常返回|
|loading_applied / current_applied / paused_applied|同一组三字段快照|原布尔字段赋值之后；同值 setter 抑制|
|helper_destroy_enter / helper_destroy_return|同上|原方法不会必然清空 init 字段，不代替 native 销毁确认|
|callback_received|action=4 SHOW_STATE、5 LOADING_STATE；param见下表|使用原 JSON 解析得到的 CarSettingData，只读 action/value；未额外解析 JSON|
|request_captured|action=1 switchwindow、2 ACTIVITY_STATE、3 VIEW_STATE；param见下表|原 Java task 构造后、原 post 调用前捕获的请求|
|post_return / bridge_enter / bridge_return|由同一 Java task 的 request 令牌携带 action/param/param_len；`param_scope=request_capture`|原 post 正常返回、原 SendObjToUnity 调用前/正常返回。没有确认 delegate/native 消费|
|view_init_enter / view_init_return|param=当次读到 mUnityPlayer 是否非空(0/1)，detail=-1|wrapper 方法进入和每个正常返回，包括原早退|
|view_pause_enter / player_pause_return / view_pause_return|同上|player_pause_return 仅在原实际 pause 调用正常返回后记录|
|view_resume_enter / player_resume_return / view_resume_return|同上|resume 的 wrapper 返回不表示 player 一定存在，实际调用返回另列|
|view_destroy_enter / player_destroy_return / view_destroy_return|同上|destroy 同样区分 wrapper 与实际调用；mUnityPlayer 是否仍非空不是资源已释放证明|
|focus_call / focus_return|param=原 focus boolean(0/1)|只在原 player 非空分支，使用原参数，正常返回前后|
|surface_visibility_return|param=原 setter 参数0或8，detail=-1|原 SurfaceView.setVisibility 正常返回；不读 visibility、不确认合成或屏幕像素|
|page_attach / page_detach|param=原 currentPage，detail=原 isInBigLayout(0/1)|原 super attach/detach 正常返回之后|
|page_request|param=原 setOverridePage 第一个参数，detail=第二参数 force|原入口、原门控判断之前，可能合法早退|
|page_field_write|param=原 currentPage，detail=原 isInBigLayout|仅 changeToBigCard / changeToSmallCard / setOverridePage 的原字段写入后；不含构造器，不在 draw/触摸/逐帧路径新增 hook|
|page_method_return|param=当时原 currentPage，detail=原 isInBigLayout|setOverridePage 的每个正常返回，包括原不应用请求的早退|

action=1..5 时，param 是下表固定枚举；其余阶段按上表解释。`param_len` 为字符串 UTF-16 长度，null=-1、非null最多65534，超过时封顶；不保留原字符串，other 之间不能按相同枚举/长度认定内容相同。`param_scope=local_capture` 是该阶段读取，bridge 三阶段的 request_capture 是较早调度时的副本，后台原对象可变性未知。

|param|字符串|
|---:|---|
|0|null|
|1|0|
|2|1|
|3|0,0|
|4|0,1|
|5|1,0|
|6|1,1|
|7|SR|
|8|VehicleSetting|
|9|other（不记录内容）|

request 是固定 long 令牌：`seq<<40 | owner<<24 | action<<20 | param<<16 | (param_len+1)`，在原 task 上只赋值一次，不改业务 CarMapData/CarSettingData。只对成功入队的 request_captured 返回非0令牌；同值抑制、预算/槽位/队列拒绝或捕获失败为0，原业务任务照常 post。request_captured 本身也可能写失败。request=0 不表示业务未请求。

同令牌可关联上述四个 Java 边界；post_return 与 bridge_enter 在不同线程，合法次序可能互换。回调 payload 没有请求号，`callback_link=unknown` 始终成立；按时间接近也不能把 SHOW_STATE 归到某次 switchwindow，不推断 Show/Hide 方向。页面 hook 没有业务调用ID，也只能按 owner/mono 看观察顺序，不能把交错调用强行一一配对。

`observed/suppressed/lock_dropped/rate_dropped/queue_dropped/slot_dropped/cap_dropped/capture_failures` 是 SR 累计计数，`counters_at=write` 表示在原后台 worker 读取，与捕获记录不是原子快照；io/lock/rotations 是原全局 sink 的写前计数，不能全归因 SR。每秒4、突发16、单进程最多4096次入队尝试（含队列拒绝）。达到上限以后静默；没有专门终止记录。16个对象同时存活时可拒绝新 owner，编号65535后也拒绝。不创建补报定时器，最后一次丢失可能没有后续记录带出。共享队列的其他日志会影响拒绝/延迟。

禁止从“未见某阶段”推出原业务没走、挂死、未订阅或没有画面。所有记录都明确 `native_show_hide=unknown native_camera=unknown rendered=unknown`。原普通/高频日志仍存在；本候选只把七个稀疏 sObserveSR 点替换为上述异步路径，不承诺整个应用从此没有主线程日志 I/O。
