# 首批规格实施记录（2026-12-08）

权威规格：specs/l-feature-adaptation/spec.md，SHA-256 556BD79AE7114056325B1CA1DB2DC6DAEDC996D661FDB8DD20981221179368FC；实施前读盘匹配。原 APK SHA-256 B082F987A9004EC30DE6F96AF04E8B912612F507540B63FE3EA4D710DA96A02E。分支 main，实施前 HEAD 5d3a80c8a456d63f1257bd93c7bfd1a4213fd92c。本记录代表部分实施，不能替代全规格完成或动态验收。

本文前半保留 c3eda8c 首版实施快照；当前状态以末尾“音乐补充实施与审查闭环”及最终验证回执为准。首版“未接音乐UI/待冻”的记述不是当前代码状态。

## 授权与技能适用

本会话唯一产品写入，主线 01a233ef-7539-72f3-abcc-913539563662/local 监督和最终验证。仅新根原包/reference、新写 Java 与公共固定工具/协议；未读旧猎装实现、L 源码或凭据；未操作新根之外的正式 target、CURRENT、map 或发行树。

已读 implement、test-driven-development、tdd、app-enhance 及其 SOP/smali、systematic-debugging、code-review。APK 专用 SOP“禁止新增/运行单元测试”与通用 TDD 冲突，本次派发明确要求遵守更具体规则。因此没有创建/运行单元测试，没有 RED/GREEN/TDD 成功声明；以真实编译、方法级差异及全树结构审查取证。三处高层接缝的动态行为均未执行。

主线补充授权允许可逆工程日志默认值，不称用户冻结决定。音乐行为、控制预算和产品身份仍待定。没有生成作者、签名、keystore、enhancement 身份，没有签名、AEP、安装、ADB 或车辆操作。

## 实施与识别边界

Diagnostic.java 提供 logcat 八字段封套、五 module 与受控枚举；接口不接受任意文本、异常、Bundle、token 或车辆/媒体正文。SrNaming.java 实现初始 PILOT、独立两槽、各首次0、四档循环、恢复、无效值回退、UNKNOWN 保持。只持久化档位，不持久化分支。同步 commit 回执和读回决定 saved，点击变化本身不冒称落盘成功。失败保留内存选择并报告。UI 刷新最多一个待运行任务，明确状态事件在入队前处理，不被后来的 UNKNOWN 丢掉。

activity_main.xml 仅在 right_fault_frame 内新增 NamingButton，卡片相对 top/end，144×56 dip，边距32 dip；无速度、停车或激活门控。原告警、忽略按钮和导航保留；三种区域、insets/裁剪/遮挡未实测。

DrivingStatusHelper.updateNnpState 只在方法开头加原始状态观察。原生产链为 IntelligenceDrivingManager → DrivingStatusHelper → callBackState(3000, normalized) → AdasView$3 → AdasNnpView → updateStateShow；PILOT 内部事件2000、NNP 3000不是 HAL 属性号。原归一化 raw0/6→0，1→1(standby)，2/3→2(active)，4→3(suspend)，5→4，再调用 nnpPilotState。未知 raw 在原 helper 复用缓存，故观察接原始值而非缓存重播。

当前 raw2/3/4 接受 NNP，raw5 接受 PILOT；raw0/1/6、越界和暂缺为 UNKNOWN，不从停车、缺失、尺寸或独立 PILOT 缓存推断。raw1 的原 standby 方法可显示 PILOT 或 NNP，故保守不判。此为静态显示分支映射；车端有效性、服务重连和断流未验。

AdasNnpView.nnpIconSetImage 仅替换原 setImageDrawable 调用：保留原 PNG 上部状态图形和字幕颜色，底部名称按有效分支当前槽替换；可见性/点击/系统栏派发不改。原 PNG 已定点检视，裁剪比例0.75、字高0.20、基线0.96为工程初始值，视觉未动态验。非 BitmapDrawable 保留原图并记录 unknown，不宣称替换成功。宿主两个方法调用点核查与字节逆向还原见静态审计。

