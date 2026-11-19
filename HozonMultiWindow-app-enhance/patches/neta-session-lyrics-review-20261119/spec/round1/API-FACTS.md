# 吒友爱听 0.0.13：源 APK 静态接口事实

状态：事实已核验；候选尚未写入生产。适用日期：2026-11-19。工程基线由 root 指定为 `9780d5b92b3eeb96e7bdc0069bc6136cf495f75a`。本目录只记录源 APK 静态分析与隔离候选，不将当前实现倒推为历史故障根因。

## 输入与边界

- 真机只读拉取的 `io.neta.music.apk`：20,631,536 字节，SHA-256 `f6692ab437fca1bc3123d7d31bb1d68966d0db6cc42560d2b98745869820c034`；aapt 确认为包名 `io.neta.music`、versionName `0.0.13`、versionCode `13`、minSdk 23、target/compileSdk 37。
- 原 APK、拉取回执、广播文档、工具与提取命令的固定信息见 `EXTRACTION.json`。apktool 提取成功，共 12,082 个 smali 文件。下文 smali 路径均相对 `.work/neta-source-static-20261119/decoded/`，行号为原文件物理行号。
- 本地没有 0.0.10 APK，不能比较 0.0.10→0.0.13 或解释 11/18 旧窗口的源端行为。未使用设备、网络、播放命令、合成事件、完整 APK 构建或单元测试。

## 1. 原生歌词发布实际到达 Android 系统会话 extras

链条已追到真实系统 API，并非只证明 Media3 内存字段：

`PlaybackService.s()` → `zc` case21 → `cd5.e()` → `fa5.f()` → `eb2.h()` → `android.media.session.MediaSession.setExtras(Bundle)`。

| 事实 | 原始证据 |
|---|---|
| `PlaybackService.s` 读取当前 player MediaItem 的 `mediaId`、当前 metadata 与服务保存的歌词快照，经 `kj8.a` 构造发布；与前次完整发布相等则跳过 | `smali/io/neta/music/playback/PlaybackService.smali:2886–3051` |
| 发布复制旧 session Bundle，在 session handler 上执行写入 | 同文件 `3002–3046`；`smali/cd5.smali:2937–2950`；`smali/cba.smali:5799–5861`（同 looper 立即 run，否则 post） |
| `zc` 写 `cd5.D` 并分发 extras 事件；`cd5.e` 同时面向现代控制器和 legacy `eb2` | `smali_classes2/zc.smali:924–959`；`smali/cd5.smali:1486–1587` |
| `fa5.f` 调用 `fc5.h`，`eb2.h` 再复制 Bundle，写 `xd5.w`，调用真实 `MediaSession.setExtras` | `smali_classes2/fa5.smali:232–246`；`smali/eb2.smali:374–506`，真实调用在 `483` |

此发布路径新建 Bundle，不在已发布 Bundle 上修改歌词字段。不能由此推导宿主 getter 返回对象的通用不可变合同；候选仍复制并按类型检查，不依赖对象身份。

## 2. extras V1 的类型、合法状态与清理语义

`smali_classes2/lj8.smali:65–169` 在新 Bundle 上执行下列操作：

| 键 | 实际类型和值 | 说明 |
|---|---|---|
| `io.neta.music.lyrics.VERSION` | `Long`，`1` | `putLong`，不是字符串或 Integer |
| `io.neta.music.lyrics.MEDIA_ID` | `String` | 当前 player MediaItem 的完整 ID |
| `io.neta.music.lyrics.STATE` | `String`：`ready` / `loading` / `unavailable` | 不接受大小写、别名或未知状态 |
| `android.media.metadata.LYRIC` | 可选 `String` | 先删除旧键，再仅在歌词非 null 时 `putString` |
| `io.neta.music.lyrics.ARTIST` | 可选 `String` | 先删除旧键，再仅在快照原 artist 非 null 时 `putString` |

字符串已由 Android Bundle/Parcel 提供给 Java；不是 UTF-8 字节数组，没有可据此猜测的外部编码。LRC 时间戳为分、秒及可选小数，候选继续使用本地既有毫秒解析器。

`kj8.a` 的完整状态含义（`smali_classes2/kj8.smali:54–569`）：

