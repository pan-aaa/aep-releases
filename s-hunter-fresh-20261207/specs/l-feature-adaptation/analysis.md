---
title: L 功能盘点与猎装适配分析
---

# L 功能盘点与猎装适配分析

本文件整理已交付的 18 项矩阵、设备/技能映射和用户后续确认，未增加调查。回到 [L 已实现功能与 S 猎装适配决策地图](map.md)。表中难度是静态工程判断，不是工期或已验证兼容性；首批组成方向已确认，音乐最终边界仍待三条链路研究后冻结；后续阶段与未选功能的优先级仍是建议。

## 设备、基线与证据口径

- 用户明确校正：哪吒 S 猎装 / 05.31.85；半屏 1568×1200；全屏但保留 dock 与状态栏为 1600×2034；真正满屏为 1600×2560。这些尺寸先用于回归检查，不预设三套独立布局，也不用于推断 SR 分支。首批命名按钮位于 SR 页面的故障卡片内，位置应锚定卡片内部而非全屏绝对坐标；命名逻辑依据实际 SR 显示分支和当前页面/卡片状态。只有实测卡片 bounds/可用区变化影响可点击性时，才增加对应的局部布局适配。实际卡片 bounds、density 与 insets 尚未核实。
- S 仅采用新根冻结原包及 reference/decoded。[原包清单](../../docs/original-package-inventory.md)已区分声明/打包存在、代码路径存在和未执行的动态验收。原包已有多窗口、SR/Unity、ADAS、媒体歌词 UI、导航与车控入口；这些基础不能全部算成新增增强。
- app-enhance [车型映射](C:/Users/W/.agents/skills/app-enhance/references/metadata.md:33)有 ep41-05.31.85 → 哪吒 S 猎装 → 猎装 V1.0.0。该条的“哪吒地图”文件名标签不能直接当成多窗口产品版本、增强身份、实车属性或信号映射；该文要求核实新目标适用性。
- L 版本证据以 [2026-12-06 技术版直接差异说明](../../../日志/分析/L最新版差异更新-20261206/桌面差异更新日志-技术版.md)和 [用户版说明](../../../日志/分析/L最新版差异更新-20261206/桌面差异更新日志-用户版.md)为当前锚：1.2.1 为 174037，1.3.1 为 155856。[12 月 3 日出包报告](../../../HozonMultiWindow-app-enhance/docs/L套餐一出包报告-20261203.md)提供前序双版功能组成；当前说明覆盖早期“121 尚无 LRCLIB”和旧文件诊断合同。
- L 历史工作记录的 2026-11-06 车1只读验收补记，记录用户当时确认色带和四开关生效。此证据不等于当前两份全包、全部几何场景或 S 猎装已车验。当前源码、离线入包、历史反馈和未验证场景分别表述。
- 置信度表示本次难度判断的证据充分度。对于 Unity、外部媒体和状态栏消费者，入口存在不消除未知；没有证据的地方明确写未知。

## 来源路径约定

下表中的路径均能按以下根定位，简称只是缩短表格，不代表实现可复用：

- L 文档：[HozonMultiWindow-app-enhance/docs](../../../HozonMultiWindow-app-enhance/docs/)。源组织见 [src/README.md](../../../HozonMultiWindow-app-enhance/src/README.md)。
- L-H：[HozonMultiWindow-app-enhance/target/decoded](../../../HozonMultiWindow-app-enhance/target/decoded/)，本轮仅定点只读必要宿主方法。
- L-M：[src/music/java/com/hozonauto/netahome/dockcard/media](../../../HozonMultiWindow-app-enhance/src/music/java/com/hozonauto/netahome/dockcard/media/)，其 sources/ 为音源与会话子目录。
- L-C：[src/collection/java/com/hozonauto/multiwindow](../../../HozonMultiWindow-app-enhance/src/collection/java/com/hozonauto/multiwindow/)。
- L-LOG：[src/common/java/com/hozonauto/multiwindow/roadtest](../../../HozonMultiWindow-app-enhance/src/common/java/com/hozonauto/multiwindow/roadtest/)。
- S-R：[本根 reference/decoded](../../reference/decoded/)，以下均指只读原包；不指旧 S 或新根 target。
- D：[2026-12-06 L 直接差异说明目录](../../../日志/分析/L最新版差异更新-20261206/)。