MusicDiscovery.java 只读固定研究目标 io.neta.music 的包、应用/服务启用、明确组件导出及是否声明权限；缺包或不可见为 absent_or_hidden。探测不授身份/连接/控制权。**没有宿主调用，没有管理 UI、添加、移除、持久化、选源或控制**；不是音乐 MVP 完成。固定协议 pin 为7cd0d4c0bfbbaf28c9d143a89d622dfde83bc1d5，Manifest/version内存复核摘要匹配，版本0.0.22/code22，服务为 Media3 MediaSessionService，未当 legacy MediaBrowserService。

## 日志工程默认（正式合同仍待冻结）

TAG=SFeatureDiag；单条768 ASCII bytes；单段1、队列0、无后台刷新/重试。1000 ms窗口：全局32条、每event4条、每受控source12条；每10000 ms最多额外1条 drop_summary，下一实际事件触发，空闲不主动唤醒。连续相同事件在窗口内聚合，抑制/限频/超长/输出失败分别计数，INT_MAX饱和，摘要成功写入后清零，失败保留。超长整条丢弃，无递归摘要或无界分段。

session为进程随机UUID，无设备/账号/车辆内容；seq每次尝试递增（包括丢弃），缺口可由后续事件/摘要解释，LONG_MAX重新建session从1开始。系统logcat丢失不在应用计数覆盖内。全部白名单以Diagnostic枚举为准；branch=-1/0/1，before/after=-1..4，count=0..65535。五module预留不等于五模块已有采样，不能伪造音乐/恢复/歌词成功。

## 编译、失败及恢复

各批次均在新根 .work/implementation-20261208-*，freeze.json 固定工具/输入SHA、完整argv、工作目录、TEMP/TMP/TMPDIR、实际compile.lock。argv原生Python echo逐项回读。各命令probe/stdout/stderr原始日志与native-exits或result、wrapper-exit分开记码。无单元测试。

| 批次 | 真实退出码及边界 |
| --- | --- |
| r1 | prepare=0、javac=0；class-inventory失败，driver/wrapper=1；D8未执行。actual15/planned14，唯一差集MusicDiscovery$1.class为Java8私有构造访问合成桥。保留断言、补确切映射；原证据class-inventory.json/driver.raw.log/native-exits.json/wrapper-exit.json。 |
| r1-recovery | 原输入pin复核、复用javac；D8=0、baksmali CLI=1，driver/wrapper=1；host汇编未执行。javap证明内置Main无public static main；smali-api.raw.log/apktool-api.raw.log/dexbuilder-api.raw.log保留签名。javap总码0不掩盖个别不存在类的诊断。 |
| r1-baksmali | 同一pin JAR的OfflineDex薄API桥；adapter-javac/baksmali-api/driver/wrapper=0，未重跑已成功javac/D8。 |
| r2-java | 图标字幕接线后javac/driver/wrapper=0；Android36桩对必须覆盖的Drawable.getOpacity报告1条废弃警告，未隐藏。 |
| r2-dex | 16个class递归清点全交D8；D8/adapter-javac/baksmali-api/driver/wrapper=0，同源smali及SHA见generated-files.json。 |
| public-pin | 原生/wrapper=0，r1/public-pin.json与public-pin.raw.log；只在内存读取固定公开Manifest/version，不存或复制上游实现。 |

当前入口 scripts/local_feature_build.py：prepare-java/run，冻结成功class后prepare-dex/run，最后prepare-apk/run；每阶段独立配方。OfflineDex.java只进入工具class，不进入产品DEX。早期失败脚本/raw保留现场，当前入口不调用错误CLI。全部已结束批次均释放锁/子进程。

完整 unsigned 编译、包内读回、双轴code-review及commit回执将在后续追加；此处不提前宣称成功。

## 36故事与三接缝覆盖

