# 原包静态功能与组件基线

- 用途：供用户决定“全新适配”的范围。本报告是**原包静态观察**，不是新功能规格、旧版功能对照、实现完成报告或实车验收报告。
- 工作根：E:/muwindown/s-hunter-fresh-20261207。
- 唯一交件：docs/original-package-inventory.md。
- 观察时间：2026-12-07（Asia/Shanghai）；下列证据文件集中计算 SHA-256 的时间为 2026-12-07T20:13:14+08:00。
- 证据引用：文中 [Sxx] 对应第 9 节的相对路径和 SHA pin；行号是解包文件的**物理行号（从 1 开始）**，不是 smali 的 .line 调试源行号。

## 1. 范围和证据等级

本轮读取了新根的 input/ 冻结原 APK/ZIP、reference/input-freeze.json、reference/decode-freeze.json、reference/decode-exit.json，以及 reference/decoded 中的 Manifest、apktool.yml、选定宿主 smali/资源/配置。两份 reference/l-experience 文档仅采用一般工程流程与证据边界；没有将其中的功能、代码、接口、车型、版本或身份用作本轮需求。另读取新根及其父目录的 AGENTS.md、新根 ALLOWED-INPUTS、EXCLUDED-LEGACY、RESET-SCOPE，目的仅为遵守工作边界。

未打开、递归扫描或复用旧猎装源码、日志、候选、功能报告、旧 target/metadata/out、旧 .work/s-sr 或旧接续正文；没有访问 L 工程源码或身份材料。本轮也没有读取新根 target/decoded、metadata、out 或 .work 日志。根目录的浅层名称枚举不代表审查了这些目录内容。

所有产品结论均落在以下两级：

- **声明/打包存在**：Manifest、资源、库或配置存在。
- **代码路径存在**：已在原包 smali 中看到相应调用、注册、回调或分支。

本轮没有动态执行，不能把上述证据升级为“当前车机已授予权限”“外部服务已连接”“视觉已呈现”“车型支持已成立”或“功能稳定生效”。未对全树每个方法、Unity 原生逻辑或全部资源变体做穷尽审计；表内的未验证项不能反向解释为功能不存在。

## 2. 输入完整性与包身份

### 2.1 原始容器和 APK

| 项目 | 当前读取值 |
|---|---|
| 原 APK | input/com.hozonauto.multiwindow-3.08.26.1810.f333e2a.P-30826.apk |
| APK 字节数 | 191450509 |
| APK SHA-256 | b082f987a9004ec30de6f96af04e8b912612f507540b63fe3ea4d710da96a02e |
| 原 ZIP | input/com.hozonauto.multiwindow-3.08.26.1810.f333e2a.P-30826.zip |
| ZIP 字节数 | 191486311 |
| ZIP SHA-256 | 1dadb59ddad78d3d0a91914bfc1f115260a5b6f605937d54aef7d1fbed0060ef |
| ZIP 成员 | 恰好一个，名称与上述 APK 文件名一致 |
| ZIP 内 APK 比对 | 成员字节数 191450509，流式 SHA-256 与原 APK 完全相同 |
| 与解包冻结比对 | 当前 APK SHA 与 decode-freeze.json 的 apkSha256 完全相同 [S02] |

原 ZIP 仅以 Python zipfile 读取并计算成员摘要，没有再次解压到磁盘。APK 的三个 DEX 条目为 classes.dex（6846492 bytes）、classes2.dex（2000480 bytes）、classes3.dex（5906972 bytes）。这些是容器静态条目，不是本轮生成物。

### 2.2 应用身份

| 项目 | 静态值 | 证据 |
|---|---|---|
| 包名 | com.hozonauto.multiwindow | [S06] L2 |
| 应用名称资源 | 默认 values 的 app_name = MultiWindow | [S08] L366；不是所有 locale 的显示保证 |
| versionCode | 30826 | [S07] L12 |
| versionName | 3.08.26.1810.f333e2a.P | [S07] L13 |
| minSdk / targetSdk | 28 / 30 | [S07] L6–8 |
| compile/platform SDK | 30；Manifest 中平台名称为 11 | [S06] L2；不等于已验证当前车机系统版本 |
| sharedUserId 声明 | android.uid.system | [S06] L2；不是对签名或实际 UID 的验证 |
| Application | com.hozonauto.multiwindow.App | [S06] L59 |
| 图标 / 主题 | @mipmap/adas_fault_icon / @style/SplashTheme | [S06] L59 |
| 厂商库依赖声明 | com.hozonauto.cdcs.swc.navi；未显式写 required | [S06] L60 |