- 当前 ID 为空白：`unavailable`，不带歌词或 artist（84–116）。
- 快照 `mediaId` 与当前 ID 进行精确字符串相等比较；不等：`loading`，不带歌词或 artist（120–149）。无标题猜配、大小写折叠、前后缀或仅 song-id 比较。
- 同 ID 且歌词为 null：`loading`；同 ID 且有歌词但不符合基本格式/长度：`unavailable`。这两种同 ID 状态仍保留快照 artist（536 / 550 / 563；`lj8` mask4 只清 lyric，不清 artist）。
- 同 ID、去前后空白/前置 BOM、删除扩展内联词时间戳后，至少含一处行首时间戳，且原歌词与补头后的总 UTF-16 长度均 ≤131,072：`ready`，携带整篇 LRC 和原 artist（153–528）。
- 源端 `ready` 只是上述基本检查，不代表每行时间戳合法、歌词非空或本桌面的解析器已接受。仅时间戳的空词也可能通过源端正则。
- 源端补缺失 `[ti:]` / `[ar:]` / `[al:]` / 正时长 `[length:mm:ss.mmm]`；头字段仅把 CR/LF 换为空格，不清 `]` 等内容（`kj8.b:571–740`）。本地不得扩大既有解析边界。

本桌面 `LyricDocument` 既有边界仍为总字符 65,536、行数 1,024、单行 1,024；秒范围 00–59；可保留带时间戳的空休止行，但整篇全空拒绝。源端更大的上限不能成为放宽桌面边界的理由。

## 3. 快照的真实来源、异步和代次边界

- `Lex5.f` 保存 `as5` 状态，`Lex5.g` 是其映射流（`smali/ex5.smali:398–439`；`smali/yl1.smali:372–399`）。映射器 `oy0` 从 `as5.X` 当前 Song 取 `Song.b()` 作为快照 ID；只有 `as5.i0` 精确等于该 ID，才把 `as5.h0` 歌词带入；artist 始终直接取该 Song 的 `Lv79.c`（`smali_classes2/oy0.smali:2303–2400`）。
- `Song.b()` 的定义为 `source + ":" + id`（`smali/v79.smali:1128–1153`）。它是当前源端的录音文档键，不是源端播放代次或全局内容哈希。
- `mj8` 仅有 3 个 String：mediaId / lyrics / artist，没有 revision、事件序号、发送时间或播放位置（`smali_classes2/mj8.smali:1–50`）。`lj8` 也只有 mediaId / state / lyric / artist 四个 String（`lj8:1–61`）。
- `Lex5.V(song)` 会取消前一个歌词 job，再启动捕获该 Song 的 job（`smali/ex5.smali:20974–21031`）。job 先查原平台歌词，再做在线歌词回退；提交前检查 coroutine scope 是否仍 active，取消异常重抛（`smali_classes2/y.smali:4565–5767`）。写回 `as5.h0` 和 `i0` 使用捕获 Song 的 `b()`。此链没有对外 revision 或与 MediaSession metadata 的联合事务。
- 源应用自己也可能用经验在线回退歌词及缓存，而不是原平台原始歌词：`qu` 原词有效则直接用；否则缓存键含 source/id/title/artist/album/duration，检查持久缓存，或在 24 秒界限内在线回退（`smali_classes2/qu.smali:1268–1450,1455–1726,1841–2043`）。不能把“源应用给的文档”等同“严格的原平台逐事件供词”。
- 服务既在歌词流变化时调用 `s()`（`fw6:59–67`），也在真实 player 的 timeline/mediaItem/metadata 类事件 0/1/14 时调用 `s()`（`ui1:678–710`）。歌词与 metadata 的发布在不同链条上；没有对外声明 metadata callback、extras callback、播放 callback 的原子先后合同。
- 旧 `onExtrasChanged` 回调 payload 不携带可校验源端代次，不能直接送入当前文档。候选必须忽略回调参数，只触发当前合法 controller 的现场读取。
- 同 token 的 A→B→A 若宿主未观察到中间 B，getter 围栏无法证明发生过这次切换。同 ID 的整篇 LRC 文档也无法证明属于某次播放启动。这不满足 `LyricProtocol` 的逐事件身份/序号/发送时钟合同；可在现有 `ExternalLyrics` 经验文档路线中如实限定为“当前会话声明属于这个 ID 的歌词文档”。

## 4. 标准 ARTIST 确有源端兼容改写，extras ARTIST 没有该污染

原始 MediaItem 构造 `Lex5.c0`：TITLE=`Song.d()`（空标题回“未命名歌曲”），ARTIST=`Song.c`，ALBUM=`Song.d`（`smali/ex5.smali:3729–4022`；`v79.d:1278–1304`）。Media3 的 `j92.Q0` 以 MediaItem 非 null 的这些字段覆盖流 metadata（`smali/j92.smali:4269–4396`）；`wj8.D0` 复制此 metadata，只额外改 rating、description、结构化控制 extras，没有直接替换 TITLE/ARTIST/ALBUM（`smali_classes2/wj8.smali:44–585`）。