## 18 项完整矩阵

| 功能与用户可见行为 | L 实际状态、版本与证据范围 | S 原包入口与猎装相关性 | 难度／置信度 | 最低验证与建议阶段 |
| --- | --- | --- | --- | --- |
| 1. 四按钮与偏好记忆：常显、暂停色带、命名、LCC 色带 | 已有增强；L-H/smali_classes2/com/hozonauto/multiwindow/roadtest/RoadTestReceiver.smali 的 ssInit、ssRelease、ssSave*；L 文档 domains.md F5。11 月 6 日用户历史确认四开关及色带，不扩大为当前全包车验。 | S-R/smali_classes2/com/hozonauto/multiwindow/MainActivity.smali 的 initRightFaultView 与故障页容器已有。全局屏幕模式不直接决定这些偏好；三种尺寸只做回归检查，是否需局部调整取决于实测控件容器。 | 中／中等；实际卡片 bounds 未证 | 检查偏好保存/恢复及页面隐藏/显示；三种全局模式下确认按钮仍可见、可点且不遮告警/导航。若故障卡片 bounds 不变，复用同一相对位置；阶段一。 |
| 2. Pilot/LCC 与 NNP 分支四档命名：分别从 LCC 或 NNP 循环至 NCA、NOA、MMP | 12 月 3 日双版已入包；当前 RoadTestReceiver.ssModeName、ssNextNamingMode，L-H/smali_classes2/com/hozonauto/adas/view/AdasNnpView.smali 的 ssIsPilotBranch、ssPilotModeIcon。只改显示，不增加车辆能力。 | S-R/smali/com/hozonauto/adas/view/AdasNnpView.smali 的 isPilotNnpAllClose（129）、nnpPilotState（447）、updateStateShow（764）已有隐藏与分支路径。按钮在 SR 故障卡片内，卡片显示时常显且停车可操作；分支依据 SR 与页面/卡片状态，不从全局尺寸推断。启动默认 PILOT，正向识别 NNP 切至 NNP，明确识别 PILOT 才切回；NNP 消失/暂未知时保留上次已确认分支，停车不证明识别为 PILOT。 | 中／中等 | 首批已选。两分支四档分别记忆，切分支恢复最近保存的有效档位；用户确认首次各用 0 档，PILOT 显示 LCC、NNP 显示 NNP。覆盖常显/停车操作、首次默认值、独立保存/恢复、分支切换/未知保持和切页/恢复；三种尺寸作回归，仅卡片 bounds/可用区变化影响可点击性时局部适配；交互决策已关闭，动态验收未执行。 |
| 3. ADAS 常显与关闭：显示/隐藏桌面图标并投递顶部 | 既有增强；L 文档 domains.md F6，L-H/smali_classes2/com/hozonauto/adas/AdasToSysUIDispatcher.smali；D 确认当前发送链保持。 | S-R/smali/com/hozonauto/adas/AdasToSysUIDispatcher.smali 的 init、isDisable、setIconStatusAndVisible，以及 DrivingStatusHelper 已有。桌面与顶部消费者应分别确认。 | 桌面中，完整顶部高／桌面中等，接收端未知 | 真实首值、OFF→ON、全屏分屏、服务晚到/重连与无效值回退；阶段二；完整顶部可后置。 |
| 4. NNP 激活/暂停态可见色带：开关决定暂停态是否显示色带 | L 原有可见增强；L-H/smali_classes3/com/hozonauto/sr/util/SrUnityHelper.smali 的 sendNnpStateOverride、sendSRData；domains.md F2；11 月 6 日历史视觉反馈。不能归并成只有只读观测。 | S-R/smali_classes3/com/hozonauto/sr/util/SrUnityHelper.smali 的 sendSRData（1333）将 EnvironmentData 经 ENVIRONMENT_DATA→SR 桥发送；信号枚举、颜色含义和 Unity 实际消费未闭合。 | 高／Unity 消费低置信 | 真实激活/暂停/OFF、断流退出与画面同步；按三模式核投影；阶段三，先明确消费者。 |
| 5. LCC 色带开关：第四按钮保存显示偏好 | L 既有第四按钮，RoadTestReceiver.ssSaveLccBand 与 SrUnityHelper.sendSRData 门控；不等于车辆 LCC 能力升级。 | S 原包有 Pilot 状态分支；其实际信号值域、状态归一化与色带消费不能由 L 直接映射。 | 高／低至中等 | 真实 Pilot 状态、两色带开关组合、停用回退与切屏保持；阶段三。 |
| 6. 色带几何、避让与裁剪 | L-H/smali_classes3/com/hozonauto/sr/unity/data/EnvironmentData.smali 的 makeDecisionPts、computeBandC0AndStore、computeBandC123AndStore、v19GridClip 为已有增强。历史色带反馈不覆盖全部几何工况。 | S 同类有 laneEquationC0–C3、范围和数组字段，且进入 SR 发送路径；坐标单位、数组关联、序列化消费和 Unity 几何效果未知。 | 高／消费与几何语义低置信 | 空/短/异常数组边界；真实直道、弯道、避让的数据与视频对齐；三模式裁剪；阶段三后段。 |
| 7. 故障卡不反复抢页：已展示的同一故障不因重复回调持续抢回页面 | 仅 1.2.1 174037 合入，1.3.1 155856 未合入；D 技术版“故障身份及手动切页”记录身份快照、手势/程序恢复和过期回调边界。 | S MainActivity.initRightFaultView、故障回调/导航卡联动及 S-R/smali_classes2/com/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoManager.smali 已有；与猎装页面体验直接相关。 | 中高／中等 | 同故障重复、新身份、清除重现；区分真实手势、程序切页、布局恢复；切屏不误消费提示机会；阶段二独立选择。 |
| 8. 三方音源“＋”发现与管理 | 已有发行能力；L-M/sources/SourceCatalog.java、SourceDiscovery.java、SourcePicker.java、SourceDirectory.java；汽水/风火轮固定条目及通用发现。播放器可发现不等于已连接或有歌词。 | S-R/smali_classes2/com/hozonauto/netahome/dockcard/media/DockCardMediaHolder.smali、MediaManager.smali 有 OEM 源选择；需区分 OEM 数字源与新增包身份。 | 中高／中等 | 首批已选发现/添加最小切片；候选来源、添加/移除/选择/持久化边界及权限/可用性失败待研究冻结，不表示 S 接口兼容。所有新增路径必须有诊断；单一音源控制/会话恢复另链评估能否进入首批，歌词原则后置并评估低风险最小切片，音乐最终边界待报告冻结。 |
| 9. 会话连接、播放控制、恢复与跟随 | L-M/sources/BrowserSession.java、SourceRuntime.java、PlaybackSourceFollower.java 已实现，后续恢复修订入包；历史跟随问题不能统一称根治。 | S MediaManager.setCurrentMode、pauseAndPlaySource 和 Holder 更新路径存在；实际外部媒体、唯一会话、身份及权限未知。本轮未在 S Manifest 见 MEDIA_CONTENT_CONTROL 声明，不等于确认实际无权限。 | 高／接口适配中等，实际权限/源端未知 | 独立研究单一真实音源的播放控制/会话恢复，L 仅作只读参考，评估是否进入首批；公开协议缺项时优先评估标准媒体会话控制，按实际action/command、权限及唯一session门控；不支持则禁用诊断，派发与观察生效分开。S权限/会话可见性、进程重建和断连恢复边界仍待报告，不伪造私有命令。完整多音源跟随不自动纳入，不提前写成 S 兼容。 |
| 10. 大小卡歌词、前奏提示与暂停保持 | L-M/SmallLyricView.java 的 setFrame、onDraw，McLyricEngine.java、LyricHost.java 有实现与发行；适用源和场景有限，不能写全播放器通过。 | S Holder.updateLyric、S-R/smali_classes2/com/hozonauto/netahome/dockcard/view/MediaInfoView.smali 的 setLyric、updateSize 已有；需接入布局、进度和旧词退出。 | 中高／中等 | 歌词原则后置，但独立研究是否存在低风险最小切片；供词/曲目身份、大小卡布局、进度及换歌/换源退出等依赖待报告，不能先行纳入或永久排除。 |
| 11. 在线补词与多源回退 | L-M/HistoricalLyricsClient.java 的 fetch、fetchLrclib、preferredFailure、matchLrclib；会话词优先，再网易→LRCLIB。131 于 12 月 3 日入包，121 174037 已更新相关处理，见 D；不是 QQ/酷狗官方歌词接口。 | S Manifest 有 INTERNET，原厂已有歌词 UI；关键依赖是曲目身份、版本匹配、请求取消、预算及项 9/10。 | 中／代码路径中等，在线命中未知 | 无词/纯文本/时间轴、多录音歧义、网络失败、取消、限频和不串歌；阶段二后段。 |
| 12. 吒友原生歌词、循环与收藏 | L-M/NetaSessionLyrics.java 的 read、fence 和 sources/NetaControls.java 的 snapshot、gate 已实现；受 io.neta.music 真实协议、版本、身份和唯一会话约束。 | 原包清单不证明 S 实际安装该外部 app 或合同相同；不是全部播放器通用控制。 | 高／源端未知 | 实际版本、原生词同步、循环/收藏回执、换歌时旧命令拒绝；阶段二可选专项。 |
| 13. 音源条、主题与封面布局 | L-M/sources/SourceBar.java 的 bind、measure、dispose，SmallLyricView.java、OemCoverGuard.java；已有动态排布与主题处理。 | S Holder 有媒体 binding 与资源，但 L SourceBar 还依赖 iconList、isIconExp 等增强宿主合同；需按猎装卡片改接，不能直接套。 | 布局中，组合中高／中等 | 1568×1200、1600×2034、1600×2560 三种内容区域对应的实际卡片区域，展开收起、明暗主题、封面/歌词/按钮互不遮挡；随阶段二。 |
| 14. 跨进程状态栏完整呈现 | L 桌面已有图标投递；121 补限速、摄像头、超速及 ACC 箭头，12 月 6 日发送链保持；证据为 12 月 3 日出包报告和 D。独立状态栏效果不包含在桌面 APK 中。 | S Dispatcher 已用 SystemUILibManager；未读 S SystemUI 原包、接收 ABI 或布局。保留 dock/状态栏不证明接口兼容。 | 桌面中，完整顶部高／接收端未知 | 若选择此项，再核真实 ABI、首值/重连/OFF、主题、方向、让位及可见画面；阶段四可独立讨论，不是首批无条件前置。 |
| 15. 统一诊断 logcat | L-LOG/RoadTestLog.java 当前使用 MWEnhance，ssSystemLog、SYSTEM_TAG、分段输出和计数；D 记四个自有诊断文件通道转 logcat。旧滚动文件说明不代表当前行为。 | S App/MainActivity 及媒体/SR/ADAS 方法可接；首批覆盖 SR 命名关键链与音乐功能启动/发现、候选结果、添加/移除/选择/持久化、权限/可用性失败、切换/恢复失败；所有新增功能必须有诊断，全局屏幕尺寸不是 SR 分支输入。 | 最小低，完整覆盖中／中等 | 首批已选。共同使用 tag/module/feature/event/result/reason/session/seq，沿用扩展字段、脱敏、限频、容量与丢弃计数边界；预算数值未冻结。日志不等于文件/分享回执，也不要求每次底层调用输出；阶段零。 |
| 16. SR、导航和车辆属性只读采集 | L-LOG/SrLogStore.java；L-C/collection/NavCollector.java、NavSnapshot.java、NavCollectionButton.java、SteeringProbe.java。V234 有离线交付且 runtimeVerified=false；当前诊断输出按 logcat 合同，不承诺旧六卷文件。 | S 有 SR 帧、导航回调与 CarService；L 的 TURN/HAZARD/ANGLE 属性号、配置、单位和时钟不能直接认定适用。 | 中高／入口中等，信号未知 | 启停释放、权限、单位/时钟、断连重连、预算和开销；阶段零按所选功能加入，完整采集非首批必需。 |
| 17. 性能诊断与导航构造优化 | L-LOG/RoadTestLog.java 性能诊断、L-C/collection/NavSnapshot.java 部分逐行临时字符串构造调整，12 月 6 日入包；无基准证明更流畅或根治卡顿。 | S 有相应数据入口可观察；未证性能瓶颈和收益。 | 实现中，收益未知／证据有限 | 同场景 CPU、队列、耗时与画面对照；有性能证据后专项，不预先承诺改善。 |
| 18. LaneRibbonShadow 与被动车模诊断 | L-C/sr/LaneRibbonShadow.java 默认只读计算/摘要，上限 8 lane、64 point；D 说明 Unity 色带可视化关闭。121 被动车模 RGB=null/display=off 等是诊断状态，不是灯效。与项 4–6 的既有可见色带严格区分。 | S 有车道与灯状态字段；观测基础存在，不证明可见效果已实现。 | 诊断中，可见效果未知／中等至低 | 确认不写回 OEM 几何/信号、规模及开销；阶段三研究工具。可见优化或灯效应另立需求。 |

