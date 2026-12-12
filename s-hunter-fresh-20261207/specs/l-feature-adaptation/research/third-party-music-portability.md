# L 第三方音乐音源能力 → 新 S 猎装原包可行性研究

研究日期：2026-12-07（Asia/Shanghai）。性质：只读研究与实施前规划；没有实现、构建或动态验收。主线接收：`01a233ef-7539-72f3-abcc-913539563662 / local`。

## 1. 结论与范围

**有条件可行，适合分三层推进；清晰可扩展的诊断日志必须先进入首批。** L 已有可分辨的发现/管理接缝，新 S 原包也有卡片、选源与 OEM 播放控制入口；但两端宿主 ABI、选源身份和持久化合同并不相同。建议独立设计 S 的第三方目录，再将“一个已确认源的显式控制＋受限被动恢复”列为有进入条件的首批候选；全局自动跟随与歌词后置。是否具备该控制切片的条件仍取决于真实应用、权限与回调合同。不能将 L 源文件直接搬入或把发现成功当作兼容成功。[L01–L06、L09–L11、S01–S08；本次补充要求]

本报告中的“音乐首批”是本专题候选分档。主线现已记录 SR 命名及音源发现/添加方向，音乐最终边界待本研究接收后冻结；单源控制/恢复仍是条件候选。用户进一步确认首批必须先加入可扩展诊断日志，复杂音乐可后置、歌词原则上后置。本报告不把研究/候选评估等同于产品实施、构建或车测授权。[P01；本次补充要求]

**收尾用户决策优先：** 吒友爱听直接按公开仓库当前最新代码/协议规划，本轮重新核对main并固定完整commit为 **7cd0d4c0bfbbaf28c9d143a89d622dfde83bc1d5**，提交时间 **2026-12-05T07:12:13Z**（北京时间2026-12-05 15:12:13）。暂停、上下曲、seek等私有广播没有的控制，按标准MediaSession/Media3路径规划。**不再等待、也不再请求设备安装版本确认才开展规划**；设备版本、签名、权限、广播可达性与回调行为改列后续动态风险。第11节细化前文候选，前文运行验收门槛不是当前研究/规划的阻塞。[本次最新决策；U03–U10、A04–A06]

### 1.1 输入与操作边界

- 目标设备事实由本次用户给定：哪吒 **S 猎装，05.31.85**；半屏 **1568×1200**；保留 dock/状态栏全屏 **1600×2034**；满屏 **1600×2560**。这是回归区域，不是本次设备测量，也不是卡片实际 bounds、density 或 insets。[P01；本次任务]
- S 只用新根冻结原 APK/ZIP、只读 `reference/decoded` 与新规划材料；L 仅按本次专项授权只读维护 `src/music` 与必要文档，源实现只作合同证据，不导入 S。新根默认输入限制与本次只读研究例外须同时保留。[B01–B04]
- 未读取旧猎装工程、旧候选、旧日志、旧 target/metadata/out/.work；未读取 L 的 target、metadata、凭据、签名私钥或发行物。没有复制 L 产品源码、安装/增强身份或第三方签名 pin 作为新 S 实现输入。
- 唯一写窗是本 Markdown。map、tickets、reference、target、产品源码均未修改；未执行解包、构建、签名、ADB、安装、播放或车辆操作。
- 原 APK 当前实读为 191450509 bytes、SHA-256 见 [I01]；原包 Manifest 和 apktool.yml 的静态身份见 [S01、S02]。固件 05.31.85 是用户设备事实，不能仅由这个桌面 APK 推断设备运行 Android 版本、实际权限或所有系统服务。

### 1.2 三个独立能力范围

| 范围 | 用户行为/输出 | 最小依赖 | 本次判断 |
| --- | --- | --- | --- |
| A：添加/发现音源 | 看到候选、区分 OEM/独立应用、添加/移除、选择并保存；能打开应用时单列启动能力 | 当前用户包可见性、包/组件身份、目录状态与卡片入口 | 静态可行性较高，集成难度中；并不要求默认获得全局会话读取权限。[L01–L06、S01、S07]
| B：播放控制/会话恢复 | 曲目信息、播放/暂停；上下曲/seek 另按支持开放；同一已选源被动恢复与全局自动跟随分开 | 合法 MediaBrowser 或已授权的唯一会话、actions、生命周期、OEM 交还与过期回调隔离 | 单一已确认源的有限切片可候选；全局跟随高风险。不能以“恢复”包含自动启动应用/播放。[L09–L11、S03–S06、A01–A03]
| C：歌词 | 原生会话词、大小卡歌词显示；若另选才在线补词 | 稳定曲目身份、词协议、时间轴/进度、取消和清理、布局 | 独立后续范围；S 有歌词 UI 不代表第三方供词合同成立。[L06、L08、L12、S05、S08]

`NetaSessionLyrics` 只解析特定包的歌词文档头；`NetaControls` 是特定包的循环/收藏协议。二者均不是“＋发现或添加”的必要依赖，不自动进入音乐首批。[L12、L13]

## 2. 已静态确认的 L 合同

### 2.1 Catalog、Discovery、Picker、Directory

1. `SourceCatalog.Entry` 分开保存 key、包名、browser、signer、UI handle 与 OEM id；`external()` 以 `oemId==0` 判定。OEM 项为 1–10，汽水/风火轮是独立固定外部条目；通用第三方由 `register()` 取得进程内负 handle。可学习身份域隔离，不能把 L 的 OEM 全集或负数直接当成 S 媒体服务协议。[L01:L8–19、25–52]
2. `SourceDiscovery.scan()` 汇总 legacy MediaBrowserService、Media3 服务、已有授权的活跃会话、音乐启动入口、系统 audio 分类和少数已知包。**它不是统一白名单过滤器。** Media3 这里只证明“发现依据”，不作为 legacy MediaBrowser 端点；OEM 原厂路由另列，不从相同标签推断是同一源。[L02:L38–88]
3. 通用候选只有恰好一个可访问的 exported/enabled legacy browser 时才选其组件；没有该组件仍可成为候选。签名提取只接受单 signer，异常为空；可发现、可启动、身份匹配、可连接、可控制各是不同事实。[L02:L93–122；L05:L26–87]
4. `SourcePicker` 后台扫描，用 generation 拒绝旧结果；添加/移除按钮调用 membership，本身不执行选源播放。“＋”不应伪装成一个媒体源 Bean。对话框依赖有效 root Context/window token、租约与销毁清理。[L03:L27、43–89、96–114]
5. `SourceDirectory` 分开保存成员意图、顺序、选中 key 与身份。暂不可发现不抹除用户成员意图；持久身份来自保存的 package/service/signer，不用刚扫描到的新 signer 静默改绑。移除当前源会撤销 owner，恢复时校验声明成员、身份和实际可用性。[L04:L19–21、57–71、87–173、175–219、258–278]
6. `persist()` 只接受明确选择或符合合同的自动选择 origin，保存 key/身份，**不把进程负 handle 当作重启后身份**。当前 L 使用 `SharedPreferences.apply()`，调用没有同步磁盘成功回执；实施日志须区别内存更新、写入入队与以后读回恢复。[L04:L222–241]
7. L 的能力说明明确将 discovery 与 connected/lyrical 分开；`PlaybackState.actions` 仅表示声明的控制能力。外部普通卡默认隐藏歌词、循环与收藏，Neta 按另行协议放开。[L06:L8、34–49、84–94；L08:L71–93、117–157、181–195]

### 2.2 Runtime、Browser、Follower 不能被当作目录附件

- `SourceRuntime.beforeSelect()` 关闭旧 browser、取消 seek、递增选择代次、清空旧展示并持久化明确选择；`selectExternal()` 会暂停旧 OEM 源、连接第三方并打开应用。它已经包含有副作用的播放集成，不宜为实现“添加”整体带入。[L10:L843–863、1261–1307、1579–1595]
- `SourceRuntime` 管理桌面/card lease、detach 释放、包新增/移除/替换/启停、观察交还、OEM 回调与恢复所有权；不是无状态工具类。`oem()/allowOemSource()` 说明负 handle 绝不能越过 OEM AIDL 边界。[L10:L175–237、755–815、1596–1639]
- `BrowserSession.connect()` 先检查应用/服务身份再连接明确 MediaBrowser；核对服务组件与 controller 包名。失败后 `compatible()` 仅在**已有** MEDIA_CONTENT_CONTROL 时读同包唯一系统会话，没有申请权限、改 manifest、冒用客户端包或启动通知授权流程。[L09:L154–180、417–481]
- `BrowserSession.command()` 受选择/身份/token/actions/参数门控，返回 true 只表示发送；不能作为对端播放生效回执。关闭时注销 controller/listener/browser 并清理歌词依赖。[L09:L528–568]
- `PlaybackSourceFollower` 要求已有会话授权、唯一正在播放来源、同包唯一 token、已添加成员与身份一致；多播放/多 token/状态缺失拒绝推断。已绑定后暂停可继续观察，但首次发现与恢复又有不同条件；显式选源恢复限定原 source，不应扩展为自动换源。[L11:L85–121、192–266、275–298]
- L 的轮询/容量常数只是其实现事实，不是 S 的已冻结预算。本研究不照搬这些数值，也未重新核验 L 发行 APK/实车效果。[L09–L11；P02]

### 2.3 播放控制/会话恢复的真实入口与状态机

以下名称为研究状态标签，不宣称 L 有同名 enum。状态由若干类共同承担，单读 BrowserSession 或把文件类名照搬不能得到完整合同。[L09–L11、L14–L17]

| 路径/研究状态 | 真实入口与转移 | 回调、超时、退出与副作用 |
| --- | --- | --- |
| 显式选源 → 连接中 | Runtime.beforeSelect 推进选择/连接代次、关闭旧路由、取消seek与旧显示；selectExternal 消费外部选择，reconnect 建 BrowserSession | L 的 selectExternal 还会暂停旧 OEM 并 open(next)/startActivity；这不是纯恢复语义。S 的 B-min 不应照搬这项自动启动行为。[L10:L843–863、1263–1307、1579–1586] |
| Browser连接中 → Browser已连接 | BrowserSession.connect 明确服务；onConnected 校验组件/包后 attach，注册controller callback并读取初始metadata/state | L 当前 Browser 等待为10000ms；拒绝/挂起/异常进入compatible尝试公共会话或失败。这个数值是 L 实现，不是 S 已冻结超时。[L09:L116–151、159–180、385–403] |
| Browser拒绝 → 公共会话等待/已绑定 | compatible 仅已有 MEDIA_CONTENT_CONTROL 时注销Browser，注册active listener，再选同包唯一controller | 无token时另安排10000ms等待；权限拒绝/同包多token/超时等失败，清信息并close；不是无权限自动兜底。[L09:L418–481] |
| 已绑定 → 信息发布/控制 | metadata/state/extras callback 经valid和当前Stamp发布；command 重新读取live state/actions与token，使用TransportControls | 真实用户命令与显示恢复proof分开；seek需非负参数。true只表示dispatch。onSessionDestroyed标记destroyedToken并fail；close对称移除callback/listener/browser/timeout。[L09:L124–151、463–568] |
| 关闭的显式公共路由 → 同源被动恢复 | Runtime.selectedRecoveryStamp要求原显式选择epoch/UID/update锚仍符合；Follower.recoverSelected只找所选包唯一、身份未变、真实PLAYING的会话；Runtime.recoverSelected重建Browser包装并connectSelectedObserved | 不重新选源、不新开Browser、不发播放器命令；旧firstInstallTime/update/UID必须继续相同。不是“断了就play”，也不是任意新应用抢占恢复。[L09:L211–230；L10:L1158–1237；L11:L275–298] |
| 卡片detach → Activity级观察 | Runtime.bind的detach先获取continuation seed，再停follower/Browser、撤销seek/旧卡；SelectedObservationOwner.detached校验seed并重读exact token | 已证明的同token暂停可继续观察；新token不能凭同包名立即继承。观察owner不做UI/Browser/player/lyrics请求。[L10:L780–815；L14:L23–30、182–214] |
| 选择意图恢复/卡片重建 → 恢复显示 | Directory.restoredId验证持久key/成员/身份；Runtime.restoreSelection传RESTORED给观察owner；其RESTORED_DISPLAY允许PLAYING或PAUSED，获得proof后acceptObservation交回新卡 | 旧进程proof不持久化。reconnectProof只允许同selection/key、connection epoch恰加1；不会把saved key当controller授权，也不会主动恢复播放。[L04:L258–278；L10:L1171–1205；L14:L25–30、303–426] |
| 全局自动跟随（非B-min） | PlaybackSourceFollower初次接管要求全局明确PLAYING、包内唯一token、已加入及identity；与当前手动选择冲突时有抑制/退权逻辑 | L当前约150ms稳定复核、2000ms周期、64会话上限；SelectedObservationOwner也有相应定时观察。这些不能照搬为S预算，更不能与显式恢复混称。[L11:L85–121、192–266；L14:L293–367、440–492] |
| OEM AIDL重连恢复（独立） | OemConnectionRecovery只接受真实common AIDL活Binder连接；Plan绑定connection generation/Stamp/card lease/member/callback | allowReselect仅fresh真实连接且origin=EXPLICIT；纯reattach/restored/automatic通常只给只读计划。本次未读L宿主worker，不能证明该授权字段在实际worker消费或源端动作；不纳入第三方最小切片。[L17:L98–235、247–322] |

### 2.4 恢复的身份、回调与重试边界

- `SelectionGuard.select()` 同时增 selection/connection epoch，reconnect 只增 connection epoch；`accepts()` 比较当前Stamp对象身份。它只给“新鲜度”，**不认证歌词/当前曲目**；`permitsStrictLyrics()` 返回false。[L15:L5、27–38、60–63]
- SelectedObservationOwner 区分 origin=`EXPLICIT/AUTOMATIC/RESTORED` 与 scope=`GLOBAL_FOLLOW/EXPLICIT_PUBLIC/RESTORED_DISPLAY`。真实用户新动作可建立新包锚，被动rebind不可。UID、lastUpdateTime、firstInstallTime与signer是包生命周期锚，不等于每次读取versionCode/versionName，更不等于token UID认证。[L14:L25–30、111–180、429–512]
- 已选包必须唯一token；全局scope才额外要求其他会话可读且没有其他PLAYING冲突。restored display可接受暂停；已验证同token可继续暂停观察；新的首次全局接管与显式恢复的门槛不能互换。[L14:L303–367、440–492；L11:L243–261]
- 注册callback后要再次读身份/token；onSessionDestroyed、包变化、成员移除、card/desktop失效或权限丢失都撤旧责任。offer交接成功后observer释放订阅，避免观察owner与UI同时持有旧授权；close移除Handler、controller callback和active listener。[L14:L237–279、369–398、519–556]
- L观察owner当前合并约150ms变化、约2000ms周期复核；**没有该类级别的总超时/最大重试次数**，只在其Activity/选择责任活着时持续观察。Browser的两阶段等待有超时，不能据此描述整套恢复“有限N次重试”。S应另外冻结重试/取消预算与生命周期，不把上述数字直接继承。[L09:L116–122、179、442；L14:L293–367]
- StrictAppSelectionOwner 是更强的app-route authority，包含QQ特化，**不是所有基础选择/播放的无条件前置**。其commit还限制进程用户0/10并尝试反射token.getUid，失败不降级成PM UID替代。S是否有该API/相同用户/权限完全未知；本研究不把反射路径或QQ特化并入B-min。[L16:L19、36–55、178–238、255–257]
- 客户端不调用play不代表源端绝无副作用；Browser连接、打开应用或系统服务重连时外部应用是否自启播放，还需真实版本合同和动态观察。静态研究只能证明本次核对路径是否明确发送命令。[L09–L11、L14；A02]

## 3. 新 S 原包入口、合同与差异

### 3.1 Manifest、包可见性与服务

