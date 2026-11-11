# 同一播放器被清理后重开：原音源跟随任务新增场景

用户事实（主线转交，2026-11-11）：车1 V218，在当前音源软件播放时软件被清理；重新打开该软件并播放后，卡片不跟随播放状态、无歌词；手动点击卡片一下才恢复。

用户后续补全：播放器为吒友爱听，清理方式为手动内存清理。其余事实相同。

待定：发生时间、点击位置（卡片主体/音源选择/控制按钮）、是否每次可复现、旧新 session 的同刻证据。不得据此认定 state=null、destroyed 或 token 更换是根因。歌词现象与同一绑定链一起追踪，不另开重复根因。

仓库已存在实际安装件研究，已复制至 lifecycle-evidence/REPORT.md 及对应命令摘要：车1安装件标签吒友爱听，包 io.neta.music，0.0.4/code4，APK SHA256 6f384090c2f9d9177a912088db1c80fbc6b98d3fb5a66c45cc87201134d86891；服务 io.neta.music.playback.PlaybackService，声明 androidx.media3.session.MediaSessionService，未声明旧 MediaBrowserService / MediaLibraryService。来源为既有只读 pm path/pull/aapt2/Manifest 核对，不是本轮设备操作，也不是依名称猜包名。本轮未重新取包；该历史研究不证明本次故障时安装件仍相同。

本轮先交同次缺 state 诊断候选，保持 fail-closed 与首 null 即返回。不改冻结生产、设备或完整包；若出现可证明的生命周期修复，需要另目录候选与实际验证。旧 reason9 和稍后网易 state=null 的快照没有同次关联。

原未完成项继续保留：诊断实现、独立 schema/导出器、SDK/D8、ABI/汇编回读、静态边界与封存；真实缺 state 正样本、故障播放器与时间、重启后无需点击恢复的实车验收仍未完成。

## 已静态核对的生命周期链

以下引用以本目录 baseline/project/target/java/ 快照为准，宿主点击入口在 lifecycle-evidence/DockCardMediaHolder$5.smali（onClick，原宿主委托类），音源重选入口在 DockCardMediaHolder.smali；不是实车时序。

1. SourceDiscovery.scan 同时发现旧 Browser / Media3 声明，但只有旧 android.media.browse.MediaBrowserService 才写入 browserClass。Found.register → SourceCatalog.register 为 io.neta.music 建立 app:io.neta.music 的进程内负数句柄，没有对应 OEM ID。Media3 声明本身不直接作为旧 Browser 端点。SourceAvailability.browserRejection 对空 browserClass 返回服务不可用说明，BrowserSession.connect 随后 compatible；权限与包身份通过时，publicRoute 从 getActiveSessions 中选该包唯一 token，并注册会话列表及 controller 回调。故本安装件的当前通用接缝是已授权公开 MediaSession 条件回退；实际列表是否已加入与授权仍需故障现场确认。

2. PlaybackSourceFollower.Watch.onSessionDestroyed 置 destroyed、撤销同 boundToken 的自动绑定并 request(0)。packagesChanged 置 replaced，只由原有包广播触发，手动内存清理不等于收到包替换广播。read(true) 先删除 raw 列表已不包含的旧 token，再为新 token 创建 Watch/注册 callback，随后 identity、state、唯一 PLAYING/同包 token 与 joined 校验。150ms 确认后 SourceRuntime.followPublic 可绑定新 token。相同包名不会使它沿用旧 token；如果 raw 仍含 destroyed/replaced Watch，会先拒绝 identity；若已通过 identity 的任何 Watch state=null，会立即 reason9，之后 token 的播放状态不再读取。当前诊断正是记录这一首阻断点，不能将其归给吒友或同刻另一播放器。

3. BrowserSession.onSessionDestroyed → fail → close，会注销 controller 和 active-session listener、清 metadata/state、ExternalLyrics.close(stamp)。旧 BrowserSession 自己不会在 close 后监听新 token。自动恢复依赖独立 follower 仍 active 且后续扫描通过。SourceRuntime.followUnavailable 只撤销已自动绑定的 followedBinding/followedToken；手动 Browser 路由不是全量自动重连保证。followPublic 对已关闭 browser 不会走 matchesToken 快捷返回，会重新 followSelection/select → 新 connection stamp → connectObserved → attach/publish。旧 stamp 的异步结果被 SelectionGuard.accepts 拒绝。