Application 原样声明 persistent=true、directBootAware=true、defaultToDeviceProtectedStorage=true、allowBackup=true、extractNativeLibs=false、isGame=true、supportsRtl=true，并指定 androidx.core.app.CoreComponentFactory。[S06] L59 还含 application 级 launchMode=singleInstance；这里只记录原始属性，不据此推导平台行为。可确认的是 MainActivity 自己也显式声明 singleInstance。

**签名/安装身份边界：**本轮未读取签名日志、未运行签名或证书验证工具，没有取得或确认签名证书指纹、私钥归属、可覆盖安装关系、系统共享 UID 资格或升级链。APK SHA pin 不替代签名证书核验；后续身份策略须另行明确。本轮未生成、读取或复用作者凭据、keystore、enhancementId 或产品 metadata。

## 3. Manifest 组件和主要入口

Manifest 共声明 **3 个 Activity、2 个 Service、3 个 Provider**；无 activity-alias、无 Manifest 静态 receiver。[S06] L61–88。下表“未显式写”不自动补成 true 或 false，也不等于已验证可从外部启动。

| 类型 | 完整组件名 | 入口、属性和边界 |
|---|---|---|
| Activity | com.hozonauto.multiwindow.MainActivity | MAIN + LAUNCHER；singleInstance；SplashTheme；处理 orientation、screenSize、uiMode、fontScale 等配置变化。exported/enabled/process/permission 未显式写。[S06] L61–66 |
| Service | com.hozonauto.multiwindow.ListenDiedService | enabled=true、exported=true；无 intent-filter，未显式设置 permission/process。[S06] L67。onBind 返回普通 Binder；onCreate 组装显式 MainActivity Intent 并尝试 startActivity，有异常捕获。[S18] L29–87。不能仅凭类名断言完整保活方案。 |
| Service | com.hozonauto.multiwindow.service.MultiWindowService | enabled=true、exported=true；action=com.hozonauto.multiwindow.action.multiwindow，category=DEFAULT；未显式设置 permission/process。[S06] L68–73。onBind 返回 MultiWindowInterface.Stub 的实现。[S19] L11–38、[S20] L2 |
| Activity | com.hozonauto.netahome.dockcard.test.DockCardTestActivity | 测试命名组件静态存在，无 intent-filter；exported/enabled/process/permission 未显式写。[S06] L75。未验证其可用性或是否属于正式用户入口。 |
| Activity | com.unity3d.player.UnityPlayerActivity | singleTask、portrait、resizeableActivity=false、hardwareAccelerated=false、UnityThemeSelector；unityplayer.UnityActivity=true；无 intent-filter，exported/enabled/process/permission 未显式写。[S06] L76–78 |
| Provider | com.hozonauto.maplibs.navi.NavContentProvider | authority=com.hozonauto.multiwindow.NavContentProvider；multiprocess=true；exported/enabled/process/readPermission/writePermission 未显式写。[S06] L83。实现在 onCreate 条件调用 NavServiceManager.init；常规 CRUD 返回空/0，不据此声称提供了导航数据查询 API。[S21] L18–200 |
| Provider | androidx.lifecycle.ProcessLifecycleOwnerInitializer | authority=com.hozonauto.multiwindow.lifecycle-process；exported=false、multiprocess=true。[S06] L85 |
| Provider | com.sensorsdata.analytics.android.sdk.data.SensorsDataContentProvider | authority=com.hozonauto.multiwindow.SensorsDataContentProvider；enabled=true、exported=false。[S06] L86 |

其他声明：DockCardConfiguration=ConfigModule；Unity splash-mode=0、splash-enable=true、allow-resizable-window=false；Google Play services 版本资源引用；SensorsData 版本声明 6.0.2-tv 和主进程名称。[S06] L74、79–88。这些仅证明相关 SDK/配置的静态集成，不证明网络或统计行为已实际发生。

### 3.1 动态入口：不能把“0 个静态 receiver”写成“没有广播”

原包 MainActivity 中可看到以下注册/观察路径：[S17]

- registerPrimaryShowingReceiver 实际注册 Settings.Global 的 primaryShowing ContentObserver，而不是 Manifest receiver（L1369–1389）。
- android.action.screen.split 的动态 receiver，并加入 SplitUtil 分屏状态监听（L1392–1428）。
- TBox/账号激活变化相关动态广播（L2850–2872）。
- android.intent.action.USER_UNLOCKED 的动态广播，用于用户解锁后添加 Widget（L2890–2939）。
- com.hozonauto.hideMUltiwindow 的动态广播（保留原包大小写，L2994–3006）。
- ThemeConstraintLayout 另动态注册 com.hozonauto.thememanager.ACTION_HOZON_THEME_CHANGED（[S29] L676–698）。