| 故事 | 静态覆盖与未完成边界 |
| --- | --- |
| 1 | 卡内按钮接线；卡片显示/隐藏动态未验。 |
| 2 | 无速度/停车/激活禁用门控；停车点击未验。 |
| 3 | 进程PILOT，首次0=LCC，有效保存优先；启动未验。 |
| 4 | 两分支各四档循环并更新字幕；动态未验。 |
| 5 | raw2/3/4明确NNP，raw1保守未知；车端有效性未验。 |
| 6 | 独立NNP首次0=NNP；动态未验。 |
| 7 | UNKNOWN不改分支/槽；断流重连未验。 |
| 8 | 仅raw5正向PILOT；不由缺失/停车/尺寸推断。 |
| 9 | 两键独立持久化；设备存储故障未验。 |
| 10 | 切分支取各槽不清零；往返组合未验。 |
| 11 | 重附着恢复展示，进程恢复两槽/默认分支；切页重启未验。 |
| 12 | 无screen_mode分支输入；三种模式未验。 |
| 13 | 卡片相对锚定、保原告警；三布局/insets/遮挡未验。 |
| 14 | 研究目标只读探测已编译；候选身份/管理入口待冻，未接UI。 |
| 15 | visible/absent_or_hidden/denied/failed分离；无真实采样或UI。 |
| 16 | 添加未实施：候选身份、添加/存储语义待冻。 |
| 17 | 移除未实施：当前源副作用待冻。 |
| 18 | 探测与身份/连接分离；member/selected/effective未实现。 |
| 19 | 目录恢复未实施：持久化/选择语义待冻。 |
| 20 | 应用/服务启用事实探测；身份更新和包变化未实现。 |
| 21 | 管理UI未实施；三布局、扫描代次及窗口释放未验。 |
| 22 | 条件暂缓：动作集合、路由/权限/唯一会话未冻。 |
| 23 | seek暂缓：实时能力/曲目/容差/观察预算未冻。 |
| 24 | 无第三方控制入口；完整门控未实现，不称支持。 |
| 25 | 控制/派发/观察/超时未实现；不伪报结果。 |
| 26 | SR旧视图点击核附着/可见；音乐租约/旧回调隔离待选。 |
| 27 | 会话恢复未实现；探测不等于播放恢复。 |
| 28 | 探测不授身份/控制权；重绑定待选/待冻。 |
| 29 | OEM选源链不改；第三方交接/取消/释放待选。 |
| 30 | 歌词后置，未显示/解析/供词。 |
| 31 | 未加歌词缓存；歌词清理/旧词拒绝后续独立实施。 |
| 32 | D0/SR关键链有八字段；音乐未接线不得伪报采样。 |
| 33 | 默认/明确输入/未知/切换/两槽恢复分离；日志画面未配对验。 |
| 34 | 未知/失败/跳过/未支持受控分离；音乐实际门控待实施。 |
| 35 | API白名单/限长/限频/容量有界；工程默认待正式冻，无动态压力或零丢失声明。 |
| 36 | pin、覆盖、失败恢复、阻断分列；非全规格完成。 |

SR卡片接缝已有生产接线；音乐卡片交互接缝尚未接线；共用输出接缝只有SR实际调用。六步SR组合、三种尺寸、音乐权限/唯一session、真实出声、生命周期竞态及所有日志/画面对照均未运行。

## 后续最小决定

音乐需冻结候选/签名身份策略、入口和添加语义，是否纳入移除/选择/持久化；再定自动播放/移除当前源/OEM回退副作用。控制/恢复需选能力并冻合法路由、实时actions/commands、唯一会话、预算和取消/释放。歌词后置。日志默认待正式复核，阶段门槛与动态授权待定。产品安装/升级/版本/签名/增强身份缺失，本次不出可发行包，不触发发码工具接入。

## 音乐补充实施与审查闭环

主线后续明确授权采用可逆工程方案推进真实发现/添加/移除/成员持久化，无须把管理入口与集合幂等继续当作阻断。此补充授权不把 spec 的正式冻结状态改成已获逐项批准。仍未获选的真正选择、启动/播放副作用、标准控制与恢复、歌词和产品身份保持待定。没有修改 spec 或工单的原始字节。