4. SourceRuntime.bind 的 detach 回调 stopFollower/closeBrowser/reconnect stamp/clear，attach 在同一绑定 root 和 owner 存活时 reconnect/startFollower。followerActive 还要求 card attached、directoryRoot==card.root、holder 非空。缺少本次 attach/helper/root/回调证据，不能假定重启时这些条件成立或失效。

5. 宿主 DockCardMediaHolder$5.onClick 的点击 hook 进入 SourceRuntime.handleClick。若点击主体/封面 → open(current.uiId)；open 成功 startActivity 后发现 browser==null 或 closed，执行 reconnect。reconnect 关闭旧连接、增加 connectionEpoch、清显示、新建 BrowserSession/connect/render。音源重选入口 selectExternal 也调用 reconnect/open；播放按钮走 control，具体恢复链取决于用户点的位置。MediaStatusManager.openMusicApp 的外部音源 hook 同样路由 open。只凭“点卡片”尚不能断言是哪一条触发。

6. BrowserSession.attach 注册新 controller callback，读取实际 metadata/state；publish 验 stamp/身份/token 后 ExternalLyrics.observe，再 sink.changed 更新卡片。ExternalLyrics.observe 在 stamp 或 token 变化时 stop 旧 Binding、创建新 Binding、refresh；close 只关匹配 stamp，Binding.valid 还验当前代次和真实包/token。故“状态与歌词一起恢复”与同一重连链一致，尚无证据表明它们有两个根因。经验搜词及显示仍有自己的成功条件，重连不保证一定有歌词。

## 当前结论与依赖

静态证据确认点击有额外重连机会、旧连接销毁会关监听、独立 follower 存在新 token 重新发现链；没有同刻日志证明具体断在哪一步。不凭描述给生命周期修复，也不新增另一候选目录。需要下次获准场景的播放器/时间、点击位置、旧/新公开 session 及关联 reason/selection/connection 记录，才能分清 follower 阻断、未 active、旧连接未替换或歌词下游失败。现候选仅增强首 null 的归属证据，不覆盖销毁全过程、不保证闭环该重启问题。

## 独立 follower 与 io.neta.music 成员条件的复核

- BrowserSession.fail/close 关闭的是该 BrowserSession 的 controller、监听和歌词 Binding，没有调用 stopFollower，也没有把 SourceRuntime.follower 置 null、清 card/holder/directoryRoot。SourceRuntime.followUnavailable 同样不 stopFollower；正常 attached/root/holder 条件维持时，followerActive 在 Browser 关闭后仍可为 true。run 的 finally 固定 request(2000)，活动会话回调 request(150)，Watch 销毁 request(0)，均在原有主线程调度链。这里证明的是静态可达与守卫条件，不是故障时 active 实测。
- 两条同包新 token 路径均已存在：旧 token 不在下一 raw 列表 → 释放旧 Watch → 新建 Watch/registerCallback → identity/state/unique/joined 校验 → 150ms确认 → followPublic；Browser 已 closed 时 matchesToken 返回 false，因而不会保留旧关闭连接，会 followSelection/new BrowserSession/connectObserved。Browser 的旧监听已注销不妨碍这个独立链；仅由“close注销listener”不能静态证明系统缺重连。
- SourceCatalog 静态 OEM 仅1..10，包名为空；io.neta.music 由 Found.register/SourceCatalog.register 的通用 app 分支加入，oemId=0，因此 external()=true。SourceDirectory.membership 持久保存 managed_apps_v2 的 package/service/signer；members/merge 恢复它，再把进程内 uiId 放入实际 helper.iconList。followJoined 取此实际列表并通过 SourceCatalog.byUi 映射 key，覆盖通用 io.neta.music；它不因 Media3 或名称自动成为已加入。这里没有读取故障车私有偏好或实际列表，不声称它当时必然 joined。来源研究的“原厂音源”名称也不能将此通用 app 行映射为 OEM sourceId。
- 任一前置条件（followerActive、MEDIA_CONTENT_CONTROL、catalog entry、实际 joined、所有 Watch identity、首null前缀、唯一 PLAYING/同包 token、手动 suppressed/oemConflict、连接身份/异常）不满足都可能阻止重建。新 token 或 null state 目前只是需要证据的分支，不作根因结论。read 中 reason9 也可能来自其他包的首阻断者。

因此本轮没有静态闭环证明“缺少重连实现”，不制造生命周期修复。后续只在明确断点成立后另目录提出最小候选，不能以本报告放宽 fail-closed。
