# 单属性转向角只读诊断契约 v1

2026-11-22。仅授权候选 HZ_STEERING_ANGLE_STATUS，property_id=0x2160087b（559941755）。名称不构成方向盘/车轮角度、物理单位、正负方向或标定证据。只增加诊断，不发送原值到 Unity，不参与色带、门控、车模或车辆控制。

## 基线与安全读取方式

基于实际 V2.0.31 冻结生产 before；NavLogStore 保持原字节，未叠加六卷候选。复用 CarServiceHelper 原 onServiceConnected 已取得的 CarPropertyManager 引用及原 isConnected 的 volatile 布尔状态，未创建 Car/manager、未枚举属性列表、未修改身份或权限。

本地 SDK 的 registerCallback 将同一 property 的 callbacks 放进共享集合，addAndUpdateRate 维护共享最大请求频率，发生更新时 registerOrUpdatePropertyListener 调用底层 registerListener；注销最后一个 listener 会注销共享服务监听，删除最大频率 listener 又可能重新注册剩余频率。register false 还可能发生在本地集合加入之后，true 不证明有值。SDK 没有可用的公开监听集合/来源 epoch 查询。原 Unity LISTEN_SIGNAL 可动态提供 ID，静态无常量命中无法证明未订阅。

因此本候选不调用 registerCallback/unregisterCallback，不替换或注销 OEM callback，不提高原请求频率。registration 固定为 not_attempted_shared_listener_risk，register_result=null，callback_state=not_registered；它们不是 register false 或 callback 沉默。oem_subscription=unknown_dynamic_listen_signal。原共享 callback 对象跨连接复用，现有入口不能证明 queued callback 来自哪个 manager epoch，故不能把其自然事件安全认证为新代次旁路值。本候选选用已证的等价只读路径 getProperty(id,area)；该 API 直接返回完整 CarPropertyValue，不修改监听集合或频率，也不使用 null→0 的 getFloatProperty。

## 执行条件及界限

- 仅已有 SR 采集设置提交成功、entryReady=true、没有待保存设置时启用。toggle、入口丢失、writer fail 均立即撤销 token；连接入口先撤销旧状态，manager 取得后发布新 epoch，三个断连入口先撤销再继续原业务。
- 一个诊断 daemon 负责配置、权限和取值；没有任务队列、线程池或并行 Binder。每个启用/连接 token 最多查询一次指定 ID 的配置和读权限。查询异常后本 token 不重试。只读可见 config 中的 id/type/access/areaType/global/areaCount/areaIds/changeMode/min/maxSampleRate；config null 才是 not_in_exposed_config，未查为 config_visible=null，异常单列。
- 仅 config propertyId 匹配、type 为实际 Float.class、read access 位存在、areaCount 为1至4且区域数组一致才读取。所有请求 area 均来自配置；不补 area0、不沿用其他属性的-1。超过四个 area 停止并明确 area_count_outside_budget，不扫描或分配无界槽。
- getReadPermission 的 null/空字符串均是 SDK 返回未知，不能证明免权限（该 SDK RemoteException 可回退空字符串）。非空名字在同一宿主 Context 用 checkSelfPermission 核对，明确 denied 则停止；查询抛异常则停止。null/空未知情况下，仅在 config 可读时调用原受权限约束的 getter，由原 API 执行实际读权限检查，SecurityException 明确记录并停止本 token 的后续读取，没有绕过。
- getter 使用进程存活期间共享的 elapsedRealtime 单调时钟预算，所有 token、generation、连接 epoch 及区域轮转共用，不在启停、entryReady 抖动、重连时重置。首次有效配置后也必须等待已有预算；仅在预算未消耗时可立即读取。专用 daemon 在锁内确认 token/连接布尔状态及截止时间，获准时先预留2000ms，然后释放锁调用 getter；返回或抛异常的 finally 无条件把全局下一次读取时间延至完成后2000ms，再核 token 决定是否接收结果。旧 Binder 晚返回同样延长预算，但不能更新新代次状态。未获准或等待中撤销不新增扣费，也不退还此前预算；许可后至调用前的极窄撤销竞争仍消耗此次预算，返回只会丢弃。null、状态不可用、普通读异常、SecurityException 都消耗预算；SecurityException 停止本 token。所有区域合计最多0.5次/秒，单区域每轮约 N×2s 加调用耗时；无高频补采或沉默重订阅。
- 同步 Binder 无可证明的硬超时，只允许一个在途调用；若卡住，只阻塞专用 daemon。关闭/重连不另起线程或取消 OEM 操作；调用返回后必须通过 token/generation/epoch/manager/原连接状态检查，否则丢弃并计 discarded_old_run，不进入新缓存。

预算等待用 LOCK.wait 释放锁，只发生在专用 daemon；控制入口立即递增 token 并 notifyAll，不等待冷却或 Binder。getter、配置及读权限 Binder 调用均不持 LOCK，主线程、Unity 线程不执行或等待这些调用。进程结束才丢失上述预算；不以墙上时间计算，也不补采错过的额度。

## 记录与解释