此处仅列已核对的入口，不是全部动态广播、ContentObserver 或 Binder 调用面清单；本轮没有发送任何广播或调用车机接口。

## 4. 原包可确认的现有能力

下表用于说明原包已有基础，**不是本轮已选定的新适配清单**。“已有”指静态声明或实现路径已存在。

| 区域 | 能从原包确认的事实与证据 | 尚不能确认 |
|---|---|---|
| 初始化与车服务接入 | App.onCreate 调用 CarConfig.init、WidgetLibManager.setProjectName、TrackingSendTask.init、CarServiceConnection.connect 并添加监听。[S14] L87–193。连接成功回调进入延迟注册，后续调用 leftCardCarInfoManagerRegisterListener / mapInfoManagerRegisterListener。[S15] L84–99、[S16] L32–56。 | 外部 CarService 是否存在、是否连接成功，当前配置、信号值和厂商权限。 |
| 多窗口卡片与分屏拖动 | 主布局含 SR 容器、DockCard 区、卡片滚动区和拖动手柄。[S09] L4–60。MainActivity 绑定外部 com.hozonauto.splitscreenmanager.SplitScreenManagerService，并在 splitDragStart / splitDragging / splitDragEnd 中有非空检查后转调 ISplitScreenService。[S17] L452–500、4414–4555。另有 refreshCard40 / switchPos 等尺寸或位置事件处理方法。 | 外部服务是否已安装并兼容、实际卡片尺寸/拖动手感/系统窗口策略。不能由一个默认 layout 推定所有分辨率表现。 |
| Unity / SR 嵌入及通信桥 | MainActivity.initUnity 注册 SR 回调、Unity 消息监听，并调用 UnityViewHelper.init。[S17] L1173–1215、2660。MultiWindowService 的 Stub 实现 mapSendMsgToUnity、vcSendMsgToUnity、sendMsgToUnity、registerMultiWindowInterface，分别转数据管理器或后台任务/注册回调。[S20] L29–211。 | 原生 Unity 画面的内容与性能、消息字段的完整语义、所有场景是否可运行。本轮没有逆向或运行 IL2CPP。 |
| ADAS 状态与告警分发 | MainActivity 初始化 IntelligenceDrivingManager，并把 AdasViewManager 根视图挂入 UI。[S17] L2663–2676。IntelligenceDrivingManager.init 添加车服务和导航连接监听。[S23] L1675–1705。DrivingStatusHelper 存在 ACC / CCS / NNP / Pilot 状态获取/更新、故障/校准更新、监听列表回调与告警分发路径；已核对注册初始回调、callBackAllIconsStates / callBackState、notifyDrivingStatus 及部分状态更新。[S22] L59–196、214–247、256–310、456–840。 | 具体车型信号映射/枚举值、状态首次到达时序、所有图标是否可见及何时显示；不据此认定具备任何新增“全时显示”或改名效果。 |
| 导航与 TBT 卡片 | NavContentProvider.onCreate 条件初始化 NavServiceManager；常规 CRUD 是空/0 返回。[S21] L70–200。主布局与 onCreate 明确包含 SplitGuidanceTbtFloatingView 的初始化及大小卡相关调用，故障卡还注册了导航浮卡显示变化监听。[S09] L23–25、41–43；[S17] L2647–2654、1075–1086。 | 导航服务、外部库是否匹配，路线/提示内容的实际数据与可见性；不能把 Provider 声明当成可用 CRUD 接口。 |
| 媒体卡片、换源、进度与歌词 UI | 主 Activity 在车型分支中创建 DockCardMediaHolder。[S17] L2943–2976。该 Holder 的源选择回调调用 MediaManager.setCurrentMode / pauseAndPlaySource / updateMediaView，[S25] L1991–2062；另有更新播放状态、媒体视图和进度的方法（L1760、3424、3942）。updateLyric 已存在：读取当前源媒体信息、处理空数据及索引分支，并调用 CardMediaInfo.setLyricList / MediaInfoView.setLyric。[S25] L3337–3421。 | 音源完整兼容范围、歌词获取来源和实时同步效果、换源后的实际行为；有歌词更新路径不等于所有音源都能提供歌词，也不是本轮新增的歌词功能。 |
| 外部 AppWidget 挂载 | MainActivity.addWidget 调用 DockCardHelper.init / addWidget。[S17] L412–449。DockCardHelper 枚举已安装 providers、分配 ID、bindAppWidgetIdIfAllowed、createView；含 RearFogLampWidgetProvider、RaceWidgetProvider、CompassWidgetProvider 的条件匹配。[S24] L160–513。 | 当前车机对应 provider 是否安装、授权绑定是否成功、是否显示。指南针/赛车等不是在本 APK 内独立实现完备功能的证明。 |
| 车控快捷入口 | include_bottom_icon 含车锁、尾门、后视相关、油箱、座椅、行人提示音等原始 id/图标；座椅在该布局初始为 gone。[S10] L4–9。WidgetButtonManager.init 初始化绑定，并含车型/动力类型及非空检查；点击方法中可见车门/尾门/座椅相关 setCarHalType 调用、后视设置页跳转和行人提示音相关分支。[S26] L1040–1508。openBehindCamera 具体是启动设置 MainActivity 并传入 typepage=behindCamera（L885–927），不能描述为直接开启全景/后视硬件。 | 每个图标是否显示、命令是否获准或执行成功，具体车型能力及安全状态门槛；图标/方法名不足以证明每个按钮都实现了独立完整车控。 |
| APA/全景外部入口 | MainActivity 有入口点击监听和 PanoramicServiceManager 绑定检查，已绑定路径调用 IAidlInterface.openAppExtra，未绑定则请求绑定。[S17] L380–409、812–934。onCreate 按 isOrin 结果控制入口隐藏（L3107–3128）。 | 是否有兼容的外部全景/泊车服务、实际模式与车辆执行效果；本 APK 不是由此就具备独立泊车算法。 |
| 车辆状态/故障提示卡 | 主布局有 RightFaultView、忽略按钮及故障大小卡容器。[S09] L13–22、44。App 和 MainActivity 按 isFaultEnable 分支初始化；MainActivity 连接故障回调与导航卡显示联动。[S14] L182–193、[S17] L937–1104。DockCardCarInfoManager.create 请求刷新，clickIgnoreBtn 进入既有忽略消息处理。[S27] L104–185。 | 告警内容完整覆盖范围、刷新周期、实际优先级与遮挡关系；没有更改任何告警或忽略策略。 |
| 主题及车型条件化 UI | 默认布局使用 ThemeConstraintLayout，[S09] L2；该类注册主题变化广播，[S29] L676–698。CarConfig 中有 EP32 / EP36 / EP40 / EP41、并行出风口、SR/故障/大卡/全屏等判断方法；App 与 MainActivity 中确有这些判断的调用。[S30] L672–1069、[S14] L101–119、261–310；[S17] L2617、2943、3016 等。 | 代号与用户本车的实际对应、属性值以及分支结果；不得根据资源名称、L 经验或旧猎装历史推定当前车型应选哪条分支。 |
| 原厂激活状态与调试路径 | MainActivity 中有 checkActive / isActive 方法，onCreate 调用 checkActive 并注册相关变化广播。[S17] L503–691、1218–1235、2850–2872、2979–2982。initSrEnvDebugUtil 先检查 isEnvLogEnable 再初始化视图/注册监听。[S17] L1107–1170、2991。App.initCommon 中原样调用原厂 LogUtils.init。[S14] L61–84。 | 实际激活状态、账号流程、调试是否开启、日志落盘位置/内容/可读性及保留策略；本轮没有读取运行日志，也不改变原厂激活逻辑。 |

