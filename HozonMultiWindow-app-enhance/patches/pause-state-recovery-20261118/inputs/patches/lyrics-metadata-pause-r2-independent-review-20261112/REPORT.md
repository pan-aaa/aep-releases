# ③歌词暂停 r2 独立复审

受审对象为 `patches/lyrics-three-bug-followup-20261112-r2`。规范、规格、工具各 0 项新增发现；允许主线接收此限定源码候选进行统一集成。旧 `LYRIC-PAUSE-NATIVE-001` 的“已接受完整 timed 歌词被 native 短词遮挡，退休失败后空白”分支已在源码层闭合。没有取得完整歌词的歌曲仍按原逻辑回退，不能据此承诺所有暂停空白、切源故障或当前车端异常已修好。

固定点是作者封存的生产前像、r1 与 r2 源码/清单，未操作 Git。遵主线独占分工，本会话自行分别执行两轴审查，未创建子代理或新会话。只写本审查目录，未改生产、作者封存、设备或完整 APK，未重编译、单测或模拟。

## Standards（规范）

0 项。依据 `specs/enhancement-roadmap/spec.md` 第 51、84–102 行，以及 app-enhance 的 SOP/smali 规则核对。生产前像至 r2 仍仅两份权威 Java 变化；r1 至 r2 仅 Engine 三处固定替换，OemMetadataSnapshot 与 r1 完全相同。其余 34 份 Java 未变。native 入站身份检查、30 秒租期、Track 清理、已退休记录守卫、render 与调度方法均保留原内容。没有新增播放命令、匿名窗口续租、日志原文或设备副作用。新增 helper 只判断已接受 timed 文档是否可保持，符合当前状态机边界，未见需要单列的坏味道发现。

## Spec（规格）

0 项新增发现。规格要求“防止旧异步请求覆盖新曲目、切源残留、空词误显示、回调乱序和销毁后更新”，并区分静态证据与实车验收。

旧缺口链条是：native 优先显示 → providerDocumentPresented 为 false → 超过 5 秒的暂停样本不能退休 → Run.close 清整词 → native 在 30 秒到期后无后继。r2 的 `pauseDocumentAvailable()` 在 Engine 531–533 行要求真实 providerDocument 且 timed，并接受它已显示或正被 nativeWindow 遮挡。它没有保存匿名窗口，也没有把 presented 标志设为 true。退休同时新增 confirmedPause 与当前样本同位置检查，迟到重复事件也受同一位置约束。

### 逐路径结论

| 路径 | 静态核对与证据 |
| --- | --- |
| 真实暂停通知 | Engine 193–214：原 receipt、当前 host/Stamp、原布尔状态 false 且 OEM PAUSED=2、合法 source/位置/时长及有界不可变曲目信息；不由缓存查询建立通知证据。 |
| MAIN 与 Binder | Snapshot 54–87：同一 Packet/deliverNative；replay guard 先于 revision 写入；原 callback 单次调用，成功后才确认。 |
| 介入更新与排队 | Snapshot 在调用前后检查 revision；Engine 218–247 核原 host/Stamp、expectedIngress、同曲、精确位置、当前 PAUSED、未等待 seek；不重新定基或重置 receipt。 |
| 回调时序 | 实际 MediaStatusManager$5 的 onMediaInfoChanged 仅一处 onNativeIngress；ThreadUtils.runOnMainThread 总是 Handler.post，显示回调在通知处理完成后排队执行。 |
| getter/查询回放 | Snapshot Request 主体、invokeCallback 原样；Request 不构建或确认 NativeMetadataPause，BUFFERING/UNKNOWN/PLAYING 不通过新增 PAUSED=2 路径。 |
| 已接受文档 | Engine 436–472：当前 Session/Track/ingress、附着 host、未过 15 秒、parse 成功后才设置 providerDocument；退休不新取词或续租。 |
| 空词/非法文档 | LyricDocument.parse 有界，拒绝无时间轴、全空、非法/超预算内容；native window 无 times，不能充当 timed 整词。 |
| native 抢占 | Engine 549–552 仍优先 native；531–533 仅允许已接受 timed 整词作为退休后继，解决旧 presented 阻断。 |
| 过期 native 引用 | 即便退休检查时 nativeWindow 尚未被 render 清掉，授予保持的是已匹配的 timed provider 文档；身份和暂停位置另有完整守卫，不续 native 的 30 秒期限。 |
| 5 秒退休 | Historical Run 121–146 仅当前 last/documentSent/PAUSED 旧样本调用；Engine 486–508 要求样本年龄大于 5 秒、Session 小于 15 秒、同 Track/ingress/host/位置/Stamp 及当前非播放。 |
| 同位置确认 | Engine 503、522 新增 confirmedPause.positionMs 对齐；不能凭旧位置的确认保留后来位置的文档。 |
| 停止工作 | 退休置 sender.closed、移除 session/providerDocument；Run.observe 将 session 置 null，close 取消轮询、timeout、delivery、Future 与取消句柄，不再次真实 disconnect 清后继。 |
| 15/30 秒之后 | PausedDisplay 仅保存既有 timed 文档与暂停位置；Engine 536–546 不依赖旧租期续命，但仍要求同 host/Track/ingress/Stamp、同暂停位置、无 seek；native 594–596 正常到期，随后选择 held.document。 |
| 无完整歌词 | providerDocument=null 或非 timed 时不退休；native 到期回退仍存在。这是未供词能力边界，未伪造保持，也不作为本次完整解决空白的证据。 |
| 迟到同位置重复 | APPLY_STATE 94–109、onProgress 326–341、pausedDocumentAt 512–527：先拒绝超龄重复，再改位置/历史样本；r2 同样覆盖 native 遮挡期间。 |
| 新鲜同位置重复 | 可保留同暂停后继；不制造新时间戳的旧事件，不放宽原 5 秒供词准入与严格序号。 |
| 恢复播放 | setPosition 415–418、APPLY_STATE 100–109：active 清后继与暂停确认，恢复推进；retainedPause 也要求 !playing。 |
| 位置变化与 seek | 位置变化清后继；退休要求 confirmedPause 同位置；onSeek 291–300 增 ingress、取消任务、clearTrack、等待真实进度，不将目标位置当观测完成。 |
| 切曲/metadata ingress | refreshTrack 357–383 对同曲内容和 ingress 检查，clearTrack 386–405 清 native/provider/后继/确认/队列；旧异步 sender 不再匹配。 |
| 切源/selection/connection | onSourceChanged、onNativeIngress 与 SelectionGuard 对象身份检查保留；选择和重连创建新 Stamp，旧后继不被接受；外部源走原专用路径。 |
| detach/rebind/销毁 | LyricHost 258 调 release(this,true)；Engine 660–663 clearTrack 后 dispose；新 holder bind 先释放旧 host。后继不跨 host 对象。 |

