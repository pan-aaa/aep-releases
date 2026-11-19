# 原厂卡片冷启动与跟随链路：只读补审

审查日期：2026-11-19。输入 HEAD 由 root 固定为 `596b4ec1a9f8df217f050b14a39d6e97d23219b5`；本审查不运行 Git 命令，也不声称重新验证了该 HEAD 的工作区归属。实际读取字节由 `INPUTS.json` 固定。

**以前查过原厂，但没有完整查过这次的初始化／恢复／连接回灌组合。** 11 月 12 日报告已经直接从 `input/original.apk` 读回 OEM Binder、source、metadata 与 holder 跟随链，也核对过实际 V221 接线。11 月 15 日报告追通过增强 Owner/Follower/Browser 的恢复、身份和委托链。本次补审新增确认一个静态可达缺陷 C03：保存的 OEM 选择恢复为 B 后，宿主 `mCurrentMode` 仍可能恢复旧 A；commonControl 连接随后向 A 发切源请求并读取 A 的快照。现有选择门会拒绝该异源快照。后续真实通知可能再改变选择，因此不能把它描述成必然永久卡死，更不能据此认定某车某次现场故障的原因。

## 固定原件与路径

工程绝对根为 `E:/muwindown/HozonMultiWindow-app-enhance/`。下列别名只为缩短表格；`EVIDENCE.md` 每段均列完整绝对路径和文件行号，`INPUTS.json` 固定 SHA256。

| 别名 | 工程内具体目录 |
| --- | --- |
| O | `patches/car1-neta-update-coldstart-followup-20261112/bytecode/original/classes3.dex/com/hozonauto/netahome/dockcard/media/` |
| OE | `patches/car1-neta-update-coldstart-followup-20261112/bytecode/original-extra/classes3.dex/com/hozonauto/netahome/dockcard/media/` |
| OA | `patches/oem-coldstart-audit-20261119/bytecode/original-activity/classes2.dex/com/hozonauto/multiwindow/MainActivity.smali` |
| T | `target/decoded/smali_classes3/com/hozonauto/netahome/dockcard/media/` |
| J | `target/java/com/hozonauto/netahome/dockcard/media/sources/` |
| TA | `target/decoded/smali_classes2/com/hozonauto/multiwindow/MainActivity.smali` |

原 APK 为 206,714,938 bytes，SHA256 `28f517575a421f21753a8f26acd103cbffd86be9dc2fa1b2b9d038aa8e3e3811`。本次从 ZIP 实际读取并固定三份 DEX 的 SHA256；`.work/dec-stock2100` 的三份 DEX 与之相符但没有 smali。`reference/` 为空且没有 `reference/decoded`；`.work/ref-decoded` 是 enhanced-payload.apk / 2.11.1，`.work/dec2100` 是 unsigned-2100.apk 且 DEX 不符，均不作为原厂原件。

O/OE 沿用 2026-11-12 直接针对该原 APK 的回读文件；既有 `APK-INPUTS.json`、两份 `read-original*.receipt.json` 与 stdout 也已固定。本次用同一既有 reader 对原 APK 的 MainActivity 精确 descriptor 追加单类回读，真实 exit=0，stdout 指明 classes2.dex、selected_classes=1。对外部组件精确类 `Lof/mediaserver/hz/service/MediaService;` 的只读类定义检查 stdout 为 selected_classes=0、exit=1、stderr 为空；这个非零结果表示未选中类，不能写成成功执行了服务器逻辑。

## 原厂完整链路