当前共四份产品 Java：Diagnostic、SrNaming、MusicDiscovery、MusicDirectory；最终 Java 输入与完整生成族为34类。音乐入口只在 dock_card_media_play_panel.xml 末尾新增一个有公开双参构造的 MusicDirectory$ManageButton。原 dock_card_item_media.xml 与 _big.xml 均 include 此共同面板；DockCardMediaHolder(View) 原 binding 与全部原厂监听、OEM 数字源、原控制链均未改变。按钮 top/end、112×48dip、沿现有 px_6 边距是可改工程布局，未实测遮挡/触点。

管理窗口的目录读取、发现、证书快照核对与 commit/readback 全部在专用后台执行器：全局一个 worker、最多一个排队任务，空闲30秒退出；32候选、每服务渠道最多处理128项、32成员、目录最多65536 Java字符。达到限制明确报告结果不完整。仅当前用户的合法 queryIntentServices（Media3 MediaSessionService 与平台 MediaBrowserService）加固定研究包/组件的包事实；不枚举全安装表、不新加权限、不跨用户、不增控制器。不把 Media3 服务当 legacy Browser。原 Manifest 字节保留不等于真实授权已证。

成员按包/组件去重，重复添加/移除幂等；保存包、组件、当前签名集合 SHA-256 快照、发现来源及 local_snapshot 状态。快照只证明本地连续性，界面明确“未认证发布者”，不保存签名私钥、不声称匹配公开作者身份、更不授控制权。当前签名集合变化（包括合法轮换）保守标记身份变化，需移除后显式重加；暂不可见、拒绝或失败保留成员意图。坏格式/版本/重复成员/越界目录禁止写入，保留原文；运行失败受控输出，不输出包清单、签名值或异常正文到日志。

添加仅改变目录集合；移除仅撤销此增强的成员意图及该窗口旧操作。当前没有第三方 selected intent、媒体会话或控制租约，所以不存在暗中暂停/回退/自动选择。全代码没有 startActivity、bindService、控制器、TransportControls 或 OEM 选源调用。刷新只做被动事实读取。commit 成功且精确读回才 saved；失败可能已更新 SharedPreferences 内存，界面明确不保证重启保留并提供“重试保存当前目录”，显式重做同一目录提交，不能把刷新或内存呈现当成持久成功。

每次窗口持有独立 Lease/generation；每后台任务有进程内 operation，进入队列与完成分别记录。UI 对话框关闭、父卡隐藏、分离、按钮或根 bounds 变化撤销租约、移除尚排队任务；开始执行的 commit 可返回真实保存回执，但旧结果绝不更新新窗口/意图。Work/Delivery 为静态类，仅持 appContext、值与按钮弱引用；运行中的系统包查询即使暂不返回也不强持 Activity。最终回传重核 lease、dialog、附着与可见；dismiss 同时匹配创建时 lease 和 dialog。原窗口迟到 dismiss 不能清理重开窗口。候选添加前重新核包/组件/签名；成员每次刷新重新核连续性，未静默更新身份。

SR 保存已从 UI/状态锁移出：最多一个 worker、两槽有界合并，不重试失败；逐次请求/入队/回执区分，版本过期另记 superseded，真实失败独立记录。preference_branch 专门表示被读写槽，observed_branch 只取车辆真实观察。card_visible 使用父可见性与窗口回调结合 isShown/attached/window 后去重，未用窗口可见冒充故障卡可见。

诊断工程默认新增 queued、directory_read/member_add/member_remove/directory_write/identity_check/manager_open/manager_close/stale_result，及受控 identity_changed/identity_unknown/worker_busy/capacity_limit/malformed_directory/partial_result/no_candidates/already_member/not_member/no_activity/superseded；完整代码枚举为实际字典。preference_branch、generation、operation 为有界类型扩展；均无原始媒体、车辆或包/签名文本。正式 tag/schema/预算冻结仍未由工程方案代定。只记录真正获选且接线的路径，不伪报播放/恢复/歌词成功。

