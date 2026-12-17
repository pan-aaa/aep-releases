# 普通 S 与 S 猎装的原厂桌面差在哪，增强怎么移到 EP40

## 给车主的结论

**普通 S 值得用现有猎装工程做适配。建议保留 EP40 自己的桌面和车模，把需要的增强逐项接回来。现有猎装 APK、AEP 和 SR 专版都不建议直接装到 EP40。** 三个版本用的都是猎装 30826 底包，驻车导入及启动只在猎装套餐一有实车记录。

**这两份原厂桌面最明确的画面变化在跟车距离提示、底部警示配色和音乐进度时间。** 两包分屏、导航、车辆状态、音乐选源和歌词都有相近的基础。未确认有猎装独占的桌面功能，也没有找到一个补上开关就能解锁的隐藏功能。不同固件、车型配置和外部服务，仍可能让实际画面相差很大。

**优先看三个场景。** 第一，导航缩到分屏时能不能同时看下一路口、车道和剩余行程。第二，音乐卡能不能直接选源、显示播放器已提供的歌词，切回蓝牙后有没有旧内容。第三，能不能在不挡告警的情况下看到四轮胎压、胎温和座位状态。三者原厂都有具体控件和数据接口。若已可用，沿用原入口即可。若有数据却找不到入口，优先补这三处。指南针小组件次之，轨迹色带留待 EP40 有效数据和画面互相印证。

## 一、原件与真实差异

仅比较[工单指定的两份 APK](tickets/01-ep40-reuse.md)，包名均为 `com.hozonauto.multiwindow`。下文路径从 APK 内部根目录起算，布局名省略 `res/layout/` 和 `.xml`。`fresh` 指工作区的 `s-hunter-fresh-20261207`。证据分为本轮直接读取、已有工程记录、待车验三种。建议的退出行为是后续验收条件，没有实测的原厂行为明确保留未知。

