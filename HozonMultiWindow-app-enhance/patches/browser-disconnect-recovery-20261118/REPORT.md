# Browser 异步 attach 后的已证 token 未交付

日期：2026-11-18。分析基线：`6d196e80d714affd10e558d8325ba451e59f86a5`；四个生产 Java 的实际输入摘要见 `SHA256.json`。

本目录仅包含静态候选、diff、摘要和报告。未改生产源码，未生成 smali，未编译、完整出包、运行单元测试、合成日志/事件、访问网络或设备。两车离线，以下是可达源码链的证明，不是实车复现结果。

## 结论与适用范围

发现一个可静态证明的恢复缺口：`SourceRuntime.reconnect()` 会在异步 `MediaBrowser.onConnected()` 发生之前，将空 seed 交给 `SelectedObservationOwner.cardDelegated()`。后者会进入 delegated 状态；之后 `BrowserSession.attach()` 成功，却没有把已经核验过的实际 token 补交给观察器。

因此，在以下条件同时成立时，后续非销毁失败返还观察权后，原本合法的同 token 暂停恢复会被错误送入“新 token 必须 PLAYING”的发现分支：

1. 当前外部音源由真实显式选择建立，Owner 具有该 selection/key/member 和完整 UID、更新时间、首次安装时间锚点。
2. 走异步 Browser 成功连接，或异步 Browser 失败/中断后成功回退公共会话；`reconnect()` 返回时尚无 controller。
3. 成功 attach 后，公共授权、唯一选中包 token、包身份和全局播放约束满足 `continuationSeed()` 及 Owner `read()` 的既有门槛。该 token 可处于 PAUSED。
4. 尚未发生 detach 等另外一次成功 seed 交付。
5. 同一 UI 路由随后发生非销毁失败；例如一次 signer/PM 读取暂不可用，使 `valid()` 按原有规则 fail closed。身份读取恢复后，该相同 token 仍唯一合法但已 PAUSED。

根因是成功连接后未交付已有证明。身份读取不明确时拒绝继续发布/控制的行为应保留，候选没有放宽它。

## 真实调用链

行号均对应生产输入；候选插入后附近行号会变化。

### 1. 显式选择与初次委托

- `SourceRuntime.beforeSelect()` 379–387：关闭旧 Browser，`SelectionGuard.select(entry)` 建立真实选择代次，授予现有显式恢复锚点，并调用 `observation.selected(entry, EXPLICIT)`。
- `SelectedObservationOwner.selected()` 97–117：`invalidate(..., true)` 清除上个选择的 verifiedToken/identities，建立本次 selection/key/origin/身份锚点；`request(0)` 只排队，不在此同步执行。
- `SourceRuntime.selectExternal()` 695–710：当前真实选择路径调用 `reconnect()`，随后调用经用户选择授权的 `open()`。
- `SourceRuntime.reconnect()` 721–734：先把 `browser` 指向新实例，再执行 `browser.connect()`；返回后调用 `observation.cardDelegated(browser.continuationSeed())`。
- `BrowserSession.connect()` 85–100：将 attach 放在 `MediaBrowser.ConnectionCallback.onConnected()` 内；`browser.connect()` 与回调不是同一个同步成功提交点。
- 在回调发生前，`BrowserSession.continuationSeed()` 167–170 因 `controller == null` 返回 null。
- `SelectedObservationOwner.cardDelegated()` 168–181 对 null seed 不会建立 verifiedToken，但仍置 `delegated=true`、释放观察订阅并启用现有桌面核对定时器。先前 `selected()` 排队的观察 run 在这里被取消。

### 2. 成功 attach 遗漏后续 seed

- `BrowserSession.onConnected()` 87–94：验证 Browser 组件和 controller 包名后调用 `attach(next)`。
- `BrowserSession.attach()` 298–312：注册 controller callback、读取媒体快照、对公共路由验证唯一 token、处理现有 NetaControls、`publish()` 并发布 StrictApp owner。
- 这段成功完成代码没有调用 `observation.cardDelegated(...)` 或其他写入 Owner verifiedToken 的方法。
- 异步 `onConnectionFailed()` / `onConnectionSuspended()` 96–97 → `compatible()` 319–348 → `attach()` 的成功回退也有同一个缺口。
- `SourceRuntime.reconcileDelegated()` 775–788 / `BrowserSession.reconcileDelegated()` 248–293 对当前同 token 能刷新 UI 数据，但没有补交 seed，也不会为此重新 attach。

因此，Owner 可保持 `delegated=true, verifiedToken=null`，尽管 UI 已实际完成过该 token 的合法连接。

### 3. 非销毁失败与暂停恢复被挡

- 例：真实 `MediaController.onMetadataChanged()` / `onPlaybackStateChanged()` 进入 `BrowserSession.valid()` 364–382。
- 现有 `SourceAvailability.knownSigner()` 77–87 会将一次读取异常判为未知/不匹配；`identityRejection()` 53–57 返回拒绝，`BrowserSession.valid()` 366–368 按现有保护调用 `fail()`。这一步的拒绝不需要修改。
- `BrowserSession.fail()` 390–396：先 close，随后调用 `SourceRuntime.browserRouteFailed(this, continuation, stamp, destroyedToken)`。
- 初始 UI 路由没有 continuation，且此例没有 `onSessionDestroyed`，所以 `SourceRuntime.browserRouteFailed()` 790–795 调用 `observation.uiFailed(false)`。
- `SelectedObservationOwner.uiFailed()` 210–216 返还观察权、递增 observationEpoch、安排立即观察；它有意保留合法 verifiedToken，但本链从未写入过该 token，值仍为 null。
- PM/身份读取恢复后，`run()` 308–319 的 selected-only 读取能看到唯一合法的原 token，却无法进入 `verifiedToken != null && equals(...)` 的同 token 分支。
- 于是进入 `run()` 324–338 的新 token 发现流程；`read(!explicitPublic, null)` 在无 PLAYING 且无 continuation 时返回 25（394–446），或随后第 327 行直接要求 PLAYING。
- 后续现有 2 秒 run 重复同一结果。`PlaybackSourceFollower.recoverSelected()` 265–286 同样要求 PLAYING，不能补救 PAUSED；`SourceRuntime.followPublic()` 594–596 则明确把同 key 的 continuation 留给本 Owner。

