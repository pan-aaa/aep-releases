# 循环与收藏按钮：当前实现核查

2026-11-10，主线只读核对当前生产源码；未修改应用或设备。用户询问切源后按钮缺失的原因，本记录不等于已批准统一五按钮布局。

## 已证实的控制路径

- `SourceRuntime.handleClick` 对外部音源只处理播放/暂停、上一曲、下一曲及打开应用；进度由独立拖动入口处理。
- `BrowserSession.command` 将这些命令发送到当前连接的 `MediaController.TransportControls`，当前没有循环、收藏或自定义 action 的发送分支。
- `SourceCard.external` 直接隐藏 `dock_card_btn_loop` 和 `dock_card_btn_list`。因此当前不能把按钮消失解释为已经探测到播放器不支持；这是适配层尚未实现这两项的明确范围。
- 原厂点击路径通过 `MediaStatusManager.controlChangeRepeatMode` 与 `controlChangeFavState`，最终调用车机媒体服务 `IMediaSourceCommonCMDAidlInterface.setRepeatMode(III)`、`setFavState(IIZ)`。收藏取反依据 `CardMediaInfo.isFav()`；循环依据原厂缓存模式切换。最终显示与服务回传状态相关，静态接线不能证明设备命令执行成功。
- 原厂命令入口有 `SourceRuntime.oem` 校验，异步任务有选择代次守卫；不能把第三方负数 UI handle 送入原厂 sourceId 参数。

## 原厂位置复用

`DockCardMediaHolder` 当前 QQ、网易分支展示循环和收藏。网易 `subType=1` 时禁用上一曲与循环；USB 的 `dockCardBtnList` 是打开列表；云听把 `dockCardBtnLoop` 位置用于列表入口，收藏仍走收藏命令。不能将同一位置在所有音源上都描述成相同功能。

## 待实施的能力接入边界

1. 对每个实际音乐软件记录可读取的当前循环/收藏状态、合法可发送的修改命令，以及修改后的状态反馈。先从已获准取得的公开会话或本地 APK 资料取证；不假定所有软件共享同一语义。
2. 收藏不是已确认的通用 rating 映射，必须核实播放器的实际实现和曲目身份；不能收到任意 custom action 或相似图标就认定支持。
3. 切源、切歌、会话销毁、权限丢失、应用替换时撤销旧能力与未完成请求，防止控制旧播放器或旧曲目。
4. 确认合法契约后再形成隔离候选并按当前静态门禁验证；最终反馈以播放器返回状态为准。暂未证明支持的项目应如实说明，不生成假状态或仅补可点击图标。

此项保持工单10开放；未改 V216 冻结、签名 APK 或 AEP，不宣称已修复。
