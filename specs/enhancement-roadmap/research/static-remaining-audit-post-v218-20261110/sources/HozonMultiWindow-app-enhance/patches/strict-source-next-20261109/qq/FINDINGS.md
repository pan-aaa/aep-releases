# QQ 正常授权与实际选源合同：下一接缝静态研究

2026-11-09，Asia/Shanghai。结论：**固定输入尚不足以实现现有 `QqServiceBinding.SelectionGuard.isCurrent(userId,generation,token)` 的真实来源合同。** V215 能证明本地卡片选择的 key/音源整数及失效代次；不能据此生成 OEM source5 对应的用户和 MediaSession.Token。正常 QQ 授权也不能由 exported、签名匹配、descriptor 或选源代次推得。未写应用实现，未把 raw binding 升为严格供词授权。依据：下文 S1–S7 与 Q1–Q8；raw binding 的未接边界 R1。

## 范围与锚点约定

`ROOT = E:/muwindown/HozonMultiWindow-app-enhance/patches/strict-source-next-20261109`。以下路径均相对 ROOT；`@N` 是方法内十进制 DEX code-unit offset，来源为 `qq/method-evidence/instructions.tsv`，不是源码行号。smali 行号来自本次新解出的基础 DEX；Java 行号来自固定 V215 源码。只陈述所见基础分支；带 SwordProxy 的方法保留运行替换分支，不能离线认定设备一定执行基础分支（例如 QAPI:500–575、AUTH:383–454）。

| 简称 | 精确路径 |
| --- | --- |
| QAPI | `qq-scan-next-01/classes3/smali/com/tencent/qqmusiccar/third/api/QQMusicApiImpl.smali` |
| SERVICE | `qq-scan-next-01/classes3/smali/com/tencent/qqmusiccar/third/api/QQMusicApiService.smali` |
| AUTH | `qq-scan-next-01/classes3/smali/com/tencent/qqmusiccar/openid/OpenIDAuthController.smali` |
| CHECK | `qq-scan-next-01/classes3/smali/com/tencent/qqmusiccar/openid/OpenIDAuthController$checkConnectAuth$1.smali` |
| VERIFY | `qq-scan-next-01/classes3/smali/com/tencent/qqmusiccar/third/api/QQMusicApiImpl$checkSilentPermission$retRun$1.smali` |
| CACHE | `qq-scan-next-01/classes3/smali/com/tencent/qqmusic/third/api/component/openid/OpenIDPermissionCache.smali` |
| PREF | `qq-scan-next-01/classes3/smali/com/tencent/qqmusic/third/api/component/openid/OpenidPreference.smali` |
| V | `input/prior/input/v215/feature-generation/src/com/hozonauto/netahome/dockcard/media/sources/` |
| R | 额外只读来源 `E:/muwindown/HozonMultiWindow-app-enhance/patches/strict-source-continuation-20261109/java/com/hozonauto/netahome/dockcard/media/QqServiceBinding.java`，SHA256 `516d3fbaf2a56fd34c96b095f8e364af4909637cef761ee15c1d5cbce76ea53b`，已登记 `qq/SUPPLEMENTARY.json` |

未定位到另份宿主 `SOURCE contracts` 原文；本研究仅以已固定 V215 Java，以及 `input/prior/INTEGRATION.md:5–17` 和 `input/prior/input/documents/specs/enhancement-roadmap/parallel-20261107/lyrics/qq-native-adapter/INTEGRATION.md:17–21` 的已列边界为依据。没有继续读取生产代码，也不声称补齐未知宿主补丁或车端选择映射。

## 正常授权：已证实的基础链与明确更正