这证明了“成功连接的同 token 证明遗漏”与恢复停滞之间的直接因果关系，没有依赖伪造事件或旧日志。

## 正常对照

1. **detach 前有 live seed**：`SourceRuntime` 333–338 或 `releaseCard()` 231–236 在 close 前获取 `continuationSeed()`；`SelectedObservationOwner.detached()` 189–196 对精确 token 执行 selected-only `read(false, token)`，可 subscribe 已暂停 token。之后 `run()` 317–319 沿 verifiedToken 分支；`valid()` 378–379 以该 token 作 continuation，允许正常暂停。候选让异步 attach 成功也完成同样必要的证明交付。
2. **同步公共回退成功**：例如没有可访问 Browser 服务，`connect()` 同步进入 `compatible()` 且同步 attach 成功，回到 `reconnect()` 第 734 行时 controller 已存在。原代码的尾部 seed 可建立 verifiedToken，故不受本缺口影响。
3. **已有 Proof 的交还**：`acceptObservation()` 736–766 已执行 Browser 注册前后 proof/follower 复核，成功后才由 `offer()` 363–365 委托。候选在 `continuation != null` 时不调用新 helper，保留其提交/回滚顺序。
4. **实际销毁**：UI `onSessionDestroyed()` 57 行设置 destroyedToken，失败返还使用 `uiFailed(true)` 或 `tokenDestroyed(proof.token)`；Owner 218–221 将已记录 token 标为 replaced 并清除 verifiedToken。候选只保留成功连接的精确证明，不允许销毁后沿同 token continuation 继续。

## 最小候选

仅修改两处：

- `BrowserSession.attach()` 的原 `continuation == null` 分支在既有 `publishStrictOwner()` 后调用 `SourceRuntime.browserRouteAttached(this, stamp)`。
- `SourceRuntime.browserRouteAttached()` 复用现有 `delegateCurrent(owner, route, stamp, cardLease)`，要求同一个存活 Owner、精确 Browser、当前 Stamp、当前附着 CardLease/holder 和选中意图；随后通过既有 `continuationSeed()` 重新读取公共授权、身份/更新时间/首次安装时间和唯一精确 token，非空 seed 才交给 `owner.cardDelegated(seed)`。

该交付发生在真实 attach 成功路径。它不放在 `publish()` 或现有 2 秒对账内，不新增轮询、listener、controller callback 注册、Browser connect、用户选择、播放命令或应用启动。原来 `reconnect()` 等尾部的初次/同步委托保留。

`cardDelegated()` 的既有锚点比较和 `read()` 仍会重新验证 seed，公共授权、唯一 token、UID、已知签名、更新时间、首次安装时间、选择/成员/观察代次及 holder 租约没有被绕过。seed 暂不可读时不制造 verifiedToken。

## 有限排除与未证实点

- Browser 公共会话 listener 注册抛异常会进入 `fail()` 并返还观察权；Owner listener 注册抛异常会进入 `run()` 的 catch/finally，现有 2 秒请求仍在。没有发现仅由该抛异常本身造成的永久 listening 锁存。
- `PlaybackSourceFollower` 的 callback 注册异常由 `read(reconcile)` 的 RuntimeException 分支清理 watches；Owner `subscribe()` 注册异常清除 subscription/verifiedToken 后交给既有 run 重试。没有把这些注册保护拒绝当作新 bug。
- Identity 的暂时读取失败不自行更新既有 UID、更新时间、首次安装时间锚点；包变更仍走独立的 packageRecheck 流程。没有提出重置身份或复用被标记 replaced/destroyed 的活跃 token。
- 本候选依赖 `continuationSeed()` 和 Owner `read()` 的既有严格门槛。如果公共授权缺失、同包多 token、无完整可读身份/播放状态、全局播放冲突或 holder 租约失效，仍不交付 proof。
- 若成功 attach 时 seed 自身暂不可读，本候选不会强行建证；之后是否应有额外的有界成功补交，需要另一条真实场景证据，未扩大此次候选。
- Android 是否以及何时派发失败/销毁回调、PM 临时不可读持续多久、暂停原 token 是否仍在公共列表，需要在线车辆的真实生命周期及现有诊断证明。这里没有声称实车已复现或功能已修复。

## 静态验证

- 输入与候选的 unified diff 只含上述 attach 调用点和一个 SourceRuntime helper。
- Java 候选保留输入换行格式；摘要包括四个生产输入和两个候选。
- 交付前重新核对生产输入摘要、两个候选及 diff 摘要，并复核原有身份/新 token PLAYING/轮询代码字节未改变。
- 未编译、未运行单元测试、未生成/回编译、未出包、未做设备验证；这些均属于本次明确禁止的动作。
