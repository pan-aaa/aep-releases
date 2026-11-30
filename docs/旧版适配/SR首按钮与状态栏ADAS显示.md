# SR 首按钮与状态栏 ADAS 显示：1.2.1 / 1.3.1 独立只读排查

日期：2026-11-28。对象：用户反馈的哪吒 L EP32、V1.2.1、SR 增强 071500。目标：保留桌面 SR 卡片可用，同时让状态栏采用 SR 未显示时的 ADAS 图标展示方式。

**结论：071500 已接入首按钮及后段投递旁路，但保留了 1.2.1 的 EP32 初始化限制。第一个明确版本分歧在原厂 `CarConfig.init()`：旧版 EP32 的 `isMapFullScreenEnable=false`，对照原厂新版为 true。旧版 `AdasToSysUIDispatcher.init()` 因此可以在注册连接监听、初始化并绑定 SystemUI 服务之前返回；常显开关仅绕过后面的 `isDisable()`，不能补做初始化。这是能由本地包直接证明的接入缺口，是本次反馈的首要待验证原因。尚不能证明它就是该车当时唯一原因，也不能推断整套 1.2.1 固件没有状态栏 ADAS 能力。**

实际负责状态栏的远端组件定位到 `com.hozonauto.systemui`，绑定 action 为 `hozon.intent.bind.SYSTEMUILIBSERVICE`。未定位到两个版本对应的该组件原厂 APK，故其图标资源、服务实现及最终渲染条件仍缺证。桌面内的 `systemuilib` 是跨进程客户端，不是状态栏渲染实现。

## 证据范围与身份

本轮按 systematic-debugging 的“取证 → 对比 → 单一假设”执行。未实施修复，未构建、安装、连接或操作车机，未改车辆 ADAS 状态/告警。只写本报告和独立的小型取证目录；未改生产文件、音乐调查或验包回执。

所有路径以下均相对 `E:/muwindown/`；行号是本轮读取文件的文本行号。独立证据目录简称 **E** = `.work/sr-first-button-readonly-20261128/`。利用已有 `SelectedDex.class` 从下面三个 APK 只读定点提取 8 个 owner（原厂没有的增强类自然不命中），未运行原构建入口。清单在 `E/owners.txt`，每份 `index.tsv` 记录实际 DEX 分区。采用相同反汇编选项，去调试信息后比较完整方法文本；明细在 `E/comparison.json`，首处分歧在 `E/CarConfig-init-121-vs-131.diff`。

| 身份 | 实际输入 | 版本与来源 |
| --- | --- | --- |
| 原厂旧桌面 | `HozonMultiWindow-app-121/com.hozonauto.multiwindow-3.08.14.1910.9231940.P-30814.apk.1` | 3.08.14.1910.9231940.P / 30814；既有 `BASELINE.json` 登记 187,988,471 字节、SHA256 `2bed85df75eb28ba3c5402871ae4badcf01a953550bc73218f5e047a52414c6e` |
| 原厂新版对照桌面 | `HozonMultiWindow-app-enhance/input/original.apk` | 3.10.25.1411.534eb14.P / 31025；同一登记为 206,714,938 字节、SHA256 `28f517575a421f21753a8f26acd103cbffd86be9dc2fa1b2b9d038aa8e3e3811` |
| 实际 SR 交付包 | `.work/oldsrpkg2/output/sr-sample-workspace/out/multiwindow-sr-stock30814-20261128-071500.apk` | `docs/旧底包取包索引.md:8` 指向此件；同名构建记录登记 SHA256 `589f3740ea0b989ff9a0e22907f6bda76b8ca46a7ff078de78adc29b59e19a1f`，188,368,150 字节，原底包为上述旧版 |

原厂身份数字取自已有 `.work/version-portability/BASELINE.json`，本轮没有重做全包哈希/验包。新版的 V1.3.1 对照标签来自 `HozonMultiWindow-app-enhance/metadata/release-plan.json:11`、`metadata/aep.json:5`；旧版 V1.2.1 与用户反馈、旧交付索引一致。它们是本工作区两个桌面样本的比较，不是两套完整固件的比较，也没有证明用户当时实际加载 APK 的身份。

## 首按钮究竟是什么