| 编号 | 发现 | 一手锚点与意义 |
| --- | --- | --- |
| Q1 | `onBind` 基础分支仅返回已有 QQMusicApiImpl；没有在此计算宿主权限。 | SERVICE:370，`onBind(Landroid/content/Intent;)Landroid/os/IBinder;`，@34 读 `e` 后返回（instructions.tsv:1374）。组件 enabled/exported/action 见 `input/prior/input/apks/qq/manifest.txt:383–389`；QQ signer 摘录仅使用该目录 `signature.txt:1–4`。这些都是连接端身份事实。 |
| Q2 | 正常权限检查输入来自真实 Binder calling UID 的全部 package 数组；不存在让本地选源 guard 自选另一个 package 代替调用身份的步骤。 | QAPI:500，`j()Z`：@34 `Binder.getCallingUid`（行575），@46 `getPackagesForUid`（行599），@93 `CACHE.b`（行691）写 g；@99 `AUTH.h`（行703）写 f；@209 读 f（行920）并返回。`instructions.tsv:802,808,830,833,886`。g 与 f 是独立结果，不能把活动时间缓存布尔值 g 当接口授权 f。 |
| Q3 | h 遍历调用 UID 的包，逐个经默认参数桥 i 调 g，任一成功即返回；g 构造 checkConnectAuth 协程。 | AUTH:383，`h([Ljava/lang/String;)Z` @47 调 `i`，基础循环直到首个 true；AUTH:522，`i(Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Z` @5 调 g；AUTH:237，`g(Ljava/lang/String;Ljava/lang/String;)Z` @49 创建 CHECK、@52 运行协程。共享 UID 的包集合不能被简化为随意挑一个已知包。 |
| Q4 | CHECK 基础分支从 QQ 自己的缓存取 PermissionUnit，再依据缓存字段和策略产生布尔值；静态代码没有提供“当前桌面已授权”事实。 | CHECK:280，`invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;` @57 `CACHE.f`，@64/84/92 读取 PermissionUnit 的 appId/package/auth time getter，@98 调 AUTH.e，后续按返回值与缓存有效性合并；`instructions.tsv:309,313,324,329,333`。AUTH:549 的 `j(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Long;)Ljava/lang/Boolean;` @41 取策略 Map，@119/165 取类型、@199/221 取周期、@215 取标记；CACHE:1666 的 f 从 `authtime` @53、`userauthtime` @65 等构造 Unit。不同策略允许不同结果，不能只凭代码存在或时间字段存在判断授权。 |
| Q5 | **更正旧叙述：`OpenIDAuthController.r([String])V` 本身只打印缓存权限条目，不发起授权。** j 在 f=false 且 ActiveAppManager.d=false 时调用它，不改变 j 最终返回 f 的逻辑。 | AUTH:2331，`r([Ljava/lang/String;)V` @54 取 CACHE.f（行2453），@63 字符串 `[printPackagePermissionUnite] unit `（行2470），@85 `MLog.i`，随后继续遍历/返回；全方法见 `instructions.tsv:702–746`。QAPI:800–828 是调用条件，920–924 返回 f。旧 qq-native-adapter `FINDINGS.md:16` 的“可能触发 r”在基础分支中只是诊断打印；该目录 `INTEGRATION.md:37` 的“因为 j() 可能触发授权”不能由这条基础 j→r 链支持，应以本轮证据更正。旧封存不改。SwordProxy 运行替换仍未观察。 |
| Q6 | `hi` 不是无副作用的授权探测：dispatch 在常规权限检查前调用 p；p 读取 sdkVersionCode，并以调用 UID 的 package 数组调用缓存 l。没有在 p 中取得正常授权成功凭据。 | QAPI:1438 的 `m(Ljava/lang/String;Landroid/os/Bundle;Lcom/tencent/qqmusic/third/api/contract/IQQMusicApiCallback;)Landroid/os/Bundle;` @77 比较 `hi`、@85 调 p；QAPI:2703，`p(Landroid/os/Bundle;)V` @27 `sdkVersionCode`、@43 callingUid、@55 packages、@82 CACHE.l。对应 `instructions.tsv:1006,1010,1204,1213,1219,1232`。本轮没有发送 hi。 |
| Q7 | `verify` 是独立业务分支，要求非空 appId/packageName/encryptString；其后可能调用 OpenIDManager 的校验入口，不能把它当本轮允许的只读检查。 | QAPI m @182 比较 `verify`、@190 调 l；QAPI:1113，`l(Landroid/os/Bundle;Lcom/tencent/qqmusic/third/api/contract/IQQMusicApiCallback;)I` @63/69/75 读取三个字段，先检查 QQ 隐私状态，再构造 VERIFY；VERIFY:243，`b()Lkotlin/Unit;` @32 调 AUTH.g，条件允许才 @55 调 `OpenIDManager.r(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/tencent/qqmusiccar/openid/OpenIDManager$ValidAppCallback;)V`（行361）。`instructions.tsv:923,926,929,1067,1071,764,775`。这里证明入口及依赖，不证明宿主拥有合法参数或校验结果，也不推断 manager 内部/网络结果。 |
| Q8 | 普通 dispatch 仍在 j 失败时给 code=5；QQ 内部授权缓存/策略是运行数据，不能从 APK 常量直接给宿主填“authorized”。 | QAPI m @203 调 j，@209 `No permission!`、后接常量5，行1888–1904；CACHE:1518 e 读取 `appid`（@55）；CACHE:1666 f 读取授权时间；PREF:101 `<init>(Landroid/content/Context;Ljava/lang/String;)V` @16 使用 QQ Context 的 MODE_PRIVATE SharedPreferences。AUTH:1501 `n(Ljava/lang/String;)V` @32 解析 `authInfos`，@136 替换策略 Map。`instructions.tsv:1079,1082,214,248,254,277,610,661`。只解析了这些读取/更新代码，没有读取真实私有缓存、账号、凭据或授权日志。 |

