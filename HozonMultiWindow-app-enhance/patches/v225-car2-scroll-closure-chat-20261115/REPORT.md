# 连续换行、rest、seek及过渡中暂停：静态专项结论

2026-11-15，Asia/Shanghai。主线接收对象；不是实车验收报告。

本项按用户最新调整作为两车共性问题调查。当前代码中没有发现可追加修复的确证缺陷，因此本轮没有业务候选、诊断代码修改或重新出包。既有r2覆盖空行邻句、180ms连续相邻过渡与暂停取消路径；静态核对可完成，画面平滑、真实事件时序及两车当前安装版本仍未验证。不能把本报告用于关闭运行问题。

## 已确认的根因与仍未知的部分

1. 旧V220明确存在“timed空行进入ROW_EMPTY后清整个View”的路径，以及直接替换行窗口、没有纵向过渡的行为。旧视频 `docs/824cc8ddbe50f94b752c2a6b7f78212b.mp4` 属该版本，早于V223的r2；它不是修订后复发或通过证据。旧视频同进度复看的两次request不同，未保留可比内容身份，不能推断两次文档相同或不同。证据源为既存 `patches/car2-lyric-scroll-discontinuity-20261112/REPORT.md`，本轮没有重解视频或查看图片。
2. r2确认并补上的F1是独立静态缺陷：rest提交成功仍返回false，原providerDocumentPresented=false且nativeWindow为空时，旧pauseDocumentAvailable拒绝合格文档；随后超过5秒的原暂停退休失败可沿Run.close→Session.close→disconnect清词。r2仅加入实时同doc/session/Track/Stamp/rest资格，没有把rest当成真实唱词，也没有放宽原暂停身份、时钟或租约。当前五份核心Java与r2逐字节相同。
3. 当前没有修订后同窗故障样本。对其余清屏、卡顿或滚动差异，静态分析不能补出实际触发分支，不能归因于某台车、轮询、GPU、某一音源或文档变化。两车均离线是本轮不做运行结论的背景；本轮静态工作没有因此停下。

## 本次实际核对

执行命令：

```powershell
& 'E:/WorkBuddy/resources/vendor/python/python.exe' -X utf8 -B 'E:/muwindown/HozonMultiWindow-app-enhance/patches/v225-car2-scroll-closure-chat-20261115/audit_static.py'
```

最终实际退出0。`RESULT.json`给出机器可核结果，`INPUTS.json`仅记录137项实际输入的路径、大小与SHA，未复制源码大树、原始日志或旧封存。第一次比较脚本依赖缺失的失败保存在`ATTEMPTS.md`，没有覆盖为成功。

- `LyricDocument`、`LyricFrame`、`LyricHost`、`McLyricEngine`、`SmallLyricView`五份Java与r2逐字节相同。ExternalLyrics的validState/position/present/frameDrawn、Request.close、Binding.cancel/close及OfflineMusicDiagnostics.lyricFrame共8个相关方法与r2逐字相同。ExternalLyrics本轮已有其他重试修改、OfflineMusicDiagnostics已有v9增量，未笼统宣称这两个整文件相同。
- 读取真实V225签名APK并独立计算SHA，仍为 `426ff64b4f2a937b48844d91c761a3cf6a0ad78c8a9ad96bd0359da7614b76b3`。三份实际ZIP内DEX与既有最终提取DEX逐字节一致，没有重新生成或反汇编大树。
- 使用原发行工具的纯规范化函数，重新比较7个相关类族共39个完整类，以及全部直接相关调用者29个完整类；两组存在交集，不能相加为68个不同类。当前smali与最终APK提取件的指令、寄存器、分支、字段、异常等完整定义一致。
- 对当前全部生产smali建立228处直接Engine调用、SmallLyricView调用及宿主return上下文索引。唯一setFrame调用者是LyricHost.present。`HOST-ENTRY-INDEX.json`保留准确类、方法、调用行和返回上下文；228是静态调用点数，包含内部方法及编译生成访问桥，不是事件数或独立宿主数。
- 编译/SDK/ABI/API28严格回读沿用绑定输入的既有结果，未重跑：r2为45源197类、实际11299宿主/6270 SDK；V225统一生产为47源207类、实际11312宿主/6270 SDK。当前五份核心源、8个相关方法和最终包相等检查是本次新执行证据；不能写成本次又运行了编译、ABI或组装。旧生产独审RESULT仍为accepted_production_car2_integration。

## 宿主入口与数据流

