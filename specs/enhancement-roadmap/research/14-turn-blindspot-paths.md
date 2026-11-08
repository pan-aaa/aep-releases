# 转弯、侧视与盲区提示的分支调查

日期：2026-11-07。对应[工单13](../tickets/13-turn-blindspot-paths.md)。用户反馈自然转弯时没有盲区提示，并确认侧视画面、盲区声光告警、车模周边提示三类都要查；随后询问“分支路径能正常执行吗”。本轮完成本地静态追踪及最终 APK 方法对比，没有执行车端操作。

## 当前结论

2026-11-08 V2.0.11更新：下文“当前target一致”“尚未实现诊断”均为当时调查快照。现工单13有界观察已统一合入并提交287ca0c，冻结7033e17；92功能类生成、106类组合ABI/隔离汇编通过，14578生产输入冻结复核通过。只新增原分支观察，未放宽门控或告警阈值；正式发行及实车仍待完成。后续读取方式见[诊断说明](../../../HozonMultiWindow-app-enhance/docs/turn-diagnostics-reading.md)。已实现观察不等于本次根因已查明或提示已修复。

2026-11-08补核：车1运行中APK已由独立线以系统路径、进程命名空间和映射inode真实字节确认是1540 V2.0.8。复用已完整通过的同成品审计DEX提取，与旧V2.0.6逐类核对本范围26类、387方法，归一化完全一致；V2.0.9当前冻结target在此范围也一致。见[装车基线补核](../evidence/turn-alert-20261108/comparison.json)。这补齐了当前装车版本，仍没有11月7日转弯当时的事件/门控/画面记录；不把本次驻车包身份反推为当时运行状态。未重建或重提取DEX、未连接设备或伪造告警。

**LCA 告警的 Java 分支具有条件可达路径，但不能据此认定车上已正常执行。** 当前没有这次转弯时的实际安装包摘要、订阅结果、属性事件、门控值及画面。代码中 LCA 切卡由告警属性值触发，单凭转弯动作不能推导必定进入该分支；侧视自动拉起与盲区声音还涉及其他组件。

已确认的具体门槛是：属性须在 Unity 提供的订阅列表内；`canSendData2Unity()` 为真才继续实时切卡及入队；LCA 属性的 `areaId` 为 1 或 4 且值为 1 才进入切卡回调；回调又受故障卡优先级和车型/视图条件影响。这里不把未经合同核实的 area 数值命名为左右，也不推定传感器阈值或速度门槛。

## 三类需求及现有接线

| 用户所指提示 | 当前已追到 | 尚缺的证据 |
| --- | --- | --- |
| 打灯或转弯后的侧方摄像头 | `WidgetButtonManager.openBehindCamera()` 发送 `com.hozon.settings.ACTION_AVM`，属于按钮入口。`MainActivity$6.onSplitChange` 识别 `com.hozonauto.panoramic` / `.avm` 并处理 Unity 帧状态；`FullScreenManager` 监听 AVM 覆盖广播及读取 AVM 状态 | 全景应用的实际版本、自动拉起实现、设置与车端支持；宿主窗口协作不能证明转向自动拉起已生效 |
| 盲区声光告警 | SDK 有 AVM BSD、LCA 状态和声音开关常量；桌面存在 `HZ_LCA_WARN_STATE=0x26400826` 切卡分支及通用属性转发 | 安装车端的告警属性、权限/订阅结果、实际事件及声音归属；尚未定位完整声音播放链 |
| 桌面车模、周边车辆及危险区域 | Unity 动态请求属性，Java 转发 `ADAS_SIGNAL`；环境数据另走 `sendSRData` / `ENVIRONMENT_DATA` | Unity 对 LCA、动态目标及 NNP 状态的实际消费、显隐优先级和画面；有周边目标不等于已发生盲区报警 |

SDK 声明只提供调查线索，不证明车端支持：`HZ_AVM_BSD_ON=0x214008e1`、`HZ_AVM_BSD_STATUS=0x21400c14`、`HZ_AVM_BSD_WARNING=0x26400c15`、`HZ_AVM_TURN_LIGHT_ON=0x21400c0b`、`HZ_AVM_STEERING_ON=0x21400c0c`、`HZ_AVM_AUTO_TURN_ON=0x21400c58`、`HZ_LCA_ON=0x21400825`、`HZ_LCA_STATE=0x21400827`、`HZ_LCA_AUDIO_ON=0x214008c0`、`HZ_LCA_WARNING_AUDIO_ON=0x214009f2`。来源为 `target/decoded/smali/android/car/HzVehiclePropertyIds.smali`。

## LCA 分支逐段追踪

下列路径均位于 `HozonMultiWindow-app-enhance/target/decoded/`，方法摘要和最终包版本对账见[比较证据](../evidence/turn-alert-20261107/comparison.json)。