新 S Manifest 静态声明 `com.hozonauto.multiwindow`、`sharedUserId=android.uid.system`、compile SDK 30；apktool.yml 为 min28/target30、versionCode 30826、versionName `3.08.26.1810.f333e2a.P`。[S01:L2；S02:L6–13]

声明有 INTERNET、READ_LOGS、QUERY_ALL_PACKAGES；没有 `<queries>`，没有 MEDIA_CONTENT_CONTROL 的 uses-permission，没有静态 receiver，所列 service 只有 ListenDiedService 和 MultiWindowService。未发现 MediaBrowser/NotificationListener 服务声明；发现第三方并不要求桌面自己提供 MediaBrowser 服务，不能将这个缺项误判为发现必然失败。[S01:L7、35、39、67–68；全 XML 计数]

QUERY_ALL_PACKAGES 是包查询范围声明，不是媒体控制授权；system shared UID 声明也不证明实际安装身份、signature/privileged 权限授予或外部服务允许访问。没有 MEDIA_CONTENT_CONTROL 声明同样不足以断言运行进程必然无该权限（共享 UID、系统定制等运行事实尚未核实）。最小发现路径应允许跳过会话扫描，报告部分结果，而非先要求扩权。[S01；L02:L58–65；A01、A03]

### 3.2 OEM 音源集合与选源链

| S OEM id | 原包标签/入口 | 静态加入条件 |
| ---: | --- | --- |
| 1 | 蓝牙音乐 | 常规/parallelOutlet 初始列表。[S07:initSoundData；S12:L409] |
| 2 | USB 音乐 | 同上。[S07:initSoundData；S12:L416] |
| 3 | 收音机 | 常规分支中受 hasRadioFeature / ro.hozon.car.radio.band 门控；车辆实际值未知。[S03:L340–362；S07:L467–498；S12:L415] |
| 4 | 小程序 | miniProgramBean 单独构造，不是普通初始列表项。[S07:L503–519；S12:L411] |
| 5 | QQ 音乐 | 常规分支初始加入。[S07:L364–380；S12:L414] |
| 6 | 喜马拉雅 | 常规分支初始加入。[S07:L383–399；S12:L418] |
| 7 | 火山车娱 | vohicoBean 单独构造，不是普通初始列表项。[S07:L522–540；S12:L417] |
| 8 | 网易云音乐 | initSoundIconPics 按 Settings.Global neteaseMusicValid==1 插入，否则移除。[S07:L545–701，重点594–673；S12:L412] |

`MediaManager.initCardList()` 只有 `[5,6,1,2]`，不能代表所有 OEM 源；`CarConfig.isParallelOutlet()` 分支只先加蓝牙/USB。不能因为 L Catalog 有 9/10 就给 S 补入 OEM 9/10。[S03:L100–148；S07:L282–543；L01:L25–29]

选源链是 `SoundIconViewHelper.soundPageSelect()` → `OnAudioSourceSelect.onPageSelect(old,new)` → Holder `lambda$new$0` → `setCurrentMode(new,true)` → `pauseAndPlaySource(old,new)` → 获取/新建 CardMediaInfo → 更新卡片。[S07:L1656–1706；S05:L1991–2060]

`setCurrentMode(IZ)` 可调用 updateCurCard，更新内存 mode，非 id4/7 写 `media_sp:last_media_mode`；`loadLastMode` 从同 key 读。`pauseAndPlaySource` 通常先暂停旧源再播放新源。新第三方不能向这个整数 key 填包名/负 handle，也不能把“添加成功”串到这条自动播放链。[S03:L150–176、559–607、624–731]

`MediaStatusManager` 明确绑定 `of.mediaserver.hz/of.mediaserver.hz.service.MediaService`，commonControl 使用另一 action；播放、暂停、上下曲、seek、setMediaSource 均走 OEM AIDL 的数字源参数。绑定方法存在不证明设备服务在当前安装身份下可访问。[S04:L40–42、494–580、1588–1728、1944–1956]

### 3.3 L → S 入口/合同对照表

| 能力/接缝 | L 合同与证据 | 新 S 原包合同与证据 | 独立适配判断 |
| --- | --- | --- | --- |
| Catalog 身份域 | OEM id 与外部 key/负 UI handle 分离。[L01] | 当前 mode、CardMediaInfo、OEM 控制均以 int 关联。[S03–S06] | 新建独立外部身份域；OEM id 只用本原包已证映射，不复用 L 全集。 |
| Discovery | 多渠道候选、Media3 只作发现、会话扫描可缺席。[L02] | QUERY_ALL_PACKAGES 声明；实际安装/可见应用未知。[S01] | 第一阶段可只用公开包信息，分渠道报告 unavailable/denied。 |
| Picker 添加/移除 | 用户 membership，不直接选源。[L03、L04] | 原有 RecyclerView 选源回调会播放。[S07、S05] | 管理页动作独立，不直接复用 onPageSelect。 |
| Directory 持久化 | 独立成员/顺序/key/signer，保留不可见意图。[L04] | media_sp:last_media_mode 保存 OEM 整数，4/7例外。[S03] | 新 preferences/schema，读取失败有明确恢复策略；不覆盖 OEM key。 |
| 展开 UI ABI | Directory 反射 iconList、isIconExp、showCurIcon(int)、showIconView(ZZZ)；SourceBar 依赖多项布局 id。[L04:L280–290；L07:L26–60] | iconList 在 helper 而非 Holder；S 调 showCurIcon(SoundIconBean)，布局有 dock_card_media_type_expand/source_icon。[S07:L30；S05:L3500–3504；S11:L21–24] | 同类名不等于可互换；逐方法核实并设计最小 S 适配器。 |
| 卡片/桌面生命周期 | Runtime 的 desktop/card lease、attach/detach、旧 callback fence。[L10] | Holder 大小卡切换与回调，isSmallCard，原厂内容更新。[S05] | 管理页至少要 root/token/generation；播放阶段再加入 selection/connection/card epoch。 |
| 显式连接与控制 | 明确 Browser 服务优先；有权才回退同包唯一公共会话；actions 只表示可发送。[L09] | OEM mediaserver AIDL 数字源。[S04、S06] | 外部 MediaController 单独路由，阻止外部 handle 进入 OEM AIDL。 |
| 播放跟随/恢复 | Follower、观察 owner、多 token/身份/已添加门控。[L10、L11] | updateMediaView 对其他 playing source 可改 currentMode。[S05:L3466–3511] | 后续必须审查 OEM 抢回、迟到回调与真实手势；首批不复制全套。 |
| 歌词显示 | 普通外部能力与 Neta 专项分离。[L06、L08、L12] | lyricChanged → Holder.updateLyric → MediaInfoView.setLyric。[S03:L435；S05:L3337–3398；S08:L232–423] | 供词是独立合同；换源、负索引、空词都要显式清 UI。 |
| Neta 循环/收藏 | 包、版本、端点、协议、token、track generation 和 ACK 门控。[L13] | 最新公开源码合同已在第11节核实，S实际安装件/回调未验。[U06–U10] | 不属于添加；保留未知，不默认启用。 |

### 3.4 已证实的集成风险

- **OEM 回调抢回：** Holder.updateMediaView 收到不同 source 的非强制更新时，若该 info 正在播放，会 showCurIcon 并 setCurrentMode。第三方选择必须有当前 owner 和代次隔离，明确何时接收真实 OEM 用户切换；不能简单屏蔽全部 OEM 回调。[S05:L3466–3511]
- **原厂组件容器不一致：** iconList 不在 Holder；展开字段/方法和资源依赖需逐项对照。将 L Directory/SourceBar 原样链接会产生反射或布局合同失败风险。[L04:L23–39、280–290；L07:L26–60；S05、S07、S10、S11]
- **歌词清理不充分的入口：** S updateLyric 的负索引分支只清 CardMediaInfo 后返回，空词分支也不等于所有文字即时复原。后续第三方换歌/换源/断连须独立验收 UI 退出，不得由“有 setLyric”推定完整。[S05:L3378–3398；S08:L418–423]

### 3.5 对单源控制/恢复的逐项差异与必要改写

| 合同点 | L 当前参考合同 | S 原包实际差异 | B-min必须独立补足 |
| --- | --- | --- | --- |
| 选择入口与持久化 | beforeSelect/Directory key+identity，恢复与显式动作分开。[L04、L10、L15] | Holder选源立刻setCurrentMode并pauseAndPlaySource，OEM整数落media_sp。[S03、S05] | 区分添加、选择意图、连接、控制；不经旧播放回调保存外部身份，不把被动重建当点击。 |
| 控制目标 | Browser/controller+当前Stamp+actions；恢复显示另需UI proof。[L09、L10] | MediaStatusManager绑定OEM service，传int source；Holder$2直接调用。[S04、S06] | 最早路由处分OEM/第三方；每个控制入口与seek都核当下owner/card/source，不只拦play一个按钮。 |
| 元数据和播放回调 | callback/initial/reconcile都带身份与路由代次；owner交接后退旧授权。[L09–L11、L14] | updateMediaView可因另一个OEM playing回调改mode；CardMediaInfo以数字源关联。[S05] | 旧OEM数据不得进入当前外部展示；真实OEM切换有可证明入口；不让外部metadata进入OEM匿名缓存。 |
| 卡片大小/展示 | card lease、UI proof、detach取消seek与旧callback；restoredDisplay控制另外核实时状态。[L09、L10] | Holder有isSmallCard与约束切换；MediaInfoView只处理文本/歌词大小，没有第三方session ownership。[S05、S08] | 大小卡切换不转移播放权限；旧视图点击/拖动在新卡无效；卡片重建后等待新proof。 |
| 选择/会话恢复 | saved intent→身份验证→观察→proof→UI；暂停可只恢复显示。[L04、L10、L14] | loadLastMode+setCurrentMode与OEM服务更新容易带副作用；原包无本研究识别的外部恢复状态机。[S03–S08] | 独立恢复入口，禁止调用有播放副作用的原选源链；缺会话/权限可挂起并保留意图。 |
| 错误/超时/回执 | Browser等待、callback关闭、权限/多token/包变化拒绝；dispatch不确认。[L09、L11、L14] | OEM方法存在不代表AIDL实际成功或外部会话可读。[S01、S03、S04] | 每个阶段reason+timeout/cancel；UI与真实回调核对；失败关闭/释放对称，不能只catch后保留旧“播放中”。 |
| 歌词 | 输入头/track身份和播放器控制是不同合同。[L12、L15] | MediaInfoView.setLyric是显示方法，updateLyric负索引/空词清理不等于会话隔离。[S05、S08] | B-min不供词；切源和断连至少清旧词。后续C档另验身份及UI复原。 |

## 4. 按难度与风险排序的最小移植路径

以下都是建议，不是实现授权、工期或已冻结规格。风险指工程与外部合同不确定性，不代表已发现实车故障。

| 顺序 | 建议范围 | 难度/主要风险 | 进入下一阶段的证据门槛 |
| --- | --- | --- | --- |
| M0 | 冻结一个真实第三方包/版本及设备安装身份；列清公开服务、启动入口、签名与权限；冻结本专题日志契约 | 低至中；目前缺外部包和运行事实 | 用户选择首个应用/允许的权限路径；证据记录实际包版本/组件，不用 L pin 代替。不会阻塞继续编写目录规格。 |
| M1（音乐最小首批） | 增加管理入口；公开候选发现；外部成员添加/移除；独立选择 key/顺序/身份保存和恢复；不可用理由；可选显式打开应用 | 中；包可见性、对话框生命周期、保存与 UI 状态一致性 | 三显示区完成发现/管理/重建回归；OEM 控制不受影响；持久化读回且重启恢复；无过期扫描覆盖新选择。不得显示“已连接/已可控/有歌词”。 |
| M2 | 一个获选第三方的显式 Browser 连接、元数据和按 actions 开放的基础控制；不做自动跟随 | 中高至高；源端拒绝、权限、token、OEM 交还/抢回、控制无回执 | 核对同包/端点/签名与当前用户；UI、日志及真实播放结果闭环；切回 OEM 蓝牙/USB/已有源不串控制。没有会话读取授权也应允许合法 Browser 路径单独验证。 |
| M3 | 同一显式选源的断连/卡片/进程重建恢复；通过后再单独评估实际播放自动跟随 | 高；多会话、旧 token、后台权限、迟到回调、用户选择与自动策略冲突 | 恢复只重建观察，不自动播放；多 token/多播放拒绝仲裁；卸载/更新/权限撤销立即退权；所有权与卡片生命周期可审计。[L09–L11 的经验边界] |
| M4 | 选定源的原生歌词与大小卡展示；若用户另选再研究在线补词；Neta 循环/收藏另做专项 | 高且外部合同依赖强 | 曲目身份/词协议/版本/来源/取消合同闭合，换歌/seek/暂停/换源不串词；网络和词版权/服务策略另行核实；不影响目录功能交付。 |

M1 建议只管理新增外部成员，保留 OEM 原厂列表与动态可用性规则。L 支持 OEM membership 不等于 S 首次必须支持隐藏/移除原厂源。若用户只要“添加”，连接失败不应回滚已添加的成员意图；应用启动能力、连接状态和控制状态分别展示。外部选择默认是否只记忆/打开、是否主动播放，需要在实施前确认；本建议默认不自动播放。[L03、L04、S03、S07]

不建议首批做：全量 L 音乐目录搬迁、为兼容而借用签名/包身份、无授权全局会话扫描、通知监听兜底流程、跨用户扫描、OEM source9/10 推断、全局自动仲裁/无条件恢复播放、在线歌词与严格防串词协议、Neta 循环收藏、独立状态栏呈现。它们并非发现/管理的必要条件。[L01、L09–L13、S01–S07]

### 4.1 更新后的首批候选分档与控制最小切片

**共同前置 D0：诊断先行，不能随复杂音乐后置。** 在命名与后续音乐共用入口先具备第8节稳定封套、固定 tag/module、原因枚举、丢弃摘要，再随功能增加事件。D0 不以取得第三方应用、全局会话权限或歌词供词作为前提。本轮仅给研究设计，没有实现日志。[本次补充要求；P02]

| 档位 | 首批候选内容与可交付边界 | 依赖/风险 | 动态验证门槛与强制事件 |
| --- | --- | --- | --- |
| A：音源发现/添加 | 管理入口、部分渠道发现、外部添加/移除、选择意图与保存恢复；可启动单列能力 | 公开包信息/当前用户与真实窗口；中等宿主风险，不要求媒体权限 | 发现空/partial/拒绝、增删重复、停用/卸载/重装、进程重建、三模式；强制 discovery_start/finish、candidate_policy、add/remove/select/persist/selection_restore、availability_failure、mode变化。 |
| B：单一音源播放控制/会话恢复 | 以用户已选吒友爱听最新公开commit为具体目标；明确选源后连合法端点；play/pause/上下曲/seek等按标准actions或Media3 commands规划；同源同身份被动重绑定/卡片恢复；不做全局自动换源 | A或等价已确认成员、唯一会话/明确 Browser 合同、当前安装身份和权限、OEM 回调隔离；风险中高，条件未具备不能承诺进入首批 | 正/逆序回调、token消失/替换、多token、应用更新、权限撤销、卡片销毁/进程重启、OEM切回；强制 route_connect、control_request/dispatched/observed_or_timeout、session_handoff、restore、callback_reject、listener_close、timeout/cancel。 |
| C：歌词 | 当前没有已证低风险的用户可见切片；原则上后置；可选准备切片见4.2 | 已取得吒友爱听最新源码词协议；S实际输入/曲目身份、清理与UI合同未验，不能由显示控件推定 | 后续如启动，至少词头/版本/曲目相符、空词/换歌/seek/暂停/换源、三模式；强制 lyrics_probe/reject/clear及有条件的native_render，禁止完整歌词进日志。 |

B 档可进一步约束为 **B-min**：不因后台扫描或恢复自动启动应用、抢占其他播放源，不跟随任意包；只对用户选中的已添加包建一个 controller，真实点击才发命令，实际音频焦点行为另验。活动卡片失效先停止控制并释放；同进程卡片重建只恢复观察。进程重建只恢复成员/选择意图，再从当前公开事实重新证明身份与唯一会话；没有权限/会话/合法端点就显示 pending，不自动创建 token、调用 play 或代替用户改选。[L09–L11、L14–L17；S05]

