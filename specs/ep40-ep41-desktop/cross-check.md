# EP40 与 EP41 原厂桌面交叉核对

按[调研工单](tickets/01-ep40-reuse.md)中的两条原件路径直接取数。EP40 是普通 S 样本，EP41 是猎装样本。两包同名 `com.hozonauto.multiwindow`，下列差异只覆盖这两个 APK。无法单凭两个不同版本的包把变化归因于车型或固件。

| 原件 | 应用版本 | 字节 | 实测 SHA-256 |
| --- | --- | ---: | --- |
| EP40 | `3.08.16.1340.3421671.P` / 30816 | 191450397 | `07d5cb9b6d9f6bdb6369b449f941a2f14261d54f138b9036a64624008ee95386` |
| EP41 | `3.08.26.1810.f333e2a.P` / 30826 | 191450509 | `b082f987a9004ec30de6f96af04e8b912612f507540b63fe3ea4d710da96a02e` |

## 桌面与卡片

使用 Android SDK 36.1.0 的 `aapt2 dump resources` 和 `aapt2 dump xmltree --file <条目> <APK>`。两份 `resources.arsc` 字节相同，SHA-256 为 `991ec65b1914dd0c0efb82dead4559bc8471bfc9a19d6f4dddc2acac4108a221`。提取到的 11,421 组资源名与 ID 全相同。原厂 Manifest 的 XML 树去除行号后只见应用版本号、版本名及 `unity.build-id` 不同。运行时使用哪个布局仍取决于配置。

两包的 261 个 `res/layout*` 条目中有三个文件发生变化。`res/` 下另外两个差异是提示背景。

| 资源 | EP40 → EP41 的可复核差异 | 对适配的意义 |
| --- | --- | --- |
| `layout/acc_distance_window_view` | 根容器由 `LinearLayout` 变为 `ConstraintLayout`，图标、距离值与标题的约束改变 | 保留 EP40 的原厂弹窗排版 |
| `layout/acc_distance_card_view` | 文本字号、顶部边距、底部边距和顶部约束不同 | 跟车距离提示应按 EP40 卡片实测避让 |
| `layout/dock_card_media_play_panel` | EP41 的 `music_time`、`music_duration` 均显式增加 `@dimen/px_6`。EP40 这两个控件未显式指定字号 | 可沿用控件定位。大、小卡的歌词区仍按实测边界计算，不能从资源名推断屏幕像素 |
| `drawable/adas_bottom_alarm_bg`、`drawable/adas_bottom_alarm_bg_comfort_night` | `#ffe9eaef`、`#ff242733` 改为颜色引用，默认值分别为 `#ffd6d7e0`、`#ff333644` | 保留原车日夜配色和告警层级 |

## 对复用影响最大的接口

直接读取三个 DEX 039 中指定类的 `class_def`、`class_data` 及字段、方法、原型表，比较两边各自声明的成员名、类型或方法描述符和访问标志。以下每行两边的声明集合相等。该检查不涉及方法体、执行顺序和实车服务是否授权。

| 原厂类 | 字段 / 方法 | 与增强有关的交集 |
| --- | ---: | --- |
| `SmallFaultCardView` | 6 / 34 | `showTireTemp`、`showTirePressure`、`showSeatStatus`、`showTireWarnPic` 均接收 `CarStatusInfo` |
| `DockCardMediaHolder` | 10 / 37 | `updateMediaView(CardMediaInfo, boolean)`、`updateProgress(int)`、`updateLyric(int, List)`、`updateEmptyView(int)` |
| `SoundIconViewHelper` | 15 / 30 | `showCurIcon(SoundIconBean)` |
| `EnvironmentData` | 37 / 12 | `laneEquationC0` 至 `C3`、`laneStartX/Y`、`laneEndX/Y`、`n_x/y/z`、`s_x/y/z` 的浮点数组声明 |
| `SrUnityHelper` | 9 / 27 | `sendSRData(IDT_ADAS_Dataproperties_Struct)` |
| `CarConfig` | 2 / 22 | `isEp40`、`isEp41`、`isFaultEnable`、`isShowBigCardEnable`、`isSrEnable` 等。实际返回值未观察 |

跟车距离提示有两处具体差异。`AccDistanceWindowView` 在 EP40 多出三个布局参数桥接声明，分别对应无参的 `generateDefaultLayoutParams` 以及接收 `AttributeSet` 和 `ViewGroup.LayoutParams` 的 `generateLayoutParams`。定点核对两包 `classes.dex` 的 `com.hozonauto.adas.AdasViewManager`，仅 EP40 声明 `public isNeedShowAccDistanceWindow()Z`，仅 EP41 声明 `public isLauncherFullScreen()Z`。方法名无法说明实际触发条件。移植 SR 按钮时保留普通 S 的弹窗逻辑，并对照原车全屏和分屏下跟车距离提示的显示、消失与遮挡情况。