## 首批已确认范围与待定边界

- [首批可见功能选择](tickets/01-visible-first-batch.md)已记录用户扩展方向：**SR 命名交互 + 音乐卡片第三方音源发现/添加的最小可行切片**，共用可扩展 logcat 基础。音乐研究分为发现/添加、单一音源播放控制/会话恢复、歌词三条独立链路；L 控制/恢复可作只读参考以评估能否进入首批，歌词原则后置但要评估低风险最小切片。研究报告结论接收后再冻结首批音乐边界，不从 L 实现或 S 原包入口推断兼容。
- [首批交互与通过标准](tickets/02-first-batch-interaction-acceptance.md)已关闭并记录完整用户确认：SR 故障卡片显示时按钮常显，停车可操作，不等待智驾或行驶状态才显示。启动默认 PILOT；正向识别到 NNP 自动切至 NNP；NNP 消失或暂时未知时保留上一次已确认的命名分支；明确识别到 PILOT 时才切回 PILOT。默认分支不等于识别结果，停车不保证识别为 PILOT。PILOT 与 NNP 的四档选择分别记忆，切换时恢复该分支最近保存的有效档位；用户本次确认首次进入两分支均用各自 0 档，PILOT 显示 LCC、NNP 显示 NNP。该默认值来自用户确认，不是从 L 现状推断；动态验收尚未执行。
- 分支只依据 SR 与页面/卡片状态；1568×1200、1600×2034、1600×2560 先作为回归场景。只有实际卡片 bounds/可用区变化影响可点击性时才局部适配，不预设三套命名布局。
- [logcat 诊断事件与预算约定](tickets/04-logcat-diagnostic-contract.md)单列日志契约决策：按 session/seq 关联关键业务步骤，为后续功能保留版本和扩展字段，约束限频/容量及敏感数据；具体预算仍待冻结。用户已确认首批将命名交互与 logcat 关联验证组合进行，按停车点击、NNP/PILOT 切换、未知保持、两分支独立记忆、切页/重启恢复、三种显示区域回归的顺序，同时核对界面和日志；详见仍开放的 [阶段交付与验收节奏](tickets/03-delivery-validation-cadence.md)，该票保留后续阶段门槛与反馈节奏决策。所有动态场景未执行。