### 更新后的故事与接缝覆盖

| 故事 | 当前实现与未验边界 |
| --- | --- |
| 1–13 | SR 卡片、默认/明确输入/未知、独立两槽、生命周期、字幕与日志均接线；实际车辆信号/布局/点击/存储故障与六步组合未验。 |
| 14–15 | 真实共同音乐面板管理入口；公开可见渠道与固定研究目标，空/拒绝/失败/部分/达到容量分开显示；设备可见性未验。 |
| 16–17 | 成员集合显式添加/移除，去重幂等，保留不可见意图；不连接/启动/暂停/播放；真实操作未验。 |
| 18–20 | candidate/member 与“未连接/控制未知”分开；保存/读回/失败/显式重试、重开恢复及当前签名快照比较；selected 未实现。 |
| 21 | 滚动管理窗口、关闭/隐藏/分离/bounds 撤销、单 worker/有界队列、代次拒旧；三种区域/主题/窗口竞态未动态验。 |
| 22–25 | 标准控制/seek/唯一会话/实时权限与观察预算仍待获选，不新增或假报支持。 |
| 26 | 音乐管理扫描/提交/旧窗口/旧点击及 SR 视图有租约/可见性边界；媒体会话控制租约无实现，不能混称已验。 |
| 27–29 | 成员意图恢复不等于选择/连接/播放恢复；原 OEM 原链保留，第三方选源及交接待策略。 |
| 30–31 | 歌词后置，无新显示/解析/供词/缓存。 |
| 32–36 | D0、SR 与音乐已执行路径共用结构化输出；记录输入/失败/审查/容量工程默认，动态配对与正式预算达标未验。 |

三处高层接缝当前均有生产接入：SR 故障卡、音乐共同面板、共用诊断。此为静态/编译边界，不是三接缝行为测试通过。原始36项逐条快照与上表的更新范围共同构成覆盖矩阵。

### 后续失败与审查

| 批次/问题 | 证据与结果 |
| --- | --- |
| r2 静态审计 | native/PowerShell wrapper=1，raw在r2-dex/static-audit.raw.log。已走完全树/OEM/生成类/XML闭包后，第76行错误期待Java式 synchronized；实际DEX为 declared-synchronized 并含 monitor-enter/exit。按真实DEX精确修正并加monitor断言，未删除检查或放宽清单。 |
| r3 静态审计 | native/wrapper=0；15406→15423，仅首版三OEM差异/17生成新增；evidence/implementation-20261208/static-audit.json。音乐后续新增第四处XML与完整34族由最终r7审计覆盖，不冒用r3结果。 |
| r3/r4 | Java/D8/adapter/baksmali/driver/wrapper均0。三项SR规格P2均复核关闭；r3缺独立Java活动进程回执如实标记，r4/r7已有preflight。 |
| r5 Java | javac/native/driver/wrapper=1；MusicDirectory私有invalidate撞View公有同签名，stderr/result/wrapper保留，锁已释放。改名invalidateLease后r6 javac=0，不隐藏错误或降检查。 |
| r6/r7 Java | javac/native/driver/wrapper均0；既存getOpacity废弃warning保留。r7成功生成34class，输入spec与四Java逐项冻结。 |
| r7 DEX | D8/adapter-javac/baksmali-api/native/driver/wrapper均0，34class完整递归族与34smali一一对应。仅按reviewed-removals精确path/hash删除旧MusicDiscovery的$1/$Snapshot（均为本任务生成、reference不存在）；无原包类删除。 |
| 双轴复审 | Standards硬性违规0；UI锁内落盘、worker强持Activity、复用路径斜杠P2已关闭，保留位置参数Data Clumps判断项。Spec的SR三P2及音乐重试/dismiss两P2全关闭。只读审查回执经父子通道实际送达；未用单元测试替代审查。 |

