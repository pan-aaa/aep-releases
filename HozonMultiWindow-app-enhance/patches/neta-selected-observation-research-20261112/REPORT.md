# 已选音源持续观察与吒友歌词：阶段调查

2026-11-12，Asia/Shanghai。按主线最新要求提前收束已完成阶段；完整供词研究不阻塞三修包。这里只交调查，不追加实现、不开始完整 APK/AEP 构建，也不证明任何新包已上车。

## 可直接交主线的结论

1. **原厂确有音源通知到卡片的跟随接线。** 原 APK 的 `MediaStatusManager$5.onMediaSourceChanged` 转主线程，比较当前源后调用 `SoundIconViewHelper.setCurrentSource`；后者把对应图标移到第一位并通知 `onPageSelect`。这证明原厂接收厂商媒体服务的音源通知，不能扩大成“任何第三方应用获得 Android 音频焦点都会切换”。媒体服务怎样决定 source 不在该 APK 内，本阶段未核实。[O1:46–90,747–763；O2:1084–1181]
2. **已有①②候选修的是两个具体代码缺口。** A 的手动抑制在 B 真正成功绑定后才退休；显式已选包的旧 Browser 关闭后，在身份不变、同包唯一且真实 PLAYING、两次至少150ms确认时被动恢复。原三修主线已收到集成进展，本报告仍以封存候选快照作为研究基线，不对正在变化的生产作二次封存。[J1:47–74,179–230；J2:318–363；R1]
3. **新增列表是否直接触发用户截图中的故障，仍未获现场因果证明。** 可证明列表/显式选择路径存在上述抑制与恢复缺口；07:31保留窗口的70条当前进程跟随记录均为 `STATE_MISSING`，既不能归为 MANUAL，也不能指出哪个包返回 null。不要把“有轮询”写成“恢复链已完整”，也不要把最小 null 诊断写成行为修复。[L1；J1:180–200；R1]
4. **吒友这个窗口的歌词失败明确属于曲名未匹配。** 两次请求各检查3候选，`title_pass=0`；后续一个新 flow/request 接受了歌词文档。没有原曲名、候选文本或用户操作边界，无法确认是影视后缀、版本、目录覆盖还是其他文本差异。[L1；L2:322–323,405–407,815–819]
5. **播放器内部有歌词，不等于桌面已经读取到它。** 吒友APK内有原生取词代码、歌词状态模型和导出的 Media3 播放服务；增强外部路线实际读取标准 metadata 后，按曲名/歌手/时长重新检索。完整、可供桌面使用且带来源/曲目身份的歌词合同，本阶段尚未追完。[N1:130–135；N2:5918,6186,7451,7653–7811；N3；J3:61–79,133–146]

## 证据身份与边界

- 真正原 APK：`input/original.apk`，206,714,938 bytes，SHA256 `28f517575a421f21753a8f26acd103cbffd86be9dc2fa1b2b9d038aa8e3e3811`。旧 `.tmp_ep40/classes*.dex` 三份均与它不一致，**未作为原厂代码**。[I1；D1]
- 吒友留存安装件：`io.neta.music`，吒友爱听，0.0.4/code4，8,367,944 bytes，SHA256 `6f384090c2f9d9177a912088db1c80fbc6b98d3fb5a66c45cc87201134d86891`。三份留存 DEX 均与安装 APK ZIP 中同名项逐字节一致。[I1；D1；N4:1,19]
- 本轮用已存在的 `RuntimeDex.class` 和 apktool 2.12.1 JAR 对上述两APK的6份DEX只读反汇编，六次均退出0；原厂各5502/762/4831类，吒友3158/7546/685类。完整输出保留，但只审阅本报告注明的类/路径，不能把完整反汇编当成完整供词审计。[D2]
- 阶段MANIFEST封存报告、脚本、输入快照、日志分析、27个dump选取类块及本报告引用的smali；未列入的全量反汇编类只是待查辅助文件，不在本阶段内容封存范围。原APK/DEX摘要与ZIP逐字节核验独立保留。
- SDK工具生成的旧全量 dexdump 的来源命令、DEX/dump摘要已保留；本次重新核对实际APK与DEX身份。初期选取的27个类块另有起始原始行号与摘要索引。[N5；D3]
- 07:31捕获对象是增强宿主 `com.hozonauto.multiwindow` PID10370，process=`10370-35497330791230`；另一个桌面PID3173不是目标。既有挂载收据指向V218、摘要 `2395cecf4729b7f77d30dd5f575c28798318eb3ca7a97eaae4c19fb862d7a00e`，不是本轮新查询。[L3]
- 本轮所有输出限本研究目录。没有设备连接/读写、播放控制、应用启动、网络供词请求、私有缓存读取、单元测试、应用模拟、编译/汇编、APK/AEP生成、Git操作或生产修改。