另一个同名 `QQMusicApiImpl.r(Landroid/os/Bundle;)V` 也不能与 AUTH.r 混用：它读取 `adTag`、限频并建立 LaunchStatistic（QAPI:3220，完整方法已列入 SELECTIONS）；本轮没有把它描述成授权入口。服务 onCreate 本身还会初始化 MainService/调用 AUTH.p（SERVICE:456，`onCreate()V`），所以“仅绑定”也不能被无依据地描述为完全没有播放器生命周期影响；本轮未绑定。

## V215 实际 source5 与选源生命周期

| 编号 | 已有合同 | 精确 Java 锚点与边界 |
| --- | --- | --- |
| S1 | source5 是 `oem:qq`，不是包名映射。 | `V/SourceCatalog.java:27` 注册 OEM 5；`oem(List,int,String,String)` 在59–60把 package/service/signer 留空，oemId=uiId；`Entry.external()` 在18只看 oemId==0。该条目没有 user/token/QQ component 信息。 |
| S2 | 同一 QQ 安装还可发现为独立 app entry；两条路不自动合并。 | `V/SourceDiscovery.java:75–84` 添加已知 QQ 包并独立列 OEM entries；`inspect(Context,String,List,String)` 在93–109检查当前 Context 的包/可访问 browser；`Found.register()` 在32调用 `SourceCatalog.register`；`V/SourceCatalog.java:39–60` 生成 `app:com.tencent.qqmusiccar`、负整数 external handle，并通过非空 package 精确查找。不能拿 app route 的 controller 默认授予 OEM source5。 |
| S3 | 目录成员、顺序和恢复选择是本地 UI 合同。 | `V/SourceDirectory.java:102–136 merge(Object)` 从实际 iconList/native members/已加入 app 构造 keys，把保存 selected key 放前，调用 `SourceRuntime.directoryChanged`；`persist(Object,int)` 在144–149只保存 selected key；`restoredId(Object,int)` 在161–167优先保存项、合法 fallback、再首个目录项。这是目录顺序，完全没有 MediaSession 活动排序或用户/token 绑定字段。 |
| S4 | Stamp 可以证明本地选择新鲜度，并有 detach/替换失效。 | `V/SelectionGuard.java:10–19` 只有 key/uiId/selectionEpoch/connectionEpoch；`select(Entry)` 在27–31递增两代并通知 Invalidator；`reconnect()` 在33–36仅递增连接代；`accepts(Stamp)` 在38比较对象身份。`V/SourceRuntime.java:55–87 bind(Object)` 在新 holder/detach 时 close Browser 并 reconnect；`beforeSelect(int)` 在115–133先关闭旧 Browser，再 select、清卡、失效歌词、持久化并清目标缓存。可以作为未来 guard 的必要本地失效条件，不能填补用户/token 来源。 |
| S5 | OEM source5 不走 BrowserSession。 | `V/SourceRuntime.java:137–152 selectExternal(Object,int,int)` 在144对 OEM 返回false；`reconnect()` 在163–179要求 entry.external，才创建 BrowserSession。`beforeSelect(5)` 在125只走 prepareOem。现有外部 Browser/controller 生命周期不能直接成为 source5 的 token 所有者。 |
| S6 | Browser 首选明确组件；已有授权的系统 session fallback 要求同包唯一 token，明确拒绝多个不同 token。 | `V/BrowserSession.java:73–100 connect()/attach()` 校验 component，取 browser token 建 controller 并核包；`compatible(String)` 在105–133要求已有 MEDIA_CONTENT_CONTROL 后调用 `getActiveSessions(null)`；`unique(List)` 在135–143对同包不同 token 返回null，同一 token 重复条目可接受。55–65的 active-session listener 和145–147/176的复核在 token 改变或歧义时失败。此处不取 first-active、不以 playing 状态排序；等待“唯一系统会话”也不等于证明它驱动 OEM 卡。 |
| S7 | 当前扫描/连接遵循提供 Context 的可见用户与已有权限，没有跨用户选择合同；严格歌词仍显式拒绝。 | `V/SourceRuntime.java:50–53 init(Object)` 保存 helper Context 的 applicationContext；`V/SourceDiscovery.java:38–64 scan(Context)` 使用该 PM/已有系统会话权限，结果只留 package evidence；`V/SourceAvailability.java:26–48 inspect` 读取该 PM 的 app UID，53–88核签名/组件；未在这些类中见 user0/10 UI、per-user token 字段、createContextAsUser 或跨用户授权实现。`V/SelectionGuard.java:61–63 permitsStrictLyrics(Stamp)` 恒 false。不能因为可能存在额外系统权限就宣称本轮已经具备跨用户发现/授权能力。 |