### 4.1 配置文件只证明“预置了入口/资源”

- assets/defaultcardlist.json 仅有一项“本地多媒体”，type=0，resName=bg_launcher_music_default。[S11] 全文。不能据此断定完整运行时卡片列表只有一项。
- dock_ep32.json 预置 home、system、appList、voice、hvac、360°全景影像、自动泊车；dock_ep36.json 预置 home、system、appList、360°全景影像、火山车娱、腾讯视频。[S12]、[S13] 全文。它们是 APK 自带配置，不是本轮选定的车型或新增功能，也不证明外部应用已安装/可启动。

## 5. 权限、资源和依赖基线

### 5.1 权限声明的边界

Manifest 共 48 条 uses-permission。重点包括系统窗口/状态栏/任务与跨用户（SYSTEM_ALERT_WINDOW、INTERNAL_SYSTEM_WINDOW、STATUS_BAR_SERVICE、STATUS_BAR、EXPAND_STATUS_BAR、REORDER_TASKS、INJECT_EVENTS、INTERACT_ACROSS_USERS 等）、设置/日志/存储（WRITE_SECURE_SETTINGS、WRITE_SETTINGS、READ_LOGS、PACKAGE_USAGE_STATS、读写外部存储等）、网络/Wi-Fi/蓝牙，以及电话/短信/联系人/相机/录音权限。[S06] L4–53。这里只列代表项；完整枚举以 pin 固定的 Manifest 为准。

厂商/车辆相关声明包括 android.car.permission.CAR_VENDOR_EXTENSION、CONTROL_CAR_CLIMATE、CAR_EXTERIOR_ENVIRONMENT，以及 com.hozonauto.panoramic.permission.REMOTE_CONTROL。另有 protected-broadcast android.car.intent.action.TOGGLE_HVAC_CONTROLS。[S06] L3–4、33、43、46、50。

