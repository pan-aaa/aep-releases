# 冷启动恢复链静态收口审查

2026-11-18。本报告只审查当前 Java 与宿主 smali，不操作生产、Git、设备、网络，不执行生成器、完整构建、单元测试或合成事件。主线声明基线为 `main 0bcf341563d84ad79a576a89b377c23f198d4e15`；本 worker 没有自行查询 Git。输入实际摘要见 `INPUTS.json`。

结论：新增确认一项静态可达的**持久成员意图丢失**，最小候选只改 `SourceDirectory.members()` 的恢复失败分支。它解决一次不可读结果永久删除已保存加入意图的问题，不保证当次 PM 恢复后立即重建实际成员，也不证明车1现场根因。车1实际挂载为 V223 的结论来自 root 的本轮只读取证；V225 和 11 月 18 日源码修订尚未在该车运行。本 worker 未读取源端原始日志或配置。

## 新缺陷 C01：一次恢复查询失败会持久删除用户已加入成员

精确位置为生产 `target/java/com/hozonauto/netahome/dockcard/media/sources/SourceDirectory.java:54-60`，尤其第 55 行的 `if(found==null) continue;` 和第 60 行的 `putString(MEMBERS,retained.toString()).apply()`。

静态因果链：

1. `members()` 从 `music_sources_v1 / managed_apps_v2` 读取用户已保存的 JSON 对象（51-54 行）。该对象保留用户选定的 package/service/signer。
2. `SourceDiscovery.restore()` 90-91 行进入 `inspect()`；94-110 行任一次 `getApplicationInfo()` / `getApplicationLabel()` 的 `NameNotFoundException` 或 `SecurityException` 均被合并为 `null`。现有返回值没有区分“确认卸载”与“当前用户不可见／读取被拒绝”。不是每种 RuntimeException 都被吞掉；其他 RuntimeException 会外抛，不能冒称全部异常都命中本链。
3. `SourceDirectory.members():55` 将该非空 JSON 对象从 retained 和 result 同时丢弃。单个合法已加入成员失败且没有其他畸形／重复对象时，retained 长度必然减少。
4. 第 60 行随即将缩减后的 JSON 写回 `managed_apps_v2`。这不是单次 UI 过滤，后续冷启动、reattach 或包事件执行 `members()` 时都已没有原对象可恢复。
5. `merge():109,123-145` 只把本次 returned joined 加入实际 `iconList`；`SelectedObservationOwner.membership():94-95` 撤销已不在成员中的意图；`SourceRuntime.directoryChanged():359-362` 可能进入 fallback。Follower 在 `read():239-249` 仍严格按实际 joined 拒绝，返回 `NOT_JOINED`，其 2 秒重试不读取已删除的持久成员对象。
6. `SourceDiscovery.scan()` 只是发现；`SourcePicker.Rows.getView():97-112` 要用户主动点“添加”才调用 `membership(...,true)`。包事件、重新发现、重新创建 helper 不会凭空重建已经删除的用户加入对象。因此 PM 后续恢复本身无法恢复该持久成员；用户重新添加是现有唯一重建入口。

本链证明“只要合法已保存成员的这次 restore 返回 null，就会持久丢失加入意图”。本报告没有证明车1曾发生这种返回值，也没有把 `NOT_JOINED` 单独解释成该根因。

## 正常对照、卸载与主动移除

- 正常恢复：同一个 saved row 经 restore 成功后，只使用保存的 service/signer 注册外部目录项（`SourceDirectory:56-58`）；实际 availability、known signer、UID、用户、唯一 token、selection/connection/proof 门随后仍要逐层通过。
- 用户主动移除：`SourcePicker:112 → SourceDirectory.membership():91-100` 在用户点击时按精确 package 从 saved rows 删除。候选保留这条唯一主动撤销用户意图的路径，未新增任何自动加入操作。
- 确认卸载：`SourceRuntime.PackageReceiver:298-311` 不读 action、`EXTRA_REPLACING` 或卸载终态；`registerPackages():982-989` 为 ADDED/REMOVED/REPLACED/CHANGED 共用接收器。当前没有“明确非 replacing 的 REMOVED 才精确删除成员”路径。旧实现实际上依赖后续 PM restore 的 null 间接清理，无法在此分支分辨暂时不可读。
- 候选选择保留过去的用户加入意图，但本次失败的 row 仍不进入 returned joined 或实际 iconList。真实卸载仍受 installed/identity 门拒绝。**同签名重装之后，若后续 merge 恢复成功，旧用户加入意图仍在；这是相对于旧隐式清理的语义变化。** 它不承认任何新 UID/token，也不修改既有意图锚点；重装是否应撤销加入意图属于后续独立产品／生命周期设计，当前候选不新增卸载监听处理。
- 若未来要求“明确卸载即忘记用户加入”，应独立设计真实 REMOVED、replacing、用户、receiver 缺席时窗和持久签名约束；不能再把本分支不可读等同明确卸载。当前不扩实现。

