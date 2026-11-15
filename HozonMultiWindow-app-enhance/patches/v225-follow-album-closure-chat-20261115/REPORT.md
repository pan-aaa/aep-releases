# V225 跟随、委托与专辑消歧定点静态调查

2026-11-15，工程 `E:/muwindown/HozonMultiWindow-app-enhance`。本会话只写本目录，未修改生产、Git、原发行成品或其他会话目录。以用户最新指示为准：两车离线，先完成静态分析；下次复发由用户提供日志或事件区间。本轮不连接、不安装、不重启、不控制播放、不重新打包、不运行单测或应用/媒体模拟。

**结论：在下列已追通的跟随、身份、初始anchor、委托交回和专辑消歧范围，未发现新增可证行为缺陷，因此没有另造修复候选。** 这不证明自然运行问题已经解决，也不排除现场另有时序或上游数据问题。V225仍为未验收候选；原实际运行项全部开放。两车都出现过所列问题，不能按车名归因。

## 入口到结果

以下路径相对工程根。`INPUTS.json`记录精确摘要及关键方法行号；手工核查的是完整分支及调用方，行号表只是导航。

| 路线 | 真实入口与数据流 | 静态结果及保护 |
| --- | --- | --- |
| 宿主创建/恢复 | `MainActivity.smali:2915`在`onCreate`的super后、setContentView前调用`desktopCreated`；`DockCardMediaHolder.smali:124`先取得card lease，helper经`prepareHelper`进入；`SoundIconViewHelper.smali:855`的`restoredId → restoreSelection`恢复实际成员选择，初始化listener只调用`restoreCardSelection`；holder最后`SourceRuntime.bind`，attached后`attachCard → refreshDirectory/startFollower/cardWaiting` | `SourceDirectory.merge`根据实际iconList与用户保存成员更新Owner.membership；恢复不会走用户选源/启动应用/暂停播放链。旧Activity、旧holder、旧observer lease被拒绝；detached保留Owner观察责任，desktop结束才关闭。空目录不回填已移除项。 |
| 首次身份读取重试 | `PlaybackSourceFollower.read:182 → new Watch → captureComplete:313`；Owner `read:394 → new Identity → captureComplete:460` | 不完整的uid/update/install捕获不会放入长期watch/identity集合；后续真实扫描可重读。已完整建立的身份不因普通读取失败而旋转；不接受未知身份，未降级签名、成员、唯一token或STATE门槛。 |
| 初始意图anchor补全 | `SelectedObservationOwner.selected → anchor → run:289 → completeInitialAnchor:135` | 仅补从未完整建立的anchor。可用/启用、原已知字段、已核签名、读取权限、当前selection/membership/observation均须通过；同身份两次真实读取间隔至少150ms才提交。成员/选择/观察代次变化会清候选。正常兜底2秒，早期确认保留150ms请求；不承诺主线程拥塞下固定延迟。 |
| Owner交给卡片 | `read → PLAYING两次确认 → subscribe/observe → offer → SourceRuntime.acceptObservation:736 → seedContinued → BrowserSession.connectContinuedObserved → publish → RecoverySink → SourceRuntime.render → SourceCard.external` | Proof带selection/observation/membership/uid/update/install/token/card/desktop；注册前后及发布时重校验。automatic/restored借现有Follower做纯事实对账，不变成新的explicit；交接失败returned唤醒Owner，不把旧proof接回新代次。 |
| 委托静默对账 | Owner `cardDelegated:168 → watchDesktop → run`每2秒进入`SourceRuntime.reconcileDelegated:775 → BrowserSession.reconcileDelegated:248`；同token真实双metadata围栏及playback差异经原`publish`流入同一Sink/UI/ExternalLyrics | UNKNOWN(result3)清确认并保持等待；完整列表下missing/replaced/ambiguous(result4/5/6)须相同Browser/stamp/card lease与相同token集合两次、间隔至少1500ms后才归还。明确身份或public权限拒绝(7/8)归还。失效卡片/route/stamp(9)不提交。不会重新attach/register或发transport命令。 |
| 合法已加入public与OEM A→B→A | public：`Follower.run → read → 150ms确认 → SourceRuntime.followPublic:583 → followSelection:548 → connectObserved → publish/render`；OEM：`MediaStatusManager$5.onMediaSourceChanged → SourceRuntime.onOemSourceChanged:421 → deliverPendingOem:488 → acceptsOem → followOem` | public仍要求权限、最多64会话、身份、完整状态、唯一PLAYING、同包唯一token、已加入实际目录及签名。OEM通知独立校验新鲜度/显式选源epoch/root/latest/membership；已知PLAYING矛盾拒绝本次OEM通知，保留独立public事实；OEM→OEM不因无公共权限自动失效。被动提交不调用`beforeSelect/onPageSelect/setCurrentMode`。卡片优先级不等于声音焦点。 |
| OEM内容回到卡片 | 已接收真实通知后`OemMetadataSnapshot.request → getMediaInfo(0,id) → deliver → snapshotCurrent → 原onMediaInfoChanged`；原生metadata先经`dispatchNative/deliverNative`主线程围栏，再重入原回调一次 | 3秒期限，绑定notice/stamp/follower/holder/root/helper/真实Binder及回调实例；源ID、revision和最新通知均须仍一致。较新native revision胜出；失败/过时不伪造`HzMediaInfo`。原信息门槛及holder门槛保持。实际像素和Binder时序仍须现场判断。 |
| 专辑并列消歧 | 外部`Browser.publish → ExternalLyrics.observe/refresh → Request → HistoricalLyricsClient.fetch/match:104`；同一Client也供已有OEM经验取词路线复用 | 先完成原标题/歌手/有效ID/有效时长/差≤8000ms门槛，仅原最多3项中最小时长差集合去重后有多ID才运行`albumChoice:183`。所有并列行的album/al必须是真对象、name真实字符串1..512且归一化非空；双字段一致、同ID各行一致，且源专辑可用、恰一个不同ID完整精确匹配才接受。缺失/冲突/0或多匹配继续歧义拒绝。原唯一ID不新增专辑拒绝。NFKC/ROOT小写/空白归一化保留标点和版本，不做子串或强映射。 |
| 旧词失效 | `ExternalLyrics.Song.same`包含id/title/artist/album/duration；改变或真实回放触发cancel，旧Request仅在binding/request/stamp/token仍current时交付；切源/关闭退役原请求 | 专辑变化也生成新请求身份；新专辑判定不会使旧异步文档越过选择/连接/曲目门槛。经验搜索选中不升级为严格源端供词。 |