自定义 permission 声明共 3 条，其中 com.hozon.launcher.control 的 normal 声明重复出现两次；另一个为 REMOTE_CONTROL、normal。[S06] L3、52、54。这是原样观察，本轮未修复。权限请求不能单独证明有对应电话/短信/空调等完整功能，也不能证明设备已授予权限。

GLES 声明为 0x00030000；touchscreen、multitouch、multitouch.distinct 均 required=false。[S06] L55–58。没有据此验证任何车机兼容性。

### 5.2 解包结构观察

本轮两种只读枚举（rg --files --hidden 与 Python pathlib）得到一致的文件总数 **15406**。分组如下；这是读取时的文件名计数，不是对全树的逐文件摘要/与 APK 的逐项重建证明。

| 一级位置 | 文件数 |
|---|---:|
| AndroidManifest.xml / apktool.yml | 各 1 |
| smali | 5387 |
| smali_classes2 | 762 |
| smali_classes3 | 5391 |
| res | 3440 |
| assets | 239 |
| lib | 9 |
| original | 4 |
| unknown | 172 |

三棵 smali 合计 11540 个文件；包含宿主与第三方依赖，不能把文件数当作宿主功能数。原 APK pin 和解包名录中可见的 9 个库全部位于 lib/arm64-v8a：libffavc.so、libil2cpp.so、libmain.so、libunity.so、libRSSupport.so、librsjni_androidx.so、librsjni.so、libpag.so、libmmkv.so。可观察到 Unity/IL2CPP、PAG、MMKV 等打包依赖的命名证据，未审查 ELF 实现或 ABI 的运行效果。

assets 同时存在 Unity 数据、车辆外观/场景资源与不同代号的导航告警/DOCK 配置文件名。仅做名称枚举；没有把资源代号解释为用户车型，不对未读二进制资源的画面或算法作保证。

## 6. 需要用户明确的新适配需求

以下问题尚无新规格答案。每项均由本次原包可见区域或交付前置条件提出；**没有从旧猎装报告、旧候选或 L 功能清单恢复默认目标**。本轮不代用户勾选，也不实现。

| 决策项 | 需要明确的内容 |
|---|---|
| 目标设备与固件 | 本次实际车型/车机固件、显示分辨率与密度、主副屏范围；原包是否就是待适配设备上的基准版本。EP 代号不能代替设备事实。 |
| 首批范围与优先级 | 以多窗口布局、SR/ADAS、导航浮卡、媒体卡、外部 Widget、车控入口、主题等原包区域为讨论单位，逐项说明“保持原样 / 调整什么 / 新增什么”，给出首批必需项与可延后项；不存在默认的“全部沿用旧版”范围。 |
| 可见效果和交互 | 期望的布局/文案/图标/大小卡行为，显示和隐藏条件、优先级、点击/拖动响应、与原厂入口的关系；最好提供当前截图和目标示意，不能只用“跟某旧版一样”。 |
| 生命周期和异常行为 | 启动、解锁、前后台/全屏/分屏切换、换源、主题切换、服务重连时应呈现什么；输入缺失、过期或服务不可用时应如何回退。 |
| 数据来源与原厂逻辑边界 | 需要读取/展示哪些数据、数据从哪来、更新频率/状态含义；是否涉及车辆命令或告警策略变化，必须具体说明，不能从 permission 或类名推导授权。 |
| 安装与升级身份 | 后续覆盖安装还是独立身份、系统共享 UID/权限依赖如何满足、由谁提供并核准签名/作者身份。先明确策略并核验影响，再单独处理凭据和 metadata；本轮不生成、不借用。 |
| 设置、可恢复性与诊断 | 哪些调整需要开关/默认值/恢复原厂路径；需要记录什么、是否允许落盘及保留范围。原厂调试路径存在不代表已满足新诊断需求。 |
| 验收与后续操作授权 | 每项的成功/失败判据和回归场景，静态检查/构建验证/动态可见效果应分级记录；后续构建、签名、ADB、安装、车辆操作分别按届时明确授权与冻结输入推进，本报告不构成这些操作的执行记录。 |

## 7. 不确定项与本轮未验证边界