若首个源仅支持 MediaBrowser 且当前无公共会话权限，B-min 可以在用户明确选源时连接已确认 Browser；原会话销毁后先回退“连接已失效/重试”，不能把 L 公共会话被动恢复能力宣称已实现。若要求无人点击的公共会话恢复，则已有会话读取授权与唯一token证明是额外硬门槛，不能通过名称相似或“系统桌面”推定。[L09:L159–180、211–247、418–481；A01、A02]

因此：**能研究并设计首批受控切片，但目前只能给有条件方案；还不能给 S 运行兼容结论。** 不应为尽快声称支持而删除身份、代次、唯一性、action gate 或 OEM 交接门。[L09–L11、L14–L17；S03–S06]

### 4.2 歌词是否有低风险最小切片

本次未取得新 S 上实际第三方 APK/版本/词回调证据；这不阻塞按最新公开协议规划。吒友爱听源码词合同现已核实，见11.2/11.5。现有 L Neta 文档头是特定协议，普通 LYRIC 字段也不是原子“当前曲目词”证明；S 负索引/空词还有UI清理边界。因此**当前没有已证低风险、可直接并入首批的用户可见第三方歌词切片**。在线搜词、多源回退、逐字/时间轴同步、循环收藏与严格供词均后置。[L06、L08、L12、L13；S05、S08]

可以单独列一个后续准备切片 **C-probe**：在 B-min 的已验证选中会话中，只报告“有无受支持的词协议/头类型、状态、曲目身份一致性”，并验证换源/断连清理旧歌词UI；不显示新歌词、不搜索网络、不读取/输出完整词、不宣称歌词支持。其收益是降低后续合同未知，风险低于新增供词，但仍依赖已合法获得的 metadata/extras，不能为探测另扩权限。[L06、L12；S08；设计建议]

若之后取得源端供词与S消费端真实运行合同，可另立 **C-native-min**（吒友爱听整篇LRC特例及当前行复杂度见11.5）：仅显示同一已确认源、带当前曲目身份的原生纯文本一行；不搜词、不自动匹配、不做时间轴/下一行预测，缺身份/版本/空值立即清除。它仍需额外验原生文档一致性、UI复原与旧回调拒绝；在这些门槛满足前不称低风险、不默认纳入任何首批。[L12:L40–66；S05:L3337–3398；S08:L232–423]

### 4.3 L源码仅作参考与可按同等语义独立重写的边界

所有L文件都只读；“可重写”不表示可以复制类、包组织、字段实现或身份资料。新S应从原包接缝和明确需求建立实现。[B01–B04；本次补充要求]

| 内容 | 允许的研究用途/可独立重写的语义 | 禁止直接继承或本次不纳入 |
| --- | --- | --- |
| Catalog/Discovery/Picker/Directory | 分离OEM与app身份、可解释候选、显式membership、持久key与当前handle隔离、过期扫描拒绝 | 不复制固定包服务/signer pin作为S已验证事实；不复制OEM9/10、宿主反射字段/布局假设。[L01–L07] |
| SelectionGuard/Browser/Runtime | selection与connection代次、先清旧内容、同源身份验证、callback注册后复核、命令前actions/current gate、对称close | 不复制类/静态全局状态、自动open/play行为、L超时常数、完整歌词/QQ/Neta接线。[L09、L10、L15] |
| SelectedObservationOwner | 持久意图不授控制权；卡片/进程重建从当前事实重新证明；同token暂停续观察；proof一次交接与注销 | 不照搬全局scope仲裁、自动包锚升级、无总超时周期策略；S最小方案可更保守：应用更新后挂起，待用户明确再验证。[L14] |
| PlaybackSourceFollower | 多token/多播放拒绝、手动优先、没有证据不自动换源 | 全局自动跟随后置，不作为B-min依赖。[L11] |
| StrictAppSelectionOwner | 了解更强authority与撤销顺序，防止将本地新鲜度当外部真实性 | QQ特化、token.getUid反射、用户0/10限制都只作参考，不假设S相同。[L16] |
| OemConnectionRecovery | 真实Binder连接与card reattach分开；非fresh不授重选权限 | 不复制OEM恢复worker/常数/接口，未读该worker不声称完成消费审计。[L17] |
| NetaSessionLyrics/NetaControls | 认识专用协议、ACK与状态确认不同、歌词头与播放事件不同 | 不复制实现或身份/旧协议假设；循环收藏不默认纳入A/B。最新点歌与通用控制按11节独立规划，歌词运行合同后续验证。[L12、L13] |

## 5. S 建议状态模型（待实施冻结）

不要把 candidate、member、selected、connected、playing 和 lyrical 合成一个布尔值。下表是设计建议，借鉴已核对的 L 分层，但不复制实现。[L01–L06、L09–L11]

| 状态轴 | 建议状态/持久性 | 核心不变量 |
| --- | --- | --- |
| 候选证据 | scan idle/running/complete/partial/failed；服务/入口/分类/授权会话/明确配置等证据集合；仅会话内 | 未命中表示“本次未发现”，不表示未安装；应用标签只作展示，不作主键。 |
| 身份 | 当前 user + package + 被确认的 signer policy + 明确服务；运行时另取 UID/安装/更新时间 | OEM key 与 app key 不相混；跨用户、重装、签名/端点变化需重校验；负 UI handle 永不持久化成协议身份。 |
| 成员意图 | not_added / added；有序集合、schema version；持久 | 添加需用户明确动作；重新扫描不会自动加入；移除后不会因发现/播放自动加回。 |
| 运行可用性 | unknown / visible_available / disabled / suspended / missing_or_invisible / permission_denied / identity_rejected / endpoint_ambiguous | 不可见与未安装在静态包查询中可能不可区分；使用诚实的合并 reason，不静默删除成员。 |
| 选择意图 | none / selected_intent(key,identity)；持久；origin=explicit 或另行批准的自动来源 | 选中记录不等于正播放；不可用时保存意图可挂起，effective route 另计；首批不自动选择替代外部应用。 |
| 有效路由 | none / oem(id) / external(key,connection_epoch)；运行时 | 任一时刻一个获准 owner；展示和控制服从同一选择代次；不把 OEM fallback 写成用户新的外部选择。 |
| 连接/控制 | disconnected / connecting / connected / denied / lost；observed actions、dispatched、confirmed 分开 | 发送成功不代表播放确认；旧 selection/connection/card epoch 的 callback/seek/点击必须拒绝。 |
| 歌词 | not_requested / unsupported / pending / ready / rejected / unavailable；独立曲目代次 | discovery 或连接不提升为 ready；换歌/换源撤销旧词，不能用到达顺序代替身份。 |

### 5.1 事件转移与恢复

1. **打开/刷新管理页：** 生成 scan generation，记录 start；后台查当前用户可见包，主线程提交前再验 root/card/generation。退出/切屏使旧结果失效，finish 区分 complete/partial/cancelled。候选数、可见数、可添加数分开统计。[L02、L03]
2. **添加：** 对明确候选重读包/组件/签名，保存成员与顺序，不调用 OEM onPageSelect，不自动连接或播放。重复添加幂等。候选未通过身份策略时给出原因而非悄悄 pin 新身份。[L03、L04、S05]
3. **移除：** 撤销成员；若是当前选择，先递增选择代次、取消待连接/seek/词请求、释放 controller 和展示，再清该选择意图。是否暂停源端属于控制副作用，须另定；M1 没有媒体连接，不通过“移除”暗中发送控制。[L04、L09、L10]
4. **选择：** 只允许已添加且符合选择策略的行，先生成选择代次并清旧内容，再保存 key/identity；持久化错误保留可解释结果。M1 的“已选”仅指目录意图；M2 才尝试路由/控制，失败不伪装成功。[L04、L10]
5. **持久化与重建：** schema/类型/长度损坏有受控错误；重启按 key 重建当前 UI handle，再验证成员、identity 和 availability。持久读取不能隐式启动播放；apply 入队日志不宣称磁盘已同步。[L01、L04、L10:L1171–1205]
6. **包变化：** added/removed/replaced/changed 后重新判 availability；包缺失/停用保留 added/selected_intent 并挂起 route；更新/重装重新验 UID/时间/签名/端点，拒绝旧 callback。签名不匹配保持 identity_rejected，必须用户处理，不静默重绑。[L05；L10:L755–772、1628–1639]
7. **权限撤销/多会话：** 停止会话扫描或控制，注销监听，清曲目与能力；目录仍可用。先拒绝不确定仲裁；后续恢复只观察已选源，不把新 token 当作已验证旧 token。[L09、L11]
8. **OEM 切回：** M2 起定义 OEM 真实来源与当前 selection/card epoch 的交接；不让旧 playing 元数据抢回，也不阻断真实用户选 OEM。必须同时测原厂源回调、系统服务晚到和第三方回调反序。[S05:L3466–3511；L10、L11]

## 6. 后续动态验证事实与尚待冻结的实施选择

以下不阻塞按用户已选最新公开协议规划，也不再向用户请求设备版本确认；它们限制的是后续功能的实际兼容声明。本轮不执行设备操作，产品身份/额外权限等独立实施选择仍须在相应任务处理。

| 未决项 | 要确认的事实/选择 | 影响/安全回退 |
| --- | --- | --- |
| 首个第三方 | 规划对象已定io.neta.music最新公开commit（11节）；实际安装版本、来源/签名、current user启用等后续验证 | 直接继续具体协议与通用控制设计；未安装/不匹配仅是运行风险，不能预写兼容成功，不请求先确认版本。[U03–U10] |
| 可见性 | 实际 user/profile、PackageManager 查询结果、QUERY_ALL_PACKAGES 当前效力；未来是否仍保留该声明或改精准 queries | 保留 partial/unknown；不以列表空宣称未安装。[S01、A03] |
| 媒体授权 | 实际 UID/grants、MEDIA_CONTENT_CONTROL；外部服务要求的 permission；通知监听若被考虑须另获明确同意 | 合法明确组件Media3或合法Browser/已有平台token分别评估；无授权跳过公共会话扫描，不越权或擅自引导授权。[L09、A01–A03] |
| 安装/签名身份 | 是否原安装身份升级、共享 UID 与平台签名条件、系统/privileged 安装策略、增强身份/签名策略 | 本轮不生成/复用凭据，不假设 system 字段能随意重签保持；只读核实后由主线决策。[B01–B04、S01] |
| 服务协议/客户端白名单 | 外部 service 的 action、类、exported/enabled、permission、onGetRoot 对调用包/UID/签名的接受规则；Media3 是否另需客户端协议 | 被 PackageManager 找到不代表接受 Browser；服务拒绝应有独立 reason，不换身份绕过。[L02、L05、L09、A02] |
| 控制与回调 | token 唯一性、metadata/state/actions 稳定性、断连/销毁/更新行为、实际操作回调、OEM 音频焦点交接 | dispatched 与 observed/confirmed 分开，超时保持未知，不把 UI 改图标当作播放成功。[L09、S03–S06] |
| 选择/保存语义 | 添加是否只加入；选源是只记忆、打开还是立即播放；移除当前源的 UI fallback 和是否暂停；重启是否仅恢复意图 | 本建议默认不自动播放；实现前冻结用户可见语义。 |
| Neta 专项协议 | 最新源码CONTROL/ResultReceiver/session extras已核实；运行时receiver权限/可达性、回执关联/当前曲目等后续验证 | 当前按最新合同设计，不请求版本确认；循环/收藏与点歌/标准控制分开，不影响通用添加。[L13；U06–U11] |
| 歌词可选协议 | 原生词 extras 的版本/类型/曲目 id/状态、同曲重播/seek/换歌；若选在线词再确认服务/网络与匹配约束 | M1/M2 不需要词；未知就显示无词，不靠任意 LYRIC 字段输出。[L12、S08] |
| 窗口事实与预算 | 三显示区中卡片实际 bounds/insets/density、大小卡映射、主题；事件限频/容量/丢弃数值 | 只在交互受影响时局部适配；预算冻结前不称已达标。[P01、P02、L07、S05、S08] |

### 6.1 Neta 专项具体边界

`NetaSessionLyrics.read()` 只接受 `io.neta.music`，extras 的 VERSION 为 Long 1，MEDIA_ID 与 metadata id 相同、状态为 ready/loading/unavailable；`fence()` 比较前后文档头/内容。这是歌词输入身份校验，不是播放事件协议，更不是候选发现规则。[L12:L9–66]

`NetaControls` 指向该包的 PlaybackBroadcastReceiver/CONTROL，gate 还要求版本码至少9、包/UID/更新时间/唯一系统 token/已有会话权限，snapshot 要和当前渲染曲目一致；请求有 request/reply 和曲目代次。收到 completed 只作 ACK，不能代替媒体元数据确认收藏/循环变化。上述仅是 L 当前客户端期望，尚无 S 外部应用一手包/运行证据，不承诺兼容，不导入其身份常量。[L13:L24–25、67–117、119–147、181–248]

## 7. 三种显示区域的验证矩阵

先在三种区域执行相同业务回归，不预设三套布局、不按分辨率等比例拉伸。S 的 `isSmallCard`/`MediaInfoView.updateSize` 是局部卡片模式，不能用全局半屏/全屏名称直接代替。[P01；S05:L2132–2171；S08:L565–606]

| 场景 | 1568×1200 半屏 | 1600×2034 保留 dock/状态栏 | 1600×2560 满屏 |
| --- | --- | --- | --- |
| 管理入口与列表 | ＋/选源/返回可触达；不能遮挡原按钮；列表滚动/长标签完整 | 检查 dock、顶部及系统 inset 造成的裁剪和焦点 | 检查满屏进入/退出，root/window token 有效，列表不越窗 |
| 对话框 | 按宿主实际 window bounds 限尺寸，按钮可达，弹出/收起不崩溃 | 不跨 dock/状态栏占用，触摸命中与可见区域一致 | 切模式期间 dismiss 或重挂接有确定结果，旧 scan 不复活窗口 |
| 卡片内容 | 音源名称、封面、标题/副标题、＋与原播放键不重叠 | 同业务逐项回归，测实际卡片内容区，不用整屏宽度预算 | 大小卡与展开/收起保持选择，切回不重复创建管理条 |
| 生命周期 | 切页/卡片 detach、后台返回、管理页中切屏 | 状态栏/dock变化不误当选源，旧 callback 拒绝 | 进入退出满屏、Activity/card 重建，root/card epoch 更新且监听释放 |
| M2 后播放 | 点击、seek、原厂源切回、服务晚到均只控制当前源 | 同前，并查焦点/遮挡影响触点 | 同前，并查模式切换不触发自动播放/重新选择 |
| M4 后歌词 | 长行/暂停/换源退出、封面/按钮不遮挡 | 同前，核局部可用高度 | 同前，核大小卡行数/行高/旧词清理 |

每轮最少留同时间窗的界面结果与 logcat session/seq：实际 root/card bounds、有效 insets、card size、theme、screen mode、输入与结果；具体几何仅取诊断必要值并限长。只有证据表明边界变化影响点击、裁剪、焦点或对话框时，才加局部适配。L SourceBar 有按实际 root/封面/文字预算测量的经验，但 L Picker 仍用 DisplayMetrics 限宽高，不能直接宣称满足 S 多窗口。[L07:L160–199；L03:L62–64]

## 8. 每项新增功能必须随附的 logcat 诊断设计

此节落实用户新增要求：**首批先加入清晰、可扩展、便于主线读取的诊断；每个新增功能必须同时交事件和验证方法。** 统一命名结构已由本次任务确认；下面给出明确的 v1 契约草案值，供主线接收后实施。报告不声称已实现 logger，也不虚构已冻结的限频/容量数值。[P02；本次补充要求]

### 8.1 统一封套与关联