## 原厂与增强路线的责任

原厂 `bindAndRegister` 注册广播并绑定 `of.mediaserver.hz.service.MediaService` 的音源和通用控制接口；音源连接回调注册 `of_registerAudioSourceCCIIListener`。原厂音源变化和歌词都是厂商 AIDL 回调：歌词的行号和字符串列表经 `MediaManager.lyricChanged` 送到当前 holder。服务启动广播有重绑分支；通用控制接口有 `linkToDeath`，死亡回调重绑；也能看到对应 unregister/unbind 方法。**这里只证明这些方法和接线存在，未证明所有生命周期都调用清理，也未证明厂商源到第三方公共会话的完整映射。**[O3:521–634,801–880,1155–1333；O4:38–150；O5:38–122；O6:59–155；O1:33–44,199–258；O7:461–482]

增强候选另以公共会话列表建立独立 follower 与选中应用的 BrowserSession。两者责任不同：Browser 负责一个选中 token 的曲目信息和歌词订阅；follower 观察系统会话并做保守仲裁/同包恢复。Browser `fail→close` 取消自己的controller回调、列表监听和 ExternalLyrics，不能继续使用死token。Follower仍运行不等于能通过全局仲裁，首个null会使全局读取提前返回。[J4:46–69,145–180,197–224,251–260；J1:142–206]

### 已核对的生命周期矩阵

| 路径 | controller/列表监听 | 定时兜底与歌词 | 恢复责任、实际边界 |
|---|---|---|---|
| 明确选择外部源 | 创建新Browser；连接/兼容路线获得token后注册回调；公共路线监听列表 | Browser等待上限10s；ExternalLyrics有效绑定后1000ms重读 | Runtime选择/connection stamp；身份和权限检查保留。[J2:318–328,408–420；J4:77–108,145–180] |
| 暂停，同token仍有效 | 显式Browser不因PAUSED本身退出 | 外部歌词允许PAUSED，依当前状态位置呈现；未见单纯暂停5/15/30s的超时关闭条件 | 静态结论；真实暂停恢复与自动跟随路线仍需上车验收。[J3:108–179；J4:46–53,197–214] |
| metadata暂缺/变化 | 回调可发布null；valid失败可能另触发close | 歌曲不稳定则取消词请求，1s继续观察；新metadata使旧请求失效 | 观察责任不应由缺字段永久退出；本路径有重读，不保证能匹配。[J3:108–160；J4:46–53] |
| 某次读取异常 | ExternalLyrics取消当前请求并清播放采样；Browser身份/权限异常可fail | Binding仍有效时1s重读 | 应区分读取异常与销毁；不是无条件永远保留controller。[J3:149–161；J4:197–224] |
| state=null | 显式Browser可继续回调；自动观察路线还受全局有效性检查 | 外部词暂停请求、等待状态；全局follower首null拒绝仲裁 | null包身份在旧日志未知；选中包本身null也不能作为PLAYING恢复证据。[J1:180–200,221–223；J3:130–132,163–173] |
| 会话销毁/token变化/同包多token | Browser fail→close释放；follower替换/注销对应Watch | 旧词订阅关闭、旧请求取消 | 候选增加同包显式恢复；同包多token仍拒绝。[J4:53–67,251–260；J1:156–176,211–231] |
| 应用清理再重开 | 不保留已销毁controller，等待新列表/token | 事件请求150ms；follower最终安排2000ms兜底 | 仅同进程已证实显式选择、UID/版本不变、目录/holder有效、唯一PLAYING；至少两次150ms确认，发布前复核。尚无本场景完整实车证据。[J1:35–74,211–231；J2:341–363；J4:122–149] |
| 卡片重建/attach | 先关旧Browser/follower/包监听；新holder attach重连并启动follower | detach取消；attach重建Binding | 同进程显式锚点可继承；冷历史ORDER无来源不能新授恢复资格。[J2:85–118,330–347] |
| 切源 | 旧Browser关闭，selection/connection更换，旧回调和词响应失效 | 旧Binding/请求取消 | 成功跟到另一个token才退休旧手动抑制；不会因看见旧A仍PLAYING立即抢回。[J1:53–70；J2:263–276；J3:36–48,160–161] |
| 卡片detach/宿主生命周期结束 | detach关Browser/follower并清holder；Watch和列表监听注销 | 取消follower调度与词任务 | 目前follower依附attached卡片/root。若桌面仍维护选择、但卡片长期不存在，尚无已审计的独立上层continuity owner；不能承诺该阶段持续观察。[J2:110–118,167–180；J1:278–287] |