| 实际入口 | 汇入路径与退出核对 |
| --- | --- |
| DockCardMediaHolder构造 | 真实字段初始化及constructionReady之后bind→holderLeaseCurrent→创建LyricHost→overlay.add(SmallLyricView)→refreshTrack/render。holder陈旧或未就绪则拒绝，不给旧holder续显示资格。 |
| onMusicCardSizeChanged | holderMediaReady门槛之后beforeHostUpdate恢复OEM可见性；4个有效分支退出分别afterHostUpdate→bind/render，并刷新合法源。门槛拒绝return不应建立新宿主。 |
| updateLyric | permitsAnonymousOem拒绝时直接return；其余3个退出均afterHostUpdate→bind/render，包含空媒体/小卡/大卡。旧宿主Big/Small方法负责OEM布局，增强层最终仍只走LyricHost。 |
| updateMediaView | holderLeaseCurrent拒绝旧holder；renderExternal成功时由SourceRuntime.render→card.external→refreshExternal呈现并退出OEM路径；其余6个OEM分支退出均afterHostUpdate→bind/render。 |
| MediaStatusManager$5.onLyricChanged | queueNativeLyric在Binder入口冻结Track/ingress/selection与有界window→主线程APPLY_NATIVE重新核身份/年龄→acceptNative→render。匿名空当前行不授予clear或timed rest资格。 |
| 原厂metadata/进度/播放回调 | onMediaInfoChanged先onNativeIngress；MediaManager.mediaInfoChanged→onMetadataChanged→refreshTrack/render。onProgressChanged先guardProgressTask固定入队身份和真实receipt，MediaManager.mediaProgressChanged→onProgress→setPosition/captureHistorical/render。onPlayStateChanged→onPlaybackState→单个PendingState→APPLY_STATE→setPosition/render。 |
| 原厂seek/切源/移除 | controlMediaPosition→onSeek先失效ingress及旧track/document并等待真实progress；setCurrentMode→onSourceChanged；removeMediaInfo→onMetadataRemoved。不能将用户seek目标当源端观察完成。 |
| 原厂metadata暂停通知 | OemMetadataSnapshot.Packet捕获NativeMetadataPause，deliverNative成功应用后acceptNativeMetadataPause；仍校验同host/Track/Stamp/ingress/position及真实暂停字段，再render。 |
| 内部provider/历史provider | LyricProtocol.Session及HistoricalLyricProvider→connect/submit/disconnect/retireHistoricalPause→render。nativeWindow优先于providerDocument，再取合法PausedDisplay；timed文档用documentPositionNow→indexAt，native保留其原索引。 |
| 合法外部播放器 | BrowserSession.publish→ExternalLyrics.observe/Binding.refresh→稳定metadata/真实PlaybackState→Request文档；请求完成、1000ms刷新、SourceRuntime.render以及合法回调后refreshExternal→render→ExternalLyrics.present→LyricHost.present。关闭时Request.retire，旧请求不再提交。 |
| 生命周期/重绘 | LyricHost.onPreDraw、attach、EXPIRY、INVALIDATE和合法状态应用均汇入render；detach→release→clearTrack/dispose/clear。View自身32ms Runnable只invalidate，实际onDraw前仍做可见性与身份检查。 |

`DockCardMediaHolder.updateProgress`只更新OEM进度UI；歌词进度入口是上面的MediaManager.mediaProgressChanged，不能仅因前者没有afterHostUpdate就判遗漏。4+3+6=13个afterHostUpdate静态调用点；先前“r2的10路径”实际是7 Java+3 Python交付文件数，不能误算为10个宿主绘制出口。

## 显示合同定点结果

- timed rest：LyricHost.present先区分首句前预览、合法空行rest、无文档/无效索引。合法rest传完整原文档与原索引给setFrame；buildWindow仅在同文档中有界找最近非空邻句，中心不造词。Host返回false且View不调用frameDrawn确认当前唱词。
- 正常连续相邻句：同Frame/doc/Stamp、双方playing、timed、同generation、row=index+1、行时间递增且LyricFrame.clock投影连续时，才启动180ms单段过渡；缓冲固定，无动画队列。无法从静态或transition字段推导视觉平滑。
- seek/跳句/后退/速度变化：已知seek失效旧身份；投影不连续、非相邻、换doc/Frame、几何变化等取消过渡并直达当前合法目标，不对旧段补间。匿名native窗口没有时间戳，不获得timed连续过渡资格。
- 过渡中暂停：已收到的合法状态使playing=false，setFrame取消transition、normalTransition、oldCount及View回调，elapsed锚冻结；恢复第一帧不重放旧过渡。这里“立即”限于合法暂停已投递并被主线程处理之后，不能声称源端暂停到像素的零延迟。现有代码取消后呈现目标布局，不承诺冻结在过渡的中间像素位置。
- 隐藏/无效身份/几何/退出：Host和View各自检查，clear会清doc/identity/rest/index/状态、stopMotion并移除回调；onSizeChanged取消旧几何段，dispose去掉overlay/listener。未发现其他setFrame调用绕过共同门槛。

## 诊断与后续边界

见`DIAGNOSTIC-CAPABILITIES.md`逐项“可回答/不可回答”与最小缺口。现有字段足以在完整自然窗口内区分文档/时钟/宿主/提交/绘制观察和已记录clear原因；它不记录每帧像素，也不保存跨请求内容指纹。没有新增运行失败证据支持扩大日志，本轮不实施诊断增量。

用户下次提供复发区间后再处理自然样本；不再要求现在连车或提供当前日志。最小范围为实际版本/进程信息、故障前后各约10秒且覆盖目标动作的既有事件与health，以及同窗视频。相邻句平滑回归需后续视频累计≥10次正常index+1；rest、真实seek和过渡中暂停只需各自覆盖其实际发生窗口，不能用合成事件补齐。35秒暂停保留仍沿既有P1/P3合同，属于与本项关联的运行验证，不因本次静态完成关闭。

本轮生产写入0、Git/index写入0、设备操作0、网络/播放控制0、应用执行0、单元测试0、模拟样本/车辆事件0、完整生成/构建0。只写本目录。V225保持未验收候选，主线可接收本静态分析并继续其他独立静态工作。