本轮没有新实现。首次身份不完整读取、initial anchor补全及delegate时序均是已集成代码的静态可达结论；缺少自然失败→重试→恢复窗口时，不能声称对应现场复发已经闭环。

## 诊断与导出贯通

| 路径 | 实际记录与落点 | 已装读取器及判断范围 |
| --- | --- | --- |
| Owner建立/等待/失效/交还 | `OfflineMusicDiagnostics.continuity`的v5，stage41—45，携带desktop/card/observation/observed_track及intent_origin；F10和受预算控制的lyrics events卷 | `offline_music_export.py`分流v5至`selected_observation.csv`及summary。`selected_observation/ok`本身证明观察进展，不能单独断言卡片/歌词/像素成功；还须handoff、metadata/playback和后续request/frame。initial anchor完成的43/ok与callback注册的43/ok共用stage，要关联前后observation_epoch，不能只数ok。 |
| 首次PM读取暂不可用 | Follower的`music_follow reason2`或Owner v5 `selected_observation/failed`，随后正常扫描/观察/交还记录 | 这些原因没有PM异常分类或“首次身份重试”独立标志；仅凭泛化失败→ok不能证明现场原因确为首次PM读取失败。此为当前定位粒度限制，本轮无现场证据要求新诊断，不盲加字段。 |
| 已有包更新anchor重核 | `FollowDiagnostics.identity`的`music_identity v1`，kind/expected与actual uid/update/install/signer | `export_music_identity.py`独立导出。它只对应包变更重核，**不能替代首次anchor恢复的运行证据**。 |
| 委托静默周期 | `FollowDiagnostics.delegate → RoadTestLog.ssLog`的`music_delegate v1`，result/change/confirmation及seq/count/suppressed/dropped | **必须单独运行`scripts/export_delegate.py`**；总音乐导出器没有调用它，且不会把该tag算作普通music_diag拒收。独立导出器与f10_contract的tag/schema一致；有界读取保留partial/rejected/rows_omitted。不用总导出里缺该文件推断事件未发生。 |
| public/OEM切源及卡片数据接力 | `music_follow`、`music_route v1`；route的source/captured与current selection/connection/explicit/card/seq/parent/observed_ms及各gate | 总音乐导出含music_follow；`export_music_route.py`独立导出route。OEM通知接收、仲裁、commit、snapshot、metadata replay、info/holder gate可关联。reason14仅本次OEM冲突，不等于撤销公共路线或证明声音焦点。 |
| 真实专辑最终决策 | `match`的finally调用`OfflineMusicDiagnostics.albumTie`，v9/stage57；单请求固定五数字，trace绑定flow/request，F10及预算控制events | 总音乐导出明确跳过旧解析器并调用`album_tie_export.py`生成`album_tie.json`。直接脚本也可用。Java的valid与Python跨字段门槛相符；目录只展开mutwindown-*.log，lyrics卷须显式传文件。新v9真实样本仍0，旧零行回放只能证明兼容。 |