**已确认的是采用一个固定 tag 的要求，字面值尚未冻结。`MWDiag` 仅为本报告候选，任何其他示例同样不是用户已决值。** 实施前由主线确认唯一字面值，所有 module 共用，不按源包/页面/显示模式动态改 tag；不能把候选名字写成用户批准或已采集事实。正文契约为 `schema_version / module / feature / event / result / reason / session / seq / mono_time`；这些字段必填，失败也不能省略。日志输出格式建议固定键名的单行结构化记录，字符串须转义且受字节上限约束，不能用随意中文文本作为主线解析主键。具体schema/原因码亦须接收后冻结。[本次补充要求与主线纠正；P02；设计建议]

| 固定 module | feature 建议稳定值 | 边界 |
| --- | --- | --- |
| `sr_naming` | naming/branch/selection/persistence | 现有首批SR命名与分支，保留 observed_branch/effective_branch/branch_origin；不得因屏幕模式变更改写SR状态。 |
| `music_source` | discovery/candidate/membership/selection/persistence | 候选、成员意图与目录选择；不混入播放成功。 |
| `playback` | route/handoff/control/capability | 显式连接、控制、OEM交还与回执；不把发送当确认。 |
| `session_restore` | intent/card_rebind/session_rebind/listener | 选择意图、卡片与会话被动恢复、监听生命周期；不借恢复触发播放。 |
| `lyrics` | probe/native_document/render/clear | 歌词能力探测/协议/显示/清理；首批未选供词时不得制造已支持事件。 |

`screen_mode`、`card_mode`、theme、必要有界 bounds/insets 只作**场景字段**，不能取代 `module/feature`，更不能替代 SR 的 observed/effective branch。模式变化记在触发模块的 `feature=layout`、`event=screen_mode_change/card_mode_change`，同一变更用共同 op_id 关联，避免各模块重复刷全量状态。[本次补充要求；P01、P02]

session 使用非车辆身份的进程/运行随机标识，seq 按最终冻结的单调递增规则分配；进程重建的新 session、drop 造成的缺口要能解释。加 `op_id/parent_seq` 关联 start/finish/异步回调，按需加 `scan_generation/selection_epoch/connection_epoch/card_epoch`，不能用时间接近代替同一次操作。跨进程不能复用旧运行session来伪装连续；需要跨进程关联时另定受控标识。[P02；L03、L09–L11；设计建议]

`result` 采用受控枚举草案：`started/ok/partial/cancelled/pending/enqueued/dispatched/observed/confirmed/rejected/failed/unsupported/skipped`。`ok` 只指当前命名事件的明确后置条件，不能跨级当播放确认。`unsupported` 只用于已确认不支持的能力/协议；权限拒绝、暂时会话缺失、合同未知分别写 failed/pending/skipped 与具体 reason，不能一律记 unsupported。`reason` 为受控字符串码，未知异常映射 INTERNAL_ERROR/UNKNOWN，不透传异常对象。保存入队不写 disk_success；连接成功不写 control_success；控制发送不写 playback_confirmed。[L04:L237–240；L09:L550–558；设计建议]

### 8.2 必须覆盖的事件

| 功能/触发 | 最少事件与受控业务字段 | 结果判读 |
| --- | --- | --- |
| 发现开始/结束 | `discovery_start/finish`，渠道掩码、generation、耗时、raw/unique/visible/eligible candidate count、partial/restricted/cancelled、permission/availability reason | start/finish 同 op；空候选与扫描失败分开，渠道拒绝仍可返回其他渠道结果。 |
| 候选/白名单或身份策略 | `candidate_policy`，evidence_kind、固定适配/通用候选/OEM、policy_id、white_list_result=not_applicable/pass/reject/unknown、signer/endpoint 校验结果 | L 通用扫描并无统一白名单，不能无依据报 whitelist pass；若源端客户端白名单未知则明确 unknown；不输出 pin 原文或全量包清单。 |
| 添加/移除 | `add/remove`，操作关联、成员前后、重复/当前选中、校验原因、持久写阶段 | 添加不等于选择；移除撤销 owner 后拒绝旧回调；重复操作可审计但幂等。 |
| 选择/保存/恢复 | `select/persist/selection_restore`，origin、before/after source alias、schema、读取校验、selection epoch、write enqueued/readback | 分开意图与有效 route；恢复不默认为自动播放；apply 不声称同步落盘。 |
| 权限/可用性失败 | `permission_failure/availability_failure`，stage、granted/denied/unknown、disabled/suspended/missing_or_invisible/identity/endpoint reason | 出现权限撤销时立即降级能力；发现失败不能说全部软件不支持。 |
| 会话交还与播放恢复 | `session_handoff/playback_restore` start/result/failure，old/new owner alias、epoch、route、token_count、state kind、identity verdict | M1 未实现时不制造运行成功事件；M2+ 至少覆盖 OEM暂停未确认、Browser拒绝/超时、会话多义/消失、旧回调拒绝、恢复失败。 |
| 控制操作 | `control_request/dispatched/observed_or_timeout`，command、required_action、当前 owner/epoch、受控结果 | 不输出歌词/曲名/账号；dispatched 不作真实生效回执，确认依据需写清。 |
| 显示区与卡片 | `screen_mode_change/card_mode_change`，旧/新 mode、card size、可见/attach、layout_generation、必要有界 bounds/insets、theme | 按变化输出；切屏不自动等同选源；可关联 picker关闭、重新测量和旧 scan 取消。 |
| 歌词扩展（若另选） | `lyrics_input/reject/clear`，来源类别、track epoch、状态、文档类型/长度级别、原因 | 禁止全文歌词、媒体 URI、曲名/歌手检索原文；与 discovery 分开。 |
| 诊断自身 | `diagnostic_summary`，suppressed/dropped/truncated 计数及类别、队列高水位、schema、interval | 缺日志不作为“事件未发生”证明；摘要也受容量上限约束。 |

### 8.3 各档事件集合与成功/失败/unsupported原因码边界

以下为稳定字符串码草案，采用封闭命名集与schema版本扩展；不是L日志现成枚举，也不是已经实施的S事件。reason不能用动态包名/曲名/异常message拼接。用户已确认字段/模块结构；主线接收时应统一这些命名与既有命名功能诊断，不建立第二套logger。[本次补充要求；P02]

| module/档位 | 必需event集合 | ok/confirmed的明确后置条件 | 失败/挂起/拒绝reason | unsupported边界 |
| --- | --- | --- | --- | --- |
| `music_source` A档 | discovery_start、discovery_finish、candidate_policy、add、remove、select、persist、selection_restore；场景mode变化 | `DISCOVERY_COMPLETE`只表示扫描终态；`MEMBERSHIP_APPLIED`成员内存变化；`PERSIST_ENQUEUED`只配enqueued；`PERSIST_READBACK_OK`仅对应同schema读回；`SELECTION_INTENT_RESTORED`不授播放权；无候选可ok+`NO_CANDIDATES` | `PARTIAL_VISIBILITY`、`PERMISSION_DENIED`、`PACKAGE_MISSING_OR_INVISIBLE`、`APP_DISABLED`、`APP_SUSPENDED`、`SIGNER_MISMATCH`、`SIGNER_UNREADABLE`、`ENDPOINT_AMBIGUOUS`、`STALE_SCAN`、`STALE_CARD`、`NOT_MEMBER`、`PERSIST_SCHEMA_INVALID`、`PERSIST_READ_FAILED`、`WINDOW_UNAVAILABLE`；重复添加/移除可ok+`ALREADY_ADDED/ALREADY_REMOVED` | `DISCOVERY_CHANNEL_UNSUPPORTED`只给明确不具备某API渠道；没有legacy Browser不能说整个应用unsupported；`UNKNOWN_CONTRACT`应pending/skipped。 |
| `playback` B档 | route_connect_start/result、capability_observed、session_handoff_start/result、control_request、control_dispatched、control_observed、control_timeout、route_close、callback_reject | `ROUTE_BOUND`已确认目标组件/token且初始读可用；`ACTION_DISPATCHED`只dispatched；`STATE_OBSERVED`是新读状态；确有定义的目标后置条件才confirmed+`REQUEST_POSTCONDITION_OBSERVED`，并注明只是观察关联而非源端事务ACK | `SERVICE_REJECTED`、`SERVICE_PERMISSION_DENIED`、`CONNECT_TIMEOUT`、`SESSION_MISSING`、`MULTIPLE_TOKENS`、`MULTIPLE_PLAYING`、`IDENTITY_CHANGED`、`TOKEN_CHANGED`、`STATE_UNREADABLE`、`STALE_SELECTION`、`STALE_CONNECTION`、`STALE_CARD`、`CONTROL_DISPATCH_ERROR`、`CONTROL_RESULT_TIMEOUT`、`OEM_PAUSE_UNCONFIRMED`、`OEM_HANDOFF_UNCONFIRMED`、`CANCELLED_BY_USER` | `ACTION_UNSUPPORTED`必须来自当前actions确认；`PROTOCOL_UNSUPPORTED`需明确服务协议不匹配；未获授权/服务晚到/连接失败不写unsupported。play已playing时可ok+`ALREADY_IN_TARGET_STATE`但不当本次命令生效。 |
| `session_restore` B档 | intent_restore_start/result、restore_start/result、restore_wait、restore_cancel、listener_register/result、callback_reject、listener_close、handoff_to_card/result | `INTENT_LOADED`仅恢复意图；`SAME_TOKEN_REOBSERVED`仅观察；`RESTORED_DISPLAY_READY`只说明新card的有效当前展示；暂停可ok+`PAUSED_PRESERVED`；禁止用笼统`PLAYBACK_RESTORED`表示三者 | `SESSION_NOT_YET_AVAILABLE`、`PERMISSION_DENIED`、`PACKAGE_CHANGED`、`REINSTALL_DETECTED`、`SIGNER_MISMATCH`、`MULTIPLE_TOKENS`、`TOKEN_DESTROYED`、`LEASE_EXPIRED`、`STALE_CALLBACK`、`REGISTER_RECHECK_FAILED`、`RESTORE_TIMEOUT`（S若设该超时）、`RESTORE_CANCELLED`；周期pending须聚合 | `PASSIVE_ROUTE_UNSUPPORTED`仅明确没有合法被动观察路线时；无token是pending不是unsupported；首批没选自动跟随记skipped+`FEATURE_NOT_SELECTED`。 |
| `lyrics` C-probe/C档 | lyrics_probe_start/result、lyrics_header_validate、lyrics_clear；C-native-min另加lyrics_render_start/result、lyrics_reject、lyrics_cancel | `PROTOCOL_HEADER_ACCEPTED`只探测成功；`LYRICS_CLEARED`只清理；供词身份与当前track/card匹配且实际提交UI才`NATIVE_TEXT_RENDERED`；不能由字段存在报rendered | `NO_LYRICS_YET`、`EMPTY_DOCUMENT`、`TRACK_ID_MISMATCH`、`HEADER_CHANGED`、`MALFORMED_FIELD`、`DOCUMENT_TOO_LARGE`、`STALE_TRACK`、`STALE_SOURCE`、`LAYOUT_UNAVAILABLE`、`PERMISSION_DENIED`、`CLEAR_FAILED` | 已知不支持协议版本用`LYRICS_PROTOCOL_UNSUPPORTED`；明确不供词能力用`LYRICS_CAPABILITY_UNSUPPORTED`；未见字段/暂无词是pending或unknown，不声称该软件永远不支持；未选歌词记skipped+`FEATURE_NOT_SELECTED`。 |
| `sr_naming` 既有首批 | init、branch_observed、branch_effective_change、naming_click、naming_apply、persist、restore、mode场景变化 | `STARTUP_DEFAULT`、`POSITIVE_BRANCH_RECOGNIZED`、`UNKNOWN_BRANCH_HELD`、`BRANCH_SLOT_RESTORED`、`FIRST_SLOT_DEFAULT`分开；PILOT/NNP各自记忆 | `UNKNOWN_BRANCH`、`INVALID_SLOT`、`PERSIST_READ_FAILED`、`STALE_CARD`等受控码；保留observed/effective/source | 屏幕尺寸或screen_mode不支持不允许改记SR分支unsupported；模式只影响布局场景。[P01、P02] |

这些事件都有 `module/feature/event/result/reason/session/seq`；实施后共用主线最终冻结的一个tag，`MWDiag`仍仅候选。主线可按tag和module筛选，再按session/op_id/seq串联发现→添加→选择→连接→命令→恢复，不能仅按“最近一次音乐日志”关联。正常业务日志和采样摘要都用同一schema；变更原因码需版本化并保留旧读取者可识别的fallback。[设计建议]

### 8.4 脱敏、限频、容量与丢弃边界

- 只向 logcat 发诊断；不实现文件落盘、导出、分享或上传，不声称环形缓冲永久留存或分享成功。`READ_LOGS` 原包声明不等于本功能必须读全局日志，也不授权收集其他应用敏感内容。[S01；P02]
- 使用白名单字段/枚举及每 session 的源别名；通用包名、UID、signer、组件和 token 仅在内存中做验证，默认日志输出受控 verdict/别名，不输出已安装应用全表。不得使用 VIN/账户/设备号作为关联 id；不输出凭据、令牌、原始 Bundle/Intent、歌词、媒体 URL、原始 exception message、精确位置或轨迹。[P02；本专题隐私设计]
- discovery 按用户打开/刷新或必要包变化触发，禁止逐帧/每次重绘扫描；重复状态去重，重复失败按窗口聚合。用户 add/remove/select/persist、首末/失败和 mode change 保留业务关联；预算耗尽时不能假装无事发生，必须累计并有界报告被抑制/丢弃量。[P02]
- 实施前冻结：每事件/全局速率窗口与 burst、扫描超时/并发上限、候选/监听上限、单条编码字节数、允许分段数、队列最大条数/总字节、溢出/优先级策略、摘要间隔与计数饱和规则。使用队列或缓存都必须有上限；长 label/reason 截断可计数；禁止无界重试、无界分段、为补日志而追加无界缓存。上述数值现在均为待定，不从 L 常数复制成 S 指标。[P02]
- seq 在丢弃之前还是之后分配、摘要如何显示缺口/复位、优先级饥饿保护与进程销毁前未输出计数如何解释，须随 schema 冻结。logcat 自身也可能丢记录，应用计数不能覆盖系统级损失；验收必须同时看界面/行为，不能用“日志不存在”证明没有故障。[P02；设计建议]

| 模块 | 额外限频/容量重点（数值待冻） | 最少丢弃/脱敏要求 |
| --- | --- | --- |
| music_source | 用户刷新/包变化触发需debounce与并发上限；候选按有界摘要/策略结果输出，不逐次全量列包 | candidate_truncated、stale_scan_discarded、scan_coalesced、event_dropped按类别计数；候选标签限长，日志仅源别名/策略结论 |
| playback | callback按状态变化/动作边界；进度不能每帧打印；命令与首次失败保留，重复失败聚合 | callback_suppressed、callback_stale、control_cancelled、event_dropped；命令参数只保留必要枚举/有界进度，禁止token/原始metadata |
| session_restore | 同源wait/retry/observe需合并；监听与恢复任务队列/生命周期上限；不得因日志持续扩张恢复循环 | restore_wait_suppressed、stale_proof_discarded、listener_release_failed、event_dropped；不存旧Bundle/封面/词文档；新session清楚区分进程重建 |
| lyrics | probe/header变化输出；逐字/逐帧/全文禁止；后续词文档与解析预算另定 | lyrics_probe_suppressed、document_rejected、stale_track_discarded、event_dropped；仅类型/状态/长度级别/校验结果，不输出全文/曲目或检索原文 |
| sr_naming | 点击与有效分支变化完整关联；稳定状态按变化输出 | repeated_state_suppressed、event_dropped；不把车辆原始负载写入命名诊断 |

计数须有明确生命周期、饱和/溢出规则与有界输出；不能每丢一条就再生成一条无限递归的丢弃日志。是否保留紧急计数槽、如何在预算内排出摘要由D0规格冻结；没有设定具体数值前不得报告“容量达标/零丢失”。[P02；设计建议]

