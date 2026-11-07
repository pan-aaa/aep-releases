# 车机四音源接口取证与严格防串词接入（2026-11-07）

用户已明确选择“保持严格防串词：补齐播放器或媒体服务的带身份供词接口”，并提供车机 `10.66.40.10:35555`，指定调查网易、QQ、汽水和风火轮。该决定替代此前待选路线；不接受把无身份回调按到达顺序包装成可信供词。用户提供安装清单是调查范围，不等于四个应用已经实现统一协议或获得永久供词授权。

本轮已实际连接、读取包信息和瞬时媒体会话、拉取四播放器及原车媒体服务 APK，完成五包验签和十六 DEX 的定点反汇编。没有启动应用、控制播放、安装、广播、读取私有缓存、提权或改变车辆状态。V2.0.6 采集包与生产代码保持不变。原始 APK、完整检查输出留在工程 `.work/lyrics-device-20261107T141239/`；[证据清单](../evidence/lyrics-device-interfaces.json)记录包摘要、证书、DEX、二十一份原字节方法片段及工具故障。

## 已安装版本与证据边界

| 音源 | 实际包名 | 当前安装版本 | 已定位路径 | 严格供词现状 |
| --- | --- | --- | --- | --- |
| 网易云音乐 | `com.netease.cloudmusic.iot` | 6.2.81 / 6002081 | MediaSession 事件、整词回调、主线程投递 | `wt_music_lyric` 有 MEDIA_ID，但发布前重新读取当前身份；还不能直接接入 |
| QQ 音乐 | `com.tencent.qqmusiccar` | 3.16.0.2 / 3160002 | `QQMusicApiService`、`getLyricWithId`、原车调用者 | 有按歌曲 ID 查询的真实入口；桌面调用权限、当前运行分支及合法使用范围尚未验明 |
| 汽水音乐 | `com.luna.music.car` | 1.1.35 / 101035 | MediaSession 元数据、受权限保护的 MediaBrowser | 当前找到按配置将单句写入 TITLE 的路径，未找到可直接采纳的完整带身份歌词合同 |
| 风火轮音乐 | `com.fenghuolun.audio.player` | 3.2.101-car / 331003 | MediaSession `LYRIC`/`LYRICS`、React Native → 显式服务命令 | 整词命令只有文本，接收端与当前 MEDIA_ID 组合；源头身份不足 |
| 原车媒体服务 | `of.mediaserver.hz` | 1.1.77 / 10177 | QQ SDK、网易 MediaSession SDK、桌面 AIDL | 桌面 `onLyricChanged(int,List)` 仍没有曲目身份 |

这些是安装快照的版本，不是厂商最新版本。网易和 QQ 的 `dumpsys package` 同时列出了旧系统预装件，本表只采用 `pm path` 指向的活动 APK 与其包内版本，未把旧版本当作当前版本。

五个本地 APK 的 `apksigner verify --print-certs` 均退出 0。拉取均退出 0，但后续远端 SHA-256 复核时 ADB 设备已不在列表，重连超时 10060。故“本地 APK 验签通过”和“远端摘要尚未复核”分开记录；脚本中的临时 `deviceHashMatches=False` 来自无设备错误，不是摘要冲突证据。

只读运行观察显示：桌面 UID 1000 已有 `MEDIA_CONTENT_CONTROL` 和跨用户权限；网易用户 0、QQ 用户 0/10、风火轮用户 0 有媒体会话，当时未见汽水会话。该观察来自成功命令的工具输出，未保存完整原始 dump；不能升级为歌词同步、播放可用或所有用户选择规则的证明。尤其 `active=true` 不表示正在播放，包名也不能唯一决定用户与会话。

## QQ：存在可绑定请求身份的上游入口

原车 `QPlayControl$7.onReturn(Bundle)` 保存请求 `params`，成功返回后将 `params.songId` 与当前歌曲 ID 比较，不同即返回；成功歌词来自 `data` 字段。原车并非只能取得桌面那种无标识歌词窗口，身份在原车转发层被丢弃。