实际按钮为故障卡四枚快捷图标中最左侧的 **ACC 圆环图标**，蓝色为常显开启、灰色为关闭。此处不是带“ADAS 常显”文字的按钮；`initRightFaultView` 创建的是 ImageView，所读创建段没有文本标签或 contentDescription。来源：交付工作目录 `target/decoded/smali_classes2/com/hozonauto/multiwindow/MainActivity.smali:960` 起；尺寸 50×50，父 `fault_root_layout` 内 left=90、top=560，slot=0。资源 `res/values/public.xml:11575`、`:11576` 对应 `ss_acc_on` / `ss_acc_off`（0x7f070a94 / 0x7f070a95），本轮已查看两张实际 PNG，内容分别为蓝/灰 ACC 圆环。这两张是快捷按钮资源，不能当成远端状态栏也有同图的证据。

来源绑定复核：上述 MainActivity、public.xml 和两张 PNG 的小文件摘要均与 071500 同名构建记录的 `inputFilesSha256` 相符；已有 `.work/release-20261128-071500/final-extracted/classes2/com/hozonauto/multiwindow/MainActivity.smali` 的 `initRightFaultView()` 也包含同一首 listener 和两图标 ID，方法内无 `setText/setContentDescription`。没有把当前生产树的按钮语义替代实际交付包。

点击实现以**从交付 APK 新提取**的 `E/sr071500/com/hozonauto/multiwindow/roadtest/AdasToggleClickListener.smali` 的 `onClick(View)` 为准：

1. 翻转静态 `RoadTestReceiver.sAdasAlwaysOn`，保存 `roadtest_sp/adas_always_on`，更新按钮图标。
2. 调 `setIconStatusAndVisible("type_acc", "acc_off", 新开关值)`；这会先投递展示状态，随后才刷新已有状态，不是启用真实 ACC。
3. 调 `ssRefreshAdasIcons()`；最后记录 `RoadTest` 日志 `adas toggle btn: true/false`。

`E/sr071500/.../RoadTestReceiver.smali:86` 的 `ssInit()` 读取偏好，缺省为 **true**。因此不能把“第一次点击”当成“开启”：如果没有旧偏好，首次点击会关闭。实车是否已有持久化偏好未知。

`RoadTestReceiver.smali:308` 的刷新函数把开关值直接传入 `IntelligenceDrivingManager.mapFullScreenOperation(Z)`。开启时请求状态栏容器可见并回放现有图标/速度/故障展示状态；关闭时又显式隐藏 `type_acc/type_accarrow/type_speedlimit/type_cc/type_pilot/type_nnp/type_adas` 和容器。此开关不改变 SR 卡片可见性、不把车辆真实 ADAS 功能置为启用；“开关关闭”也不严格等于“恢复任何时刻的完整原厂展示”，因为这里有主动清空状态栏可见性的逻辑。

## 第一处分歧及完整链路

**第一处分歧：EP32 配置，早于图标状态投递。**

`E/oem121/com/hozonauto/commonbase/utils/CarConfig.smali:270` 与 `E/oem131/` 同路径的 `init(Context)` 中，EP32 对应 `:cond_56`（393 行起）。旧版 402–406 行将 v3、v4、v8 置零；新版 402–410 行保留 v3/v8 为零，但让 v4=1；两版均在 462 行把 v4 写入 `Configuration.isMapFullScreenEnable`。新版并非简单打开所有配置，`isFlcE2EEnable`、`isShowBigCardEnable` 仍为 false。

`initCarCode()` 从 `ro.hozon.car.code` 读取，属性不可用时可退到 MMKV 的 `initCarConfig`；值 5 映射 ep32，见同文件 509 行起。因此“用户说 EP32”与“当时进程确实进入 ep32 分支”仍需区分，不写属性或缓存来制造条件。