## 最小候选与范围

`candidate/SourceDirectory.java` 是唯一候选文件；`before/SourceDirectory.java` 是本轮读到的生产前像；`candidate.diff` 给出精确差异。只将 null 分支改为保存原对象到 retained 后继续：

```java
// A failed restore does not revoke the user's saved membership intent.
if(found==null) { retained.put(row); continue; }
```

失败对象依旧没有 `SourceCatalog.register()`、`result.add()` 或实际 iconList 权限；没有绕过 installed/enabled、固定签名/UID、全局 PLAYING、同包唯一 token、选择/观察/成员代次和租约门。没有修改 `SourceDiscovery`、Owner/Follower/Browser、identity anchor、调度、控制、歌词、ABI 或配置 schema。成功可读路径仍按既有规则去重并清理不能接受的对象；非 JSONObject 行仍按原行为过滤。原本无法恢复的 JSONObject 会被保留，包括其现有字段，不将其解析为授权。

后续真实 merge 入口已经逐一核对：

| 入口 | 实际接线 | 可证明范围 |
| --- | --- | --- |
| helper 初始化／重建 | `SoundIconViewHelper.smali:841 → initSoundIconPics → merge:348/361` | 会重新尝试 saved rows；仍受当前 helper/card 租约限制。 |
| 同一卡片 reattach | `SourceRuntime:329-351 → attachCard → refreshDirectory:373-376` | 新 attach 确认有效卡片后重试；单纯 PM 恢复不是 attach 事件。 |
| 真实包事件 | `SourceRuntime.PackageReceiver:298-311 → refreshDirectory:309` | 仅 attached/card 存在时刷新；四类包事件共用路径。 |
| 网易安装标志真实变化 | `DockCardMediaHolder$3.smali` 的当前 ObserverLease → `setHasNetEaseSource()`；`SoundIconViewHelper.smali:893` 调用 merge | 这是设置 ContentObserver 事件，不是任意 PM 状态变化。 |
| 用户主动成员操作 | `SourceDirectory.membership():89/100 → merge` | 已有“添加／移除”操作会刷新全部 saved rows。 |

打开／关闭音源管理只发现或刷新视图（`SourcePicker:71-89`），本身不调用 merge；不能将其称为“手动刷新成员恢复”。Follower 和 Owner 的现有 2 秒周期也不调用 merge。**候选没有新增轮询；如所有真实 merge 入口均未发生，恢复可见的 saved row 不会立刻回到实际 iconList。**

## V225 与 11 月 18 日覆盖核对

