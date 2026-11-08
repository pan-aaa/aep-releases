# 三方真实会话到卡内歌词：候选已交付

2026-11-08 18:21 +08:00。**已实现可合入候选：合法真实选中会话→不可变曲目快照→既有HistoricalLyricsClient经验检索→卡片内歌词；汽水增加既有授权下的系统会话兼容连接；＋分别展示启动、媒体连接、控制和歌词能力。** 已对最新生产做精确增量，完成离线编译／ABI／组装；没有声称实车已连接、已出词或像素通过。按用户最新指令供主线纳入当前尚未完成的最新完整包，本线不直接写生产。

## 可直接合入的代码与验证

入口是 [DELIVERY.json](DELIVERY.json) 和 [INTEGRATION.md](INTEGRATION.md)。**9个变更Java＋2个新增Java**，含实际生产原始before摘要及精确diff；18:21:04核对全部before与主线当前生产一致。主线＋／诊断v2动态源登记、原生请求trace、4个＋宿主方法及原生可见性修复均保留，没有用旧整类覆盖。

最终 [compile-3zfxlo1d/report.json](compile-3zfxlo1d/report.json)：passed、inputsUnchanged=true；82类、525方法、3211 invoke，0静态错误、0未解析继承成员。固定javac Java8、D8 min-api28、平台及宿主ABI、隔离smali汇编均退出0；报告SHA256 `3f5523b0b3b072d8c06a51261351ba85ae7f3e8a947175813359a6a7205adbc7`。未新增／运行单测，没有执行业务、网络、设备、APK构建或安装。

经验路径只由当前已核对的包／当前用户UID／签名／真实token连接进入；不可变selection／connection／Track／Request捕获贯穿检索，交付时再读真实会话核元数据。换曲、回播、切源、重连、seek命令、停用／移除及detach取消旧请求／清词。元数据连续双读用于拦下可见变化，**不是源端原子快照证明**。进度使用PlaybackState原始position／getLastPositionUpdateTime／speed计算；读取getter和网络完成不更新该原时间，没有伪造OEM回调或源端request身份。

复用客户端现有匹配条件：规范化曲名、歌手、时长差≤8秒，最多前三候选，最佳相同时拒收；无词／不匹配／多候选／缺元数据／播放状态不合格／网络失败回退媒体信息和明确原因。其请求有原有18秒deadline及取消，后台1工作线程＋1排队；当前曲失败不无限重试，重新选源可重试。此能力是经验录音匹配，不是播放器原生整词，不承诺任意应用、DJ／翻唱／现场版本都准确或有词。

## 风火轮的确切断点和本次完成路径

此前16:42卡片确有曲名／歌手／进度而无词；16:40独立APPLICATION_OVERLAY属于风火轮。播放器有词、桌面有元数据、卡片有词是三层，浮窗不算卡内结果。读取的旧BrowserSession从不读LYRIC／LYRICS，SourceCard隐藏原歌词控件，McLyricEngine的external分支在provider前返回，这些是已定位代码断点。

本次候选保留原生匿名入口隔离，external分支仅委托新ExternalLyrics；后者实际使用已绑定token的title／artist／duration检索，送同一个LyricHost／SmallLyricView，不创建系统浮窗。大卡也使用当前真实封面缩略图，不恢复旧原厂圆盘。＋只有收到当前epoch的onDraw回执后才标“卡内已显示”；onDraw仍不代替实车截图／边界／稳定验收。

风火轮3.2.101-car本地静态证据：

- [fhl-react-lyrics-2.smali](../../evidence/fhl-react-lyrics-2.smali)：原FloatWindowModule第13880行 `updateLyricFull(String)`只传text。
- [fhl-media-metadata-1.smali](../../evidence/fhl-media-metadata-1.smali)：原MusicMediaService$Companion第2687行起将currentMediaId和currentLyricFull写metadata；接收端补当前代次不能恢复上游异步原请求身份。
- [fhl-media-browser-2.smali](../../evidence/fhl-media-browser-2.smali)：原MusicMediaService第5910行起onGetRoot固定返回root。该服务initMediaSession第3973行起新建tag为`fenghuolun_music_service`的session，现场16:38看到的TrackPlayer是另一session身份，不能直接等同。

因此原生整词直采的最小缺口仍是：实际Browser返回token的metadata能力样本，以及原词请求发起处携带原track／实例／request的源端合同。此缺口另记，不阻塞当前经验检索路径。候选只识别字段存在，不把接收到的当前metadata拿来给匿名整词补身份。

## 汽水拒连和合法兼容方案

16:36画面“媒体服务拒绝连接”对应当前代码onConnectionFailed路径；它没有服务端具体拒绝理由回执。汽水1.1.35旧静态确有三类独立关口：normal级MEDIA_BROWSE权限、真实clientPackage属于clientUid、运行配置白名单。依据：[保存权限](../../evidence/luna-saved-permission.txt)、[onGetRoot](../../evidence/luna-browser-root-1.smali)原第1243行、[PlayerSecureManager](../../evidence/luna-secure-manager-1.smali)原第101行、[默认配置](../../evidence/luna-default-callback-2.smali)原第286行。**静态默认白名单不证明当天实际根因，也不是签名权限。** 不继续用旧无诊断时段猜原因。

候选保持真实身份Browser优先；拒绝／超时／组件不可达时，仅在宿主**已有**MEDIA_CONTENT_CONTROL授权下调用系统公开MediaSessionManager.getActiveSessions(null)，过滤真实选中包，且只接受唯一token。服务组件权限和系统会话授权分开；不改Manifest／grant／白名单、不借其他应用身份、不读缓存、不申请通知访问。启动后会话暂未建立时最多等10秒。失联或多token拒绝猜测，旧Browser失败与兼容结果分stage保存。

这是一条已实现的条件兼容路径，**当前宿主是否已获系统授权、汽水当时是否有唯一active token尚未实车验证**。缺这两项不能报汽水已修；若系统无授权，需要正式支持真实宿主的Browser合作合同，不能靠改包冒充。现有dumpsys能看到session不等于宿主已获得token。

## 正确时间窗和日志规则

用户已更正为2026-11-08 **17:52—17:53汽水，随后风火轮**；14点是误写。独立验收目录保留旧名 [third-party-1452-20261108/RESULT.md](../../../verification/car1-imported-parked-20261108/third-party-1452-20261108/RESULT.md)，文内是17点。已取得17:50—17:58:59的4128条公共F10时间／标签，只有ADAS/SR，没有音乐链；不能用它证明连接／供词正常。更正后system有限补取也只提供17:54:27 bindService泛化警告及风火轮可见线索，没有拒连原因；不追该警告或拿16:36／17:40代本次因果。

按最新规则，先确认目标链有无诊断，再分析。本次已补兼容连接、元数据准入、真实播放时钟、请求／匹配／无匹配／取消、document／present／draw，复用有界持久诊断并关联同一flow/request；覆盖与固定原因见 [DIAGNOSTICS.md](DIAGNOSTICS.md)。只有实际观察到的层才能标成功，新增软件发现／添加／可启动都不自动等于歌词可用。

## 实际边界

仅本目录写候选／报告和编译产物，未修改production、公共scripts／metadata／Git／全局地图，未新建工程／worktree／聊天／代理，不操作设备、权限或播放器。当前交付完成的是源码与离线验证，剩余为主线实际合入、唯一完整包生成和最终同次包的连接／控制／卡内像素验收；这几层不得相互替代。
