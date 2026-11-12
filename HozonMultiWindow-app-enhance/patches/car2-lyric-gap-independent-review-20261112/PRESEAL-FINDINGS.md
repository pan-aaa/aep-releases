# 预封存路径审阅：待作者核对

2026-11-12。本文件是针对尚未收到作者SEAL时的只读路径发现，不是正式接收结论。最终须绑定封存字节重核；如果作者修订，应验证最终编译/回读与新字节一致。

## F1 / P2：合法rest在内部历史供词暂停退休时仍会丢失邻句

目标计划明确：暂停且有效歌词/位置存在时保持当前位置、取消纵向动画后定格。当前 `LyricHost.java` 的rest路径最后 `return !rest`，`McLyricEngine.render` 据其返回值赋 `providerDocumentPresented`，因此有效timed文档到达rest索引且没有nativeWindow时，此标记为false。

`McLyricEngine.pauseDocumentAvailable` 仅接受 `providerDocumentPresented || nativeWindow != null`。于是此时即使有原请求的已接受有效文档、确认暂停样本、相同selection/session/track/position，`retireHistoricalPause` 的最后一项也拒绝保留。原 `HistoricalLyricProvider.Run.observe` 在同一暂停样本超过5000ms后调用该退休接口，失败则 `run -> close -> Session.close -> McLyricEngine.disconnect` 清除providerDocument。结果是邻句可先显示，暂停约5秒后仍被清掉；并非只有180ms动画定格。

这不是允许rest调用 `ExternalLyrics.frameDrawn` 的理由。应把“真实当前唱词确认”与“同身份、有效rest文档的显示保留资格”分开，仍保留原暂停样本、选中源、会话、holder、文档及position的所有门槛。候选中的rest当前唱词确认应继续为false。

预审读取源：`java/com/hozonauto/netahome/dockcard/media/McLyricEngine.java` SHA256 `db6d556889c70f624268a6f52aae5585097f6eb692646caa9d802c7d2cb4658e`；`LyricHost.java` SHA256 `c02131810373318505507b9615a559e7f6c9e39adbfc84f04b59f6b5f749baa9`。原生产 `HistoricalLyricProvider.java` 的observe/run/close及 `LyricProtocol.Session.close` 只是读路径，未执行应用或构造歌词/事件。本轮未据此宣称实际车2已发生该暂停场景。