事件150ms和2000ms兜底是代码预算，不是实车延迟承诺。权限/系统会话读取失败、目录/holder/root不满足等仍可阻止恢复。代码对暂停的保留规则也不等于自动选择/冷历史选择已经得到新的同包恢复权限。[J1；J2；J4]

### 候选覆盖不能扩大

| 情况 | 本阶段判断 |
|---|---|
| 同进程明确选中同包，旧public Browser已closed，身份未变且唯一PLAYING | 有新增被动恢复代码，待实车。[J2:341–363；J4:122–149] |
| 无关包null或多个PLAYING | 该显式同包恢复在全局计数拒绝前执行；全局跨源仲裁仍保守拒绝。[J1:179–200] |
| 冷启动持久化历史选择 | 无明确来源锚点；新恢复资格未覆盖；原首次连接仍执行。[J2:330–347] |
| 自动跟随产生的选择 | 不升级为明确选择授权；可走原全局路线，未获得新被动同包特权。[J2:263–276,341–347] |
| 所选包多token、null state、仅PAUSED新token、UID/版本改变 | 新恢复不接收；等待可靠证据，不能靠猜token恢复。[J1:211–230；J4:122–140] |
| 卡片不存在但桌面仍需延续观察 | 现有holder范围不满足更广的上层观察责任；属架构/生命周期后续项，未在本轮补实现。[J2:167–180] |

## 五种问题分别看

| 类别 | 可核证据 | 本窗口结论与不能推断的事 |
|---|---|---|
| `title_mismatch` | L2行322/323和405/407；两次`title_chars=19,artist_chars=4,album_chars=28`，均3候选、`title_pass=0,match_outcome=1` | 确实在曲名层拒绝；三个字段的format/control/edge-ZWSP计数均0。本窗口不支持“边缘零宽字符导致这两次失败”，也没有真实文本支持影视后缀结论。 |
| `artist_mismatch` | J5:129–153有独立拒绝分类 | 本窗口未观察到，不能说它造成上述失败。吒友有通知歌词替换歌手的设置说明，但写入路径和实际开关状态未追完。 |
| 歌词候选歧义 | J5:114–155 | 当前算法不是“所有合格候选必须只有一个”：先限定前3个候选、曲名/歌手匹配、时差≤8000ms，再选最小差；仅不同ID并列最小差时判歧义。本窗口未记录此失败。 |
| 同包多会话token | J1:193–195,216–223；J4:184–195 | 属会话身份问题，与词库候选数量不同；本窗口无确证该分支的记录。旧reason9先返回，不能反推同包token唯一。 |
| 全局`STATE_MISSING` | L1中PID10370/reason9=70；J1:180–185 | 是读到某controller空state的全局拒绝；`playing`为遍历到此处的前缀，不是完整数量。旧行不含首null包身份，不能归罪吒友或由它解释所有歌词失败。 |

