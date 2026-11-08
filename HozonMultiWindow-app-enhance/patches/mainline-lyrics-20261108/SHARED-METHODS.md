# 共同方法的实际合并顺序

所有路径相对 target/decoded。53份方法原文、最终原文和 diff 见 methods/；总清单 hosts.json。以下11项是两个已封存方法清单的精确交集；不是发行清单粗对比。

| 路径 | 精确方法签名 | 合并后的执行顺序 |
| --- | --- | --- |
| smali_classes3/com/hozonauto/netahome/dockcard/media/DockCardMediaHolder.smali | `<init>(Landroid/view/View;)V` | 原字段初始化→歌词bind→SourceRuntime.bind；第三方最终显示由SourceRuntime接管 |
| 同上 | `updateMediaView(Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;)V` | SourceRuntime.renderExternal并在已消费时返回→歌词beforeHostUpdate→OEM更新→各出口afterHostUpdate |
| 同上 | `updateLyric(ILjava/util/List;)V` | 拒绝第三方期间匿名窗口→歌词beforeHostUpdate→OEM渲染→各出口afterHostUpdate |
| 同上 | `onMusicCardSizeChanged(Z)V` | 歌词restore→原大小卡逻辑→各出口歌词afterHostUpdate→SourceRuntime.refreshSelected最终显示 |
| smali_classes3/com/hozonauto/netahome/dockcard/media/MediaManager.smali | `setCurrentMode(I)V` | OEM 1..10白名单→歌词onSourceChanged→原缓存/回调；第三方由独立选择入口失效 |
| 同上 | `mediaInfoChanged(I)V` | 当前OEM音源过滤→歌词onMetadataChanged→原业务 |
| smali_classes3/com/hozonauto/netahome/dockcard/media/MediaStatusManager.smali | `controlMediaPosition(II)V` | 第三方分流并返回→OEM歌词onSeek→原命令构造→guardCurrent→排队 |
| smali_classes3/com/hozonauto/netahome/dockcard/media/MediaStatusManager$5.smali | `onMediaInfoChanged(Lof/mediaserver/hz/HzMediaInfo;)V` | 写缓存前allowOemInfo→歌词onNativeIngress→原元数据更新；封面Runnable由guardLegacy复核选择 |
| 同上 | `onLyricChanged(ILjava/util/List;)V` | 入口拒绝第三方→原回调清理→唯一queueNativeLyric；不保留原无界Runnable旁路。Engine再捕获/复核不可变选择Stamp |
| 同上 | `onMediaSourceChanged(I)V` | allowOemSource→onNativeIngress→原Runnable构造→guardLegacy→主线程执行 |
| 同上 | `onProgressChanged(I)V` | 原Runnable→歌词guardProgressTask→外层SelectionGuard.guardLegacy→排队；运行时先选择代次、后歌词身份/ingress |

歌词独有的 onPlayStateChanged(IZ)V 也增加当前OEM过滤；原方法无v参数别名，将locals从0增至1用于判定，保持p1/p2原值。Engine的PendingState/PendingNative额外绑定选择Stamp，refreshTrack/render在第三方选中时退出，不从OEM缓存构造第三方曲目。

本次生产沿既有historical经验路径。选择代次及本地Track对象可拒绝排队旧回调，不能证明切歌后才到达入口的匿名歌词或进度归属，严格source合同未因此通过。