1. reference/decoded 的来源依赖已冻结的解包配方及退出收据；本轮没有重新解包、没有把所有 smali 还原成 DEX 逐项与 APK 做等价对照，也没有对 15406 个文件生成全树内容 pin。第 9 节仅对实际引用的证据文件逐一固定 SHA。
2. input-freeze.json 的部分 status/allowedInputs 文本仍保留早期“not created / no decode”描述；已有后续 decode-freeze.json 和 decode-exit.json 记录成功解包。报告采用明确的后续解包路径/childExit，不据早期文本否认目录存在，也不据此断言 target 副本已验证。[S01]–[S03]。
3. 签名证书、Android 平台签名关系、覆盖升级能力、实际 UID 与权限获授均未验证；未读取 .work/original-signature.txt 或 original-badging.txt。
4. 组件 exported/enabled 等缺省值未自动改写为显式值；没有进行组件外部可达性或安全测试。静态 receiver=0 不排除动态注册。
5. 外部 splitscreenmanager、导航库/服务、全景/泊车服务、Widget provider、媒体音源是否安装、版本是否兼容均未知；配置条目不代表依赖已就绪。
6. Unity/IL2CPP/原生库未反编译或执行；代码分支和资源存在不证明当前车型会进入该分支。没有用 L 文档映射猎装信号或复制接口。
7. 没有实车截图、动态日志或车辆数据证据，不能评价真实首帧、持续刷新、卡片遮挡、故障优先级、歌词同步、重启恢复、性能或稳定性。
8. 工作期间新根规则文档由主线更新过；已定点读回最新边界，仍保持本轮只读原包、仅写本报告的范围。未读 target/metadata/输出收据，因此不替其他并行工作的完成情况作证明。

## 8. 使用的流程经验、工具与退出码

### 8.1 两份 L 文档的使用限制

只取一般方法：原包 reference 保持只读、维护副本与基线分离；smali 按方法/插入路径审查而非只看类名；修改后注意寄存器/字段一致性；声明、静态链路、构建通过与实车视觉/稳定性证据分级；任何绕过既有逻辑的后续方案要考虑恢复、竞争和诊断成本。[S04] §2.1–2.2、§2.8 的证据口径、§4.1；[S05] §4.4、§六。

本轮没有复制文档中的代码、实现类、厂商信号映射、特定功能、版本、增强身份或命名策略。文档中的工具/构建/签名/ADB 示例未执行，也没有从文档引用的其他路径继续下钻。

### 8.2 本轮实际工具

| 工具/只读操作 | 版本或入口 | 实际结果 |
|---|---|---|
| PowerShell：Get-Content、Get-ChildItem、Get-FileHash SHA256、Select-String、XML XPath | PowerShell 7.7.0；本会话 exec_command 的 PowerShell 宿主 | 已完成的读取/枚举/哈希命令 wrapper exit_code 均为 0 |
| rg：定点文件名枚举、方法和字符串检索 | ripgrep 15.2.0；C:/Program Files/WindowsApps/OpenAI.Codex_26.1201.5006.0_x64__2p2nqsd0c76g0/app/resources/rg.exe | 已采用的文件枚举/检索 rg exit=0；版本读取成功；长输出按下项处理 |
| Python：pathlib/re/hashlib/zipfile/json，stdin 脚本，不导入产品代码 | Python 3.11.9；调用 C:/Users/W/scoop/shims/python3.exe；实际 sys.executable=C:/Users/W/scoop/apps/python/current/python.exe | APK/ZIP/成员流式哈希、证据文件 SHA、代码片段/名录检查 child exit=0；wrapper exit_code=0；中文 JSON 输出后改 ensure_ascii / -X utf8 并复核 |
| 只读 Manifest 子任务 | 同一授权内，仅 AndroidManifest.xml 与 apktool.yml | 3 次 PowerShell 命令 exit_code=0；返回 8 个组件与权限枚举，由主报告整合；未写文件 |

语义/输出纠偏：首次用 PowerShell XML 的 .Name 适配属性筛选组件出现空结果，已弃用该结果，改用 SelectNodes('activity|activity-alias|service|receiver|provider') 和 LocalName 核对。一次宿主名录过滤也返回空，未作为“无宿主代码”的证据，已改 Python 路径判断核实。全树名录和较长 smali 输出曾超过工具显示上限，已收窄到具体文件/方法读回；不以被截断输出声称穷尽审查。以上不是解包或构建失败，未触发任何自动重跑构建。

实际命令类别（具体参数均为上述新根内的已允许路径）：

- Get-Content -LiteralPath <冻结/边界/选定证据文件>；Get-FileHash -LiteralPath <文件> -Algorithm SHA256。
- rg --files --hidden <reference/decoded>；rg --files <reference/decoded> -g <指定组件文件名>；rg -n <方法或资源模式> <指定文件>。
- stdin Python 使用 ZipFile.infolist / ZipFile.open 和 hashlib.file_digest 读取原 ZIP/APK；使用 read_text/read_bytes、pathlib 进行指定来源行号提取、计数和 pin。没有磁盘解压，没有执行 APK/smali/原生库。