复用 NavCollectionWriter 和原 STORE.append，在原 sample/health append 成功后最多每2000ms额外写一条 kind=steering_diag、schema_version=1、contract_version=1 的独立 JSONL。独立记录上限6144 UTF-8字节，仍受原16384字节检查；逐完整 area 裁掉预算外数据并记录 areas_omitted_record_budget，不截 JSON。不会扩业务队列，也不增加车端文件类型或目录。

记录预算也使用进程级 elapsedRealtime 截止时间，跨启停、入口变化和连接代次保留。record 在锁内通过 enabled/generation/预算检查时预留2000ms，再制作快照；不符合条件的调用不新扣费。序列化异常、超尺寸返回 null，或快照后旧代次/采集门控拒写，均不退还已预留预算；拒写保留既有 discarded_old_run 计数，生成失败保留 hook_failures。原单 writer 一旦尝试 STORE.append，无论成功或失败、完成时 token 是否仍有效，written 首先把全局记录预算延至实际 append 返回/抛异常之后2000ms；失败沿用 diagnostic_write_failures，不把旧完成写回新代次 reportedAttempts/values/previousRecordMs 或槽。它不 sleep、不改原 sample/health 回执；即使上一条序列化或同步写盘很慢，下一条实际 append 也至少等其结束后2000ms。拒写/失败不积攒或返还额度。所有对外记录字段及契约版本保持不变。

每条记录包含 session、collection generation、connection_epoch、probe_token、sample_seq（health 为null）、sample_callback_ms、snapshot_elapsed_ms。association=asynchronous_cache_at_writer，表示 writer 时的异步缓存，不表示同一车辆帧。接收单调时间与环境回调均是本地 elapsedRealtime 毫秒，可计算年龄；原 source timestamp 的时钟域和单位始终 unknown。单位、正负方向也始终 unknown。

每个区域只保留本 token 首个非null tuple 和最新 tuple。tuple 包含实际 property ID/area/status、raw_type、raw_value、原始Float位、source_timestamp_raw、received_elapsed_ms、received_wall_ms、event_seq、age_ms。正常 Float 保留真实零和-0位型；非有限值以字符串 token 和原Float位保留，不能当数值参与运算。异常类型保留受限标量，字符串至多64字符并标记 truncated_string，未知对象仅保留类型及 unsupported_object_omitted，不持有业务对象或调用其 toString。

last_result 分开 observed/null_no_value/type_mismatch/non_finite/identity_mismatch/status_unavailable/status_error/status_unknown/permission_denied/read_exception。null/失败后保留的 latest 只是历史证据，current_usable=false。真实零只有实际匹配Float、status0及本 token 收到的 tuple 才能在 observed 路径成立。current_usable 另受连接、poll_allowed 和诊断年龄上限 (区域数+1)×2000ms 限制；stale_by_diagnostic_age 只是本采集策略，不是已证车辆物理TTL，更不影响原业务。

attempts、values_received、values_since_record、intermediate_values_overwritten、旧代次丢弃、生命周期重置、诊断写失败、areas 预算省略等均单列。first/latest 不是逐事件历史，短暂变化可能遗漏。previous_record_elapsed_ms 和年龄供离线发现间隙；不能把无记录解释成角度为零或车型不支持。关闭/进程终止不保证末尾计数落盘，下一代仅保留累计重置/失败事实，不回填旧值。

旧代次结果在缓存入口和写前均撤销检查；极窄竞争中已开始的文件 append 可在关闭/重连后完成，但整条仍带旧 generation/epoch/token，不会重标为新代次，也不改变原健康回执。无强行中断同步写盘的机制。

## 成本、隔离和 reader

最多增加0.5次 getter/秒及0.5条 append/秒。硬记录上界 6144×1800=11,059,200 B/小时，另有原写入和文件系统开销；每条沿用原 append 的 flush/sync，实际耗时待车端验证。诊断失败仅计数，原业务调用/异常路径、原 sample append 成败与回执不以诊断结果重写；共享 writer 的服务耗时确有增加。配置/权限/读取全部在专用 daemon，JSON/文件全部在原 writer，UI/Unity/属性回调只作有界引用/标量交接。

离线 scripts/nav_collection_report.py 只新增 steering_diag 分流，其原 sample/health 计数、顶层valid、回执逻辑保持。它复用已有隔离候选的有界流式 reader 算法，不代表接收该候选的六卷存储实现。主线若先合入其他 reader，按新增 kind 小段融合，不覆盖新改动。旧日志无 steering_diag 是未采证据，不能补出数值。本轮仅以两车既有原件验证兼容，未合成任何车辆输入，新增 kind 的真实解析及取值仍待授权自然用车日志。

## 车端尚需核验

真实应用身份/SDK实现、当前配置与权限、每个area首次及后续值、真实0与非有限/异常状态来源、断连和开关竞争、单次Binder延迟、append增量、是否有动态OEM订阅及可证明旁路来源均未实车验证。数值读取成功、物理角度语义/标定成立是两道独立结论。最终融合仍需重生成完整feature闭包与主线最终APK/发行检查；本候选未完整出包、未连车或安装。