### 所有新增功能的诊断约束与音乐研究边界

所有新增功能必须带诊断日志，统一使用 tag/module/feature/event/result/reason/session/seq，并沿用脱敏、限频和容量边界。音乐至少覆盖功能启动/发现、候选结果、添加/移除/选择/持久化、权限/可用性失败、切换/恢复失败；未支持或未执行的路径如实区分，不伪造完整播放或恢复成功。module 至少为 sr_naming、music_source、playback、session_restore、lyrics；tag 是稳定诊断入口，feature/event 分别表示能力和步骤，result/reason 表示受控结果与原因，session/seq 用于关联。屏幕/卡片模式仅为场景，不替代 SR 状态。复杂音乐可以后置，但首批须先明确可扩展、便于主线读取的诊断基础；发现/添加与后续获选播放、恢复、歌词分别具备必要事件集合和受控原因码。具体事件/原因码字典与预算数值未冻结，详见开放的 [logcat 诊断事件与预算约定](tickets/04-logcat-diagnostic-contract.md)。

[第三方音乐音源可移植性研究](research/third-party-music-portability.md)研究结论待接收，当前无已接收结论；仅按标题保留后续引用，不推断 S 兼容。已关闭的 SR 交互票不覆盖音乐新增交互；[首批音乐边界与通过标准](tickets/05-third-party-music-minimal-slice.md)保持 open，等待三条独立链路分别交付证据、风险、未知与纳入建议：