最终unsigned构建、最终静态闭包、包内核验与准确提交信息在取得真实终态后追加，不提前宣称成功。r2-apk原prepare退出0，但它仅是基线准备；保留原freeze/raw，在新配方中精确复用隔离decoded后标记旧staging已被取代，不按旧pin执行。

### 当前诊断接线边界（最终覆盖口径）

| module | 当前真实接入 | 未覆盖及后续接缝 |
| --- | --- | --- |
| sr_naming | 原updateNnpState原始输入、命名视图/字幕、默认与UNKNOWN保持、双槽读写回执、卡片可见性和丢弃摘要 | 真实车辆信号、重连、存储失败及画面/日志配对均未运行。 |
| music_source | 音乐共同panel管理入口、后台发现/目录读取、成员增删、身份连续性、保存/读回/重试、窗口/代次拒旧 | 设备包可见性、点击、系统查询与窗口竞态未运行；candidate/member之外不冒称selected/effective/connected/playing。 |
| playback | 仅Diagnostic.Module枚举预留，无原包合法媒体回调或控制接线，无实际采集 | 后续获选时接实时能力、权限、身份、唯一session、派发与观察结果；当前没有控制器。 |
| session_restore | 仅Diagnostic.Module枚举预留，无原包会话恢复回调接线，无实际采集 | 现有目录成员读回记music_source，不等于选源、重绑定、展示或播放恢复；后续单独接合法会话生命周期。 |
| lyrics | 仅Diagnostic.Module枚举预留，无供词、解析、原包歌词回调接线，无实际采集 | 歌词后置，待供词/曲目/时序/清理合同及独立授权范围。 |

### r7驱动pin变化溯源

r7-java成功后为APK staging复用加入路径规范化及重复/越界检查，scripts/local_feature_build.py由1975679E4CE872DC7BBA42BB4775BFD976CBAC60511F85B6C1EB128C41E9A7D6变为5CA6DF8BFD2E9603823705D2F3A65BEFC85657AFB535645655F43EBFFD7B596E。原freeze未回写，已成功Java/DEX未重跑。没有同时归档旧脚本；本次从当前字节反向撤销已记录后续patch，只有严格命中旧SHA后才保存r7-java/archived-local_feature_build.py。driver-provenance.json明确标记为事后重构副本，不称当时归档。新APK配方单独固定当前脚本；主线原pin断言失败记录保留，不推成产品失败。

### 最终36故事覆盖矩阵

下表“已接线”均指源/生成/宿主结构范围；36项没有任何设备行为测试通过声明。前文历史首版矩阵由本表覆盖。