### 8.5 “复杂功能后置、首批诊断为后期适配收集资料”的实际范围

**D0不是仅预留module名，也不是先实现第三方控制再等日志。** 它应在本原包已经存在、当前安装身份可合法收到的入口埋点，记录真正到达的调用/回调和状态变化；未到达、未核实或依赖未实现能力的字段记unknown/skipped。下面是首批可以设计的最小观察面，不表示本轮已经写代码、已经采集或已经收到这些运行回调。[S03–S08；本次补充要求]

| 合法已有入口/已核证据 | D0可记录的最小事实（仅实际触发时） | 必须保留的unknown/不能推断 | module/event建议 |
| --- | --- | --- | --- |
| MediaStatusManager.bindAudioServer/bindMediaServer与现有接口字段 [S04:L40–42、494–580] | 现有绑定请求是否被调用、请求类别audio/commonControl、已到达代码点的interface_present；宿主已有合法连接/断开回调实际到达且有明确埋点时，记录该回调及连接代次 | bind调用或interface非null不等于服务已连接/存活/可控；本次未逐一核定的连接回调埋点仍unknown。不能为补诊断另绑第三方服务或发播放命令 | playback / oem_bind_attempt、oem_interface_observed；确有已到达回调才connection_callback |
| SoundIconViewHelper.soundPageSelect及Holder选源回调、MediaManager.currentMode [S07:L1656–1706；S05:L1991–2060；S03:L624–731] | 用户选源入口到达、old/new OEM id与按已证映射归类、mode内存更新/保存调用、是否命中相同mode；选源意图来源与回调来源分开 | selected/currentMode不证明实际发声、焦点所有权或外部会话；相同QQ/网易标签不等于某独立包。未知id只记unknown，不猜成第三方 | music_source / oem_selection；playback / oem_mode_observed；session_restore / oem_intent_read |
| 已有CardMediaInfo进入Holder.updateMediaView [S05:L3424–3511；S03] | 被投递info的source id、isPlaying布尔观察、强制/非强制更新、与当前mode是否相同、是否走另源playing切回分支、接受/忽略原因；必要时记录有无有效metadata而不输出内容 | 这只是OEM回调/缓存投影的状态，不等同Android PlaybackState、实时音频焦点或源端控制ACK；未核实的进度/时长/错误码不添加“已采集”字段 | playback / oem_media_callback、oem_display_decision、oem_source_switch_observed |
| Holder已有点击/控制调用路径 [S06:L38、237–371；S04:L1588–1728] | 真实用户点击、当前源、尝试发出的OEM命令类别、路径是否有接口/异常/返回；日志只能旁观已有操作 | 不为探测而主动点击、pause/play/seek或切源；无合法源端结果时不得记confirmed。调用无异常只能dispatched或call_returned | playback / control_request、control_dispatched或control_rejected |
| Holder.onMusicCardSizeChanged与卡片/页面生命周期 [S05:L23、33–35、2132–2171；S08:L565–606] | 大小卡布尔、当前可见/attach/创建/释放（在合法宿主生命周期回调实际到达处）、局部布局代次、已有模式变化；三种用户指定screen_mode若能由宿主合法状态确定则带入 | 当前未建立的attach/销毁钩子是待埋点，不是已有采样；全局mode来源不明就unknown，不能从宽高推断SR分支；不额外截屏或抓系统状态 | 对触发模块 / card_mode_change、card_lifecycle、screen_mode_change；screen/card仅场景 |
| MediaManager.lyricChanged→Holder.updateLyric→MediaInfoView.setLyric已存在的合法List输入 [S03:L435；S05:L3337–3398；S08:L232–423] | **确有该输入时**记录null/empty/nonempty、观察到的容器/元素类型、列表是否有索引范围、当前行字符串长度级别（受界限，不遍历全词）、清理分支是否到达 | 未收到则unknown，不等于该软件不供词；没有原生input不能为了统计而建controller、拉网络词或读其他app数据；不输出全文、标题、曲目id，也不声称严格防串词/显示通过 | lyrics / existing_input_observed、lyrics_clear；没有合法输入记skipped或不出虚构事件 |
| 已确认SR命名的实际入口/偏好与分支 [P01、P02] | observed/effective branch、来源、命名点击前后、独立槽保存/恢复结果，按首批规范埋点 | 这是另一个module，媒体/显示区日志不替代SR事实；本研究不把尚未实现的命名行为写成原包能力 | sr_naming / 第8.3节已列事件 |

首批只记录当前合法输入，不新增权限，不读取全局logcat作业务输入，不自动启动应用/播放/切源，不做隐含的发现扫描或通知监听授权。`music_source`的新discovery/add/remove只有选入A档并实现后才会出现；D0本身先观察现有OEM源选择，不假装已经发现第三方。[S01、S03–S07；本次补充要求]

| 观察内容 | 为什么D0原包观察不自动具备 | 首批诚实表示/后续门槛 |
| --- | --- | --- |
| 第三方候选/签名/服务白名单结果 | 需要A档发现逻辑与当前用户包查询；原OEM列表不等于第三方目录 | module可预留，未实现写FEATURE_NOT_IMPLEMENTED/unknown；不报candidate_count=0冒充扫描完成。[L02；S07] |
| 外部token、同包唯一会话、actions、Android PlaybackState、第三方metadata | 需要合法Browser/controller，或已有MEDIA_CONTENT_CONTROL等明确授权；S原包OEM AIDL不是替代接口 | 没有controller就unknown/FEATURE_NOT_IMPLEMENTED；不发getActiveSessions探针、不增权限来填表。[L09、A01；S01、S04] |
| 同源会话恢复成功/失败、token变化、已恢复显示proof | 需要B档恢复状态机与当前授权/epoch，目录key与OEM last_mode不够 | 只记录D0已有意图读取；session_restore预留不等于外部恢复已运行。[L10、L14、L15] |
| 外部歌词协议头/版本/曲目一致性、原生词文档 | 需要已合法取得外部metadata/extras；S传入List只证明现有显示输入 | 没有输入就unknown；C-probe也须另选且B档条件满足，不扩权限、不拉词。[L12；S08] |
| 实际出声、音频焦点交还、控制端到端ACK、三模式真实bounds | 当前代码调用/日志不能单独证明；需要后续授权的运行行为/画面或明确服务回执 | D0记录observed字段含义和盲区，动态门槛另验，不用日志替代车辆验收。 |

主线读取资料时应先看`observation_scope=existing_oem_callback/host_lifecycle/future_external_route`等受控来源标签，以及`input_present/implemented/permission_state`；这组字段是待接收草案。没有采样能力与确有能力但本窗口没有事件，必须可区分。不要为了让五个module“都有数据”而虚构成功记录。[设计建议]

## 9. 一手证据登记

下列 ID 供全文追溯；路径均为**绝对路径**，摘要为读取时当前文件字节的 SHA-256。行号以该摘要版本为准。S 的 smali 是本根原 APK 的只读解包基线；L Java 只证明维护源码合同，不证明某发行件或 S 已兼容。表中没有排除树路径。

### 9.1 输入/规则/规划证据

| ID | 绝对路径 | Bytes | SHA-256 | 证据锚点 |
| --- | --- | ---: | --- | --- |
| B01 | `E:/muwindown/s-hunter-fresh-20261207/AGENTS.md` | 2400 | `69AA702FF75372498D1EADD1D8C917ABC63C5ABB4CF901C3A804F32F43A7BCC7` | 新猎装工作根约束；只读基线、身份/写窗边界 |
| B02 | `E:/muwindown/s-hunter-fresh-20261207/reference/ALLOWED-INPUTS.md` | 1894 | `C6729FE030D23248F35FD8C2B57D75B228C05ED8DFD104A74D2EA5A56024585E` | 允许输入与 L 不复制 |
| B03 | `E:/muwindown/s-hunter-fresh-20261207/reference/EXCLUDED-LEGACY.md` | 2721 | `1FDFD11809324E66A672C982974EDAAD2B9F857F814EFAC77674CCBA3A49EDA6` | 仅作为排除规则；未循其中旧入口取证 |
| B04 | `E:/muwindown/s-hunter-fresh-20261207/docs/RESET-SCOPE.md` | 1875 | `4CD068EDA4DAD7F4F61736937D0DAFDC04CC625114A75AE2113576ABA4576BC8` | 新基线、无身份复用/动态验收 |
| I01 | `E:/muwindown/s-hunter-fresh-20261207/input/com.hozonauto.multiwindow-3.08.26.1810.f333e2a.P-30826.apk` | 191450509 | `B082F987A9004EC30DE6F96AF04E8B912612F507540B63FE3EA4D710DA96A02E` | 原 APK 当前字节；本轮未重验安装签名 |
| I02 | `E:/muwindown/s-hunter-fresh-20261207/input/com.hozonauto.multiwindow-3.08.26.1810.f333e2a.P-30826.zip` | 191486311 | `1DADB59DDAD78D3D0A91914BFC1F115260A5B6F605937D54AEF7D1FBED0060EF` | 原容器当前字节 |
| I03 | `E:/muwindown/s-hunter-fresh-20261207/reference/input-freeze.json` | 2011 | `CCD75161843AEA08DC8558505BB4797D673984603722F3A7A4D7DC7095CF13F1` | 初始冻结记录；not created 是当时状态，后续 decoded 以 B01 为准 |
| P01 | `E:/muwindown/s-hunter-fresh-20261207/specs/l-feature-adaptation/map.md` | 6138 | `195AC2E07DE3D02BC713932CCEE32CAFCC8D02EA3A33794F2D61B945DA018E3B` | 终验发现主线更新后定点读回：设备/三显示区、首批发现添加方向、音乐最终边界待接收 |
| P02 | `E:/muwindown/s-hunter-fresh-20261207/specs/l-feature-adaptation/tickets/04-logcat-diagnostic-contract.md` | 12068 | `EADBC6904093AD502E77A129786588C9C5565E732D8C1F4A964475F5A1E7E27F` | 追加终验定点读回：五模块、共同字段、标准媒体控制supported_actions/request/dispatched/observed_or_timeout；tag与具体schema/原因/预算仍未冻结 |

### 9.2 L 维护源码证据

| ID | 绝对路径 | Bytes | SHA-256 | 方法/字段锚点 |
| --- | --- | ---: | --- | --- |
| L01 | `E:/muwindown/HozonMultiWindow-app-enhance/src/music/java/com/hozonauto/netahome/dockcard/media/sources/SourceCatalog.java` | 4078 | `B437A6211A1D45D5AA95B290E2E2698988EF85FD7839BD81F2689835A0DE2F72` | Entry/external；静态条目；register；byUi/byKey |
| L02 | `E:/muwindown/HozonMultiWindow-app-enhance/src/music/java/com/hozonauto/netahome/dockcard/media/sources/SourceDiscovery.java` | 7893 | `16930C112B85F255F5DBC877642BE67A587FF889BC205D7492E8ABE565BE6162` | scan L38；inspect L93；signer L112 |
| L03 | `E:/muwindown/HozonMultiWindow-app-enhance/src/music/java/com/hozonauto/netahome/dockcard/media/sources/SourcePicker.java` | 8575 | `B0AB06880C92C2242456EFAA0E62131D0623C7DD568F499729EA3A07BBF9BB79` | show/root token；load L71；dispose L86；Rows.getView L96 |
| L04 | `E:/muwindown/HozonMultiWindow-app-enhance/src/music/java/com/hozonauto/netahome/dockcard/media/sources/SourceDirectory.java` | 21528 | `8468E198CC343DD8D302438A8189773D61BB38CF1FE4DC884F24E4DF5A520A8A` | STORE/ORDER/SELECTED；members L57；membership L87；merge L119；persist L222；restoredId L258；refreshView L280 |
| L05 | `E:/muwindown/HozonMultiWindow-app-enhance/src/music/java/com/hozonauto/netahome/dockcard/media/sources/SourceAvailability.java` | 6446 | `F2676C3C0A83E71314CF22E24F9A9F238A962BC37D66BCFE407C957D5F73559F` | inspect L26；identityRejection/browserRejection L53–71；knownSigner L77 |
| L06 | `E:/muwindown/HozonMultiWindow-app-enhance/src/music/java/com/hozonauto/netahome/dockcard/media/sources/SourceCapabilities.java` | 5816 | `228F38A7154B2834F39C4C91AFD6884A587A74D98A7A2260256C1E5635B7EB9E` | connected L34；describe L84；discovery 不提升能力 |
| L07 | `E:/muwindown/HozonMultiWindow-app-enhance/src/music/java/com/hozonauto/netahome/dockcard/media/sources/SourceBar.java` | 10358 | `2FE9B36FD6A5FB56EB2A5DCE12BFB3A2CAEAB5952E3E7A3F318CF3D6CC1026F8` | bind/资源依赖 L26–60；measure L160；layout/predraw/attach L194–199 |
| L08 | `E:/muwindown/HozonMultiWindow-app-enhance/src/music/java/com/hozonauto/netahome/dockcard/media/sources/SourceCard.java` | 14958 | `910885045F6DEF683D2F2F72C0459C8274FAA68E77D3BE8FD3F49EEAB01BBB05` | 外部默认能力 L71–93；控制 L117–157；netaControls L181 |
| L09 | `E:/muwindown/HozonMultiWindow-app-enhance/src/music/java/com/hozonauto/netahome/dockcard/media/sources/BrowserSession.java` | 39809 | `773014B22354361EF518E1CA7FB8EE9E6B282B6EF5CD20876BA691C95C96A4A0` | connect L159；compatible L418；unique L449；valid L463；command L528；close L561 |
| L10 | `E:/muwindown/HozonMultiWindow-app-enhance/src/music/java/com/hozonauto/netahome/dockcard/media/sources/SourceRuntime.java` | 109491 | `20444C70C2747880C81BE52AB98A7F87F26471470953BDB42CA8ECE994702309` | card lease/desktopCreated；PackageReceiver L755；beforeSelect L843；restoreSelection L1171；selectExternal L1263；control L1588；OEM gate L1596 |
| L11 | `E:/muwindown/HozonMultiWindow-app-enhance/src/music/java/com/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower.java` | 27922 | `6AA8C908FE64DB375D9A21B1193B262C51892ECB288C39C30C7F646386E98F58` | run L85；read L192；recoverSelected L276；close L411 |
| L12 | `E:/muwindown/HozonMultiWindow-app-enhance/src/music/java/com/hozonauto/netahome/dockcard/media/NetaSessionLyrics.java` | 9318 | `EE5D4708CF2060B86B7D61C164A40DFB4DDE4EFCCAB60D43B669D19BEFB7551F` | PACKAGE/PREFIX；read L40；fence L61；document/agrees |
| L13 | `E:/muwindown/HozonMultiWindow-app-enhance/src/music/java/com/hozonauto/netahome/dockcard/media/sources/NetaControls.java` | 18656 | `57F80E9224D4FC1AFB6BB96028C6A596AB40831A41B24167182DDC82AE12CF24` | endpoint L83；gate L100；snapshot L119；send L181；receive L204 |
| L14 | `E:/muwindown/HozonMultiWindow-app-enhance/src/music/java/com/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner.java` | 35933 | `B02CB03865BEA360CD075C07C465CD86AD45AF1BC76C91DA0828D8E2184AA6A8` | origin/scope L23–30；selected/anchor L111–180；detached L197；run/subscribe/offer L303–398；proof/read L406–492；close L545–556 |
| L15 | `E:/muwindown/HozonMultiWindow-app-enhance/src/music/java/com/hozonauto/netahome/dockcard/media/sources/SelectionGuard.java` | 3450 | `6B15BBBD34BB470E39DB9D5E1D7F22ABBE0204BD61C2DD13BAD32FFB043F3EA6` | select/reconnect/accepts L27–38；guardCurrent/guardLegacy L43–58；permitsStrictLyrics L60–63 |
| L16 | `E:/muwindown/HozonMultiWindow-app-enhance/src/music/java/com/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner.java` | 15790 | `E742BB6F3413CB5ADF7E229E8C8DBB9E5D42B6F8BA49D847D642DCF197242251` | QQ特化 L36–55；revoke L113–175；commit/tokenUID/user gate L178–238；local UID L255–257 |
| L17 | `E:/muwindown/HozonMultiWindow-app-enhance/src/music/java/com/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery.java` | 15626 | `324A13AC88B2D5662E0CF7B0F8699ED10536A401E73E5945F06DA43709EC7279` | connected/acceptConnection L98–141；disconnect/card release L144–164；capture/allowReselect L201–235；worker/delivery gate L247–322 |