- **发现/添加**：保留首批方向；研究候选、音乐卡片入口、身份/权限及添加/移除/选择/持久化的最小边界。
- **单一音源播放控制/会话恢复**：L 可只读参考；用户确认暂停/上下曲等控制不因吒友爱听仓库或公开协议未提供就排除，协议缺项时评估并优先使用标准 MediaSession/MediaController.TransportControls 或 Media3 actions/commands。仅在对应 action/command、权限及唯一 session/身份合同通过时启用，否则清晰禁用并诊断；不伪造私有命令，不将发送当生效。仍待研究核实 S 权限/会话可见性及目标能力、切换/断连和恢复依赖，评估是否进入首批；完整决策见 [首批音乐边界与通过标准](tickets/05-third-party-music-minimal-slice.md)，不提前宣称 S 兼容。
- **歌词**：原则后置，研究供词、曲目匹配、显示/退出及失败边界是否能形成低风险最小切片；报告前不先行纳入或永久排除。

三条链路后续获选的所有新增功能都必须使用 tag/module/feature/event/result/reason/session/seq；控制/恢复与歌词须补齐各自关键可观察结果及失败分类，沿用同一脱敏、限频和容量边界，不能把日志当成功回执。研究结论未接收时只记录问题，不虚构结论；日志预算与阶段工单继续 open。