- [猎装 SR 定位](../../s-hunter-fresh-20261207/src/java/com/hozonauto/multiwindow/fresh/SrNaming.java#L238)所用 `ignore_btn`、`fault_root_layout`、`right_fault_frame` 在两包资源表中均存在。`small_fault_card_layout` 两包字节相同，内含四轮压力、温度、异常标识及座位状态。资源表有 ID 无法证明实际父容器或坐标，需在故障提示出现和消失时都确认第二页横排不遮挡原车内容。
- [猎装音乐面板](../../s-hunter-fresh-20261207/src/java/com/hozonauto/multiwindow/fresh/MusicCardPanel.java#L45)按名找控件。两包的 `dock_card_item_media`、`dock_card_item_media_big`、`dock_card_media_type_expand` 字节相同。`assets/defaultcardlist.json` 只有一条“本地多媒体”。这只说明默认卡片清单，不能用它推算实际音源数。焦点跟随、用户自行添加第三方音源、网络补词仍按增强项评估。

## 原厂候选与依赖

- **分屏导航**。两包均含 `split_guidance_tbt_floating` 和带 `_41` 后缀的布局，包含下一路口、街道、剩余时间、里程、到达时间和车道区域。`SplitGuidanceTbtFloatingView` 声明了 `onUpdateTbtInfo`、`onUpdateLaneInfo` 和 `onServiceDisconnected`。优先确认原厂现有分屏场景的显示和退出。车道箭头不能当成 SR 连续轨迹的数据源。
- **路口信号灯**。`map_layout_tsr_light` 有左、直、右三个方向，`map_layout_tsr_light_item` 有红黄绿三色。`TsrTrafficLightView` 存在 `setData`、`updateShowHide` 和 `onNavAlarmEvent` 声明。未确认输入来源、有效期或倒计时字段。缺少实时信号时应保持原车处理，不推荐单靠补按钮显示。
- **普通 S 车模素材**。两包均含 `assets/ep40_drivemode.manifest`，列出 `EP40_cyan`、`EP40_orange`、`EP40_blue`、`EP40_green` 四种预制体。`ep40_wingspan.manifest` 和 `ep41_normal.manifest` 也分别列有车型预制体。未证明存在用户可用的换色入口、模式对应关系或实车配置。优先确认当前 EP40 车型和原厂车模展示，不强制切换配置。

## Unity 和成品边界

以 Python 3.11.9 `zipfile` 按原路径比较解压后的字节。两包各有 3,648 个不同名称的条目，名称集合相同。内容不同的共 17 项，除去 `META-INF` 内三项签名记录，余下 14 项为上述五个资源、Manifest、三个 DEX、`boot.config`、`globalgamemanagers`、`level2` 和两个原生库。文件数不足以估计功能相似度。

- `assets/bin/Data/Managed/Metadata/global-metadata.dat` 相同，SHA-256 为 `e240b02507c3ed69a0b5a6ef90f2e22525b4cb502dcbe3127f85c5df7ca9a9d8`。按 ELF 节表对比，`libunity.so` 仅 `.gnu_debuglink` 和 `.note.gnu.build-id` 两节的内容不同。`libil2cpp.so` 的 `.text`、`il2cpp` 等节也不同。没有逐函数比对，不能由此断言某个轨迹算法变化或两边渲染等价。
- [套餐一](../../s-hunter-fresh-20261207/docs/builds/261214-01/README.md)、[歌词测试包](../../s-hunter-fresh-20261207/docs/builds/261214-02/README.md)和 [SR 专版](../../s-hunter-fresh-20261207/docs/builds/sr01/README.md)均使用 EP41 的 30826 原件。若立项，保留 EP40 的原厂底包、资源、原生库和车型选择，另建目标配置并复核接入点。现有猎装成品没有 EP40 兼容或实车成功依据。

## 原厂类名与车型判断

逐项从 DEX 的类定义索引解析到实际类描述符。三份 DEX 各有 5,387、762、5,391 个类，两边在对应文件中的类名集合完全相同，跨文件去重后各 11,540 个。两包均声明 `com.hozonauto.EP40_Launcher.UnityPlayerActivity`。仅凭这里的 `EP40` 字样无法识别目标车型。这次核对未发现某一包独有的 Java 类，仍可能在同一类内部按配置选择不同的行为。

## 取证记录

主线会话的 `aapt2` 资源、布局与 Manifest 查询，ZIP 条目复核、ELF 节对比、定点 DEX 声明比对和 Java 资源名定位均有退出 0 的结果。首次 Java 名称检索引号转义错误退出 2，改为不含引号的检索后退出 0。早期两个内存读取命令在附加输出时分别遇到路径字符串取 `.name` 和 PowerShell 管道中文编码问题，退出 1。分别按 `Path` 文件名、UTF-8 输入完成对应读取，退出 0。未修改 APK、未读写任何 smali、未构建或连车。

## 2026-12-15 补查普通 S 原厂 NNP 色带

EP40 的 30816 原厂桌面具备 NNP 主轨迹的显示、着色、更新与隐藏逻辑。它从环境消息里读取决策轨迹。前文及首版调研中关于色带的待验项现收窄为目标车的实际供点、可见画面和退出表现。原厂 NNP 主线与变道方向提示分开处理。此结果不能外推到 LCC。

1. **输入与发送。** 对工单 EP40 原件的 `classes3.dex` 直接定位 `EnvironmentData.setEnvironmentData`（code_item `0x11cea4`）。从指令偏移 `+0x1fa` 起取 `decisionInfo.data`，将 `posCoordLoca_X/Y/Z` 写入浮点数组 `n_x/y/z`。`SrUnityHelper.sendSRData`（`0x11f1e0`）调用该方法，设置 `ENVIRONMENT_DATA` 与 `CarMapData.envData`，以 `SR` 交给 `sendData2Unity`。两包这两段 DEX 指令的 SHA-256 分别同为 `542ed0357621ae69a8ea113d2771b70fe0c3a9eabf2309a7f798c98bfbe74e09` 和 `c80177f23ec3b12fbe3a1246b997d3ad0197ec1fe9cfa9501fa73c5f1c10f3d1`。
2. **主轨迹显示。** EP40 的 `SP_NNP.UpdateNNPState`（`0x1b7f6e8`）对内部状态值 2 选 `NNP_On`，其余选 `NNP_Off`。根据方法表及虚调用槽 8、9、10 对照，`NNP_On`（`0x199da80`）首次置位后以方向 0 调 `SetNavLine`（`0x199dcf0`），后者取 `navLine` 调 `NNP_Line.Show`，并由 `NNP_On` 为主线设置颜色。`NNP_Off`（`0x199db58`）走隐藏分支。另一路 `SetDecisionLine` 取 `decisionLine`，受变道状态和方向限制。不能把变道条件当成主轨迹开启的必要条件。这里的 2 是 Unity 内部判断值，未映射成特定车型总线信号。
3. **画线。** `DrawEnvironment` 在 `0x1bebaa0` 调 `GetNNPLine`（`0x199a994`），按 64 个点读取 `(-n_y, n_z, n_x)` 并缓存。`NNP_Line.UpdateLine` 尾跳 `DrawNppLine`（`0x199e648`），读取缓存后设置 `LineRenderer.positionCount` 并调用 `SetPosition`。`NNP_Line.SetColor` 调到 `Material.SetColor`。这支持原生有色轨迹绘制，不能由此推定最终色值、宽度或每帧均有有效轨迹。
4. **复核范围。** EP40 的 ARM64 `libil2cpp.so` SHA-256 为 `1639a7fde2aa6722f6e7a5259096bd5524942df53ef893b11c2c24f6cee1b47f`。复用 `s-hunter-fresh-20261207/.work/ribbon-lcc-1210/il2cpp-tools/` 中 `method-definitions.json`、`arm64-method-index.json`、`arm64-selected` 和 `ANALYSIS.md` 作对照。对 EP40 自己的 v27 metadata 行、token、ELF 重定位、`EP40_EnvironmentSim.dll` 与 `EnvironmentSim.dll` 方法指针及 ARM64 指令定点复核。两份索引中共同选中的 59 个方法均与原始 EP41 记录的地址和区间摘要匹配。区间按相邻入口划分，沿用既有工具的映射局限，不代表整库相同。首次查报告目录错置，按实际 `il2cpp-tools` 路径读回。首轮额外匹配到不在定义表中的 `ADAS.PILOT` 同名方法，Python 退出 1。用完整限定名交集复核后退出 0，DEX 取数及字段复核均退出 0。无产品改动或实车操作。

建议先保留 EP40 原厂 NNP。仅当实车确认原生轨迹缺失时，再根据同一时段的状态、有效点列和画面判断是否需要补点。LCC 及暂停保持另验，避免覆盖原车轨迹。
