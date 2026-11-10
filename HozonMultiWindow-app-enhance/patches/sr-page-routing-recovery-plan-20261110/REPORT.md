# SR 页路由来源、退出与诊断覆盖

已定位两条业务选页链及其退出条件；静态证据尚不能确定现场由哪条链触发，也没有证明可实施的最小恢复缺陷。本轮不提出代码修复。用户当前看到的是正常桌面，`fault_root_layout` 只是源码字段名，不能据此判定当前是错误页。

交付日期：2026-11-10。仅本目录新增文件；无生产写入、设备命令、重启、停用增强、构建、Git、APK/DEX解码或新增观察器。此前交付保持原样。`PHASE-REPORT.md` 为原阶段说明，本文件是正式收束结论。

证据固定为35份完整源文本/既有报告快照：`SOURCE-PINS.json` 的34份，加 `SUPPLEMENTAL-SOURCE-PINS.json` 的1份 `public.xml`，后者只解析资源名。`METHOD-INDEX.json` 索引286个smali方法，65份完整方法摘录保存在 `evidence/methods/`；行号均指 `inputs/` 中冻结文本的一基行号。Java文件也按完整快照固定。本报告未向外部资料扩展。

以下简写都指 `inputs/target/decoded/`：M为 `smali_classes2/com/hozonauto/multiwindow/MainActivity.smali`；M10/M12为同目录 `MainActivity$10.smali` / `MainActivity$12.smali`；C/F为 `smali_classes2/com/hozonauto/multiwindow/map/nav/view/CardScrollLayout.smali` / `CardScrollLayout$FlingRunnable.smali`；U/H为 `smali_classes2/com/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil.smali` / `DockCardCarInfoUtil$1.smali`；S/L为 `smali_classes3/com/hozonauto/sr/util/SrCardSwitcher.smali` / `smali_classes3/com/hozonauto/sr/view/LeftCardWarnViewHelper.smali`。完整路径和源哈希可由方法索引复核。

## 业务入口和实际选页条件

故障聚合链为 Controller的车辆属性监听/初始刷新 → U的状态更新和 `checkCarInfo()` → `handleDisplayMessage(show)` → callback → M12的UI投递 → M的 `access$1300` → `updateFaultState(show,ignore)`。M12:163–176在构造lambda时交换两个布尔参数，其lambda:38–52再交换回来；不能把这一点误读成show/ignore颠倒。初始化设置callback也会重新 `checkCarInfo`（U:7780–7790），初始 `requestRefresh` 取轮胎、门、座椅、前后盖、挡位等状态后也会检查（U:7676–7752）。因此入口既可能是初始状态，也可能是后续变化，静态源码不证明现场发生过哪一次。

告警/PDC链为 L 的实时事件或缓存重发 → S.`closeFaultCard` → listener.`onSrCardSwitch(PDC)` → M10投递主线程 → M10的lambda。实时路径先通过已有ADAS属性表及 `canSendData2Unity` 门槛，再要求 `mSrCardSwitchPropMap` 包含属性（L:250–395）；缓存重发方法 `reSendSRLastCan2Unity` 遍历缓存，按同一切卡表决定是否调用S（L:754–918），该方法体内没有重复实时路径的 `canSendData2Unity` 检查。不能仅凭函数名或日志时间认定是实时车辆输入。

在EP32分支中，定义 A = `!CardScrollLayout.isInBigLayout && split_float_layout.visibility == VISIBLE`。资源 `0x7f0902d5` 在冻结 `public.xml:9692` 对应 `split_float_layout`（`RESOURCE-ID.json`）；名称本身不证明运行时内容或可见性。

| 入口/条件 | 目标与守卫 | 返回或退出 |
|---|---|---|
| M.`updateFaultState(true,ignore)`，EP32 | A时index2，否则index1；已在该index则直接返回；否则 `setOverridePage(index,true)`（M:1899–1979） | 持续显示由聚合/定时/callback决定；并非每次都切页 |
| 同方法show=false，EP32 | A且当前页2，或非A且当前页1，才取lastPage；lastPage>-1时请求 `setOverridePage(lastPage,false)`（M:1984–2073） | 非force请求仍可能被用户移动标志或已在目标页挡住；其他当前页不请求返回 |
| 同方法，EP40/41 | 仅 `SplitConstraintLayout.isSmallCard == SMALL_CARD` 时进入show/hide；分别 `faultViewShow(false)` / `faultViewHide(false)`（M:1839–1873） | 非小卡直接返回；此分支不使用EP32的index规则 |
| M10告警/PDC UI执行 | 先 `hasFault()`；true直接返回。无故障时EP32选A?index1:index0，force=true（M10:38–196） | EP40/41为 `faultViewHide(true)`；PDC布尔只在选页后触发自动尺寸事件，不直接决定index（M10:198–218） |
| M.`refreshAdapter` | SMALL_CARD时 `dockCardScrollLayout.setOverridePage(1,true)`（M:4085–4103） | 其他尺寸调用独立的 `WidgetVScrollLayout.setOverridePage(2,true)`；不能混同为SR CardScroll请求 |
| M.`refreshCard40` | `statusChanged=false`即返回。回到SMALL_CARD时按Widget视觉页/保存dock页请求dock页，force=true（M:4124–4164、4501–4606） | Widget页0：保存dock页2→dock1，否则保存dock页；Widget页1→dock0；Widget页2→dock1；随后Widget请求页0。其他分支操作Widget页 |
| C尺寸转换 | 大卡迁移tbt视图，原tbt可见时当前2映射到1、其余映射0；小卡且tbt可见时映射0；否则保留当前页（C:353–430、1958–2018） | 请求布局，并重写override/current/lastPage；有条件清除用户移动标志。lastPage不是永久不变的“故障前页面” |
| 用户滚动/普通布局 | F.`updateCurrentPage(I)`由当前子视图位置计算并钳制页码，更新last/current；C.`requestLayout`在滚动已结束且未移动时调用它（F:580–829；C:3422–3525） | F.`run`结束会移除回调、abort并请求布局（F:409–426）；这是Java滚动终点，不是SF位置提交回执 |