本地目录为`/storage/emulated/0/Download/zq-log/Mutwindown/`：F10新格式最多2×10,000,000B；lyrics的health/events各2×1,000,000B。`music_delegate/music_route/music_identity`经FollowDiagnostics独立单worker/16队列写F10，不自动写lyrics事件卷。v5/v9经OfflineMusicDiagnostics的128队列、5秒同trace同stage抑制以及events预算；委托相同结果/确认/代次最多30秒记录一次。缺行可能来自限流、队列、I/O、轮转或窗口缺失，不能当无事件证明。

## 定点证据复核

执行`verify_inputs.py`，退出0；`INPUTS.json/RESULT.json`记录本次结果。只核34项直接相关输入：12份Java、对应12份基础smali、4处真实宿主接缝和6份导出/读取脚本，全部匹配V225 `FINAL-RELEASE-INPUTS.json`。12份Java同时匹配原生成报告；没有重扫全库存或复制大树。另手工追读`OemMetadataSnapshot`及`SourceCard`显示端点；它们属于既有成品全DEX核验覆盖，未在34项独立摘要清单中冒充新增核验。

重核既有证据：生成报告SHA `974eae827d59f789f7bcf9c391d9b2444b3df4573aa54fbace7c23518c3f843f`与集成/严格回读报告一致；原47源/207类、11312宿主/6270SDK、1392方法/9063调用的ABI结果无errors/unresolved；原五命令退出0、严格回读一致；现存392960B隔离DEX SHA `5b9b5156d9e934f1aeb735f216ef496d86c8db90d4341c05854662ff277ec8e2`仍与报告相符。这里是**已有静态结果的内容绑定复核**，不是本轮新编译、完整ART/Binder/反射证明或实际运行。

专辑r2原54份旧导出逐字节一致的结果、目录/显式文件覆盖和0个新v9样本按精确发行脚本摘要复用；本轮未重复全量回放。V225原APK SHA `426ff64b4f2a937b48844d91c761a3cf6a0ad78c8a9ad96bd0359da7614b76b3`及本地接收记录只作候选身份引用，没有重写或重打包。

## 交叉范围与现场最小缺口

吒友控制字段由对应owner核对后，主线已更正：原获审合同是注册后首读、后续metadata事件驱动、不轮询，selected-source-observation当时排除控制适配。当前delegate的metadata对等只含MEDIA_ID/title/artist/album/duration，不能声称恢复了favorite/repeat/shuffle/mode静默更新；这是覆盖限制，尚无可证既有合同错误或现场根因。本轮不修改Browser、不新增控制轮询，也没有等待或合入其他会话候选。