当前 QQ 安装件真实声明导出的 `com.tencent.qqmusiccar.third.api.QQMusicApiService`。`getLyricWithId(String,callback)` 的基础实现按 `|` 拆分 ID、把首段解析为 long，再调用 `getLyric(long,callback)`；后者进入 `ThirdApiDataSource` 和 `IMainService.getLyric(long)`。接入必须保留来源返回的完整 ID，不能把标题当 ID，也不能未经核对自行拼接格式。

`QQMusicApiImpl` 的普通请求经过调用 UID → 包集合 → OpenID 权限检查，拒绝码包含 `5 / No permission!`。导出服务没有声明组件 permission 不等于调用已获准。权限检查还可能触发厂商授权流程；本轮未绑定或调用接口，也未替用户申请授权、复制原车凭据或冒充包名。多处 `SwordProxy` 可替换运行实现，离线基础 DEX 不能保证当前分支行为。

下一接入条件：用桌面的真实调用身份核实厂商允许范围，确认请求/返回数据与状态的对应关系；每次请求保存不可变的 `user + session + source + track + generation + requestId`，返回只投递到原请求，不从“此刻当前曲目”补写身份。切歌、切源、断连或重新连接即使歌名相同也必须使旧请求失效。歌词查询成功并不同时认证独立的进度回调，进度仍须另建可信同曲快照。

## 网易：带 MEDIA_ID 的事件仍存在身份重新绑定缺口

已追踪的成功歌词路径为：

1. `vc.j.c(musicId,LyricInfo)` 比较加载结果的 `musicId` 与当前请求 ID。
2. 比较通过后，把捕获了 `musicId` 和歌词的 `vc.j$h` 交给 `vc.j.p`。
3. `common.e.d(Runnable)` 无条件 `Handler.post`；`vc.j$h.invoke()` 执行时没有再次验证当前请求，调用 `vc.k.a(原musicId,歌词,1)`。
4. `vc.g$e.a` 根据配置进入 `vc.g.L(state,lyric)`，此调用丢弃原 `musicId`。
5. `vc.g.L` 读取此刻 `vc.g.h.getAudioId()`（或 `s`），将它与歌词放进 `wt_music_lyric` 事件的 `MEDIA_ID` / `wt_music_lyric_obj` 字段。

因此在身份检查通过与主线程发布之间若发生换歌，旧词仍可能被赋予新 ID。这是明确的静态交错，不是已经在车上重现的故障。接收端仅比较事件 ID 与当前 ID 无法修复这一源头问题。旧 `get_lyric_action` 只发送字符串数组，更不能满足要求。

同一监听器还把原 ID 与歌词送给 `IIotServer.sendDirective("onLyric",map)`，但本安装件中的默认 `CarCommonServer.sendDirective` 直接返回 null，尚未建立可从外部订阅该调用的接口。不能把同进程插件方法当作已导出的跨应用供词服务。

下一补齐位置：从 `vc.j$h` 已捕获的 ID 开始，保留它直至可信传输；在主线程执行时再次核对请求代际；同曲重播和过时加载结果也要失效。仅在桌面或原车媒体服务末端补一个 generation 不足。播放器补丁需独立保存输入与逐方法合同；本轮没有修改该播放器。

## 风火轮：整首歌词可读，但身份必须在生产端补齐

`MusicMediaService$Companion.updateMediaSessionMetadata` 在同一元数据对象写入当前 `MEDIA_ID` 和 `android.media.metadata.LYRIC` / `LYRICS`，这是现成的传输线索。继续上溯发现：