| 链路 | 当前静态接线、重试和终止 | 与 C01 的关系 |
| --- | --- | --- |
| 宿主／首次选源 | MainActivity `onCreate` 的 super 后、布局前调用 `desktopCreated`；holder `prepareCard → prepareHelper → constructionReady → bind`。helper `merge → restoredId → restoreSelection`，初始化 listener 只 `restoreCardSelection`。`attachCard` 刷目录并启动 follower/Owner。 | C01 发生在本链的第一次 merge，早于 token 身份恢复。 |
| V225 首次 token 身份 | `PlaybackSourceFollower.read():209-212` 和 `SelectedObservationOwner.read():421-427` 对不完整首次 capture 不入缓存；后续真实扫描可重试。已有完整 anchor、destroyed/replaced 对象不轮转。Follower run 的 finally 安排 2 秒；事件确认 150ms。 | 无法恢复已经从 saved rows 和实际目录删除的成员。 |
| V225 初始意图 anchor | `SelectedObservationOwner.anchor():119-128 → completeInitialAnchor():135-166` 只补未完整建立的首次锚点；原已知字段必须匹配、可用/启用/签名/权限通过；固定 selection/member/observation 后两次真实读取间隔至少 150ms，失败清候选；finally 2 秒重试。 | 要先存在 current selected intent 与实际 membership；C01 可提前让其失效。 |
| Owner 正常恢复 | `run():298-343` 权限/身份失败保留等待责任并释放当前无效资源；新 token 需 PLAYING 两次 ≥150ms 和最终复读；只有已证明 token 可继续暂停。`offer → acceptObservation` 在 callback 注册前后复核 proof 和 follower，再撤 Owner 订阅，失败返回。 | 未放宽；C01 候选不改该链。 |
| 委托静默对账 | `cardDelegated/offer → watchDesktop` 每 2 秒复用现有周期；Browser `reconcileDelegated():248-294` 完整 bounded session list、身份、同 token、双 metadata 快照，再 publish；缺失/替换/歧义必须相同 lease 和候选集稳定 ≥1500ms 后才返还；unknown 仅等待，public 权限或身份拒绝可立即返还。 | 从已委托 Browser 恢复静默 callback，不重建 saved membership。 |
| 11/18 Browser seed | `BrowserSession.attach():310-314 → SourceRuntime.browserRouteAttached():791-797 → owner.cardDelegated(seed)` 补交异步 attach 后严格 seed；continued proof 路径不重复交接。`uiFailed(false)` 保留 verifiedToken，销毁会 tokenDestroyed。 | 修暂停会话非销毁失败后的凭据遗漏；不涉及 C01。 |
| 11/18 歌词与控制 | `ExternalLyrics.observe` 重建 closed Binding；Browser 真实 metadata/playback callback 在 valid 后只重建 retryable NetaControls。 | 不建立目录成员，不触发 C01 恢复。 |
| observer 租约 | `CardLease.observers` 上限 2；detach/replacement/destroy `releaseObservers` 注销、observerEpoch++，删除延迟 callback；旧 ObserverLease 和 pendingLease 被拒绝；当前 same-root reattach 才 restore 新 observers。 | 保护旧 helper/observer 不得写配置；候选不改变租约。 |

静默对账不等于任意错误均可自动恢复：无有效 delegateCurrent 时只记录 stale；Browser connecting、不可读 metadata/state 或未知列表不产生新身份或新路由。Owner/Follower 因桌面销毁／卡片解绑而终止的原行为保持。

## 独立配置／错误路径，当前不扩候选

1. `SourceDirectory.available():46-48` 将 inspect 的 installed=false 当本次不可用；`merge():133-140 → SourceRuntime.directoryChanged():360-362 → restoreSelection():638-644` 可以在一次临时不可见时选择既有 fallback，并持久覆盖 `selected_key`，`save():147` 同时缩减 `ordered_keys`。C01 候选只保留成员意图，不恢复被覆盖的选源／顺序；不自动选择曾保存的第一项。后续 PM 可读且 merge 发生后，实际成员可回归，但同一会话已建立的 selected intent 不凭保存旧 key 自动重锚。这是独立恢复设计问题，现场因果未证。
2. `SourceRuntime.prepareHelper():123-127` 若 Settings 初读／反射失败会返回 false；holder `constructionReady` 失败则在 `DockCardMediaHolder.smali:158-162` 提前退出，未到最后 bind/attach listener。`restoreObservers():216-229` 的失败同样释放观察注册，未设额外 retry。现有设计是失败关闭；没有证据表明本车命中，不能用 PM 成员候选覆盖它，也不据此新增 timer。
3. 已完整建立的 UID/update/firstInstall 不匹配、token destroyed/replaced、权限撤销、用户移除、重复 token、多 PLAYING 或无关 session state=null 都保留原拒绝；不能为了“冷启动一定恢复”自动接受它们。

## 本轮验证边界与现场所需窗口

本轮只执行静态文件读取、调用点检索、前像/候选逐字节差异、输入 SHA256 和候选范围核对，未运行 Java、SDK、生成器、单测或事件模拟。`VERIFY.json` 记录实际静态检查结果；它不代表编译或实车通过。

要定位车1所述偶发冷启动，需要自然复发的同一进程／同一选源窗口：实际挂载包摘要、进程起点与首次 helper/card init、失败前后约 30 秒至恢复后 30 秒的已有 `music_diag`（含 stage41-45）、`music_follow`/missing、`music_route`、`music_identity`、`music_delegate`（该项需独立 exporter）及当时四个相关配置键的匿名状态／成员存在性。若日志只从进程中途开始，不能倒推首次 restore 结果；仅事后 saved row 缺失也不能区分从未加入、主动移除、确认卸载或 C01。无需为了补此证据制造重启、播放或合成回调。

因此可交付的是 C01 的最小可审候选和已说明的静态恢复覆盖；现场问题继续开放，不能写“已根治”。