| 阶段 | 方法与分支 | 能确认的行为及限制 |
| --- | --- | --- |
| 初始化回调 | `MainActivity.initUnity` → `UnityViewHelper.init` → `SrUnityHelper.setCanSignalListener` | 创建 `MainActivity$10` 并交给 `LeftCardWarnViewHelper`；回调并非只有声明没有接线 |
| 获取订阅列表 | `SrUnityHelper.handleUnityReceiveMessage` 的 `LISTEN_SIGNAL` 分支 | 解析 `SignalBean.signalIds`，转换整数数组并调用 `setAdasIds`；实际列表是否含 LCA 未取得 |
| 注册属性 | `LeftCardWarnViewHelper.setAdasIds` → 延迟 1000 ms 的注册 lambda → `CarServiceConnection.registADASListener` → `CarServiceHelper.registADASListener` | manager 非空才逐 ID 调 `registerCallback(..., 0.0f)`；布尔返回未检查。不能把 0.0f 擅自解释为“0 Hz 不工作” |
| 接收属性 | `CarServiceHelper$3.onChangeEvent` → `CarServiceConnection$1.onChangeEvent` → `LeftCardWarnViewHelper.onChangeEvent` | 转发至已添加的 listener；LCA 走通用 `sendCanSignalToUnity`。车速专用数值去重不等于 LCA 被节流 |
| 缓存与门控 | `LeftCardWarnViewHelper.sendCanSignalToUnity` | map 必须含 propertyId；先按 property/area 缓存，再检查 `canSendData2Unity`。门控失败立即返回，位置在 `closeFaultCard` 和队列发送之前 |
| 切卡条件 | `SrCardSwitcher.getPropertyIdMap` / `closeFaultCard` | `0x26400826` 已列入 map；area=1 或 4 且 Integer value=1 时走回调，参数为 false，因此不走 PDC 的自动放大事件分支 |
| 执行切卡 | `MainActivity$10.onSrCardSwitch` / `lambda$onSrCardSwitch$0$MainActivity$10` | 投递主线程。`hasFault()` 为真不切卡；EP40/41 和 EP32 各有路径。EP32 找不到指定 view 则返回，否则按大小布局/可见性选择页，调用 `setOverridePage(index, true)` |
| 页选择 | `CardScrollLayout.setOverridePage` | 上游 force=true，因此该方法中“用户拖动/同页”条件不会在最前面的非强制分支拦截此次调用；不证明动画或画面成功 |
| 转发 Unity | `LooperUnityThread.sendMessage` → `$1.run` → `SrUnityHelper.sendCarPropertyValue` | 线程存在才入队，出队后要求 Unity 已初始化；LCA 走 `CarAdasValue`，携带 value、timestamp、propertyId、areaId、status |
| 最终边界 | `MultiWindowDataManager.sendData2Unity` → `$2.run` → `AndroidToUnity.SendObjToUnity` | 还会经过后台任务；返回不等于 Unity 消费或渲染。原厂 SO 本轮未分析或修改 |

门控真值可直接由现有条件读出，以下是静态推导，并非设备测试结果：

| `mIsUnityPaused` | `mCurrSrStatus` | 实时属性处理 |
| --- | --- | --- |
| true | 不再读取 | 缓存后返回，不走此次切卡和入队 |
| false | false | 缓存后返回，不走此次切卡和入队 |
| false | true | 继续切卡条件判断和入队 |

`MainActivity.onPause/onResume` 设置暂停状态；`SrUnityHelper$1.onChange` 根据 Unity 类型是否为 `SR` 设置 `mCurrSrStatus`。不能只凭“桌面进程在运行”判断门控必为真。

恢复时，`setCurrSrStatus` 与 `setUnityPaused` 在门控为真后都会调用 `reSendSRLastCan2Unity`，因此不是“一旦挡住就永不重发”。该方法重放缓存的最后属性值，未见按事件时间过滤；若关闭期间告警值先到又被解除值覆盖，恢复时不会补放整个历史告警过程。这是静态条件推导，不是本次车辆的事件重建。

## 重连与可观测性缺口

1. `registADASListener` 遇 manager 为 null 直接返回；当前链路未确认每个 ID 的注册结果。
2. `CarServiceHelper$1.onServiceConnected` 调 `checkCarPropertyManager`，再通知 listener 的 `onConnectSuccess`；`LeftCardWarnViewHelper.onConnectSuccess/onDisconnect` 为空。当前 Java 层未看到在这里重放保存的 ADAS ID 列表。Unity 是否再次发 `LISTEN_SIGNAL`、底层是否自行恢复仍缺运行证据，不能写成“重连必丢信号”。
3. 初版采集契约记录 SR/导航线输入输出和部分显示门控，没有逐条记录 BSD/LCA 的订阅、注册结果、接收、切卡、排队及消费。提高采集频率不会自动改变产品事件分支。
4. `canSendData2Unity` 的新增诊断使用保存的门控读取值，未改变原布尔判断；日志 helper 内有异常防护。运行时日志耗时、队列延迟仍需测量，不能由静态比较排除所有间接影响。