完整原始music捕获980行，其中当前进程music_diag666行、全部进程follow274行；274中另204行来自旧PID14055/reason4，不与70混算。事件仓当前进程45行、health18行，属于不同有界记录面。L2行815搜索的形状变为3/3/3字符、三个候选中各一道标题/有效/歌手/时长通过，行818/819记录匹配与文档接受；这是新flow5/request6，不能称同一首等待后恢复。后续health提交/绘制计数为正，只证明采样/回调活动，不证明肉眼可见像素。[L1；L2；L3]

## 吒友和现有经验取词已追到哪里

已证实：Manifest中PlaybackService导出，动作是 `androidx.media3.session.MediaSessionService`，该组件未声明旧MediaBrowser/Library动作。`PlaybackService`创建实际播放器和session，销毁时释放它们；这与会话销毁后应重新观察新token的要求一致。[N1:129–135；N6的onCreate/onDestroy方法]

内部确有原生歌词获取：`gu5.g`接受歌曲ID，构造取词参数并解析lrc/lyric；`gu5.k`先经`ur5.n`取词，后有cloud路径fallback。它的输入模型`zv0`是CloudRef，字段区分provider/id/playableId/cloudSongId/localId，不能把这些ID和桌面metadata.mediaId或网易ID直接画等号。完整平台路由、从当前曲目到供词、再到公共metadata写入仍未追完。[N2:5918–6325,7451–7840；N7:914–1047]

设置UI的原文说明“把当前这句歌词放到系统通知、锁屏等媒体播放条的第二行，歌手名会被替换；歌词不同步时仍显示歌手。”模型有`notificationLyrics`字段；这只是**歌手字段被歌词占用的待验证线索**。尚未确认写的是标准ARTIST、DISPLAY_SUBTITLE还是其他字段，也未确认设备开启该设置，不能据此诊断实际artist_mismatch。`thirdPartyLyrics`另有Apple Music特定说明，不能泛化到所有平台。[N8:957；N9:5105–5135；N10:3531,3750]

桌面外部路线已核实：只读取mediaId、title、artist、album、duration；将mediaId纳入本地歌曲身份但不直接按其调用原平台词接口。NFKC/小写/空白与部分标点删除不去除影视/版本语义，也没专门去format字符。查询是标题+歌手、只取前3条；专辑纳入歌曲变化身份/诊断，**不参与当前候选匹配**。外部路径没有文档缓存；失败Request保持存在，1s重读不等于1s重复搜词，必须有曲目/metadata/replay变化或连接重建等导致取消后才可能重评。请求18s总时限，切曲切源会令旧请求失效。状态提示已有歌词区呈现代码，但实际故障时可见性仍须设备验证。[J3:61–79,108–161,182–267,290–328；J5:19,60–80,97–180]

## 推荐、依赖与明确待查

这些是后续方案，**未实现、未加入封存候选**：

1. 优先验证吒友是否能通过现有公开服务/受支持回调提供带source+track身份的完整时间轴歌词；如不能，需播放器作者提供正式协议或源文件辅助确认。依赖：真实metadata写入、extras/custom command/回调合同、当前曲目ID命名空间和权限。只存在字符串或内部API不能认定接口可用，不能探测未确认供词接口或读取私有缓存。
2. 经验搜词只能在真实可比样例齐备后优化。最小需要同次歌曲的公开metadata原值、实际返回的候选title/artist/album/duration与来源/版本、以及匹配路径。影视后缀只适合形成受控查询别名，不能直接改UI真实歌名或无条件删版本词。当前18s、3候选、8s阈值先保留，不在无样例时扩大搜索、放宽唯一性或取第一条。
3. 如果使用专辑/版本排名或缓存，应先核实跨平台字段可比性；缓存键建议包含来源、真实曲目身份/版本和合同版本，切源/切曲使旧任务失效；具体规则/阈值未获样例支持，留待设计。无唯一可靠结果继续显示等待/未匹配，保留真实歌名与歌手。[约束T1；当前代码J3/J5]
4. 已选音源持续观察若要覆盖卡片长期不存在的桌面生命周期，需要明确更上层owner负责选择意图、会话发现和恢复，卡片仅持可释放订阅。沿事件+有界兜底预算；不能把死controller留存当观察持续。当前候选的显式同包恢复范围如上，先按已有主线接受范围交付。[T1；J2:110–118,167–180]