| 链路层 | 两原厂样本 / 071500 实际行为 | 能证明什么 |
| --- | --- | --- |
| 初始化与绑定 | 两原厂 `AdasToSysUIDispatcher` 完整方法文本一致。`init()` 在 `isMapFullScreenEnable=false` 时提前返回；071500 保持该方法原样。见 `E/sr071500/com/hozonauto/adas/AdasToSysUIDispatcher.smali:59` | 旧 EP32 的该桌面初始化链被挡；不能据此排除远端组件自行展示或别的调用者 |
| 常显后段 | 071500 只改 Dispatcher 的 `isDisable`、`setIconSpeed`、`setIconStatusAndVisible`、`setIconVisible`。常显 true 时前者返回 false，速度/状态绕过 SR 卡门；对 type_acc 强制 visible=true | 按钮状态变化与后段投递旁路已存在；它没有补绑定接口 |
| 原厂 SR 门 | 两版 `onSRCarCardShow(show)` 都先看配置，再调用 `mapFullScreenOperation(!show)`；原厂速度/状态投递仅在 `!SplitUtil.isSrCarCardStatus()` 下通过 | 原厂是把 SR 展示与状态栏展示联动，按钮意图是解除此显示联动 |
| SR 卡判断 | 旧版 `E/oem121/.../SplitUtil.smali:210`；新版同方法增加日志，布尔判断仍等价于 `srPrimaryShow && (!isBigCard || isBigIndexCard)` | 两方法文本不同不等于门控语义变化；不能把“SR 卡可用”简单等同于这个返回值 |
| 状态回放 | `mapFullScreenOperation(true)` 先请求容器可见，再调 `DrivingStatusHelper.callBackAllIconsStates()`，回放 ACC/Pilot/NNP/CC 当前状态，恢复速度存储、读取故障属性并更新展示 | 不是无条件让所有 ADAS 图标显示；仍取决于当前状态、视图监听是否存在等 |
| 连接回调 | 两原厂 `$1.onConnectCallback(true)` 都读取 `SplitUtil.fetchMapFullScreenState()` 再回放；071500 保持原样 | 后续连接可再次按原厂页面状态请求隐藏容器；按钮点击时的 true 不构成长期显示保证 |
| 实际跨进程出口 | 两原厂 `SystemUILibManager` 完整方法文本一致；`bindService()` 指向下述远端。`setVisible/setStatus/setSpeed/setAdasContainerVisible` 在 AIDL 引用非空时才发送，捕获 RemoteException | 客户端先记调用日志后检查引用；“出现投递日志”或“icons=true”均不证明服务收到，更不证明像素出现 |

原厂状态源的补充定点证据：`.work/version-portability/old/com/hozonauto/adas/view/AdasAccView.smali:540` 的 `updateStatus()`：Pilot/NNP 激活时发 `acc_max`；否则 ACC 状态0隐藏、1发 `acc_off`、2发 `acc_on`。`AdasCcsView.smali:396`、`AdasNnpView.smali:706` 分别负责 CC 与 Pilot/NNP 的状态分支；`DrivingStatusHelper.smali:106` 回放四项缓存。它们证明旧桌面已有图标类型和展示状态协议，不证明 SystemUI 里对应的图片/布局存在。按回放读到的真实状态决定显示，不能为了看图标伪造激活状态。

历史专题文档中的 `AdasOuterDispatcher.refreshIconState/isSRShow` 不用作本次原件结论：所查当前两原件的 Dispatcher 名为 `AdasToSysUIDispatcher`，`AdasOuterDispatcher` 是其日志 tag；本报告使用本轮定点提取的方法和实际分支。

## 状态栏组件缺件与结论边界

`E/oem121/com/hozonauto/systemuilib/manager/SystemUILibManager.smali` 的 `bindService()`（两原厂一致）指定：

- 远端包：`com.hozonauto.systemui`。
- action：`hozon.intent.bind.SYSTEMUILIBSERVICE`。
- AIDL：`com.hozonauto.systemuilib.ISystemUIAidlInterface`；发送 icon type、status、speed、visible 和 container visible。

已核工作区 APK 文件名清单（含隐藏目录）、两底包 `BASELINE.json`、所选 DEX `index.tsv` 及既有调查资料：未识别出对应 V1.2.1 / V1.3.1 的原厂 `com.hozonauto.systemui` APK。现有包名坐标来自客户端绑定代码；**其车端安装路径、versionName、versionCode、实际服务类、图标 drawable/主题变体、服务是否另读车辆状态/页面状态及最终优先级都未知**。不猜路径为 `/system/priv-app/SystemUI/...`，不拿 `com.android.systemui` 替代此厂商包，也不以“客户端类齐全”宣布整套固件兼容。

最小缺件是两版本分别与车端构建匹配的该厂商包原件及 `dumpsys package` 版本/路径信息；若 APK 依赖外置资源包或共享库，再按 manifest 的真实依赖补取。没有这些材料，能证明到“旧桌面协议存在、配置和增强接线有缺口”，不能证明到“旧状态栏一定能/一定不能画出目标图标”。

工作区新版增强目录还存在连接回调无条件传 true 的接入差异（`HozonMultiWindow-app-enhance/target/decoded/smali_classes2/com/hozonauto/adas/IntelligenceDrivingManager$1.smali`）。它是维护树状态，不当成任一已上车新版包的事实；两原厂与实际 071500 的回调均已独立提取，上表结论不依赖维护树。

## 最短驻车复核办法（本轮未执行）

由后续获得设备操作授权的人在驻车时做一次约20秒的只读取证；不安装、不重启、不发 `ROADTEST` 广播、不改 `getprop` 所读属性、不调用车辆 setProperty/ADAS 开关，不启用驾驶辅助来造图标。