| 环节 | 原件具体方法／文件行 | 确认行为 |
| --- | --- | --- |
| manager 初始化／保存源 | O/MediaManager.smali:42、72、75；loadLastMode:150–178；setCurrentMode:669–800 | 默认 mode=5，初始化列表后从 `media_sp/last_media_mode` 恢复；设置不同 mode 时先 `updateCurCard`，后写 mode，再保存常规 OEM 源。4/7/9不写该旧偏好。 |
| holder 构造次序 | OE/DockCardMediaHolder.smali:41–176 | initMusicCardSize:125 → initNetEaseSource:128 → MSM.bindAndRegister:139 → helper.init:150 → setOnAudioSourceSelect:161 → manager.setMediaHolder:168。构造时尚无“连接已经完成”的保证。 |
| 网易设置 | OE/DockCardMediaHolder.smali:421–490 | 450先注册真实 ContentObserver，453读取 `Settings.System.netease_cloudmusic_installed`，487调用 helper.setHasNetEaseSource。 |
| helper 初始选择 | O/voiceanim/SoundIconViewHelper.smali:979–1059；1061–1076；1324–1338 | 初始化图标和 adapter 后，从 manager.getCurrentMode 取同一恢复源，showCurIcon；注册 listener 时投递初始回调，读取当前 head 两次，调用 `onPageSelect(current,current)`。 |
| 初始 holder 回放 | OE/DockCardMediaHolder.smali:2333–2410 | 初始 same/same 仍经过 setCurrentMode:2366 → pauseAndPlaySource:2373 → 获取／创建缓存:2380–2396 → updateMediaView:2407。pauseAndPlaySource 对相同 from/to 立即返回（O/MediaManager.smali:585–590）。这个原厂回调包含宿主投影／缓存渲染，不能只概括成 transport。 |
| 绑定与注册 | O/MediaStatusManager.smali:1317–1333、521–613；$2.smali:38–100；$3.smali:38–117 | bindAndRegister 保存 context、注册广播、分别绑定 Audio 与 commonControl；Audio 连接先登记接口，再78注册 `$5` listener。commonControl 连接78注册 `$6` listener，99 linkToDeath，104调用 onMediaServiceConnected。Audio 连接本身不主动取完整媒体快照。 |
| 连接主动回灌 | O/MediaStatusManager.smali:788–799、2022–2185 | worker 2033读取 manager.getCurrentMode → 2037 mCurrentPlaySource → **2063 setMediaSource(current)**；BT/USB state 与repeat同步后，**2156 getMediaInfo(0,current) → 2163 `$5.onMediaInfoChanged(snapshot)`**。一次 try/catch，没有独立快照重试。它并非纯被动订阅。 |
| 真正 source 通知 | O/MediaStatusManager$5.smali:747–762、46–93；O/helper:1084–1180；OE/holder:2333起 | 通知切到 main → 仅现有成员 setCurrentSource → 移到首位 → same/same holder 回调。它不会从此 same/same 路径直接 pause/play。setCurrentMode 在 mode 不同的场景仍经 updateCurCard 发 setMediaSource。 |
| metadata 跟随 | O/MediaStatusManager$5.smali:260–742；O/MSM:647–665、760–785；O/manager:484–570；OE/holder:2792–2884 | 完整 HzMediaInfo 形成分源缓存，经 main 刷新 holder；异源不播放则拒绝，异源正在播放会 showCurIcon:2860 / setCurrentMode:2867。原厂独立 onPlayStateChanged:765–774 为空，不单独驱动卡片。 |
| 重连与解绑 | O/MSM$BindServerBroadcastReceiver.smali:59–155；$2:103起；$3:120起；$4:38–117；O/MSM:1155–1313 | server-start 广播按 bound/connected 重绑两接口；断开会清连接状态和接口。common death 注册在common接口，原厂 binderDied 却按 audio 接口 unlink、再 bindMediaServer，此为继承实现，本轮不修。私有unBind方法负责注销listener/unbind，其调用者是server-start恢复分支。 |
| resume／destroy | OA:3734–3780、3454–3617；O/helper:1078–1082 | 原厂 onResume 只有日志及 Unity 恢复；onDestroy:3524调用 helper.onDestroy，而后者为空；未见该 Activity 调用 MSM release/unbind。MSM 受审公开方法集也没有生命周期 release。不能把原厂 resume 当作必有媒体补读。 |

## 当前增强链与原厂的关键差异

1. 当前 helper（T/voiceanim/SoundIconViewHelper.smali:851–858）先读旧 manager mode 当 fallback，再由 `J/SourceDirectory.java:235–255` 按新 `selected_key`、声明、身份及实际可用成员解析恢复源，调用 `restoreSelection`。`SourceSelectionIntent` 不是当前独立 Java 类；此合同由 Directory 与 Runtime 的这些方法实现。
2. 当前初始 listener（同 helper:863–873）只执行租约校验与 `SourceRuntime.restoreCardSelection`，已经不调用原厂 same/same onPageSelect。`J/SourceRuntime.java:366–372` 只唤醒 Owner / render；render:848–860 只负责 empty / external。`SourceCard.prepareOem:52–58` 只恢复控件 enabled 等默认值。三处都不更新 OEM manager mode，也不回放 OEM cache。
3. 当前真实自动跟随 `J/SourceRuntime.java:549–580` 在568–569重排并以 AUTOMATIC 保存新 `selected_key`，572只反射写 `mCurrentMode`；未调用 `setCurrentMode`，未写旧 `last_media_mode`。当前 `SourceDirectory.persist:199–218` 也只写新偏好。真实显式 OEM 选择仍由 holder 正常回调进入 setCurrentMode。
4. 当前恢复 `J/SourceRuntime.java:630–646` 的同项早退与变更分支都不写 manager mode。它以 RESTORED 交给 Owner；Owner:97–118对 OEM 只撤销旧观察后返回，不建立外部会话观察，因此不会另有 Owner 同步 OEM mode 的补偿。
5. 当前 `T/MediaManager.smali:221–255` 仅在 `selectedExternalId()!=0` 时返回增强外部 handle；OEM 选择时仍236直接读旧 `mCurrentMode`。`SourceRuntime.selectedExternalId:695` 对 OEM 返回0。
6. 当前 commonControl worker（T/MSM:2123–2299）沿用原厂 active reselect/snapshot；仅在2164及2261加 OEM id 门。OEM mode仍2167发 `setMediaSource`，2264取 `getMediaInfo(0,mode)`，2271交给原回调。`T/MSM$5:244–252` 先经 dispatch/allow门，`J/SourceRuntime:954–977` 拒绝与当前选择不同的 OEM metadata。
7. 当前 Activity:2915建立 desktop owner；3690销毁。card bind/attach/detach 见 Runtime:320–353，真实 detach关闭 Follower/Browser、重置连接stamp、释放observer；Desktop销毁再关闭 Owner及包事件。Activity onResume:3974–4020与原厂方法规范化一致，没有补读媒体。
8. 当前 Follower 在attach后启动真实扫描，保留权限、身份、成员、完整state、唯一PLAYING/token及150ms确认；OEM通知仍保留freshness、root、显式epoch、latest及已知公共PLAYING冲突门。BrowserSession:302–318 注册 callback后读 metadata/state，398–404在原门内发布；443–452注销关闭。Owner:289–343的外部观察及两秒重核、Browser:252–297的委托补发布也不会同步OEM mode。这里不能为补冷启动而放宽门槛。