后续必要验证，均未在本轮执行：①同操作边界的A→B→A；②明确选吒友→清理→重开不点卡片；③网易有词暂停5/15/30秒再恢复；④切曲/切源无旧词残留；⑤卡片重建/回调缺失恢复；⑥同次失败的metadata与候选对照；⑦通知歌词设置的真实metadata写入及开关状态。截图可辅助说明体验，但不能替代这些身份与时间边界。[T1]

## 出处表

所有路径相对本目录；完整摘要见INPUTS.json、MANIFEST.json。`Lx:行`指原始快照物理行，smali行号不等于Java源行号。

| 引用 | 本地证据 |
|---|---|
| I1 | `INPUTS.json`，原源路径、SHA256、快照路径/角色；生产快照不等于已挂载包证据 |
| D1 / D2 | `evidence/DEX-ORIGINS.json` / `evidence/DEX-READ-COMMANDS.json` |
| D3 / N5 | `evidence/NETA-DEX-INDEX.json` / `inputs/zhayou/DEX-COMMANDS.json` |
| T1 | `inputs/03-selected-source-observation-20261112.md` |
| R1 | `inputs/05-ROOT-CAUSE.md` |
| L1 / L2 | `evidence/RETAINED-LOG-ANALYSIS.json` / `inputs/car1-0731/music-current.stdout.txt` |
| L3 | `inputs/CURRENT-CAR1-OBSERVATION-20261112.json`，原采集清单`inputs/car1-0731/CAPTURE.json` |
| J1 / J2 / J4 | `inputs/accepted-java/com/hozonauto/netahome/dockcard/media/sources/` 下 `PlaybackSourceFollower.java` / `SourceRuntime.java` / `BrowserSession.java` |
| J3 / J5 | `inputs/accepted-java/com/hozonauto/netahome/dockcard/media/ExternalLyrics.java` / `inputs/current-java/com/hozonauto/netahome/dockcard/media/HistoricalLyricsClient.java`（与候选同名文件摘要相同） |
| O1 / O2 / O3 | `evidence/oem-smali/classes3/com/hozonauto/netahome/dockcard/media/` 下 `MediaStatusManager$5.smali` / `voiceanim/SoundIconViewHelper.smali` / `MediaStatusManager.smali` |
| O4 / O5 / O6 / O7 | 同上目录 `MediaStatusManager$3.smali` / `MediaStatusManager$4.smali` / `MediaStatusManager$BindServerBroadcastReceiver.smali` / `MediaManager.smali` |
| N1 / N4 | `inputs/zhayou/io.neta.music-manifest.txt` / `io.neta.music-badging.txt` |
| N2 / N7 / N10 | `evidence/zhayou-smali/classes2/` 下 `gu5.smali` / `zv0.smali` / `c32.smali` |
| N3 | `evidence/zhayou-smali/classes2/xh6.smali:1195–1242,1340–1353`（内部歌词/ready/text模型，不证明公开协议） |
| N6 / N9 | `evidence/zhayou-smali/classes/io/neta/music/playback/PlaybackService.smali` / `evidence/zhayou-smali/classes/xf5.smali` |
| N8 | `evidence/neta-dex/zhayou-classes2-all-dexdump/c32.txt:957`（中文便于核读，对应N10:3750） |

## 本阶段交付状态

已完成：实际APK/DEX身份、原厂音源与歌词接线、候选监听/释放/恢复范围、真实日志分类、内部取词及通知歌词线索。未完成：吒友完整曲目→歌词→公共写出链、带身份直接供词合同、所有原厂生命周期的调用方审计、自然故障实车复现与像素验收。该阶段足够供主线记录缺口，不能称完整供词研究结束或全部问题已解决。
