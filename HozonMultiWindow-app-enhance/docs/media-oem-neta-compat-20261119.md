# 原厂冷启动与吒友歌词兼容

记录日期：2026-11-19，后续集成于 2026-11-20。当前结论分为原始代码证据、已经集成的静态结果及尚未执行的实车验收，不能互相替代。

## 原厂卡片逻辑补查

以前查过原厂 source/metadata 跟随，但未完整交叉检查这次的初始化、两个偏好恢复及服务连接回灌组合。本轮直接核对 `input/original.apk` 的原厂 DEX；未把增强 APK 的解包结果当成原厂。

原厂恢复路径是：管理器从 `media_sp/last_media_mode` 恢复音源，helper 初始化后触发同源初始选择，随后服务连接 worker 按管理器当前音源调用 `setMediaSource` 和 `getMediaInfo`，再由原回调更新卡片。原厂 Activity 的 onResume 没有补读媒体快照。

补查确认缺陷 C03：增强层自动跟随 B 会保存新的 `selected_key=B`，而原厂旧偏好仍可能是 A；冷启动后卡片恢复 B，管理器却保留 A，连接 worker 便向 A 发切源和取快照请求，B 的选择门会拒绝异源元数据。这是静态可达缺陷，尚未证明它对应某台车某次偶发故障，也不能断言之后不会被真实通知恢复。

选定修补边界：恢复 OEM 选择只同步当前进程投影；服务连接使用绑定当前选择、卡片租约、接口、Binder 和连接代次的不可变计划。恢复和自动跟随仅查询快照，真实显式选择才保留原连接的切源语义。服务先连时等待真实恢复与 attach；切源、detach、解绑、死亡和销毁撤销旧计划。已进入 Binder 的调用无法原子撤回，返回结果仍须重新检查资格。

此文创建时 C03 仍在隔离实施，不能记为已修复。原件证据和设计见 `patches/oem-coldstart-audit-20261119/REPORT.md`、`C03-DESIGN.md`；候选见 `patches/oem-coldstart-compat-20261119/author/`。

## 官方歌词协议及获取策略

官方仓库为 <https://github.com/neta-is-ok/neta-car-music>。本轮固定核查 commit `4b7c9d7aba59d4d3596b95babd1fc4b08e6f1d2f`，提交时间为 2026-11-19 22:23:31（北京时间），README 标识 0.0.14；此前实车读取的是 0.0.13，不能混作同一版本。完整 978 文件清单和 Git blob/SHA256 证据见 `patches/neta-upstream-contract-audit-20261119/root/UPSTREAM-SNAPSHOT.json`。

一手实现位于 `SessionLyrics.kt`、`PlaybackService.kt`、`MusicViewModel.kt`、`Models.kt`、`LyricsFallback.kt` 和 `OnlineLyricsSources.kt`。

- 开启通知栏歌词后，metadata 的 ARTIST 可能是当前歌词行；不能拿它代替真实歌手搜索。
- 会话 extras 发布 Long 类型 VERSION=1、与当前 metadata 完全一致的 MEDIA_ID，以及 loading、ready、unavailable 状态。原歌手 ARTIST 可选、可为空；ready 的完整同步 LRC 仍可有效。
- 歌词发布整篇普通 LRC，不逐行截取；原有矛盾 ti/ar 标签会保留，消费端应拒绝而非改名掩盖。
- 获取优先采用原平台或本地有效同步歌词，缺少时才走多源在线兜底。成功缓存绑定 source/id/name/artist/album/duration，失败不长期负缓存。
- 上游单 HTTP 4 秒、总 24 秒是它的内部预算。桌面直接消费其源文档即可复用这套策略，不复制模糊评分或更改桌面已有请求预算。
- 协议没有 revision、seq 或发送时钟；本地双读只能排除已观察到的不一致，不能证明原子快照或排除未观察到的 ABA。

## 歌词适配内容与集成状态

r3 候选只改 `ExternalLyrics.java` 和 `NetaSessionLyrics.java`：必需协议头与可选原歌手分别准入；同 ID 的 ready 文档允许缺原歌手；双读原歌手变化清掉歌手资格而不继承旧值，正文变化清掉文档；未知原歌手绝不拿歌词行发起搜索。

首次同曲 loading 给固定 2 秒宽限，重复 extras/状态变化不续期；extras 回调被动读取，不发搜索或重试，也不反复推迟已有观察定时器。宽限结束后的下一次既有主动观察才可能按原资格和预算兜底，仍可能有接近 1 秒的轮询余量及调度延迟。ready 恢复优先接管并退休旧请求/帧。明确矛盾的有界 ti/ar/length 标签被拒绝；缺标签本身不拒绝。

保留现有身份、签名、权限、成员、唯一会话、播放状态、选择代次、租约、命令确认及 parser 容量边界。r1/r2 因主线程重复正则/歌手分词开销被拒，r3 改用预编译分隔器和一次归一化；旧失败与拒绝记录保留。

r3 已正式集成：49 份源码、211 个生成类与已审隔离候选逐字节一致；7 个原始类变化中 3 个存在执行变化，其余仅调试行变化。11,316 个实际宿主定义与 6,270 个 SDK 定义检查无 ABI 错误或未解析成员，211 类 API28 严格回读无差异。两路正式产物接收通过，完整 14,737 项生产库存及 3 处无关修改已复核。`release-plan` 仍为 `reviewed=false`，252 项累计允许变化及 14 项历史保护保持。结果见 `patches/neta-upstream-compat-mainline-20261119/INTEGRATION.json`。

## 仍需真实运行核验

当前新代码尚未在车上运行。现有车端证据仍属于 V223；本轮静态验证不等于最终 APK/AEP 通过，更不等于达到出包条件。

需要覆盖自然冷启动（不同新旧恢复源、服务早连/晚连）、自动跨源与显式选择、detach/重建/重连，以及吒友 ready/loading/unavailable、通知栏歌词开关、原歌手空值、晚到歌词和源文档恢复。无法通过静态检查关闭的还有现场歌名歌手不符、候选不唯一/多个 PLAYING、网易 active/null，以及尚未捕获的暂停五秒清词现象；收到复发日志或事件区间后继续核验。

本记录不包含新完整 APK/AEP、安装、重启、播放控制、发布、单元测试或合成媒体事件。