但 `co.A` 选项的真实名称是 `lyriconProviderEnabled`（`smali/co.smali:3321–3337`）：

1. `sw5` 对当前 player MediaItem ID 与 current Song.b() 做精确比较（2099–2119）。
2. 关闭该选项时向 `Lex5.d1` 传原 `Song.c`（2079、2143–2151）。
3. 开启后要求 `as5.i0 == currentSong.b()`，解析 `as5.h0`；以播放位置选中 `LyricLine`，取其文本；非空时把当前歌词行传给 `d1`，否则回原歌手（2186–2560）。
4. `Lex5.d1` 把参数写回当前 MediaItem.metadata.ARTIST 并替换队列当前位置；仅排除 `.m3u8/.mpd/.ism/.sdp` 等路径（`smali/ex5.smali:28746–28984`）。

因此标准 ARTIST 在该分支确会变成当前歌词行，也会令桌面现有 `Song.same` 把每句歌词视为变化。这里只证明 0.0.13 存在且可达此分支；缺少今天 req10 同次原始 metadata，不能认定今天的 `artist_mismatch` 就由它造成。标准 TITLE 没有在这条分支被歌词覆盖；今日 `title_mismatch` 仍保留其原始原因边界。

extras ARTIST 的抗污染链已核实：`oy0:2375–2400` 直接读原 `Song.c` → `mj8.c` → `kj8:80` 读到 `v3` → `kj8:515–523` 原样传入 ready 发布 `lj8.d` → `lj8:145–162 putString`。该链没有从可能已污染的 `metadata.artist` 回退。候选身份头与文档采用独立门：原 artist 投影可来自严格合格的 ready/loading/unavailable 同 ID 身份头；文档仍须 ready 并通过既有 parser。具体门见 `CANDIDATE-DESIGN.md`；不修改源 controller、原始 metadata 或任何控制字段。

## 5. 收藏/模式广播与 metadata 合同未发现需放宽之处

- 当前 receiver 与 `PlaybackService` 的 manifest 端点符合文档；控制 action 与 desktop 端点相符，receiver 无新增 permission。
- `wj8.D0` 发布 metadata.VERSION Long1、FAVORITE Long0/1（可缺失）、REPEAT_MODE Long0/1/2、SHUFFLE_ENABLED Long0/1、PLAYBACK_MODE String off/all/one/shuffle，及 HeartRating。legacy `ra4.k` 把 Number→long、CharSequence→text 展平为系统 metadata 顶层键（`smali/ra4.smali:2997–3658`，extras 遍历3511–3644）。文档提示从 metadata 顶层而非 controller.extras 读控制信息正确。
- `ci4.k0` 把 request_id/command 带回，自定义 reply_action/reply_package 与桌面请求一致；`uv6.a` 的 mode 映射与桌面一致（off=repeat0、all=2、one=1、shuffle=2+true）。
- favorite 先捕获当前 Song，再异步获取控制器并执行 DB 更新；请求没有 expected-mediaId 原子前提。因此桌面实时前查只能收窄“点击→源端捕获 Song”的竞态，不能消除它。reply 保持 ACK-only；实际状态仍由同曲目 metadata 确认，不能据回复冒充播放或收藏事实。
- `onDestroy` 会取消收集/延迟任务、重置歌词发布与快照，释放 session/player（`PlaybackService:1504–1990`）。`onTaskRemoved` 是否停止取决于前台与 playWhenReady（2431–2581）。仅 active session 并不能证明显式 PLAYING；本桌面的 null/STATE_NONE/STOPPED 门不能放宽。

## 6. 桌面精确接缝与不变合同

- `BrowserSession` 是当前合法 controller 的入口；metadata/state callback 在 `valid()` 后发布，当前没有 onExtrasChanged。原始 metadata 还用于 delegate 对账，必须保留原样。
- `ExternalLyrics` 在当前 Binding/stamp/token 下以双 metadata 围栏、本地 Track 代次、实际播放状态/时钟、awaitCommand、取消/晚到结果门管理经验文档。原注释已明确双 getter 不是源端原子事务。
- `McLyricEngine` 外部音源分支清 OEM track 并转到 `ExternalLyrics.present`。把新 extras 接进 `NativeLyricAdapter`/`LyricProtocol.connect` 会错误混入 OEM 入口。
- `LyricProtocol.Session.submit` 要求 exact Track 对象、严格递增 seq、真实发送 elapsed age≤5秒、显式状态/单位；V1 extras 没有这些字段，候选不能编造。
- 禁止改变 SourceRuntime、Owner/Follower、严格协议、身份/权限/唯一 token、成员/lease、命令、播放和现有 parser 上限。只读文档不能提升路由或播放权力。
