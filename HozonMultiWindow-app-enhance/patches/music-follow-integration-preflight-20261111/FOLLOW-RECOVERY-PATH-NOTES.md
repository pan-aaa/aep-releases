# 跟随恢复路径主线核查

本记录为生产只读核查，不是故障根因或修复交付。

`PlaybackSourceFollower.run` 在 `!active()` 时调用自身 `close()`；`close()` 不清 `SourceRuntime.follower`，而 `startFollower()` 只在该字段为 null 时建立实例。单独看这三处，可形成“已关闭实例仍被持有”的假说，但必须证明导致失活的可达调用顺序。

核查实际宿主后，不能把普通新 holder 构造当作这个假说的证据：`DockCardMediaHolder` 构造内先调用单例 `SoundIconViewHelper.init(context,binding)`，它经 `initSoundIconView/initSoundIconPics` 调用 `SourceRuntime.init`；同一构造末尾再调用 `SourceRuntime.bind(this)`。这些是顺序同步调用；新 owner 的 bind 会先 stopFollower 清空旧引用，不能擅自假定主线程 follower.run 在构造两处之间插入执行。已有 detach 回调同样先 stopFollower。对应读命令终态为8a0962/bcae16。

仍需核查同 holder 的其他 helper 重初始化入口、root/弱引用失效时的实际顺序，及现有可达Browser销毁后重发现链。当前 `followPublic` 在原 token不再匹配或browser关闭时会重建Browser，`onSessionDestroyed` 会失败关闭当前Browser，独立follower仍轮询，因此“缺少任何重绑实现”不成立。当前没有原故障窗口证据证明以上任一路发生。

不以放松身份、忽略null state、强映射OEM、延长时效或仅新增诊断作为修复。原作者继续①切源跟随及②吒友清理重开两个问题，root不并行改同一候选文件。③歌词由原歌词作者接续。