| 样本 | 实测 APK 版本与大小 | 实测 SHA-256 | 来源和适用边界 |
| --- | --- | --- | --- |
| 普通 S EP40 | `3.08.16.1340.3421671.P` / `30816`，191,450,397 字节 | `07d5cb9b6d9f6bdb6369b449f941a2f14261d54f138b9036a64624008ee95386` | [历史映射](../ep32-multiwindow-migration/research/01-apk-baseline.md#L19)记载用户确认。原件从工作区根归位到 [application-3.08.16](../../HozonMultiWindow-app-enhance/input/README.md#L18)。未得到原提取车的固件号和目标车当前 APK 摘要。 |
| S 猎装 EP41 | `3.08.26.1810.f333e2a.P` / `30826`，191,450,509 字节 | `b082f987a9004ec30de6f96af04e8b912612f507540b63fe3ea4d710da96a02e` | [fresh 原件 ZIP 内唯一成员](../../s-hunter-fresh-20261207/docs/original-package-inventory.md#L28)与此 APK 摘要相同。[车 4 原厂核对](../../s-hunter-fresh-20261207/docs/builds/261214-01/device-validation-ep41-20261214.md#L3)也匹配这份 APK。未据此认定车 4 是最初提取车。 |

两份摘要均命中工单。Android 应用版本和整车固件号要分开看。两份样本同时变了车型和应用版本，无法单独归因。EP32 的旧报告只用于追溯 EP40 样本归属，以下 EP41 差异全部来自实际 30826 原件。

### 哪些变化可能看得见

| 原件内位置 | EP40 / 30816 | EP41 / 30826 | 车主可能看到的影响 |
| --- | --- | --- | --- |
| `acc_distance_window_view` 的 `tv_acc_distance` | `LinearLayout` 里面叠放图和数字，数字 `72sp`，用 `public_nav_blue_text` | `ConstraintLayout` 单独定位图、数字、标题，数字 `72dp`，用 `acc_activated` | 相同跟车距离提示，数字位置、配色和随字体缩放变化的方式可能不同。XML 中的示例值 5 不能当成默认跟车档位。 |
| `acc_distance_card_view` | 图文区域上边距 `px_5`，数字下边距 `px_6`，上下都有约束 | 去掉该上边距和数字顶部约束，下边距 `px_14`，标题指定 `px_8` | 小卡标题和数字的间隔可能改变。`px_*` 是资源名，实际占多少像素需看车机。 |
| `res/drawable/adas_bottom_alarm_bg.xml` 和 `adas_bottom_alarm_bg_comfort_night.xml` | 背景分别写死 `#ffe9eaef` 和 `#ff242733` | 改用颜色引用，默认 `#ffd6d7e0` 和 `#ff333644` | 底部警示条的底色有差异，实际主题可能覆盖。没有证据表明告警触发或优先级有变化。 |
| `dock_card_media_play_panel` | `music_time` 和 `music_duration` 未单独指定字号 | 两者均显式指定 `@dimen/px_6` | 进度条两端时间的排版可能不同。不能认定一定变大或变小，也没有由此新增歌词功能。 |

以上是 `res/` 下全部五个不同成员。两包 `resources.arsc` 字节相等，[主线复核](cross-check.md#L10)确认 11,421 组资源名称和 ID 一致。相同 ID 仍可指向内容不同的 XML。`AccDistanceWindowView` 在 EP40 还多三个布局参数桥接声明，[具体反例](cross-check.md#L36)支持把 EP40 的视图类和布局一起保留。

### 哪些差异只说明实现需要重接

- 对比解压后字节，两包各有 3,648 个唯一条目，路径集合相同，17 个成员内容不同。除了上面五项，还有 Manifest、三个 DEX、三个 Unity 数据文件、两个原生库和 `META-INF` 的 `CERT.RSA`、`CERT.SF`、`MANIFEST.MF`。签名记录差异不证明签名人不同。不能按相同文件比例估算功能兼容率。
- `AndroidManifest.xml` 的 `aapt2 dump xmltree` 仅应用版本号、名称和 `unity.build-id` 不同。两包都声明 `android.uid.system`、min/target SDK 28/30、48 项权限请求、`com.hozonauto.cdcs.swc.navi` 依赖。均为 3 个 Activity、2 个 Service、3 个 Provider。`MainActivity` 有 `MAIN/LAUNCHER`。`DockCardTestActivity` 和 `UnityPlayerActivity` 无同类入口。没有据此确认系统权限、安装资格或用户可启动测试页。
- 三个 DEX 均为 039，按 `classes.dex`、`classes2.dex`、`classes3.dex` 顺序，EP40 为 6,846,536 / 2,000,548 / 5,906,972 字节，EP41 为 6,846,492 / 2,000,480 / 5,906,972 字节。三份各自内容都变了。下文只核声明，未比较方法实现。
- 9 个原生库均为 ARM64，7 个完全相同。`libunity.so` 有 24 个对应字节不同，主线定位在调试链接和构建标识。`libil2cpp.so` 两边都是 44,501,504 字节，按相同偏移有 4,561,946 字节不同，涉及可执行节。这个数字会受编译排布影响，不能换算算法改动量。[主线 ELF 及 metadata 复核](cross-check.md#L49)。
- `assets/bin/Data/Managed/Metadata/global-metadata.dat` 同为 v27 且字节相同。`assets/bin/Data/boot.config` 仅 `buildDate` 变，`globalgamemanagers` 和 `level2` 分别有 22、6 个对应字节不同。未解析场景语义，不能说换了哪条车道线、车模或渲染策略。

## 二、按车主操作找原厂入口

下表中的两边均直接核过布局或声明。EP41 另有 [fresh 原包组件记录](../../s-hunter-fresh-20261207/docs/original-package-inventory.md#L89) 可定位调用路径。记录中各行的 `[Sxx]` 可回查该文末的原件摘要。EP40 未根据 EP41 调用路径推定运行结果。两款车退出、超时或断连后的实车表现都未在本轮观察。

| 操作 | EP40 原件 | EP41 原件与已有路径 | 条件、离开与待验点 |
| --- | --- | --- | --- |
| 拖分屏、换位置，看大小卡 | `activity_main` 有 `handlerView`、`cl_sr_card`、`cl_dock_card`、`dockCardScrollLayout`。`MainActivity` 有拖动起止、`refreshCard40`、`switchPos` | 同布局和接口。[原包记录第 96 行](../../s-hunter-fresh-20261207/docs/original-package-inventory.md#L96)记载绑定外部分屏服务并转发拖动 | 需要 `SplitScreenManagerService`、相应卡片配置和窗口策略。松手、切全屏再返回时，查位置、卡片尺寸和触摸区域是否恢复。服务缺失时能否拖动未知。 |
| 找应用、指南针或其他卡片 | `activity_main` 有指南针和 Race 容器，`DockCardHelper.canAddThisWidget(String)`，`MainActivity.sendCompassWidgetBroadcast()` | 同容器和声明。[原包记录第 101 行](../../s-hunter-fresh-20261207/docs/original-package-inventory.md#L101)列出指南针、Race、后雾灯外部 Widget 的条件匹配 | 需要相应应用提供 Widget、允许绑定并完成解锁。离开再进查是否重复、空白。`assets/dock_ep32.json` 和 `dock_ep36.json` 有 `appList`，两包均无对应的 `dock_ep40.json`、`dock_ep41.json`。不能照搬其他车型的应用表。 |
| 看车模、切换 SR 页面 | `activity_main` 的 `fl_unity`、`iv_drive_mode`，`assets/ep40_normal_siqu.manifest`、`ep40_normal_zengcheng.manifest`、`ep40_wingspan.manifest` | 同时也带这些资产和 `ep41_normal.manifest`，EP40 同样带 `ep41_normal`。[原包记录第 97、105 行](../../s-hunter-fresh-20261207/docs/original-package-inventory.md#L97)有 Unity 初始化、车型判断 | 车型、动力配置、SR 开关及 Unity 实际加载决定画面。`ep40_drivemode.manifest` 有青、橙、蓝、绿预制体，尚无手动换色入口证据。回首页看车身和原车按钮。两包原厂均未证实有增强版五键。 |
| 看胎压、胎温、车门、座位和故障提示 | `small_fault_card_layout` 的 `tire_layout`、`belt_layout` 初始隐藏。`dock_card_carstatus_right_normal` 有四轮、车门、前后盖和五个座位图标，`activity_main` 有 `ignore_btn` | 同布局和 `SmallFaultCardView` 数据声明。[原包记录第 104 行](../../s-hunter-fresh-20261207/docs/original-package-inventory.md#L104)有 `isFaultEnable`、忽略处理、导航联动 | 需有效 `CarStatusInfo` 和相应页面，胎温等控件初始隐藏。告警出现、解除、导航浮卡进出时原车提醒必须仍可见且可操作。能否在无故障时常看未知。 |
| 看 NNP / LCC 图标、状态与轨迹 | `nav_lane_nnp_view` 有 `nnp_icon`、校准、故障控件。`DrivingStatusHelper` 有 `getNNPStatus` 和 `getPilotState`，`EnvironmentData` 有车道系数和点数组 | 同布局、状态与数据接口。[原包记录第 98 行](../../s-hunter-fresh-20261207/docs/original-package-inventory.md#L98)有状态监听和通知，[主线声明核对](cross-check.md#L32)有 `SrUnityHelper.sendSRData` | 要分别确认状态枚举、可用几何和 Unity 接收。原厂是否在 LCC 或 NNP 下绘出连续色带、暂停是否保留均未知。退出时以原厂状态为准。`Pilot` 字段名本身不能映射所有 LCC 状态。显示不能证明控制能力。 |
| 导航缩小后看路口、车道和行程 | `activity_main` 有 `tbtSmallCardLayout` 和 `tbtBigCardLayout`，均初始隐藏。两种 `split_guidance_tbt_floating` 模板都在 | 模板逐字节相同。[原包记录第 99 行](../../s-hunter-fresh-20261207/docs/original-package-inventory.md#L99)明确大小卡初始化，接口有 `onUpdateTbtInfo`、`onUpdateLaneInfo`、`onServiceDisconnected` | 需要导航服务和有效路线。取消、重算、断连后查旧路口和行程是否消失。车道箭头是导航提示，无法替代连续几何点列。 |
| 音乐卡展开音源、切换和收起 | 大小卡都引用播放面板，`dock_card_type_rv` 为列表，`dock_card_source_item_layout` 有图标、名称、选中标记，`MediaManager` 有切源接口 | 同入口，时间字号不同。[原包记录第 100 行](../../s-hunter-fresh-20261207/docs/original-package-inventory.md#L100)有车型分支创建媒体卡及选源回调 | 需媒体服务、已装应用和源状态。`dock_card_media_ds_*` 有蓝牙、USB、收音机、QQ、网易云、喜马拉雅等标签。实际可选数量未知。切回原源看标题、进度、出声和控制对象。 |
| 播放或换曲看歌词 | `CardMediaInfo.setLyricList`、`MediaInfoView.setLyric`、`setShowLyric` 和 `@string/no_lyrics` 同时存在 | 同声明。[原包记录第 100 行](../../s-hunter-fresh-20261207/docs/original-package-inventory.md#L100)记有 `DockCardMediaHolder.updateLyric` 处理空数据、索引和视图更新 | 需要音源供词和有效索引。换曲、切源后检查前曲歌词是否清掉。原件有“暂未获取到歌词”文案，是否出现、哪些源能同步仍待验。没有据此认定原厂有联网补词。 |

**导航里容易误判的一处差别。** 两包的 `split_guidance_tbt_floating` 默认模板里，`remain_time`、`remain_mileage`、`arrive_time` 没显式隐藏，`guidance_road_info_view` 初始为 `gone`。同包 `_41` 模板把前三项设成 `gone`，没有显式隐藏 `guidance_road_info_view`。另一个布局 `guidance_road_info_view` 内还有 `road_remain_time`、`road_remain_mileage`、`road_arrive_time`。这给出了第二处可能显示行程的位置。要看实车用了哪个容器、收到什么数据，不能凭 `_41` 后缀断定猎装少了到达时间。

**原厂选源和应用列表也要分开。** 两包的 `assets/defaultcardlist.json` 只有一条“本地多媒体”，并不限定音源数量。资源另有 `dock_card_media_bt_disconnect`“蓝牙未连接”、`dock_card_media_usb_disconnect`“请插入USB设备”、`dock_card_media_radio_no_found`“暂无电台”。它们可用作核对原车空状态的参照，尚未实测触发。`DockCardTestActivity` 没有正式入口证据，不列为推荐功能。

## 三、哪些原厂能力值得拉起

以下先按日常价值、证据强度和失效影响排序。适用对象是这两份桌面所对应的车，先核普通 S。只有在原车能提供有效信息、原入口缺失或不便使用时才考虑补入口。表中退回方式是建议，已找到的原厂空状态与未知项分开标明。

| 顺序与建议 | 适用条件、收益和依据 | 怎样证明值得做，失败怎么办 |
| --- | --- | --- |
| 1　保留分屏导航，必要时补行程摘要 | 两车有原厂导航服务时，切到音乐等卡片仍能看到下一路口、车道和预计到达时间。见第二节两套行程字段 | 同一路线对照地图与大小卡，路口、时间随路线更新，取消后清掉。只有旧容器隐藏时先查另一容器。无有效回调时不补显示，保留原导航。 |
| 2　保留原厂音源网格和自带词 | 两车已安装并获支持的音源。常用入口能少跳一次应用。见第二节选源面板、歌词索引与空状态 | 展开、选源、收起后标题和播放一致，换曲同步更新。蓝牙断开、USB 拔出或无词时观察原厂提示，缺数据不保留上一首、不冒充在播。第三方自定义添加另算增强。 |
| 3　评估只读车辆状态入口 | 两车有有效四轮数据、原厂允许显示时，关注胎温和压力最有价值。大卡还有车门、座位图层。见第二节 `small_fault_card_layout` | 先查原卡能否直接看。对照原车状态页四轮位置、单位和更新，确认提醒出现时自动让位、离开后恢复。无值或陈旧时沿用原卡隐藏，不填零、不代按忽略。 |
| 4　按需恢复指南针小组件 | 两车已有对应 provider 和绑定资格时，非导航场景可扫一眼方向。`CompasswidgetContainerLayout`、`compassCardSrollLayoutId` 和外部组件注册形成线索 | 驻车核对小组件可见、方向和原应用一致，重进不重复。无 provider 或绑定失败则不留空卡。Race、后雾灯仅有条件匹配记录，暂不增加入口。 |
| 5　保留路口信号灯提示，暂缓单独开关 | 两车均有 `map_layout_tsr_light` 左、直、右与 `map_layout_tsr_light_item` 红黄绿，[声明核对](cross-check.md#L44)有 `setData`、`updateShowHide`。来源、时效和倒计时未证 | 仅凭已有同步记录核对方向、颜色及路口离开后的撤除。没有有效期证据就不扩展显示，不能承诺倒计时。 |
| 6　保留原配置，不强开车控、泊车、换色或智驾 | 两包 `include_bottom_icon` 有车锁、尾门、座椅等图标，`apa_entry_root_layout` 初始不可见。[EP41 原包记录第 102、103 行](../../s-hunter-fresh-20261207/docs/original-package-inventory.md#L102)记有车型及外部服务条件，后视入口指向设置页。普通 S 有专属车模素材 | 缺服务时 EP41 泊车路径可请求绑定，实际失败反馈未知。只核对原应用是否提供并正常返回。无车型和服务证据时保持原厂显隐。车模素材、驾驶提示文案都不足以推出隐藏功能。 |

## 四、现有工程能复用多少

### 先对准版本

| fresh 版本 | 已有事实 | 对 EP40 的意义 |
| --- | --- | --- |
| [套餐一 261214-01](../../s-hunter-fresh-20261207/docs/builds/261214-01/README.md#L3) | 完整版含 SR、音乐和歌词。此前 `1213-2153` 在媒体更新处四次 `VerifyError`，已停用。修复版在[车 4 驻车记录](../../s-hunter-fresh-20261207/docs/builds/261214-01/device-validation-ep41-20261214.md#L12)有加载器成功、挂载 APK 摘要匹配、`MainActivity` 已恢复前台的证据 | 以这版为功能参考。导入与启动证据仅属 EP41。音源、歌词、色带全流程和恢复原厂未验。复用 Java 后诊断仍可能显示上一版，须用 `releaseId` 和摘要 `b597acaea0788e3c…` 区分。 |
| [歌词测试 261214-02](../../s-hunter-fresh-20261207/docs/builds/261214-02/README.md#L3) | 在上版基础上加汽水专用查词、多个公共来源、换曲和歧义保护、搜词与绘制诊断。测试版首次采集默认开，用户设置优先。签后 30 个变化类回读匹配，[未车验](../../s-hunter-fresh-20261207/docs/builds/261214-02/README.md#L53) | 作为可选歌词实验参考。不能用来认定原厂功能、目标曲目命中或正式版默认采集策略。 |
| [V1.0.0-SR 专版 sr01](../../s-hunter-fresh-20261207/docs/builds/sr01/README.md#L18) | 同一桌面应用，授权 ID 独立。保留五键和诊断，去掉 72 个 Music/Lyric 功能类，三个音乐宿主与播放面板恢复原厂。未车验，发码预览为 `blocked` | 适合参考如何隔离音乐改动。专版仍然绑定 30826。仅做 SR 时可以缩小适配面，现成专版仍不能当 EP40 版。 |

### 逐模块决策

| 模块 | 取舍 | 复用到哪里，EP40 还要核什么 |
| --- | --- | --- |
| 成品 APK / AEP | 不直接复用 | 三件均以 EP41 30826 为原件。系统共享 UID、目标签名、加载器与原包身份都需匹配。没有证据判定任一现成包可用，也不声称已实测安装失败。 |
| 宿主和资源 | 使用 EP40 原件，复用控件查找思路 | 同名资源 ID 为定位提供便利，`AccDistanceWindowView` 和媒体时间控件给出具体反例。按 EP40 自己的父容器、事件顺序和字体尺寸接入，保留其原生库、主题、车型分支和告警逻辑。 |
| SR 第二页和命名 | 复用按钮与设置逻辑，需适配显示 | [完整版说明](../../s-hunter-fresh-20261207/docs/猎装桌面增强-V1.0.0.md#L7)的 NNP、保持、名称、色带、采集五键在第二页。原名、NCA、NOA、MMP 可循环，LCC 与 NNP 分别记忆。EP40 要核 `right_fault_frame`、`ignore_btn` 实际父子位置、日夜图标和名称区域。先只验命名，不照抄 [猎装尺寸](../../s-hunter-fresh-20261207/docs/三包功能同步清单.md#L16)。 |
| NNP 轨迹、暂停保持、LCC 色带 | 缺 EP40 运行证据，后置 | [猎装路线](../../s-hunter-fresh-20261207/docs/三包功能同步清单.md#L17)使用 64 点和 Unity。`EnvironmentData`、`SrUnityHelper` 声明一致，数据有效期、坐标系、车道边界、状态和渲染仍未知。[R2.3 车主曾确认猎装色带显示](../../s-hunter-fresh-20261207/docs/app-enhance-work-log.md#L48)，不能外推至本车。保留原厂显示，暂不继承猎装 NNP 默认开。暂停保持需单独验证，缺数据、退出、故障立即撤去增强。 |
| 第三方音源和手动控制 | 目录管理、会话选择、能力检查可复用，需重接 | [已有选源流程](../../s-hunter-fresh-20261207/docs/app-enhance-work-log.md#L42)把已加应用放在原厂源之后，添加入口置底。对接 EP40 大小卡、公开媒体服务和可用操作，保留原厂编号及回调。失败时回原厂网格。先验证能手动选对、控对、切回。 |
| 焦点跟随 | 可复用判定策略，自动能力待证 | [工程记录第 41 至 44 行](../../s-hunter-fresh-20261207/docs/app-enhance-work-log.md#L41)使用媒体按键目标及活跃在播会话推断，未直接订阅外部焦点策略。核本车权限、通话、多个在播、手选后旧会话回调。无权或不唯一时保留手选，不主动抢焦点或开播。 |
| 歌词 | 原厂先保留，再适配增强 | 优先原源自带同步词。第三方可复用匹配、取消和显示逻辑。小卡三行、大卡五行为[增强目标](../../s-hunter-fresh-20261207/docs/猎装桌面增强-V1.0.0.md#L22)。核换曲、同名错版、断网、进度和控件遮挡。蓝牙按手机传词，不联网搜词。第三方在线匹配会传曲目信息，未确认前建议先只接本地词。 |
| 诊断和采集 | 复用格式，重新绑定车型、版本和最终观察 | [SFeatureDiag 记录](../../s-hunter-fresh-20261207/docs/builds/261214-02/README.md#L19)用 `build/pid/session/operation/seq` 关联请求。加上 EP40 固件、原包摘要、实际 `releaseId`、时间与最终可见结果。只留所需摘要，导出要能解释无数据、超时、回退。正式版采集默认关。绘制回调或 HTTP 200 单独不足以验收。 |
| 工具和发行配置 | 沿用原流程，重新冻结 EP40 批次 | 参考 [本地 Java/DEX 入口](../../s-hunter-fresh-20261207/docs/app-enhance-work-log.md#L167)和[套餐一出包回读](../../s-hunter-fresh-20261207/docs/builds/261214-01/README.md#L22)。单独确认原件、framework、工具版本、参数、工作目录及隔离输出，不能复用 EP41 已装配目录。完整包 `com.hozonauto.multiwindow.s-shootingbrake` 与专版 `.sr` 均为猎装 VIN 身份。EP40 的目标、授权范围、签名关系、发行记录和发码配置另核，不能改名冒用。 |

## 五、建议的首批顺序与最少补证

这些是日后立项时的验收顺序。本次仅作判断。按车主日常使用价值和退回原厂的难度排序，默认不新增车辆控制、不把地图或 HUD 纳入桌面增强。

1. **先对车和原件。** 最少一份脱敏系统版本页、车型及动力配置、桌面版本和原厂 APK 摘要。命中 30816 及本报告摘要，才沿用这里的逐项定位。若版本或摘要不同，仅暂停对应移植，按实车原件重核差异。后续上车前还要确认原厂恢复路径。
2. **记录原厂常用场景。** 驻车各留一次分屏导航进入和取消、音乐选源展开和播放、车模首页和第二页的画面，能切大小卡时各一张。确认另一组行程字段是否已显示，音源是否已能选，胎温是否已有入口。原厂能完成就保留。若没数据，先查对应导航、媒体或车辆服务，不能仅把隐藏控件改为可见。
3. **首批增强先做可独立退回的部分。** 建议先接版本诊断和 SR 命名，再接手动音源。前提是已有对应页面且控件可定位。以重进记忆正确、首页不多按钮、原厂提醒完整、切源后卡片与实际出声一致为准。任一启动异常、遮挡、误控即停该项，回 EP40 原布局和原回调。若只需 SR，音乐保持原件。
4. **再验跟随和歌词。** 最少一段脱敏、同时间轴的播放器 A 切 B 再切原厂记录，含会话、播放状态、控件画面和实际反馈。能判定唯一在播者才启用跟随。换曲后旧词消失、暂停恢复位置正确、空词或离线不串歌才扩展补词。无权限、多会话不清或匹配歧义时退回手选和自带词。
5. **最后评估轨迹。** 最少一段现有脱敏记录把 NNP 或 LCC 的激活、暂停、恢复、退出与同刻的有效车道摘要、原车画面对齐，每个分支独立取证。无有效点列、状态不明、过期、错位或遮挡时不启用。成功需同时看到状态相符、轨迹位置正确、退出清除和原警示完整。只有发送成功或预览彩虹图仍算待验。无需为补证专门触发危险工况。

若后续出现桌面无法启动、告警受损或原厂操作失效，应停止该候选，按已确认的恢复流程退回同车原厂包，再比对摘要、首页和原车提示。此次没有执行车辆恢复。

## 六、证据定位与核验边界

- 本会话在 Windows PowerShell 5.1 使用 `Get-FileHash -Algorithm SHA256`、SDK 36.1.0 的 `aapt2` 2.20-14042983、Python 3.14.5 标准库。复核时对工单两条路径分别执行 `aapt2 dump badging`、`aapt2 dump xmltree --file AndroidManifest.xml`，按名称比较 ZIP 解压字节。对不同布局分别读 `xmltree`，对逐字节相同的布局用 EP40 读树并用 `dump resources` 映射 ID。两包均无新增或缺失成员。交叉结果见[主线独立记录](cross-check.md)。
- DEX 定点读取 `class_def`、`class_data` 和方法原型表，按类比对已声明方法的名称、参数、返回值、访问标志。以下 14 类各自的方法集合在两份原件间一致。括号为每包方法数，含构造及编译器生成项。未读方法体，不能判断执行分支或服务可用性。

| APK 内位置，包名前缀均为 `com.hozonauto.` | 核对的类型与可复查声明 |
| --- | --- |
| `classes.dex` | `adas.DrivingStatusHelper` (20) 的 `getNNPStatus()I`、`getPilotState()I`，`adas.view.AdasNnpView` (22) 的 `updateNnpSelfCalibration(I)V` |
| `classes2.dex` 车型和导航 | `commonbase.utils.CarConfig` (22) 有 `isEp40OrEp41()Z`、`isShowBigCardEnable()Z`。`maplibs.navi.NavServiceManager` (10)、`maplibs.tbtfloatcard.SplitGuidanceTbtFloatingView` (29) 和 `maplibs.traffic.SplitGuidanceRoadInfoView` (4)。浮卡含 `setOnShowBigCard(Z)V` 及第二节更新回调 |
| `classes2.dex` 宿主 | `multiwindow.MainActivity` (70) 有 `bindSplitService()V`、`splitDragEnd(FF)V`。`multiwindow.manager.WidgetButtonManager` (28) 有 `openBehindCamera()V`。`multiwindow.map.nav.fault.DockCardCarInfoManager` (10) 有 `hasFault()Z`。`multiwindow.service.PanoramicServiceManager` (9) 与 `netahome.dockcard.DockCardHelper` (11)，后者有 `canAddThisWidget(Ljava/lang/String;)Z` |
| `classes2.dex` 音乐 | `netahome.dockcard.media.MediaManager` (20) 有 `setCurrentMode(IZ)V`、`pauseAndPlaySource(II)V`。同包 `CardMediaInfo` (32) 有 `setLyricList(ILjava/util/List;)V`，`netahome.dockcard.view.MediaInfoView` (15) 有 `setLyric(ILjava/util/List;)V`。另见[主线对媒体宿主等的核对](cross-check.md#L23) |

原始输出在本地执行会话 `mcp:d9ea17ac-cbed-48c7-ae77-2a08b428c84f` 的命令记录中。按 `Get-FileHash` 和 `dump badging` 定位原件身份，按 `zipfile` 和 `globalgamemanagers` 定位成员差异，按 `dump resources` 和 `dock_card_media_ds_` 核对原厂音源文案，按 `xmltree` 和表中布局名核对控件，按 `declarations` 和 `classid` 定位 DEX 方法集合。未另存解包树或第二份日志。首次默认编码读工单外层为 0 但中文不可用，改 UTF-8 读回为 0。两次工具请求在参数解析阶段报 EOF，未启动 shell，无子进程退出码。上述有效 PowerShell、Python 和 aapt2 取证均退出 0。未改产品、未读写任何 smali、未执行全树审计、联网、连车、编译、签名、安装、发码或 Git 操作。

**调研自评**　完整性 4/5，具体性 5/5，一致性 5/5，比例得当 4/5，需求转译 5/5，验收覆盖 5/5。补查了导航行程的第二组控件，避免按初始隐藏误报功能缺失。仍需实车资料才能确认三件事，即目标车原包是否匹配、各个入口是否实际可见、媒体和车道数据是否足以支持自动跟随或色带。