以上是源码可达性分析，没有生成事件或运行应用。旧缺口仅在上述已接受整词条件下关闭；用户当次实车根因、全部偶发空白及①②音源问题仍由主线集成和实车验证。

## Tools（工具与证据）

0 项。fresh 作者只读 `verify --sources` 实际退出 0：session 36901，完成 chunk `a428ab`。独立制品核验实际退出 0：session 16089，完成 chunk `bab068`。完整记录见 COMMAND-RECEIPTS.json；审核脚本的三次前置合同修正保留失败回执，不算候选失败，也未通过重编译绕过。

- 固定 seal `e2ce95bebba0eb1a0a8201c64b44b343296bb4d0bf0f78840fa257544698dd1d`、manifest `db83e57518b0177c22a60cbffe6ac76e98277b953bb30d4f1da6962c7ea44304`、作者验证报告 `b4907dd9a25764203585e1c7b3b8d2c5e1f98da70e675a93db487a93893bbcc0`；1364 项载荷、来源和真实验证输入摘要重新核对。
- 前像/候选各 36 Java，真实 JDK/SDK/D8 已有生成分别 144/145 类；完整 classInputs、D8 DEX、smali 闭包、参数文件、命令与 stdout/stderr 绑定。javap 的绝对路径转同 cwd 相对路径逐项核对，未假设其使用 JDK 参数文件。
- 重新解析真实 SDK 6270 类、按需 OEM 1230 类；完整消费清单另有编译输入，总计 1262 份实际宿主 smali，不混同 ABI 闭包计数。19 个目标类族及 17 个直接调用类的指定方法重新检查：164 方法、1336 调用、1444 字段，寄存器/宽值/访问性错误及未解成员均 0。
- 145 类 assembly-src 与已有 API28 汇编回读逐类完整解析相等；同时检查 DEX 文件大小、SHA-1、Adler32 和类数。assembled.dex SHA-256 为 `424be59ca8b2ec2ca7ab599cc7464ca20e56ae3bafe003db41b750fec92a8ec2`。未放宽可执行指令比较。
- r2 校验器从实际 SDK/OEM 解析到汇编回读的整个主体与 r1 字节相同；之前的“原 Engine 全不变”源合同改为固定 r1 三处精确回放，并增加其余守卫保留断言。18 个反射方法另按实际宿主公开实例声明核对。

静态检查不能替代完整 ART 类型流验证、反射运行、设备或最终签名 APK。主线仍须完成三修统一生成、生产审查、最终 APK/AEP 验包及实车暂停超过 5/15/30 秒、恢复、拖动、切曲/源、重绑和无词回退验证。本报告不批准设备部署，也不改写旧 r1 的 changes-requested 结论。

规范 0；规格 0；工具 0。限定静态候选可接收，运行与整包结果未验证。