### 9.3 新 S 原包证据

| ID | 绝对路径 | Bytes | SHA-256 | 方法/字段/Manifest 锚点 |
| --- | --- | ---: | --- | --- |
| S01 | `E:/muwindown/s-hunter-fresh-20261207/reference/decoded/AndroidManifest.xml` | 8412 | `EE4C961715E90367DAB9E90118CA3957C0AB7BEE87A0816CAB611E91DB61C9A2` | package/sharedUserId L2；权限 L7/35/39；service L67–68；全 XML 缺项计数 |
| S02 | `E:/muwindown/s-hunter-fresh-20261207/reference/decoded/apktool.yml` | 1380 | `A3C8244959970D5D62AE2B3A5A59094869A971EAE76EE73982FD575DEC7A0868` | sdkInfo/versionInfo L6–13 |
| S03 | `E:/muwindown/s-hunter-fresh-20261207/reference/decoded/smali_classes2/com/hozonauto/netahome/dockcard/media/MediaManager.smali` | 21480 | `6E3462C0822BFC15612BB1E296D62C05CC3ED502EAE89DFD8B95B12484978F57` | initCardList L100；loadLastMode L150；hasRadioFeature L340；lyricChanged L435；pauseAndPlaySource L559；setCurrentMode L624 |
| S04 | `E:/muwindown/s-hunter-fresh-20261207/reference/decoded/smali_classes2/com/hozonauto/netahome/dockcard/media/MediaStatusManager.smali` | 70249 | `EB8F5F8A01D3FA98F9A909649097806FCB73941F4D6179F4DF4A6AD42A31353D` | bindAudioServer L494；bindMediaServer L549；control lambda/AIDL L1588–1728；updateCurCard L1944 |
| S05 | `E:/muwindown/s-hunter-fresh-20261207/reference/decoded/smali_classes2/com/hozonauto/netahome/dockcard/media/DockCardMediaHolder.smali` | 172950 | `DED30C09B8AC690C6BB939671B08E908BE235BD2128EF7DCA96EFFFD36C93BB7` | 字段 L23/33/35；选源回调 L1991；onMusicCardSizeChanged L2132；updateLyric L3337；updateMediaView L3424 |
| S06 | `E:/muwindown/s-hunter-fresh-20261207/reference/decoded/smali_classes2/com/hozonauto/netahome/dockcard/media/DockCardMediaHolder$2.smali` | 22020 | `88535FD0E8D6F6777F7EC80785D3A18849F3C888E536453A7A298E11A3AAAEC1` | onClick L38；当前源 L85–91；打开 L171–199；play/pause L237–287；prev/next L325–371 |
| S07 | `E:/muwindown/s-hunter-fresh-20261207/reference/decoded/smali_classes2/com/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper.smali` | 79780 | `DD893673401D05D61D9927B9CD08DA9AE425FE34FC64CBFDBCFCF1A500C65368` | iconList L30；initSoundData L282；initSoundIconPics L545；RecyclerView L1018；soundPageSelect L1656 |
| S08 | `E:/muwindown/s-hunter-fresh-20261207/reference/decoded/smali_classes2/com/hozonauto/netahome/dockcard/view/MediaInfoView.smali` | 24568 | `912155541B4EBA3B9D11CA178EAC9A50B794017D7BB7D010C1B2A4A87D2554B3` | setLyric L232；空词 L418–423；updateSize L565 |
| S10 | `E:/muwindown/s-hunter-fresh-20261207/reference/decoded/res/layout/dock_card_item_media.xml` | 2269 | `3D9FC0294DEB02E437F7AD0281BCAFFDA6DF10DA7FDB26E86D199E15C37920A6` | dock_card_type_rv L5；source_open_* L6–9 |
| S11 | `E:/muwindown/s-hunter-fresh-20261207/reference/decoded/res/layout/dock_card_media_play_panel.xml` | 6674 | `CFE5D1BE100BF366EB323ACA9725101C52D5F7465E9389936085128A0FD3F3EA` | dock_card_media_type_expand/source_icon L21–24；播放/进度等原厂按钮 |
| S12 | `E:/muwindown/s-hunter-fresh-20261207/reference/decoded/res/values/strings.xml` | 64009 | `B6402AE87B5133645EF91DD3393EA3F0D5BD443E126E464C35E741B3F39454D0` | 音源标签 L409–418 |

### 9.4 Android 官方 API 语义（固定 AOSP 来源）

下列是 Android 官方源码仓库的固定 `android-11.0.0_r1` 版本，用来解释 API30 对应语义；不是 S 固件实现或实际 OS 的证据。2026-12-07 经 HTTPS 在内存解码读取，HTTP 均200、PowerShell exit0，没有写入额外文件。SHA-256/bytes 指 Base64 解码后的源码字节。