### 8.3 既有解包收据：只引用，不重跑

reference/decode-freeze.json [S02] 记录 Java openjdk 17.0.18（C:/Program Files/Microsoft/jdk-17.0.18.8-hotspot/bin/java.exe）、apktool 2.12.1（新根 .tools/apktool_2.12.1.jar），apktool pin 为 66cf4524a4a45a7f56567d08b2c9b6ec237bcdd78cee69fd4a59c8a0243aeafa。冻结配方为 java -jar <该 jar> d <新根原 APK> -o <reference/decoded> -p <新根 .work/framework>，probeExit=0。

reference/decode-exit.json [S03] 记录原解包从 2026-12-07T19:51:39.5389310+08:00 到 19:52:38.1767741+08:00，**childExit=0**。其中记录的原始 stdout/stderr 路径分别是新根 .work/reference-decode.stdout.raw.log、.work/reference-decode.stderr.raw.log；本轮未打开它们。不能将既有收据当成本轮再次执行或本轮重新核验工具二进制的记录。input-freeze 中的 aapt/apksigner 旧退出字段也未在本轮重跑。

本轮唯一预期写入是本报告；没有另建原始日志、脚本、metadata、凭据或临时文件，没有构建/签名/ADB/安装/车辆操作，没有获取构建锁或留下子构建进程。原始工具返回保存在本会话回执中；报告最终写入、独立读回和交件 SHA/退出码由交件回执确认，不在文件内部自证其自身 SHA。

## 9. 来源文件 SHA pins

所有路径相对 E:/muwindown/s-hunter-fresh-20261207；SHA-256 为对当前文件字节计算的十六进制摘要，不是路径摘要。APK/ZIP pin 见 §2.1。下面列出全部被引用的产品证据与经验文档；不是全树 manifest，也不赋予以后读取任何旧工程的许可。