- `FloatWindowModule.updateLyricFull(String)` 仅投递 `UPDATE_LYRIC_FULL` 与 `lyricFull`。名为 `sendBroadcast` 的辅助方法实际构造指向 `FloatBridgeService` 的显式 Intent 并启动服务，没有调用 `Context.sendBroadcast`；[补充方法证据](../sources/lyrics-device-20261107/fenghuolun-service-delivery.smali)及[来源摘要](../sources/lyrics-device-20261107/fenghuolun-service-delivery.json)修正早期仅凭方法名写成广播的描述。
- `FloatBridgeService.handleCommand` 接收该动作后直接替换 `currentLyricFull` 并发布当前元数据，没有读取歌曲 ID 或请求代际。
- 独立 `UPDATE_SONG` 才写 `currentMediaId`，ID 变化时清旧词；这不能识别随后到达的旧词。
- 另一路命令接收器采用没有 permission 参数的动态注册，与上述显式服务投递分别记录；本轮没有实施伪造广播，也不据静态声明宣称攻击已成功。

不能仅因为最终元数据同时含 ID 和文本，就把它当作源头已经绑定。下一补齐应在歌词异步结果生成处携带原曲目身份，经 React Native、Intent、服务至元数据完整保留，接收端先验证再写入。歌词桥输入还需收紧到应用自己的发送者/可信 Binder 通道。APK 内主脚本是 Hermes 二进制，本轮未完成其异步生产链分析，不把一次字符串搜索无结果写成“没有检查”。

## 汽水：区分标题替换与真正供词

`CoreRemoteControl.update(context,MediaMetadataCompat.Builder)` 总是从队列项写 `MEDIA_ID`。蓝牙歌词配置开启且有内容时，`TITLE` 使用当前单句，`ARTIST` 另组合原题名与通知文本。当前缺少对外的歌词状态、句时间、完整文档及版本标记，正常歌名也可能长得像歌词；接入不得靠“标题变化”猜是哪一句或是哪一首。

已注册的 `MediaBrowserPlayerService` 要求 `com.luna.player.permission.MEDIA_BROWSE`，`onGetRoot` 还有客户端包名检查。此处尚未验证桌面获准绑定，不能删权限、修改包名或把它当作任意应用可访问。没有找到完整歌词入口不等于汽水没有歌词或永远不能接入；应继续查合法供词协议或在生产端补充统一接口。当前先按规格的曲目信息回退等级记录，不能计入同步歌词通过。

## 接下来实施的共同约束

用户已决定严格路线，后续实施按以下合同推进；这是设计约束，不是本轮已上线功能：

- 每个事件携带生产时捕获的来源、用户、播放会话、曲目实例、序号和单调时间。异步加载再带请求 ID。跨 Binder/线程队列只传不可变快照，消费时复核整套身份；禁止读当前曲目给旧事件补身份。
- 连接由真实 UID 与应用证书建立，包名字符串、action、同 system UID 都不能单独证明供词者身份。用户驻车在现有设置入口确认应用与音源；授权与签名绑定，卸载、替换签名、撤销或租约超时均失效。
- 序号只在同连接/曲目实例内严格递增；重连分配新实例。文档、播放位置、状态及清除消息都带身份，不能把无标识 OEM 进度混进严格文档。
- 单位显式毫秒；使用完整 LRC 文档时由已认证的播放位置定位，暂停不外推，seek 立即使旧位置失效。空词、无权限、无接口、过期或断连回到当前曲目信息，不复活旧词。
- 原车 1/2/5/8 等 sourceType 与外部应用命名空间分开管理；必须核实真正当前媒体源和用户，不能凭包名或“第一个 active session”接管卡片及播放按钮。
- 统一接入优先复用宿主原已注册服务的独立 action 或可信媒体会话传输。AEP 挂载不保证新增 Manifest 组件刷新；不得仅新增声明就声称接口可达。具体 wire 格式、授权 UI 与宿主逐方法接线仍须随实现完成。

工单 10 继续 open。现在已把“找不到首个应用”的缺口推进为四个具体安装基线、真实接口及最小补齐点。QQ 优先核实合法调用；网易、风火轮需要源头身份链补齐；汽水继续查供词能力。此前五源十六类候选仍不能直接生产接入，统一外部协议、歌词 UI 与运行场景也不因本次取证而自动通过。