- **A01：** MediaSessionManager.java，`getActiveSessions` L169–186、会话列表监听 L260–272。调用需要媒体会话权限，或传入已启用通知监听组件；L 走空 listener 且预检权限，并未实现后一授权流程。50985 bytes，SHA-256 `292A101DEF2C1A7F75192B9DE7FAA56B9A7A99FBA6065CF79E4DE160CD7DC98F`。来源：[官方固定源码](https://android.googlesource.com/platform/frameworks/base/+/refs/tags/android-11.0.0_r1/media/java/android/media/session/MediaSessionManager.java#169)。
- **A02：** MediaBrowserService.java，`onGetRoot(clientPackageName,clientUid,rootHints)` L369–390，服务可按调用包/UID拒绝并返回 null；找到 exported 服务并不保证连接被接受。34781 bytes，SHA-256 `3C904BB348B854D88863FE1F8AE19F564608D1CBBC0E8AFA7F593972BF76C0D6`。来源：[官方固定源码](https://android.googlesource.com/platform/frameworks/base/+/refs/tags/android-11.0.0_r1/media/java/android/service/media/MediaBrowserService.java#369)。
- **A03：** framework AndroidManifest.xml，MEDIA_CONTENT_CONTROL L4003–4006 的保护级别为 signature|privileged；QUERY_ALL_PACKAGES L5006–5009 是 normal 的包查询能力，非媒体控制授权。285044 bytes，SHA-256 `2ABE72B54532889DC1FE2763B96EFE27B36963AC5CAF1ED90C92C4ED27AFDF0A`。不能把它写成一个普通运行时弹窗即可取得的控制权限；S 的实际 grants/共享 UID/厂商规则须另验。来源：[官方固定源码](https://android.googlesource.com/platform/frameworks/base/+/refs/tags/android-11.0.0_r1/core/res/AndroidManifest.xml#4003)。

### 9.5 本次追加授权发现的L文档（历史参考，非新S冻结输入）

子代理只在正向允许根列文件名/检索安全Markdown；本会话独立重算以下4份路径/长度/SHA。未跟随文档指向的历史候选、日志、发行物、缓存或其他排除树。新增只读研究授权不等于S产品输入冻结。[本次追加任务]

| ID | 绝对路径 | bytes | SHA-256 | 锚点与证据等级 |
| --- | --- | ---: | --- | --- |
| D01 | `E:/muwindown/HozonMultiWindow-app-enhance/docs/吒友爱听对外广播接口 (1).md` | 15180 | `374D513D8299F095D45EC9FBB8912FFA388AC5D252D8D977DF6423D0FD5C05B6` | L5–36包/action/组件；L186–211回执；L240–276 metadata Long字段；无可绑定安装版本，仅接口文档声明 |
| D02 | `E:/muwindown/HozonMultiWindow-app-enhance/docs/media-neta-session-lyrics-20261119.md` | 6772 | `641895EF104C5ACCBB51A2F4C37215BE370375E88C242A0A84F3F42EAD812DCF` | L11–20历史0.0.13/code13及同mediaId/双读围栏；L38–49区分静态与动态验收 |
| D03 | `E:/muwindown/HozonMultiWindow-app-enhance/docs/media-oem-neta-compat-20261119.md` | 7876 | `6BF5F53DE6BBC5EBD87747AF38CCC6D7A4F15E2978B065D76B915AD61DAEC927` | L11–17选择投影与真切源；L27–36历史源码/设备版本不同；L50–54当时运行未验 |
| D04 | `E:/muwindown/HozonMultiWindow-app-enhance/docs/neta-public-interface-research-receipt-20261112.md` | 2669 | `19F7F4D1ABBE658E17121469D13B6C57FCA8505EBA77D59AA3DDD8522541C7AA` | L11–19：0.0.4阴性结果及0.0.9 receiver登记都不能外推其他版本/业务成功 |

## 10. 执行与验证回执

### 10.1 本轮实际执行/未执行

- 实际执行：工作区与新根规则定点 UTF-8 读取；允许源码的文件枚举、方法/字段/布局/Manifest 读取；文件字节数与 SHA-256；官方固定源码与吒友爱听最新公开提交仅内存读取；正向允许的L文档检索；写入本文件；交付前另起只读命令做 UTF-8 严格解码、证据路径/长度/摘要、证据引用和排除路径检查。最终命令结果由本研究聊天交主线，不在报告内嵌自身哈希，避免自指变更。
- 原始命令/输出位置：本研究聊天的工具记录，以及只读子代理 `/root/l_source_contract`、`/root/s_media_contract` 的工具记录。授权只允许这个 Markdown 写窗，因此**没有新建文件型原始日志**，也不假装存在日志路径。可复验命令见下节。
- 未执行：构建、签名、ADB、安装、车测、第三方 APK 动态读取、运行日志采集、S 产品代码/资源修改、map/tickets 修改、分支/提交/推送。没有启动 builder，**builder childExit 不适用**；没有构建工作目录或锁，未获取或释放任何构建锁。子代理均已交件且无写窗。

### 10.2 命令结果与局部恢复记录

| 检查 | 实际结果 | 处理/边界 |
| --- | --- | --- |
| 规则、新根材料、L/S 证据读取与最终文件摘要 | PowerShell wrapper exit0 | 仅只读，没有运行产品。 |
| 初次检查尚不存在的研究文件 | wrapper exit1 | 尾部 Get-Item 的缺失结果；前面的路径枚举成功，未误当读取源码失败；按任务新建本报告。 |
| 父研究初次 regex rg | rg exit2；一条串行 wrapper 最后读取成功为0，另一条 wrapper1 | 命令字符串的正则转义不正确造成 unclosed group；改用 rg -F 后 exit0。外层0没有掩盖实际 rg 失败。 |
| S 子任务 XML 关键词搜索 | wrapper1（rg 无匹配） | 其前置媒体代码读取成功；改读实际 XML id 后 exit0。 |
| S 子任务摘要 foreach 管道 | PowerShell ParserError，wrapper1 | 没有产品写入；只将结果赋变量后重做12文件摘要，exit0。 |
| S 子任务工具 JavaScript 引号 | SyntaxError；未启动 PowerShell，无 childExit | 修正该验证调用，后续验证 exit0，没有重跑完整研究或构建。 |
| 补充恢复研究定位 | 一次rg regex错误，wrapper1；前置源码摘要成功 | 改固定子串/定段UTF-8读回后exit0；不涉及产品。 |
| 报告补充首轮apply_patch | verification failed，工具未给shell退出码 | 精确行尾匹配不符；独立读回SHA未变，无部分写入；改分段锚点后成功。 |
| 首轮最终证据检查 | wrapper1，regex转义使记录数量误计 | 改按表格分隔符解析，37行证据可正确识别；文件无写入。 |
| 最终证据漂移检查 | wrapper1，发现P01长度不符；合并检查wrapper0又确认P02更新 | 主线并行维护规划文件；只定点读回这两份已在范围内的资料并更新本报告证据摘要，未写map/tickets，其他源码与输入摘要未漂移。 |
| 最终引用检查首轮 | wrapper1，误将L23等源码行号当成证据ID | 37份证据的路径/长度/哈希已通过；改为只解析方括号中引用起始ID/范围，不再把冒号后的行号当新证据。没有改动源码或扩大调查。 |
| 追加公开源独立复核 | 两批HTTPS共14/14文件HTTP200、bytes/SHA匹配，wrapper与读取进程exit0 | 固定commit，不clone/不保存源码；最终本地UTF-8/41份路径摘要/引用检查另起只读进程通过，具体终版hash由聊天交付。 |
| 追加仓库与L文档核查 | HTTP200及摘要wrapper0；音乐助手精确词rg1为无命中，其余组合rg0 | main二次核对同一commit；未clone/下载发行件；103份安全Markdown中19份命中，优先列4份历史证据，没有全根递归搜索。 |
| 追加独立核验发现并行漂移 | 文档内PowerShell验证exit1、独立Python检查exit1 | P02由11017变12068 bytes；只定点读回并更新本报告引用，未修改ticket，随后重做受影响核验。 |
| 追加报告首次命令 | JavaScript SyntaxError，无shell/childExit | PowerShell/Python未启动；独立读回原报告SHA未变后改为分段写入，不盲目重试。 |
| 官方源码 HTTPS | HTTP200，wrapper0 | 一次大输出截断/单区间封装未显示目标片段，随后只补读指定 onGetRoot/权限片段，exit0；未生成网络缓存文件。 |

所有关键失败已主动向指定主线汇报；没有把部分读取/日志存在或 wrapper 成功当作 builder 完成。

### 10.3 交付前可复验命令

以下只读 PowerShell 使用报告证据表中的绝对路径，避免递归扫描其他树；本报告最终交付前实际另起命令执行。表格记录行是验证输入，验证失败须先报告并仅修复相应引用。

```powershell
$report = [IO.Path]::GetFullPath('E:/muwindown/s-hunter-fresh-20261207/specs/l-feature-adaptation/research/third-party-music-portability.md')
$utf8 = [Text.UTF8Encoding]::new($false, $true)
$content = $utf8.GetString([IO.File]::ReadAllBytes($report))
$pattern = '(?m)^\| (B\d+|I\d+|P\d+|L\d+|S\d+|D\d+) \| `([^`]+)` \| (\d+) \| `([A-F0-9]{64})` \|'
$rows = [regex]::Matches($content, $pattern)
if ($rows.Count -eq 0) { throw 'No evidence rows' }
$allowedLDocs = @(
    'E:/muwindown/HozonMultiWindow-app-enhance/docs/吒友爱听对外广播接口 (1).md',
    'E:/muwindown/HozonMultiWindow-app-enhance/docs/media-neta-session-lyrics-20261119.md',
    'E:/muwindown/HozonMultiWindow-app-enhance/docs/media-oem-neta-compat-20261119.md',
    'E:/muwindown/HozonMultiWindow-app-enhance/docs/neta-public-interface-research-receipt-20261112.md'
)
foreach ($m in $rows) {
    $path = $m.Groups[2].Value
    $allowed = $path.StartsWith('E:/muwindown/s-hunter-fresh-20261207/', [StringComparison]::OrdinalIgnoreCase) -or
        $path.StartsWith('E:/muwindown/HozonMultiWindow-app-enhance/src/music/', [StringComparison]::OrdinalIgnoreCase) -or
        $allowedLDocs -contains $path
    if (-not $allowed) { throw ('Out of scope: ' + $path) }
    $file = Get-Item -LiteralPath $path -ErrorAction Stop
    if ($file.Length -ne [long]$m.Groups[3].Value) { throw ('Length drift: ' + $path) }
    $hash = (Get-FileHash -LiteralPath $path -Algorithm SHA256 -ErrorAction Stop).Hash
    if ($hash -ne $m.Groups[4].Value) { throw ('Hash drift: ' + $path) }
}
Get-Item -LiteralPath $report | Select-Object FullName, Length
Get-FileHash -LiteralPath $report -Algorithm SHA256
```

后续动态验证的首要缺项是实际第三方应用/版本、安装身份与权限、服务接受规则、播放控制回执和三模式卡片边界；这些没有在本轮验证。下一步由主线接收后冻结D0命名/预算，再按用户已选吒友爱听最新协议拆分A、通用控制B-min、独立点歌/恢复规格；设备风险后续动态验证，不再请求安装版本确认；歌词按C档另决。仍不应直接进入全套音乐移植或自动开始构建。


## 11. 吒友爱听专项：按最新公开代码规划，通用控制补齐

### 11.1 最新提交、版本差异、源码入口与许可

本轮2026-12-07经GitHub commits/main API两次确认默认分支最新HEAD均为 **7cd0d4c0bfbbaf28c9d143a89d622dfde83bc1d5**，提交时间 **2026-12-05T07:12:13Z**，标题为准备发布0.0.22。以下仓库文件均钉住此提交；不是下载/安装发行件的结论，也不承诺未来main不变。目标包/namespace是 **io.neta.music**。[U02–U05；本轮GitHub API回执]

**保留差异，不再请求设备版本确认：** README仍写0.0.16/code16、Android11/API30运行目标；AGENTS也描述API30运行目标。但版本权威version.properties为 **0.0.22/code22**，Gradle从该文件读取；当前版本目录为 **minSdk23、compileSdk37、targetSdk37**。运行目标说明不等于targetSdk=30。规划版本以构建源配置为准，接口说明遇到差异细分执行源码；S固件Android版本、实际安装版本留作后续动态风险，不阻塞当前规格。[U01:L5–9；U02:L6、15–21；U03；U04:L27–30、40–58；U05:L5–8；最新用户决策]

已读入口：PlaybackBroadcastReceiver为广播/回传，PlaybackControl为命令分派，PlaybackService为MediaSessionService/异步点歌/session extras/恢复，MusicViewModel负责队列与请求，SessionLyricsProtocol负责词文档。上游AGENTS只作入口与范围证据，没有执行其中构建发布指令。[U02:L13–21；U07–U11]

许可来源为LICENSE的AGPL v3、NOTICE的myMusic派生与新增修改应用代码继续AGPL声明、THIRD_PARTY_NOTICES的逐组件归属/许可。不能从一个仓库license标签推断所有资源统一授权，也不在本研究裁定与S宿主发行方式的法律兼容性。当前只研究接口并独立设计；禁止直接复制上游或L的实现类、资源、身份、签名/增强ID、账号凭据和发行件。若后续拟复用实现/资源，须单独审视实际范围、衍生关系、署名/源码提供等义务，不以“L已用过”代替审查。[U12–U14；B01–B04]

### 11.2 四条链路的L→最新应用→S对照

| 范围 | 最新公开源码事实 | S规划接缝与边界 |
| --- | --- | --- |
| 发现/添加 | io.neta.music；MainActivity有exported启动入口；PlaybackService exported，action为androidx.media3.session.MediaSessionService；CONTROL receiver独立exported。[U04:L54；U06:L95–124、160–166] | A档优先具体候选；用SourceDiscovery/Catalog/Directory的身份/意图分离语义独立设计S目录，接SoundIconViewHelper/Holder选源入口。发现、可启动、可控制、可供词分别标记。Media3服务不能冒认legacy MediaBrowserService，也不能直接塞进L BrowserSession称已兼容。[L01–L05、L09；S05、S07] |
| 私有外部点歌 | action io.neta.music.action.CONTROL，目标包io.neta.music，组件io.neta.music.playback.PlaybackBroadcastReceiver；play/play_queue、收藏/模式命令；ResultReceiver可直接回传。[U07:L21–46、98–158；U08:L40–76] | 用户显式点歌才发送；请求/回执/卡片代次隔离，单独能力和诊断。不是添加/发现必要依赖；循环/收藏不默认纳入首批。L NetaControls主要是广播回执/状态门控参考，不覆盖当前两阶段点歌全部语义。[L13] |
| 标准控制 | PlaybackService.onGetSession返回session；onConnectAsync给非trusted外部controller额外开放播放/暂停、prepare、stop、seek当前项与上下曲等commands。[U09:L407、529–550] | 按用户决定用标准MediaSession/TransportControls或Media3 Player补齐play/pause/skip/seek；S MediaManager的OEM控制与外部controller分流，详11.4。现有源码没有CONTROL pause/next/previous/seek字符串命令，不伪造。[S03–S06；U08:L43–46] |
| 会话恢复 | 源端onPlaybackResumption传isForPlayback给VM；false可返回保存队列/位置，true进入资源解析及有限候选尝试。[U09:L579–591；U10:L5827–5868] | 与L SourceRuntime/Follower的选择意图/被动重观察分开；S不因卡片重建、诊断或恢复意图自动触发源端播放/prepare/媒体按钮。[L09–L11、L14–L17] |
| 原生歌词 | setSessionExtras输出v1、所属mediaId与完整LRC；不是结果广播或逐行歌词。[U09:L244–248、385–394；U11] | 后续C-probe/C-native另排；原包MediaInfoView.setLyric只证明UI入口，不能直接消费整篇LRC或证明当前词。[S05、S08；11.5节] |

最新源码Manifest的CONTROL receiver及application没有android:permission门槛；已读入口先校验action与extras解包，没有调用方同签名/白名单检查。这只证明固定源码声明/入口，不证明发行件merged Manifest、S系统限制或安装身份已通过。设备版本/签名/权限/可达性列后续运行风险，不作为规划前置问题。[U06；U07:L51–94、106–115；最新用户决策]

### 11.3 外部点歌：ResultReceiver两阶段与真实状态

**请求。** play支持keyword及可选source、或source+song_id、或song_json；play_queue另有队列替换副作用。结果含command/request_id/success/status。优先携带平台android.os.ResultReceiver到result_receiver；若本地回调是匿名/自定义子类，上游说明要求经Parcel重建为平台实例后传输，避免API30反序列化发送方私有类失败。接收方会先试读extra并捕获BadParcelableException；解包失败不是“无歌”。无ResultReceiver时才走reply_action/reply_package结果广播；有序广播另保留兼容结果。[U01:L41–44；U07:L21–46、106–158；U08:L48–63]

**accepted。** 接收器把play/play_queue转给自身前台服务后回accepted；服务异步执行后回completed/error，使用相同request_id。这仅是受理/转交，不是起播。代码先startForegroundService再回accepted，没有跨进程全局事件排序保证；S按request/epoch归并，允许终态早到、accepted迟到，不能从终态退回等待。[U07:L68–87、138–158；U09:L409–444；设计建议]

**completed。** README仍说“提交播放器”。当前执行源码更具体：play检查VM.playFromBroadcast的布尔返回；VM等controller/恢复任务/搜索解析后调用awaitPlaybackStart；play_queue也调用该helper。helper在playWhenReady=false时直接返回true，否则等playWhenReady且READY或BUFFERING。因此completed不严格证明isPlaying、声音已输出或S路由正确；success字段、函数名都不能提升为发声确认。[U01:L43、48；U08:L64–78、106–123；U10:L5903–5914、6450–6477、6519–6529]

**playing与error。** 上游NetaMusicControl日志的playing由服务当前生效ExoPlayer的isPlaying产生，并核对MediaItem中请求标记；它不是ResultReceiver新增status。回执status仍只有accepted/completed/error。源码只对带合法request_id的点歌低频记录相关phase；缺日志不证明未播放，不得因此重发。错误须区分发送、解包、受理、解析/业务、controller或后续播放阶段，S映射受控原因，不透传error.message。[U07:L161–220；U09:L295–308、382、426–441]

**取消与预算。** 新点歌会取消前一个broadcastPlayJob，服务销毁也取消。VM.awaitController默认5秒、awaitPlaybackStart默认8秒，这是上游内部事实，不是S冻结预算；settingsReady.first/restoreJob.await和搜索解析链并未由此得到总超时证明。S应单独规定发出/两阶段等待/取消/进程死亡与迟到回执规则，超时只记未取得确认，不自动补播。[U09:L418–441、504–508；U10:L5653–5657、6450–6477、7859、7899；设计建议]

**另一处文档差异。** README说play不打断当前歌曲；当前playRequestNext在已有队列时会插到当前曲后并立即seek/play，已有同曲也可能直接play。以当前执行源码视为有播放副作用的显式用户动作，绝不发play探测连通性；play_queue替换队列建议后续独立开放。[U01:L40；U10:L6684–6724、6734–6747]

建议请求模型：idle→dispatched→accepted/pending→completed或error，另由合法controller观察同源/同曲的播放事实。源端playing日志可得时另记对应观测，不补写五阶段齐全。每个回执核对selection_epoch/connection_epoch/request_id；重复、过期、取消后回执记reply_reject。通用媒体动作使用下一节的“标准命令+状态观察”模型，不复用私有点歌accepted/completed语义。[U07–U10；设计建议]

### 11.4 暂停、上下曲、seek：通用媒体控制；恢复单列

用户明确这些功能不因私有广播没有命令而放弃。优先规划Android MediaSession/MediaController.TransportControls或Media3 Player/Session标准路径；只有目标会话公开相应PlaybackState actions/Media3 commands时才展示并发送。不支持则禁用/unsupported，权限或会话不可见则禁用/pending或failed并记录具体原因；绝不伪造CONTROL私有命令，不把发送等同生效。[最新用户决定；A04–A06；U08:L43–46；U09:L529–550]

1. **连接。** 用户选择io.neta.music后，Media3路线可用明确PlaybackService组件的SessionToken与异步MediaController。官方文档解释组件token、Player控制/监听与释放future。新S原包不能假定已有相同客户端库：未来实施须决定最小依赖版本/API/DEX与宿主接缝，本研究不引库或构建。如已有合法平台session/token，也可走平台MediaController；不借隐藏API、伪造客户端身份或无授权全局会话扫描绕过依赖/权限，不把MediaSessionService当legacy browser。[U06、U09；A01、A06；L09]
2. **能力与动作。** 平台TransportControls对应play/pause/skipToPrevious/skipToNext/seekTo，先核PlaybackState actions；Media3用Player对应动作，先核实时available commands。区分next/previous与next/previous media item，队列边界/循环行为由源标准合同决定，不在S硬编码。seek需当前项可seek及有效duration/position、拖动代次。方案保留这些通用能力；首批具体开放哪项由主线范围冻结，不因本文默认强行同时引入全部复杂交互。[A04:L800、825、848、871；A05:L64–120、433；U09:L538–545；设计建议]
3. **标准操作确认。** control_request→control_dispatched→control_state_observed或timeout/cancelled。平台TransportControls方法返回void，不能表示业务确认；Media3本地状态也不能代替源端实际效果。pause核有效会话后续状态；上下曲核曲目代次/身份变化和边界无变化原因；seek核实际位置观察，容差数值待冻结。未响应不自动重发，旧controller/旧卡片回调必须拒绝。此模型没有私有广播两阶段回执，不伪造accepted/completed。[A04；L09–L11；U07:L171–177；设计建议]
4. **被动恢复。** S先恢复目录/选择意图，再重新证明当前源、身份与唯一会话，仅重观察；卡片重建不等于恢复播放。源端onPlaybackResumption的isForPlayback=false和true语义不同，true会解析资源并可能试后续曲目；这是源端队列恢复，不是S可无条件调用的无副作用快照。诊断不调用play/prepare/MEDIA_BUTTON或主动恢复；真实用户按继续播放才进入单列主动流程。[U09:L579–591；U10:L5827–5868；L14–L17]
5. **OEM交接。** S MediaManager的OEM源类别/播放回调与外部controller分属两域；Holder生命周期提供卡片接缝，MediaInfoView只负责UI。外部命令前核当前选源与卡片租约；切回OEM取消外部控制/监听/等待计划。上游onPlayerCommandRequest取消自身carMedia恢复，不证明新S OEM/焦点交接已兼容。[S03–S08；U09:L553–576；D03:L11–17]

当前可据此继续规格，无需等待设备版本。后续验证项目是可见性/实际权限、exported连接与拒绝、库/协议兼容、动态commands/actions、真实play/pause/prev/next/seek回调、多token与应用更新、卡片/进程重建、OEM切回和三显示区域。单条控制路线失败不牵连发现/添加；额外权限不因“通用”二字自动获得授权。[A01、A06；S01；设计建议]

### 11.5 MediaSession歌词：合同已知，用户可见切片仍后置

最新源码通过session extras输出v1，区别于收藏/循环的metadata Long字段；不能混容器。[U11:L15–27、74–87；D01:L240–276]

| key | 类型/值 | 消费边界 |
| --- | --- | --- |
| io.neta.music.lyrics.VERSION | Long=1 | 先查存在与实际类型，缺省0不能充当协议版本。 |
| io.neta.music.lyrics.MEDIA_ID | String，当前MediaItem.mediaId/Song.key | 同一有效session对metadata mediaId；诊断只记匹配/缺失，不打印原ID。 |
| io.neta.music.lyrics.STATE | String：loading/ready/unavailable | 未知值拒绝；clear是S消费端清理事件，不是上游新state。 |
| io.neta.music.lyrics.ARTIST | String，可选真实歌手 | 标准artist可能被通知歌词改写，不能因此逐行认作换曲，也不进入诊断文本。 |
| android.media.metadata.LYRIC | String，ready时整篇带时间LRC | 先校验身份/类型；不是当前行，不直接塞进S原包List或setLyric。 |

VM提供带所属mediaId快照，服务只在必要变化setSessionExtras。publication无当前id时unavailable、快照id不符时loading；正文无有效时间轴/超限unavailable，重建extras移除旧LYRIC/ARTIST再写入。上游上限128×1024 UTF-16代码单元、README建议loading最多2秒只是上游事实/建议，不是S解析/等待/日志预算已冻结；S应独立限额，不为诊断读取或打印完整词。[U10:L400–410；U09:L385–394；U11:L29–46、66–87；U01:L66]

协议没有revision/seq/发布时间/播放代次；metadata与extras两次getter不提供原子快照。L的双读围栏、身份/代次与失效清理可作语义参考，不能复制实现或声称严格杜绝同mediaId重放串词；实际extras通知、类型、一致性、换源/断连清词待后续动态验证。[U11；D02:L11–20；L12]

因此可独立排后续 **C-probe**：仅在已经合法接通的选中会话上，记录词协议头/类型、loading/ready/unavailable、mediaId相符布尔、正文有无/长度级别、clear原因；不显示新歌词、不搜网、不为探测新建controller或增权限。当前没有已证可低风险直接进首批的Neta用户可见歌词切片；整篇LRC仍需解析/当前行选择、播放时间、暂停/seek/重放、旧回调退休和三模式UI合同。后续C-native-min单独立项，在线补词、逐字、多源搜索继续后置。[U09、U11；S05、S08；第4.2节；设计建议]

### 11.6 统一诊断契约落实到此候选

每条实际日志包含 **tag/module/feature/event/result/reason/session/seq**；module至少有sr_naming、music_source、playback、session_restore、lyrics。screen_mode/card_mode只是场景字段，不能替代SR的observed/effective branch。固定tag要求已定，**字面值未冻结**；MWDiag只是本报告草案，主线示例也不能冒称用户选定。上游已有NetaMusicControl是源端tag，与S统一tag和已采集能力不是一回事。[第8节；P02；U07:L206–220；本次任务]

下表全部为待接线事件设计；没有新增采集实现。ok/observed仅指该事件可证的后置条件，feature/event/reason最终由主线schema接收。[设计建议]

| module / feature | 接线后强制事件 | 实际观测与成功边界 | failed/pending/unsupported原因码边界 |
| --- | --- | --- | --- |
| music_source / discovery、membership、selection、persistence | discovery_start/finish、candidate_count/policy_result、availability_failure、source_add/remove/select、persist_enqueue/readback、selection_restore | 真扫描/策略白名单评估、用户操作、保存调用/读回；发现包只确认候选，不填播放/歌词成功 | PACKAGE_NOT_VISIBLE、PACKAGE_DISABLED、PACKAGE_REMOVED、SIGNER_MISMATCH、PERSIST_READBACK_MISMATCH；无候选为NO_CANDIDATE/partial，非unsupported；未知保持unknown。 |
| playback / neta_external_control | control_request/dispatched、control_received/accepted/completed/playing/error、reply_reject、control_timeout/cancel | S只能先记真实发送；accepted/completed/error来自匹配ResultReceiver或结果广播。received/playing仅在真正合法取得源端记录并标observation_source后可记，不能从dispatched/completed推导 | BAD_PARCEL、REPLY_CONTRACT_MISMATCH、REQUEST_STALE、SOURCE_ERROR、SEND_FAILED、REPLY_TIMEOUT、CANCELLED；明确不在协议才unsupported+COMMAND_NOT_SUPPORTED。 |
| playback / transport、capability、handoff | route_connect_start/result、supported_actions、capability_change、control_request/dispatched/observed_or_timeout、session_handoff、listener_close | 真实单源controller及实时actions/commands；有效状态/曲目/位置回调；派发只写dispatched，不同时写confirmed；观察/超时分别带result/reason | CONNECTION_REJECTED、PERMISSION_DENIED、SESSION_NOT_YET_AVAILABLE、TOKEN_DESTROYED、STALE_CALLBACK、OBSERVATION_TIMEOUT；明确缺动作才unsupported+ACTION_NOT_ADVERTISED，未实现记skipped+FEATURE_NOT_IMPLEMENTED。 |
| session_restore / intent、session_rebind、card_rebind | intent_restore_start/result、session_recheck、restore_pending/ready/failure/cancel、callback_reject、listener_register/close、handoff_result | 选择意图读回、同源重新证明、同token重观察、新卡有效展示分别报告；不能统称播放恢复 | INTENT_ONLY、SESSION_NOT_YET_AVAILABLE、IDENTITY_CHANGED、MULTIPLE_TOKENS、REGISTER_RECHECK_FAILED、LEASE_EXPIRED、RESTORE_TIMEOUT（若实施设置）、RESTORE_CANCELLED；已证无被动路线才unsupported+PASSIVE_ROUTE_UNSUPPORTED。 |
| lyrics / native_document、probe、clear | lyrics_probe、lyrics_loading/ready/unavailable、lyrics_reject、lyrics_clear；未来显示另记lyrics_render/result | 合法extras真实到达/被动首读后；ready只证明相应文档阶段，非UI正确；clear是消费端退休旧状态 | PROTOCOL_ABSENT、BAD_FIELD_TYPE、MEDIA_ID_MISMATCH、DOCUMENT_TOO_LARGE、SESSION_CHANGED、INPUT_EMPTY；未知版/状态为PROTOCOL_VERSION_UNSUPPORTED/STATE_UNSUPPORTED；loading仍pending，非不支持歌词。 |
| 触发模块 / layout | screen_mode_change、card_mode_change、card_attach/detach、layout_input_observed | 真实模式/卡片事件及合法bounds/insets，三区域逐项回归，不能以分辨率推断交互区 | MODE_UNKNOWN、CARD_REPLACED、BOUNDS_UNAVAILABLE；不能取代sr_naming状态。 |

received仅源入口收到，accepted仅转交，completed仅业务阶段返回，playing源端实际player起播日志，error要带stage。**S未读到源端日志时不能补齐received/playing**；标准控制另记control_state_observed，不冒认上游phase。不得为了五阶段齐全新增READ_LOGS、通知监听或媒体控制权限/读其他app私有日志；只预留module/event名称不算已采集。首批原包可实际观测的OEM连接/当前源/播放回调/卡片生命周期及合法歌词输入有无/类型/长度，仍按8.5限定；没有外部controller的事实是unknown。[U07–U10；第8.5节]

脱敏/预算：请求id由本进程生成无内容关联值并限制生命周期/长度；session/seq不含VIN/账号/设备凭据。禁止标题、歌手、keyword、song_json、歌词、原mediaId、token、完整Intent/Bundle、URL/鉴权信息、原始异常进诊断；上游有界title/artist/message不照搬。包名只限已选候选或明确策略公开字段；只记类型/存在/计数/分桶长度/相符布尔与受控原因。[U07:L193–220；第8.4节；设计建议]

每链须有有界记录长度/队列、每事件及每源限频、重复聚合、溢出丢弃与非递归drop_summary计数；position/词回调不逐帧记录。实施前冻结窗口/容量/优先级、饱和/重置/丢弃原因、seq缺口规则，研究不虚构具体数值已冻结或达标。只做logcat诊断，未实现文件落盘/导出/分享/送达回执；应用计数不覆盖系统logcat丢失。[第8.4节；本次要求；设计建议]

### 11.7 分阶段收敛与后续动态风险

| 阶段 | 当前继续的规划 | 后续验证风险；不作为当前版本确认阻塞 |
| --- | --- | --- |
| 首批D0 | 稳定封套、五模块、原包现有合法回调最小观测；实际未接线模块明确implemented=false/unknown | tag字面值/预算待主线冻结；不为采样自动播放、建额外controller或增权限。 |
| A：发现/添加 | 最新io.neta.music优先具体候选；添加/移除/选择保存与能力分列 | S实际存在/启用/当前用户、可见性、安装身份/签名与更新；未安装显示unavailable，不再请求先确认版本。 |
| B-min：通用控制 | 标准MediaSession或Media3，play/pause/previous/next/seek按实时动作能力开放，单源/租约/回调隔离 | 安装版本、merged Manifest、权限、依赖/服务接受、实际actions/commands、源端效果、焦点/OEM交还；只在真实用户控制时验证。 |
| B-min：独立外部点歌 | 最新CONTROL+平台ResultReceiver两阶段，request/epoch/去重/取消/总预算 | 跨用户/后台广播、Parcel回传、源设置/账号/网络、completed与playing差异；不发play探针。查询收藏也可能等待controller/队列恢复，不当作绝对无副作用探针。[U08:L77–78；U10:L6440–6443] |
| 后续恢复 | 选择意图、被动session重绑定、用户主动继续播放分开 | 进程死/多token/更新/权限撤销；源端true恢复有解析/续播语义，不能充当被动快照。 |
| 后续C-probe/C-native | 原生协议已知，先头/状态/长度与清理；显示另立规格 | extras类型/回调、mediaId/无revision、LRC当前行/时间、暂停/seek/切源、三模式；在线补词/逐字/搜多源/循环收藏不默认首批。 |

三区域依用户事实：半屏1568×1200、保留dock/状态栏1600×2034、满屏1600×2560；分别验证源列表/增删/选中、控制触点/禁用态、模式切换和卡片重建旧回调隔离，歌词另验清理/溢出/暂停seek。仅实际bounds/insets影响交互时局部适配，不照搬L布局或把给定尺寸写成已测通过。[本次设备事实；第7节；S05、S08]

当前没有等待设备版本的研究阻塞；未决的是实施依赖与后续动态风险。主线可直接收敛最新协议规格与诊断，设备验证仍需对应任务授权。此会话只写研究，不实施产品代码/构建/ADB/安装/车测。[本次任务与最新决策]

### 11.8 上游固定证据索引与复验

仓库为用户提供的 [neta-is-ok/neta-car-music](https://github.com/neta-is-ok/neta-car-music)。以下链接固定完整commit，bytes/SHA为2026-12-07 HTTPS响应原始字节；非Git blob SHA1/非APK摘要，未保存源码到工作区。

| ID | 固定提交文件与锚点 | bytes | SHA-256 |
| --- | --- | ---: | --- |
| U01 | [README.md](https://github.com/neta-is-ok/neta-car-music/blob/7cd0d4c0bfbbaf28c9d143a89d622dfde83bc1d5/README.md)；L5–9身份；L36–66控制/词；L126–134许可 | 12472 | `2AD800CC32A98CBED50E16683D43828419E8E1C4484A3F94B2E284FEE51B7A31` |
| U02 | [AGENTS.md](https://github.com/neta-is-ok/neta-car-music/blob/7cd0d4c0bfbbaf28c9d143a89d622dfde83bc1d5/AGENTS.md)；L5–21范围/入口/版本权威 | 6453 | `749983813DF008218D4CA80F7ED0613649AD7E17DDA88368C03D3DFE8423961E` |
| U03 | [version.properties](https://github.com/neta-is-ok/neta-car-music/blob/7cd0d4c0bfbbaf28c9d143a89d622dfde83bc1d5/version.properties)；L1–2版本 | 34 | `3EA131A37E6E441382F8A399893C7A9F3B1857F18C8C3FD4A61DFEA20CADE206` |
| U04 | [app/build.gradle.kts](https://github.com/neta-is-ok/neta-car-music/blob/7cd0d4c0bfbbaf28c9d143a89d622dfde83bc1d5/app/build.gradle.kts)；L27–30、40–58版本/SDK/包 | 8891 | `3EB3AF5F1BA7185A02296DCA28ADE07BF2AFBB6F3DDC1553BB0BB28EA5FF58BD` |
| U05 | [gradle/libs.versions.toml](https://github.com/neta-is-ok/neta-car-music/blob/7cd0d4c0bfbbaf28c9d143a89d622dfde83bc1d5/gradle/libs.versions.toml)；L5–8 compile/target/min | 6871 | `A68C43AA57246EB154E662E70AB2264D203723FE3A4C632BFB6DF2C322826BF8` |
| U06 | [app/src/main/AndroidManifest.xml](https://github.com/neta-is-ok/neta-car-music/blob/7cd0d4c0bfbbaf28c9d143a89d622dfde83bc1d5/app/src/main/AndroidManifest.xml)；L95–124 activity/service；L160–166 receiver；全文件permission属性 | 13180 | `F86008832FBA744B7F527B12ED798AFF912CF08DB1CADA2EA75402EAAF3B78D9` |
| U07 | [app/src/main/java/io/neta/music/playback/PlaybackBroadcastReceiver.kt](https://github.com/neta-is-ok/neta-car-music/blob/7cd0d4c0bfbbaf28c9d143a89d622dfde83bc1d5/app/src/main/java/io/neta/music/playback/PlaybackBroadcastReceiver.kt)；L21–50合同；L51–159接收/回传；L161–220日志 | 12038 | `228776A234B73C68E117503917B43926356B17EBA29EDBC24F8328B5051409DF` |
| U08 | [app/src/main/java/io/neta/music/playback/PlaybackControl.kt](https://github.com/neta-is-ok/neta-car-music/blob/7cd0d4c0bfbbaf28c9d143a89d622dfde83bc1d5/app/src/main/java/io/neta/music/playback/PlaybackControl.kt)；L29–38结果；L40–127命令/状态 | 5478 | `C93C920D517DDEECC16C15A70BF33583D75CCB94D98A5F2C2773ECD7E86DF79B` |
| U09 | [app/src/main/java/io/neta/music/playback/PlaybackService.kt](https://github.com/neta-is-ok/neta-car-music/blob/7cd0d4c0bfbbaf28c9d143a89d622dfde83bc1d5/app/src/main/java/io/neta/music/playback/PlaybackService.kt)；L244–248词；L295–308起播日志；L385–444发布/异步；L527–591控制/恢复 | 34825 | `DC51385A65685B8D3DE31203306952BCEC9F88F13A01DC62B83052CA0EEFFFCC` |
| U10 | [app/src/main/java/io/neta/music/ui/MusicViewModel.kt](https://github.com/neta-is-ok/neta-car-music/blob/7cd0d4c0bfbbaf28c9d143a89d622dfde83bc1d5/app/src/main/java/io/neta/music/ui/MusicViewModel.kt)；L400–410词；L5653–5657连接；L5827–5868恢复；L5903–5914等待；L6450–6529点歌；L6684–6747插播；L7859/7899超时 | 400795 | `7DD161C4BBC8104D5D67D53CB821EEF5222A82E8ADCA39476076ED5045536B37` |
| U11 | [app/src/main/java/io/neta/music/playback/SessionLyrics.kt](https://github.com/neta-is-ok/neta-car-music/blob/7cd0d4c0bfbbaf28c9d143a89d622dfde83bc1d5/app/src/main/java/io/neta/music/playback/SessionLyrics.kt)；L15–32协议；L34–87发布/类型 | 4245 | `D1A3EE83A9A848DA60BB31DC79A3B2934760221B939F3E833CB04129CCC46EDB` |
| U12 | [LICENSE](https://github.com/neta-is-ok/neta-car-music/blob/7cd0d4c0bfbbaf28c9d143a89d622dfde83bc1d5/LICENSE)；L1–2 AGPL v3；L540起远程网络条款 | 34522 | `20B067F86DE375AAE6DB0F283AB2E65DE24D537733B89BD58432C101259D84CF` |
| U13 | [NOTICE.md](https://github.com/neta-is-ok/neta-car-music/blob/7cd0d4c0bfbbaf28c9d143a89d622dfde83bc1d5/NOTICE.md)；L3–14派生/归属/新增修改代码AGPL | 1343 | `F4D39146582844DC3AF3ACC7DEEC5ECDE678E42B5D86D105F006E26D6C37043F` |
| U14 | [THIRD_PARTY_NOTICES.md](https://github.com/neta-is-ok/neta-car-music/blob/7cd0d4c0bfbbaf28c9d143a89d622dfde83bc1d5/THIRD_PARTY_NOTICES.md)；L3–17上游/music-lib；其他组件逐项来源许可 | 40189 | `9E15A39FF21C0A048694CA3777B75327D033730CEEC880499A3307E334E3F078` |

补充Android官方语义（2026-12-07内存读取HTTP200、wrapper exit0）：

- **A04：** [AOSP android-11.0.0_r1 MediaController.java](https://android.googlesource.com/platform/frameworks/base/+/refs/tags/android-11.0.0_r1/media/java/android/media/session/MediaController.java#800)，pause L800、seekTo L825、skipToNext L848、skipToPrevious L871；44384 bytes，SHA-256 498567290303182323A64FDF6519FEBA6D856C4BD627A38AC39306DBB6BD9EE0（Base64解码源码）。标准API证据，不证明S权限。
- **A05：** [AOSP android-11.0.0_r1 PlaybackState.java](https://android.googlesource.com/platform/frameworks/base/+/refs/tags/android-11.0.0_r1/media/java/android/media/session/PlaybackState.java#64)，actions L64–120、getActions L433；32743 bytes，SHA-256 54FB07B1D29B080976AE3107748C9A607C70459473F8A8D04481D42D8F7F4BE9（Base64解码源码）。
- **A06：** [Android官方 Connect to a media app](https://developer.android.com/media/media3/session/connect-to-media-app)，Create a MediaController、Control playback、Release the controller等小节；HTML 369988 bytes，SHA-256 A6707D9B2C6CB23504A9B940EF2329944C3638F8AC582A7874493AE5C4751878。这是时点网页摘要，未来可能更新，不是固定发布源码。解释组件SessionToken、异步controller、Player控制/监听/释放及包可见性；S已有QUERY_ALL_PACKAGES声明，实际可见性/授权仍待验，不为套示例新增广泛权限。[S01]

复验上游：固定raw URL根为 https://raw.githubusercontent.com/neta-is-ok/neta-car-music/7cd0d4c0bfbbaf28c9d143a89d622dfde83bc1d5/ ，加表内相对路径，HTTPS响应字节仅在内存SHA-256/长度核对并严格UTF-8解码。GET /repos/neta-is-ok/neta-car-music/commits/main仅记录本轮最新HEAD；未来变化应新立证据批次，不能静默替换本pin。未clone、未下载release或保存源码。最终报告独立读回/证据核验与主线实际送达结果保留于本研究聊天工具回执，不在报告内嵌自身hash。[本轮工具记录]