下次用户提供复发日志/事件区间后只补相应分支，本轮不索取当前日志或驻车授权：

| 复发分支 | 最小现场事实和字段 | 可判定与仍有限制 |
| --- | --- | --- |
| 清理重开后需点卡片 | 发生时间/动作次序、该设备实际挂载APK摘要和前后PID；同窗F10＋lyrics health/events，保留前10秒至恢复/失败后10秒；v5 selection/connection/desktop/card/observation/intent_origin/stage/reason/count及drop/I/O、music_follow reason/sessions/playing/tokens；若同时有包更新才附music_identity | 区分没有观察责任、等待身份/会话/状态、Owner已订阅但handoff拒绝、handoff已成而取词/显示失败。泛failed不能独断PM首次捕获失败。 |
| 同token曲目信息/播放状态不更新 | 同一包实际metadata/state变化的时间与卡片现象；music_delegate result/change/confirmation/seq/suppressed/dropped，加同selection/connection的v5和metadata/playback行；若真实日志已有合法公共会话快照则一并关联，原token只留ignored .work | result1表示补发布，需看Sink后卡片结果；3为未知不作会话丢失；4/5/6须确认2才应交回。记录缺失不能证明callback是否触发；不主动制造静默或模拟token。 |
| public/OEM A→B→A不跟随 | 源A/B是实际加入成员的事实、每次自然切换时刻与画面；music_follow和music_route的seq/parent/source/current及captured代次/card/observed_ms/event/reason、identity、count/suppressed/dropped；后续metadata/info/holder gate | 可区分目录拒绝/身份/会话歧义/确认/仲裁/旧通知/提交/内容回读。卡片选择通过不替代音频焦点、严格供词或像素证据。未加入的不强映射、不补回移除项。 |
| 歌词候选歧义 | 同process/source/selection/connection/flow/request的v4筛选计数、v6候选投影、v9五字段及request_failed/matched/document/frame；原始metadata专辑若自然日志中可得，仅ignored .work | decision2必须tie_ids≥2且source_album/tie_albums_complete/exact_album_ids全1；decision3继续拒绝。v9只记录数量，缺失/冲突都可能complete=0，不能从该单行反推出具体原字段或伪造搜索响应。没有新v9样本就保持未验证。 |

原始曲名、歌词、账号、token仅留ignored `.work`；报告和交付摘要不含原文。只对具体复发窗口分析，不因设备不同推断原因，不以这份报告关闭运行验收。

## 本地导出入口备忘

只使用用户后来提供的本地真实文件，输出选全新路径。以下是入口格式，`<F10文件>`/`<lyrics文件>`为待填占位，本轮未执行；直接文件列表可同时传入v5/v9所在lyrics事件卷，避免目录通配遗漏。

```powershell
& 'E:/WorkBuddy/resources/vendor/python/python.exe' -X utf8 -B 'E:/muwindown/HozonMultiWindow-app-enhance/scripts/offline_music_export.py' '<F10文件>' '<lyrics文件>' --out '<全新总导出目录>'
& 'E:/WorkBuddy/resources/vendor/python/python.exe' -X utf8 -B 'E:/muwindown/HozonMultiWindow-app-enhance/scripts/export_delegate.py' '<F10文件>' --output '<全新delegate.json>'
& 'E:/WorkBuddy/resources/vendor/python/python.exe' -X utf8 -B 'E:/muwindown/HozonMultiWindow-app-enhance/scripts/export_music_route.py' '<F10文件>'
& 'E:/WorkBuddy/resources/vendor/python/python.exe' -X utf8 -B 'E:/muwindown/HozonMultiWindow-app-enhance/scripts/export_music_identity.py' '<F10文件>'
```

identity/route两脚本输出stdout；实际执行时用Python subprocess以二进制独占创建文件捕获stdout，避免Windows PowerShell 5重定向编码变化或覆盖历史文件。所有导出同时审输入partial/rejected/rows_omitted及各队列/存储计数，不用单一零计数归因。