S:7–309读取原始property/area/integer value，计算alert/PDC；只有alert或PDC为真且listener非空才调用listener（S:223）。条件包括若干稀疏属性以及 `0x2140086f..0x2140087a` 的值1/2为alert、3/4为PDC等，完整开关见方法摘录。这里没有为每个车辆属性on/off提供对称的“告警解除返回原页”回调。`onSrCardSwitch`只带布尔值，M10执行时还会重新检查故障优先级。不能把S的函数名理解成无条件关闭全部故障状态。

## 故障聚合和退出

U.`checkCarInfo`（527–798）聚合轮胎、门、前后盖、前排/后排座椅等状态；EP32还考虑未学习状态。大卡聚合、小卡聚合和传给 `handleDisplayMessage` 的布尔量不同，不能把一次原始属性值直接等同于showFaultCard或hasFault。

U.`handleDisplayMessage`（1521–1893）在callback存在时先以 `showCardByOtherFault || showByBackFault` 写hasFault；随后EP32分支还可能更新后排故障状态。P挡分支按传入布尔值显示，适用时安排消息2（15秒）；非P分支可按其他故障安排消息2、后排故障安排消息3（60秒）。EP32在无其他故障时，还依后排状态数组及待处理消息3决定show；其他车型分支使用hasFault。最终另外调用 `showSmallFaultCard`。这些赋值先后是源码事实，尚不足以证明运行时状态错误。

H.`handleMessage`（35–265）说明了具体退出门槛：

- 消息1清除showIgnoreBtn和showByBackFault；callback存在时以showCardByOtherFault调用 `showFaultCard(show,false)`，以showSmallCardByOtherFault调用小卡回调。
- 消息2/3只在EP32处理；仍有消息2或3待处理、或showFaultCardDueToFrontSeatBelt为真时不隐藏。否则callback存在才调用 `showFaultCard(false,showIgnoreBtn)`。因此15/60秒不是无条件、唯一或现场已执行的恢复保证。
- U.`removeHideMessage` 在hasFault为true时直接返回，false才移除消息2/3（7541–7588）。
- 点击忽略经M:2321的监听、Manager.`clickIgnoreBtn`进入U.`removeIgnoreMessage`（7590–7674）；其中先写车辆属性 `0x21400f84=0`，再调整后排状态、清除消息1、通知视图并重新检查。本轮没有点击或调用；它不是无副作用的只读探针。

M12的 `showSmallFaultCard` 在SMALL_CARD时隐藏大卡故障容器，并用已有showFaultCard/showIgnore重新调用M的状态更新；其他尺寸只设置大卡容器可见性（M12:54–161）。因此这一回调不宜一概记为直接SR选页。

最小缺陷评估：已经存在条件返回分支、原有requestLayout和尺寸/滚动协调逻辑。当前没有可复现的输入/状态轨迹证明它们违反预期；重复force请求覆盖lastPage、用户移动门槛阻止返回等都只能列为需要具体轨迹才能判定的可能情形。本轮不据此实现补丁、不强制选页/刷新、不硬编码坐标、不修改valid或SO。

## 选页写入和几何边界

C.`setOverridePage`（3545–3778）先记录page/force请求；非force且 `isMoveFromUser` 为true或目标等于currentPage时返回。实际路径停止旧滚动并调用requestLayout，然后把此时currentPage存入lastPage，再写override和current（3687–3710）；requestLayout本身可能先按当前子视图位置重算页码。小卡状态还写 `smallCardIndex`，并通知页面listener。方法返回不能代表最终几何或画面已生效。

C.`onLayout`（3151–3346）先取首个非GONE子项left；override!=-1时改用 `-getWidth()*override` 并清除override；按非GONE子项宽度顺排，末端不足宽度时有偏移补偿。它解释了选页可以把承载SR的子卡放到负left，但不证明某一次现场布局就是由某个回调触发。

