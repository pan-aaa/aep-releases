# 网易请求源头身份补丁

适用本地已取证网易 `com.netease.cloudmusic.iot` 6.2.81／6002081；APK、签名和方法摘要见 `patch.json`。这是**本地可审查补丁**，未改安装播放器、未申请权限、未生成播放器 APK/AEP，也未接入桌面生产。

2026-11-08：新增 `vc.g$b.onCommand` 入口一条调用，目前共四宿主七方法。桥保留一份当前请求结果，支持带 process/song/playback/nonce 的同实例缓存重发及 begin/end 失效事件；不重查网络、不控制播放、不生成状态心跳。桌面接收和条件绑定已实现，完整合同及剩余源头缺口见[Session合同](../integration/NETEASE-SESSION-CONTRACT.md)。最新 verification 对应此增量，以下三宿主六方法说明保留原11月7日范围。

## 为什么要改播放器

原请求在 `vc.j.t(String)` 建立，`ui.c.c(musicId,LyricInfo)` 保留 ID，但 `vc.j$h` 主线程任务→`vc.g$e`→`vc.g.L` 丢失原身份，后面用当前曲目重新填 ID。桌面匿名 `onLyricChanged(int,List)` 无法补回已经丢失的信息。

本补丁新增一份 Java，生成五类；只修改三宿主六方法：

| 宿主方法 | 新行为 |
| --- | --- |
| `wi.j0.h0(...)` | 在替换曲目和数据源前创建本进程唯一播放代次，保存调用入参 IAudioInfo 的原 ID |
| `wi.j0.j(boolean)`、`reset()` | 先失效旧代次、当前请求、未投递事件 |
| `vc.j.t(String)` | 请求建立时捕获原 ID、播放对象和请求序号，包装 listener；记录真实返回的 loader task |
| `ui.a$a.c(String)` | 在实际网络加载起点确认该 task 属于这个请求 |
| `ui.a$a.a()` | 只在真实缓存命中分支确认该 task；共享旧加载的早退不确认 |

所有方法保留原寄存器数和未编辑部分。loader 仅弱引用 listener，因此桥保留当前一份强引用；包装器 equality 延续原 listener 的撤销语义。旧任务、旧进程/播放代次、重复回调和超时投递均不能覆盖当前事件。`LyricInfo.getId()` 必须匹配原请求 ID。

新事件通过既有 MediaSessionCompat 的 `sendSessionEvent` 发出，action 为 `com.netamade.lyrics.NETEASE_REQUEST_V1`。包含 version/process/songId/playbackGeneration/requestGeneration/issuedElapsedMs/completedElapsedMs/timeUnit/status 与可选 LRC；最多 65,536 字符，不写日志文件、不上传。这里的 process UUID 只区分进程重启，不是认证凭据。

## 本轮验证

`verification.json` 指向实际通过的报告。编译 stub 的公开描述符/静态属性逐项对照安装 DEX；stub 不进入新增 DEX。javac、javap、D8、五类闭包、寄存器/调用/字段检查及三宿主六方法隔离汇编通过。准备脚本初次遇 CRLF 和非唯一 move-result 定位时失败，已改为保留原换行、限定在指定 loader 调用后精确插入；没有降低唯一性或摘要条件。

## 仍不能发行的条件

1. 这只有请求结果，没有伪造进度、播放态或心跳。`wi.j0.N(JIJ)` 的 hash+bitrate 和匿名 `t0(int)`/`s0(int)` 不能区分同歌重播；`j0$b` 的状态任务也未携带源头代次。
2. 更底层 `NCMAudioPlayer.getCurrentPosition/isPlaying/getAudioPlayerState` 分别直调原生 getter，`getDataSource` 读取单独 Java 字段。`setDataSource` 先写 Java 字段再调 native，另有 preload 路径；没有同一原子快照。把 getter 首尾 ID 相同当作原子身份不成立。本轮不修改原厂 SO，不把轮询当前 ID 当成解决方案。
3. 已有车机只读观察确认桌面 UID 1000 获授 MEDIA_CONTENT_CONTROL 和跨用户权限，不能因本工程 Manifest 未单列请求就判断缺权。桌面仍需取得实际选定 user/session 的 MediaController，验证包签名、源映射及事件接收；当时网易会话 state=null、无 metadata，不能据会话存在推导同步已可用。本轮未加权限或借用原厂凭据；QQ 厂商接口的 OpenID 授权与 Android 媒体会话权限分别核实。观察出处见[接口调查](../../../../specs/enhancement-roadmap/research/12-lyrics-device-interfaces.md)。
4. 同 ID 原厂去重可直接跳过 `vc.j.t`。本轮已补同实例现有缓存的重发，不跨播放代次沿用：若新代次被原厂去重而没有新请求，就没有可重发的已确认结果，继续回退。重发不是重新获取歌词，也不能仅靠它续租 15 秒。

后续应由播放器正式提供带进程/播放/seek代次的原子状态快照，或在完整查清 native 数据源切换契约后另审最小补丁，再和本事件以及桌面 Session 连接。未完成这些条件时只能明确回退，不宣称严格歌词已可用。