| 故事 | 当前交件范围 | 未完成/未验证 |
| --- | --- | --- |
| 1 | 故障卡内常显命名按钮，父可见性接线 | 真机卡片显示/隐藏 |
| 2 | 不依赖速度/停车/激活门控 | 停车点击 |
| 3 | 启动PILOT，首次0=LCC，有效槽优先 | 首次与重启画面 |
| 4 | 当前分支四档循环并派发字幕 | 实际点击/字幕 |
| 5 | 原包raw2/3/4正向NNP观察 | 车辆枚举和动态有效性 |
| 6 | NNP独立首次0=NNP | 首次切换画面 |
| 7 | UNKNOWN保持有效分支和槽 | 断流/重连 |
| 8 | raw5正向PILOT，其余未知不反推 | 实车PILOT确认 |
| 9 | 两键独立保存、后台commit/读回及版本回执 | 设备存储故障 |
| 10 | 往返取各自槽，无清零 | 六步往返组合 |
| 11 | 重附着更新；进程只恢复两槽，默认分支重启 | 切页/重启/缓存 |
| 12 | screen_mode无分支输入 | 三模式回归 |
| 13 | 卡内相对锚定、原提示保留 | 三尺寸/insets/遮挡/触点 |
| 14 | 共用音乐panel真实管理入口与后台发现 | 设备包可见性 |
| 15 | 空/部分/容量/拒绝/失败分开 | 实际权限和系统结果 |
| 16 | 显式添加、包/组件幂等、重新核身份 | 点击和竞态 |
| 17 | 显式移除成员及旧窗口操作，不发媒体命令 | 设备增删/迟到回调 |
| 18 | candidate/member与未连接/控制未知分开显示 | selected/effective/connected/playing未实施 |
| 19 | 目录成员保存/读回/恢复/失败显式重试 | 选择记录规则待策略，未实施 |
| 20 | 暂不可见保留意图；启停/缺失/身份变化分开 | 实际更新/轮换/卸载 |
| 21 | 可滚动管理UI、后台限界、关闭/隐藏/分离/bounds撤销 | 三模式主题/窗口竞态 |
| 22 | 无新增第三方播放/暂停/上下曲控制 | 条件范围和选源策略待选 |
| 23 | 无seek入口或派发 | 能力、曲目、容差、预算待选 |
| 24 | 不凭发现或签名快照授控制权 | 实时actions/commands/权限/唯一session门控未实施 |
| 25 | 管理排队/完成/保存区分；不伪报控制成功 | 控制派发/观察/超时未实施 |
| 26 | 管理Lease/generation/operation拒旧；SR核附着可见 | 控制session租约未实施，动态未验 |
| 27 | 仅成员意图恢复 | 选择、重绑定、展示、播放恢复待策略 |
| 28 | 管理刷新重核包/组件/当前签名连续性 | 控制身份/权限/唯一session重核未实施 |
| 29 | OEM原链保持，管理不接管选源 | 第三方选源/交接/释放待策略 |
| 30 | 歌词后置，无新增供词/显示 | 独立合同和阶段待选 |
| 31 | 无新增歌词缓存或供词状态 | 旧词清理/拒绝待后续歌词实现 |
| 32 | SR与music_source实际路径共用八字段结构化输出 | playback/session_restore/lyrics仅schema预留，无采集 |
| 33 | 默认、观察、UNKNOWN、偏好槽、恢复与保存分别记录 | 日志/画面对照 |
| 34 | 受控未知/拒绝/不支持/失败/跳过/部分结果 | 条件媒体路径尚未接线，不伪造采样 |
| 35 | 白名单、有界单条/速率/容量、无敏感正文 | 正式预算待冻，设备压力/丢失未验 |
| 36 | pin、真实退出码、失败恢复、审查、未验边界记录 | 全spec完成、签名发行、动态阶段均未声明 |

### 最终离线验证回执（2026-12-08）

最终APK位于 E:/muwindown/s-hunter-fresh-20261207/.work/implementation-20261208-r7-apk/unsigned.apk，191466185 bytes，SHA-256 4D5EFD8A4BD6ED16425FC8EC1F60D2348262CD65595AFF53CDD1503BB121CF77。它是离线unsigned验证产物，不是可发行或设备已验包。