沿用已经封存的新旧比较，不解码新旧采集：2026-11-10 15:36，父卡 `14baa1b` 为 `[0,0,582,648]`，Java推导屏幕矩形 `[6,6,588,654]`，SF为 `[-576,6,6,654]`，是顺序采集中的几何失配。18:54父卡为 `[-582,0,0,648]`，Java推导屏幕矩形和SF均为 `[-576,6,6,654]`，是一致离屏。后一时间原始UTC10:54对应北京时间18:54，不是19:54。

两次均非原子快照：18:54不能推翻15:36的失配，也不能证明连续故障、恢复、内部场景绘制或原始根因。私有RT/UI缓存、native矩阵及实际OEM回调执行仍未获得运行证据；既有framework四份DEX的SHA1不一致边界继续保留。引用固定比较快照 `inputs/patches/sr-position-fresh-comparison-20261110/{REPORT.md,COMPARISON.json}`；原比较封存摘要为 `ee9d443ca1d4115867c023427d9638e58791981566edf3a99da8c166787ff02e`。

## 现有诊断能回答什么

| 诊断 | 已有覆盖 | 仍不能回答 |
|---|---|---|
| `turn_diag v1` | 11个属性白名单；原始tuple、既有实时门槛、S的alert/PDC/listener位，M10的dispatch/execute/hasFault/EP分支/page-return等 | 不是全故障聚合日志；无M12→updateFaultState的专用来源/分支身份。车辆属性白名单不覆盖全部S条件和故障属性 |
| `TurnDiagnostics.card` | 只记录布尔callback的stage/detail（Java:68–70） | 源码明确不尝试last-event关联；无异步唯一事件ID。相邻时间不是同一次因果，source_time_raw单位也未知 |
| `sr_display` | CardScroll attach/detach、page_request(page,force)、page_method_return、field_write；有process、owner和epoch | 无调用者或车辆事件来源ID；bridge request编号只跨既有bridge边界，不等于业务页路由编号。field_write/return不证明onLayout、SF或内部场景 |
| V218 `sr_position` | UI线程采集；请求、滚动终点、show/动画终点可触发窗口，onLayout只补入已激活窗口；两次preDraw、1秒超时、至多8行；含page/override/移动/滚动状态、Surface几何/位置、clip、Surface有效性和能力标志允许的反射字段 | 顺序快照，无SF事务、RT事件/回执或native渲染证明；反射失败必须看capability，不能把占位值当实际缓存；无上游事件/调用者ID |
| V218祖先几何 | `SrSurfacePositionDiagnostics.java:165–176`只保留Surface自身与向上两级，另记scope边界 | 完整链最多遍历12级但只保留3项；已知现场更远的父卡 `14baa1b` 不在这三项内，scope边界不能替代该父卡完整几何 |

`turn_diag` 有5秒同状态抑制、每秒16条门槛及共享64队列；SR通道另有预算、锁/速率/队列/槽位/总量丢弃和抑制。position沿用共享SR预算，每owner最多2个窗口、全进程最多16个，活动窗口还会合并/丢弃（TurnDiagnostics.java:423–469；位置类:86–104）。必须同时保留process、时间基准、计数器、窗口结束原因和能力位；缺记录不能推断未发生。`rendered/audio/side_view` 等unknown仍按unknown处理。本轮只审查静态覆盖，没有证明V218已安装或运行，也不接管主线V218独立发行审查。

## 版本绑定、验收与封存

`V215-CURRENT-BINDING.json` 将18份当前smali与既有V215构建输入回执逐一绑定；16份文本完全相同，包括M/M10/M12和故障链。V215 APK回执摘要为 `7ca72d5284ca66f575f191f2b86cc6e1281ce9f02575fe4f0adc758fcf46df65`。C和F使用经V215回执摘要匹配的历史preimage进行逐方法文本比较：去除明确标记的sr_display/sr_position插入块后，原有全部方法文本相同；新增方法仅为对应诊断包装方法。`DIAGNOSTIC-TEXT-COMPARISON.json` 和两个diff可复查。这是源输入/文本证据，不能升级为语义完全等价、安装证明或实际执行证明。既有V215字节引用证据未覆盖MainActivity；本轮对MainActivity使用的是构建输入摘要绑定。

最小恢复验收见 `RECOVERY-ACCEPTANCE.md`：先建立基线；明确驻车写授权后，最多一次约定的进程重建并验收；若仍失败，原厂对照须另行批准兼容且已认证的原厂包及确定的回退路径。静态核查无需停用增强；重启、包替换和卸载增强是不同动作，没有普遍必须先卸载的结论。

`verify_delivery.py` 只读核对快照、版本绑定、完整摘录行号/文本、逐方法诊断差异、资源映射及Python内存语法。`commands/preseal-verification.json` 保存封存前实际结果；`SHA256.json` 覆盖除自身和 `SEAL.json` 外的全部文件，`SEAL.json` 固定清单摘要。封存后必须用工具输出/交回消息中独立持有的清单摘要执行验证；自带清单本身不提供签名认证。此完整性验证不属于Android构建或实车恢复测试。