1. 只读 `dumpsys package com.hozonauto.multiwindow`、`dumpsys package com.hozonauto.systemui` 和 `pm path com.hozonauto.systemui`，记录实际加载桌面身份、远端组件版本和路径；APK 路径/版本与本报告不同就先重绑定样本。
2. 保持 SR 卡实际可见，拍一张含首按钮和状态栏的照片，记录蓝/灰。读取 `ro.hozon.car.code`，同时从已有 `CarConfig` 日志核进程解析的车型及 `isMapFullScreenEnable`，避免只凭属性推断缓存结果。
3. 只读查看已有短日志，或在获得 UI 操作授权后让用户将首按钮置蓝一次并保持原车辆状态，再拍同一区域。可使用 `adb logcat -d -t 1200 -v threadtime RoadTest:I AdasOuterDispatcher:V SystemUILibManager:V CarConfig:I SplitUtil:I '*:S'`；不清空日志。只留此次点击前后约10秒的小段，检查 toggle、初始化提前返回、bind/连接、状态投递、容器 visible 的先后关系。若上述 tag 无输出，记录缺证，不扩大成全量日志或合成信号。
4. 用 `dumpsys activity services com.hozonauto.systemui` 检查是否有对应绑定；如现有展示允许，可仅通过原厂页面手势临时让 SR 不显示，拍同一车辆状态的对照，再恢复页面。这个页面对照是可选的；若驻车时两状态下都没有图标，不能据此判“不支持”，应先看投递状态与远端资源。

判读：蓝色/开关日志变化证明点击链；配置 false 且 init 提前返回支持本报告的首要假设；调用日志存在但无绑定不能宣称投递成功；连接有效但随后 container=false 要追页面/连接回调；连接有效、真实状态投递完整而仍不显示，才向缺失的远端 SystemUI 接收与渲染层继续定位。既有 `RoadTestLog` 的 `switch/adas_always_on`、`icons` 也只作请求证据，不作状态栏视觉证据。

本轮没有闭合实车根因，故不提出改配置、补绑定或强制图标的实现方案。先补上述最小证据，即可区分原厂配置限制、增强接入遗漏、远端兼容条件和车端当时状态四类原因。

## 续作：独立诊断修订 r1（2026-11-28）

用户要求有结论就推进，并明确允许“无法证明显示真实状态时先落实非侵入诊断”。据此已准备 `.work/sr-first-button-diag-r1-20261128/` 新输入，交接见该目录 `HANDOFF.md`、摘要见 `INPUT-MANIFEST.json`。未覆盖071500、未改生产树或同包验包回执，未构建新APK、未操作车辆。

选择诊断分支的具体原因：071500已有点击合成 `acc_off`、强制ACC visible、关闭全组隐藏的展示行为。直接补绑定会让此前可能未连接的远端开始收到这些请求，不能在缺少接收端证据时保证图标语义与车辆真值一致。本修订保留基线行为，但不为基线的真实状态表达背书，也不宣称显示问题已修复。

新增纯Java `AdasUiDiagnostics` 与3宿主共7处插入，观察配置门控、原连接标志、首按钮意图、真实AIDL客户端引用是否非空，以及原status/visible/speed/container参数；不新绑定、不回放、不改图标/配置/属性。每条都标记 `delivery=unknown visual=unknown`，各通道128条加一条耗尽提示，复用已有日志队列。输入中的 `client_reference` 仅表示引用非空；初始化观察里的 `dispatcher_connected` 则是原 `mIsConnected`，二者不混称。

离线回归先红后绿：开启/关闭/重复、服务引用为空/断连、原始状态及显隐参数、日志sink失败与通道预算隔离均有实际JVM测试。插入删除回归证明三个宿主全部原字节可恢复；局部smali汇编和单独新类D8检查通过。它们不等于Android/Binder/ART、原服务不存在时的实际安装运行或最终视觉验收；完整新输入生成与设备验证仍在执行会话继续。

本地补证：`HozonMultiWindow-app-enhance/patches/car1-neta-update-coldstart-followup-20261112/inputs/car1/package-uids.txt:31` 有 `com.hozonauto.systemui uid:1000`；同目录 `desktop-package.txt:49`、`:50` 为桌面31025/3.10.25.1411.534eb14.P。这只证明该历史记录有此包，不是本次1.2.1 SystemUI原件。另一个361字节的11-10 SR短日志只有Unity帧统计，不能代替本次连接/点击证据。最小缺证仍是匹配厂商SystemUI原件及版本、当时实际配置/引用、点击前后短日志与同期照片。