| ID | 路径 | bytes | SHA-256 |
|---|---|---:|---|
| S01 | `reference/input-freeze.json` | 2011 | `ccd75161843aea08dc8558505bb4797d673984603722f3a7a4d7dc7095cf13f1` |
| S02 | `reference/decode-freeze.json` | 1815 | `874809aac926dae578c0758a4eddda3f4d509c924a0b94ca405413484f707115` |
| S03 | `reference/decode-exit.json` | 847 | `c0411be5ba3219f4b91f661ed232b4e16f4a3eb7a218368009a84dd7c7a9328d` |
| S04 | `reference/l-experience/增强工程经验.md` | 36758 | `b43bc7f65ff3f50b1c4fee301f3be2cbc9b8fa90f28be25fe8f18e5cd0721fdd` |
| S05 | `reference/l-experience/界面与日志经验.md` | 26582 | `c6f645c7639e9d781e54b581fa3e107032beefb3cac161e236186bfd525ef613` |
| S06 | `reference/decoded/AndroidManifest.xml` | 8412 | `ee4c961715e90367dab9e90118ca3957c0ab7bee87a0816cab611e91db61c9a2` |
| S07 | `reference/decoded/apktool.yml` | 1380 | `a3c8244959970d5d62ae2b3a5a59094869a971eae76ee73982fd575dec7a0868` |
| S08 | `reference/decoded/res/values/strings.xml` | 64009 | `b6402ae87b5133645ef91dd3393ea3f0d5bd443e126e464c35e741b3f39454d0` |
| S09 | `reference/decoded/res/layout/activity_main.xml` | 12422 | `2e81272100f2ca046f9ccf6beba2d8b8b31f7f860ca3da7060b04f732ee13396` |
| S10 | `reference/decoded/res/layout/include_bottom_icon.xml` | 2535 | `5c56291539dc531784e5bb168d2315f29497239f588d7e869b0811647a1ef4f1` |
| S11 | `reference/decoded/assets/defaultcardlist.json` | 121 | `6ccc53ab7f2b972db14ae7413cbab1437c6c220f5026bcb42e57ee1894ef1b7b` |
| S12 | `reference/decoded/assets/dock_ep32.json` | 1203 | `758d97bb242dfcc18fc342b52632620a94721686b40268e0bc4e8eda4455246f` |
| S13 | `reference/decoded/assets/dock_ep36.json` | 1181 | `3f03a0bdd03e9065503ab9a3210136e0dcb678263182b846be177ae08a6c9897` |
| S14 | `reference/decoded/smali_classes2/com/hozonauto/multiwindow/App.smali` | 11292 | `09d48489d7b410e0e948214bfb95f63b056ee69767fe166d134c0e049373392f` |
| S15 | `reference/decoded/smali_classes2/com/hozonauto/multiwindow/App$1.smali` | 2898 | `a39b08fa7fb1ad3e07fff8e460839cd1fec9ce48ccae38e70dcd65e991061d52` |
| S16 | `reference/decoded/smali_classes2/com/hozonauto/multiwindow/App$2.smali` | 1586 | `70a7361f9025261952b928998e1aa7539c89b9a7452597d332b3c6ba65c27c6c` |
| S17 | `reference/decoded/smali_classes2/com/hozonauto/multiwindow/MainActivity.smali` | 148501 | `adbf03ec6b565d72a0461683301e10708b04eb1adfd883732720b963243e36fe` |
| S18 | `reference/decoded/smali_classes2/com/hozonauto/multiwindow/ListenDiedService.smali` | 2254 | `6d0efe2e9f24f7dbecc895a76c4729c9f254ec51eebdbebd81ba207921c60582` |
| S19 | `reference/decoded/smali_classes2/com/hozonauto/multiwindow/service/MultiWindowService.smali` | 1542 | `c9367e8112a46ccf89e0b335b3c47a72bc86df779f31e0383a7f2c379d018455` |
| S20 | `reference/decoded/smali_classes2/com/hozonauto/multiwindow/service/MultiWindowService$1.smali` | 7335 | `1797e6c4819ee418e637c08015d12d301eda4fb19eed84f0ed083e35fe3076f6` |
| S21 | `reference/decoded/smali_classes2/com/hozonauto/maplibs/navi/NavContentProvider.smali` | 5547 | `5baf7ef2e7fee73e07c5d05bb1fc1d8d2afbafbe29fd40fbe034ea6b72e16595` |
| S22 | `reference/decoded/smali/com/hozonauto/adas/DrivingStatusHelper.smali` | 21942 | `848921696123e40e751c4ae07948291b8c0f712e9d1ee4e0b5589e3a0bf4cbb2` |
| S23 | `reference/decoded/smali/com/hozonauto/adas/IntelligenceDrivingManager.smali` | 65004 | `e322ef977d0dd083797e35ad3f74e7c23def32b78d5ef613dec061c3259c7af2` |
| S24 | `reference/decoded/smali_classes2/com/hozonauto/netahome/dockcard/DockCardHelper.smali` | 22953 | `cedb5ad02a3314c4a3e8700db4fa7a9ac53327fb32122ddb06ac8f7aa7bca0b8` |
| S25 | `reference/decoded/smali_classes2/com/hozonauto/netahome/dockcard/media/DockCardMediaHolder.smali` | 172950 | `ded30c09b8ac690c6bb939671b08e908be235bd2128ef7dca96efffd36c93bb7` |
| S26 | `reference/decoded/smali_classes2/com/hozonauto/multiwindow/manager/WidgetButtonManager.smali` | 49436 | `d90067152effec87c951b630a7a8ccd9781652b1fbf6e10f40e69c66006dd95b` |
| S27 | `reference/decoded/smali_classes2/com/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoManager.smali` | 12362 | `3b7da5f814591e181780a8bd9bd30d3ba602bd19bde99e83d1cc7ae3f0032d2a` |
| S28 | `reference/decoded/smali_classes2/com/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoController.smali` | 7160 | `3a76dc2f7b884e81f9885b99f35d33090a24c3e3d12777cd873bd47fc1ea4d54` |
| S29 | `reference/decoded/smali_classes2/com/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout.smali` | 69415 | `3e4503dfac0d3cc072f61ddd80195c187b4cf01b8320680343fe4d437a1fb3e1` |
| S30 | `reference/decoded/smali_classes2/com/hozonauto/commonbase/utils/CarConfig.smali` | 26026 | `e9e5bd962bb66da8408944a6576cce5e5de053fc8c9504f65faf5dc31c72e2bf` |

以下是收尾时定点读回的边界文档 pin，仅用于说明授权/隔离规则，不作为产品功能来源；其并行更新不改变本轮“只读原包、只写本报告”的限制。

| 边界文档 | SHA-256 |
|---|---|
| `AGENTS.md` | `a92a4e6b3ba8fdc431fff968550e5dc47d0d08a61894ebd9ef2cfbb8d838f046` |
| `reference/ALLOWED-INPUTS.md` | `e56b50231c5b8ab89376dea4528d7685a434896bb1d4c039fde2a1fb456a3fed` |
| `reference/EXCLUDED-LEGACY.md` | `1fdfd11809324e66a672c982974edaad2b9f857f814efac77674ccba3a49eda6` |
| `docs/RESET-SCOPE.md` | `f8a31cd79caf2d5109a22c6c9262f3eac8d9f8731320fdae0899e52152b4d8a6` |