| 步骤 | 实际终态与证据 |
| --- | --- |
| 完整静态闭包 | r7-dex/static-audit.raw.log 与 static-audit-exit.json：Python/native/PowerShell=0；r7-audit/static-audit.json，15406→15440，原件保留，精确4处OEM变化+34新增，0原文件删除。报告的classCount=9261仅是旧正则识别带修饰符声明的子集，不能当总类数；完整包class_defs读回给出下行总量。 |
| staging复用冻结 | r7-apk prepare native/PS0；reuse-delta.json记录32个差异叶和2个旧任务生成叶删除。r2-apk原freeze/raw保留，superseded-staging.json说明旧staging pins已被取代；无全树重复制。r7-apk/freeze.json SHA A43DA947656E3EFEDA2376AFC7A98E8D06740CEEDC4B43716B316835788293F7，独立固定当前脚本、工具、输入、argv、framework与环境。 |
| unsigned构建 | r7-apk/result.json：apktool native0、Python driver0；wrapper-exit.json：PowerShell0。四DEX/资源汇编成功、stderr为空，driver.raw.log及apktool-unsigned.probe/stdout/stderr.raw.log保留。preflight.json无活动Java、输出或批次锁碰撞，TEMP/TMP/TMPDIR存在可写；compile.lock已释放、childrenRunning=false。 |
| 实际APK类与接入 | r7-readback/class-closure.stdout.raw.log：原包11540类，最终11574类，精确原集合∪新增34；3→4 DEX，无额外/缺失/跨DEX重复。两SR宿主调用及音乐onClick→submit各精确1次。原DEX分区5387/762/5391，新增classes4为34；完整类定义数来自APK而非静态正则。 |
| 初次读回工具失败 | r7-readback/result.json：10条native/probe均0，但后置Manifest字面全等断言使driver/PS1；原freeze/raw/wrapper不改。全部差异是E节点源行号，逐属性/值/顺序无变化。修改前真实归档frozen-verify_unsigned.py及driver-archive.json；不是事后重构。 |
| 第一次后置恢复失败 | r7-readback-finalize/result.json与同名前缀.raw.log/wrapper：driver/PS1，Manifest限定归一化已过；旧布局检查把同一属性的解析值和Raw值双计为2。定点原dump证明每个UI仅一条完整class属性，改为严格属性整行唯一，未容忍重复view。改前脚本亦保留。没有重构建APK或重跑10成功native。 |
| 最终后置恢复 | r7-readback-finalize2/result.json、同名前缀.raw.log与-wrapper-exit.json：Python/native/driver/PS0；复用10条成功命令，重跑native0。Manifest仅去除两侧各83个E节点行末源行号，其余全部输出逐字节相同。两份normalized.raw.log保存归一化结果；compiledViews=true。 |
| 完整34族canonical对照 | 原r7-readback/normalized为实际APK classes4经同一apktool库/API/opcodes/BaksmaliOptions重提；r7-readback-finalize2/normalized-family.json expected/actual完整路径34份均SHA相等。涵盖指令、寄存器、分支、异常表与调试表示，非仅类名相等；不等于运行或业务正确。 |
| 真实UI与Manifest | 原aapt dump保留在r7-readback/unsigned-sr-layout.stdout.raw.log第117行、unsigned-music-layout.stdout.raw.log第167行，分别为NamingButton/ManageButton唯一完整class属性。Manifest元素/属性/权限/组件/值/顺序除源行号外相同；没有新增权限。V1签名条目0、无APK signing block；未签名、未做签名验收。 |
| 双轴最终复审 | Spec新增缺陷0、阻断0；既有SR及音乐问题关闭。Standards硬性违规0、新阻断0，保留1项Data Clumps位置日志参数判断。两代理已只读核终态回执与矩阵；不以审查或编译代替动态验收。 |

可提交的小型证据集中于 evidence/implementation-20261208/final-summary.json、final-build.json、final-readback.json、final-normalized-family.json、final-static-audit.json、final-generated-files.json、staging-reuse-delta.json、driver-provenance.json、raw-evidence-index.json。原始日志、freeze、完整实际argv和native/driver/PS码均保留在上述.work批次；没有覆盖失败回执。工具查询曾尝试不存在的裁剪库DexFile/ImmutableDexFile API（javap各native1，仅工具回执），最终沿已有OfflineDex API取证；无产品依赖变化。

新增本根.gitattributes仅让src/scripts/target与本任务evidence保留原始字节，避免core.autocrlf=input在提交时改变输入pin；不改产品文件字节，未重编译。仅本次确切维护文件进入提交，不stage原包、reference、15406文件基线、全.work或其他工程。未签名、AEP、发码中心接入、ADB、安装、播放、车辆操作或推送；无产品身份授权时这些步骤不执行。

最终交件范围为SR命名、真实音乐发现/增删/目录保存管理与这些路径的诊断及离线证据。选择/打开/播放副作用、标准控制/seek/会话恢复仍待策略；歌词后置；日志预算正式冻结与全部设备场景仍未完成，不能称全spec完成。