## 新增可证缺陷 C03：恢复选择与宿主 mode 分离

**级别建议 P2。触发前提是两个不同、已加入并可用的常规 OEM 源 A/B，以及新保存选择与旧 legacy偏好不相同。无需伪造 callback 或引入外部身份。** 例如 A=5（QQ）、B=6（喜马拉雅），对应 Catalog:27。

| 步骤 | 静态可达状态和证据 |
| --- | --- |
| 1 | 用户先真实选A，旧 `last_media_mode=A`。随后真实 OEM B 通知通过原有严格门，`followSelection(B)` AUTOMATIC保存新 `selected_key=B`，内存 mode=B，旧偏好仍A。B metadata到达时 helper head已B，因此 holder无需再setCurrentMode；即使某处再调setCurrentMode(B)，当前manager同B时也740–745早退，不补写旧偏好。 |
| 2 | 正常进程结束后重启，manager.loadLastMode仍按旧偏好读A。helper.restoredId根据新保存选择得B；restoreSelection只写 SelectionGuard/RESTORED，showCurIcon只把已有B移到head。此时选中B，manager mode=A。 |
| 3 | commonControl在helper恢复完成后连接，是原构造异步绑定的一条允许时序。worker.getCurrentMode仍返回A，于是setMediaSource(A)、getMediaInfo(0,A)。这是向旧源发了实际AIDL请求，不只是UI选择不一致。 |
| 4 | 若返回的HzMediaInfo.source=A，当前选择B的allowOemMetadata拒绝它；该回灌不能填B的初始显示。随后可能等待B真实元数据，或因远端产生A真实source通知又按现有规则跟到A。本审查不能判远端会采用哪一种行为。 |

这是新发现的“两个恢复权威未同步”问题，不是 C01 的成员暂不可读丢失，也不是 C02 的恢复 fallback反写持久选择。初次 Settings异常导致prepareHelper失败且无retry，已在11月18日成员r2报告:50声明，不列为本轮新增发现。初始listener移除OEM cache回放是已确认差异，但单独定为第二缺陷还缺少自然服务／快照时序证据，本轮不拆出额外P项。

## 以前查过什么、这次补了什么

- `patches/car1-neta-update-coldstart-followup-20261112/CROSS-APP-OEM.md:26–36` 已直接核原厂source/metadata、same/same、空onPlayStateChanged及V221接线；因此“以前从未看过原厂”不成立。它未完整列出manager legacy restore、helper初始化listener、commonControl连接主动set+get三者组合。
- `patches/v225-follow-album-closure-chat-20261115/REPORT.md:13–18` 已列出增强restoredId/restoreSelection及初始listener替换，结论限定在已追通跟随/身份/anchor/委托/消歧范围；没有对 OEM 的新selected与旧manager恢复差异作交叉证明。
- `patches/coldstart-closeout-20261118-r2/REPORT.md:48–50` 明示真实merge入口和Settings异常限制；`patches/coldstart-selection-intent-20261118-r2/REPORT.md:44–46、75–77` 则保护durable intent、RESTORED非显式和既有门。本次不得通过恢复旧onPageSelect／setCurrentMode去撤回这些保护。

## 修补边界与验证状态

具体方法候选见 `C03-DESIGN.md`。仅同步 `mCurrentMode=B` 能修正后续读取B，却会使原连接worker改为 `setMediaSource(B)`；这不能被宣传为“RESTORED全链被动”。原APK客户端没有该远端MediaService实现；可证明setter被调用，不能证明它必然自动play。若要求恢复无切源／播放侧效应，设计必须同时隔离连接处的setter和只读snapshot，不能只加反射写，也不能恢复onPageSelect/setCurrentMode。

本次只有静态读取、摘要、既有reader单类回读与审查文件写入。未改生产、metadata、共享日志或Git；未编译Java、运行特性生成／exporter、汇编、打包、测试、网络、设备或模拟事件。`METHOD-DELTAS.json` 对44个受审方法去debug/register-count并规范化真实label后比较，23个文本规范化相同；不得把其余21个“不同”自动解释成缺陷，也不是完整语义等价证明。最终输入一致性见 `VERIFY.json`。没有运行验收通过声明。