## 最终 APK 对比及基线纠正

固定 Python 运行[只读比较脚本](../evidence/turn-alert-20261107/compare_paths.py)，先核实四个 APK 的 SHA-256，再从每包的 `classes2.dex`、`classes3.dex` 重新反汇编，使用现有发行归一化器比较 26 类、当前 387 方法。不是重新打包，也不是单元测试或 ART 执行。

| 比较 | 结果 |
| --- | --- |
| 原 APK SHA `28f517…e3811` → 旧 `.work/ref-decoded` | **26 类中有 3 类、8 方法不同**。该旧目录包含增强改动，不能当作纯 OEM。此次结论以重新从原 APK 提取的代码为准 |
| OEM → V2.0.3 SHA `2122a7…5aac` | 3 类、18 方法有差异；包括按钮/初始化、SR 诊断和 NNP 显示改动。`LeftCardWarnViewHelper`、`SrCardSwitcher`、`MainActivity$10`、车服务注册/回调与 AVM 窗口协作类保持 |
| V2.0.3 → V2.0.6 SHA `e453b1…89a0` | 此范围内 2 类、4 方法变化：MainActivity 的采集/图标生命周期及 `sendSRData` 采集接线；未改 LCA 切卡或订阅条件 |
| V2.0.6 → V2.0.7 SHA `55029b…ab` | 此范围 26 类归一化完全一致 |
| V2.0.6 → 当前 target | 此范围 26 类归一化完全一致 |

原厂本来就有“先过显示门控再切卡”和故障卡优先判断。`canSendData2Unity` 的增强仅增加观察，不改变判断表达式。`sendCarPropertyValue` 相对 OEM 新增的显式过滤只针对 `0x21400844` 原 NNP 属性，没有直接过滤 LCA `0x26400826`。但增强另行发送 NNP 显示状态，Unity 内部如何组合这些状态尚未知，因此这里只能排除已检查 Java 分支被直接删除/直接过滤，不能宣称增强与此次现象绝无关联。

完整方法差异见[原文 diff](../evidence/turn-alert-20261107/method-differences.diff)，其中行号、标签、寄存器声明格式会造成较大文本差异；变化判定以比较 JSON 中的现有归一化结果为准。该比较不是全产品回归检查，也没有验证全景 APK 或声音消费者。

## 后续闭环所需的最小证据

待安全驻车且连接恢复后，先只读核实实际桌面/全景包版本和摘要、设置可读值、已有日志中的订阅列表与连接事件。若既有日志足够，按自然场景时间依次匹配：真实 LCA/AVM 事件 → 是否订阅/接收 → 当时暂停/SR 状态 → 切卡回调 → Unity 发送 → 画面/声音。没有某一条日志不能直接判定该层没执行。

若仍缺边界记录，再单独形成最小诊断增量：记录订阅结果、合法属性事件和门控拒绝原因，沿用本地有界、用户可停、异常隔离的契约，记录未知消费状态。当前没有实现此增量，没有放开门控、提高灵敏度、强制切卡或伪造 ADAS 信号。

## 验证记录与审查边界

- 首次辅助反汇编脚本因 Windows 默认 Java 编码与 UTF-8 helper 源文件不匹配，输出解码失败；带 UTF-8 编译参数的独立诊断编译成功。脚本随后沿用发行的 `-Dfile.encoding=UTF-8`，四包重新提取/比较正常 exit 0。未改变产品、原 helper、原归一化器或断言。
- 另外只读检索了11月6日两次设备检查目录的7份现存 JSON/TXT：没有 LCA 属性十进制 ID、`LISTEN_SIGNAL`、`onSrCardSwitch` 或 `closeFaultCard` 文本，部分文件有 `sr_gate`。这些是局部摘要和采集片段，不能以文本未命中推断车端没发生事件，也不能回答11月7日这次自然转弯。
- 按 implement 的 code-review 流程进行主线串行规范/规格复核，沿用现有“不新增代理或会话”的调度限制；不称为独立双代理终审。规范轴检查只读来源、摘要、原件隔离与改动范围；规格轴检查三类覆盖、条件可达/实际执行区分及未验证边界。
- 未连接设备、安装包、启用采集、广播、启动应用、播放音频、修改车辆设置、制造场景或运行单元测试。生产 target、metadata、scripts 与 out 保持，本轮仅调查和证据归档。工单13保持 open。