## Raw binding 能否接真实 guard

R1：R:46–48 的接口必须回答具体 `userId + selectionGeneration + selectedToken` 是否仍是实际宿主选择；R:93–115 的 open/构造要求显式 user0/10、正数代次、QQ controller、guard。R:118–137 的 current 要求 guard、controller token、所给 Context 的 host/QQ UID 用户分量、组件和 signer 均成立，R:161–170 用 Context.bindService 连接；但它没有 session 发现器，更没有 source5→用户/token 映射。V215 的 S4 可提供选源/连接失效代次；S1/S5/S7 无法提供该接口其余来源事实。因此不能实现为“uiId==5 且包名相等”、仅比较 Stamp 或挑 active-session 首项就返回 true。

R2：**user0/10 与实际本地进程 UID 必须区分。** R:129 比较的是给定 Context 的 PM 查到的 host.uid/user，R:135 的组件权限检查却显式传 `Process.myPid()/myUid()`；current 没有断言 `host.uid == Process.myUid()`，R:169也没有自身实现合法跨用户身份代理。QQ Q2 则使用 Binder.getCallingUid。故即便将一个能查 user10 包资料的 Context 交给当前进程，也不能由这些检查推出 QQ 会把调用者当 user10 宿主，更不能证明 user10 token 与此卡片相连。这是从所见代码推出的验证缺口，不是本轮对 Android 跨用户运行行为的实测；本轮不扩大候选承诺，也不改 raw binding。