### L 现状与猎装需求事实对照

- 2026-12-07 单独授权的只读核查确认：L 当前维护宿主 [RoadTestReceiver.smali](E:/muwindown/HozonMultiWindow-app-enhance/target/decoded/smali_classes2/com/hozonauto/multiwindow/roadtest/RoadTestReceiver.smali)（22244 bytes，SHA-256：`B084814184A7A921174B65331A1EE940B1950CDF3C8460FCA85047F1C4427F80`）使用单一全局字段 `sNamingMode:I`（L15）和偏好 `roadtest_sp:naming_mode`：`ssInit`（L86，读取 L115–123）以默认值 0 加载同一字段；`ssNextNamingMode`（L321）更新该字段后调用 `ssSaveNamingMode`；`ssSaveNamingMode`（L465，写入 L480–486）向同一 key 执行 `putInt(...).apply()`。`ssModeName`（L273）仅在共享索引 0 时按分支显示 LCC 或 NNP，不是分槽保存。因此 L 当前静态实现是**共用记忆**。本次用户要求猎装 PILOT/NNP **分别记忆**并在切换时恢复各分支最近保存的有效档位，这是新需求，不是 L 现状。猎装首次各用 0 档（PILOT 显示 LCC、NNP 显示 NNP）另有本次用户确认，不是由 L 的共享默认索引 0 自动推定。本结论限于已核对的当前维护源码，读取命令退出码 0；未重验发行 APK 或运行效果，不复制实现。

## 阶段路线建议（SR 组合顺序已确认，音乐切片与阶段门槛未决）

| 建议阶段 | 可讨论内容 | 阶段验证焦点 |
| --- | --- | --- |
| 阶段零：最小观察基础 | 所有新增功能均须诊断；首批 SR 与音乐发现/添加共用 tag/module/feature/event/result/reason/session/seq，不默认加入完整信号采集 | SR 关键链与音乐发现/候选/配置管理及权限、可用性、切换/恢复失败可关联；脱敏、限频与容量共用，预算未冻结。 |
| 阶段一：可见界面基础 | 首批已选双分支四档命名及其按钮/偏好；按钮锚定 SR 故障卡片，卡片显示时常显且停车可操作；其他开关未自动选入 | 启动默认 PILOT，正向 NNP 切换，NNP 消失/暂未知保持上次已确认分支，明确 PILOT 才切回；双分支分别恢复最近保存的有效档位，首次各用 0 档（PILOT 显示 LCC、NNP 显示 NNP）。三种尺寸回归，仅卡片 bounds/可用区变化影响可点击性时局部适配；不遮原厂提示。 |
| 首批音乐：三链路研究后冻结边界 | 发现/添加保留首批方向；单一音源控制/会话恢复评估进入首批，L 仅只读参考；歌词原则后置并评估低风险最小切片，报告结论待接收 | 三链路分别交证据、风险、未知与纳入建议；获选能力均对照界面/业务结果与 tag/module/feature/event/result/reason/session/seq，接口、通过标准及与 SR 的组合门槛未冻结，动态验收未执行。 |
| 阶段二：后续单功能闭环建议 | ADAS 桌面显示、故障卡，或未进入首批的音乐扩展；待研究后另行选择，不提前将单一音源控制/会话恢复全部后置 | 区分输入/状态/可见结果后再做组合回归；歌词原则后置但仍待低风险最小切片评估，不把发现/添加自动扩大为完整音乐能力。 |
| 阶段三：色带与几何 | 仅当选择色带时核信号、字段/坐标、序列化、Unity 消费和视觉 | 逐层证据，断流/OFF 能退出；历史 L 视觉反馈不能替代 S 三模式验收。 |
| 阶段四：独立顶部效果 | 用户选择时，再处理 S SystemUI 原包、ABI、接收布局及组合 | 顶部真实呈现、主题/方向/让位、重连及生命周期；不绑定所有桌面首批。 |

阶段编号用于表达建议依赖顺序；已有六步冻结的是 SR 命名与日志的组合顺序，音乐发现/添加保留首批方向；单一音源控制/会话恢复及歌词最小切片按独立链路研究后，再冻结首批音乐边界、接口、验收细节及与 SR 的组合门槛。所有新增功能都须界面/业务结果与日志对照，不按本表的阶段拆成互不对照的验收。范围扩展不等于完整音乐能力、后续阶段门槛、反馈节奏、实现授权、工期或出包承诺也已确认。HAL 深挖只在选定功能确实依赖它时进入路线。远端分享不是规划或首批验证的无条件门槛。

## 需要保留的区别

- L 原有可见色带/开关与 12 月 6 日新增只读 Shadow 是两类能力；不能把前者抹成只有观察，也不能把后者写成新视觉交付。
- SwapClickListener 名称有误导：当前实际为 NNP 暂停态色带开关；真换边仅 RoadTestReceiver.ssApplySwap 与广播 cmd=swap，没有已实现桌面换边按钮。此事实见 L 文档 domains.md F5；S 广播及窗口服务兼容仍未知。
- “＋”发现播放器不等于连接、控制或歌词可用；LRCLIB 不等于各播放器的官方歌词 API；严格供词不能泛称已完成。
- 独立状态栏、可见车模灯效、Shadow 可视化、全部性能故障修复不自动属于 L 桌面当前已实现完整范围。
- 本文件不包含新的设备取证、实现、构建、签名、ADB 或车验结果；本轮仅维护用户已确认选择及仍待决定的边界，不访问旧 S 材料，不代替用户补答。