R3：失效动作可明确复用，但必须接在权威选择建立之后。R:88–90 监听 selected Session destroyed，R:208–234 在断连/死亡/close 时撤 callback、unlink/unbind 并 onClosed；V215 S4 的选择替换、detach、目录移除可成为 close 的必要触发。raw Endpoint 在 R:65–69重新检查后交出 Binder，已交出的引用不会由这些 Java 检查自动撤回；旧 `input/prior/INTEGRATION.md:15` 已要求宿主 onClosed 丢弃旧句柄。token 相等/本地代次相等仍只证明所捕获选择没变，不生成 QQ 正常 API 授权，也不生成播放实例、原子位置或严格 provider 许可。

## 最小合法观察计划（仅计划，本轮未执行）

1. 由主线在已有明确设备授权范围内，先只读固定真实桌面进程 UID/PID、进程所在用户、当前卡片 helper Context 对应用户，以及 user0/10 可依法查询的 QQ ApplicationInfo/ServiceInfo UID、enabled/exported/签名和现有跨用户/系统会话权限。只记录非敏感身份结果和权限是否已授予；不可用的用户记录不可访问，不改权限、不假定 Context 等于 IPC 调用身份。这一步闭合 R2 的输入，尚不能授权 QQ（Q2、S7、R1/R2）。
2. 从真实宿主选择拥有者取得一份权威记录：`source5 + 卡片/holder + 选定user + 该user合法获得的具体token + selection/connection代次`，以及切源、用户/token替换、detach、source移除的撤销通知。若现有 OEM 桥根本不公开 user/token 对应，则请获授权桥/主线正式提供；不能以两个 token 的活动顺序、同包、单 token 可见、UI状态相近来推导。优先观测现有选择事件，不发送播放、seek、hi、verify、getCurrentSong 或歌词命令（S1–S7、R1）。
3. 由真实宿主身份的合法接入方/QQ正常授权流程提供“该实际调用身份、该用户、该组件已获此 API 权限”的非敏感证明。静态参数名只能说明 verify 所需材料，不能生成合法 appId/encryptString，更不能复用 MediaServer 的身份、OpenID或缓存。需要正常授权时由合法主体完成既有正常流程；本研究不发 verify/hi 探测、不读 QQ 私有缓存，也不把 raw bind/descriptor 成功当授权结果（Q1–Q8）。
4. 仅在1–3均有证据后评审纯选源 guard：同时匹配原权威记录的 user/token/代次、V215 当前 Stamp 和存活 holder；任何未知/多token歧义/用户不可访问返回false并关闭旧 binding。未来单独验证同包多个 token、两个用户并存、会话替换、detach/重附着和权限撤销，记录接受/拒绝及关闭原因即可。这仍只解决连接选择，严格供词的完整 Song.id/源头 occurrence/原子状态位置合同继续按旧 qq-native-adapter INTEGRATION:17–21保持未接；不得用观察计划代替已完成验收。

## 本轮静态产物与限制

新 `qq-scan-next-01/report.json` 记录原 APK摘要及无应用/native/网络/设备/单元测试执行标记；`qq/SELECTIONS.json` 精确选择7个 smali 文件的23个方法（无 owner 方法签名），`qq/STATIC-EXTRACTION.json` 绑定工具/DEX摘要。`qq/logs/extract-methods.stdout.txt` 确认只解析23 methods、1410 instructions；`qq/method-evidence/{methods,instructions,fields}.tsv` 保留全部所选方法指令/引用偏移。此解析计数只用于复核论断来源，不增加授权、选源或严格歌词完成度。

写入仅在 `qq/` 与 `qq-scan-next-01/`。旧封存及固定输入只读；无网络、ADB、QQ业务命令、私有缓存读取、生产/SO/Git修改、目标App类/JS/native执行、单元测试、APK/AEP或播放器出包；没有图片。未取得设备实际 user/token/权限、现行 QQ 策略或授权结果；未实现未闭合 guard，不宣称正常授权或严格 provider 已可用。
