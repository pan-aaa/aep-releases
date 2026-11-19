# C03 最小方法候选设计（只读，未实现）

目标是让恢复后的 OEM live projection 与选择一致，并保留 C02 的 RESTORED非显式、无偏好提交、无应用拉起和无恢复transport。不得恢复原厂初始onPageSelect，不得在restoreSelection调用setCurrentMode；setCurrentMode会经updateCurCard实际发setMediaSource且写旧偏好。

## 先区分两个可审阅候选

| 候选 | 方法边界 | 能保证什么 | 不能声称什么 |
| --- | --- | --- | --- |
| A，仅补宿主投影 | `SourceRuntime.restoreSelection` 的same和change两个分支，经同一OEM-only投影helper直接设置manager.mCurrentMode | 已验证、实际存在的OEM选择B对应mode B；不持久化、不调用setCurrentMode/onPageSelect/updateCurCard、不在该方法发transport | 原commonControl worker随后仍setMediaSource(B)，所以不满足全链被动；不建议单独作为最终修补 |
| B，投影+恢复快照分离（建议） | A，加commonControl连接接缝的不可变恢复计划和只读快照入口 | RESTORED OEM B仅快照B；初始化／重连不因恢复新发setMediaSource(B)。真实显式选择仍可走原transport | 未知远端服务能否立即提供完整B；不能许诺恢复会启动/恢复播放，也不能许诺无真实数据时卡片必有内容 |

## B的最小安全合同

1. `restoreSelection(nextId)`：在现有helper lease、Catalog合法性及Directory恢复门之后，对实际OEM Entry同步宿主mCurrentMode。same分支同样幂等同步，避免现有早退漏投影。外部handle或0不得写入旧OEM字段；不改旧legacy preference，也不调用宿主setCurrentMode。RESTORED仍走原Owner规则，同key不升级／降级既有origin或重建身份锚点。
2. 将“当前选择来源”补为只在进程内有效、绑定SelectionGuard stamp/lease的事实，至少能区分本次RESTORED与真实EXPLICIT/AUTOMATIC；不得写成新的持久偏好。可以复用主线已有选择意图记录，若当前没有统一OEM origin，需一个极小runtime记录；外部Owner现有origin不能直接充当OEM记录，因为Owner.selected对OEM返回而不持有该entry。真实beforeSelect/followSelection提交才更新该记录；同key被动merge不把EXPLICIT/AUTOMATIC变为RESTORED。
3. 在 `MediaStatusManager.onMediaServiceConnected` 安排worker前的主线程接缝，捕获一个不可变连接计划，包含合法OEM source、选择stamp/lease及是否允许沿原显式连接语义reselect。不要从worker触碰可变iconList或做一次无租约的Directory可用性判断。恢复计划为B时，worker跳过原setMediaSource；BT/USB/repeat等原状态同步可保留，然后只getMediaInfo(0,B)并经现有dispatch/allow/holder门交付。快照返回后仍按当前stamp/lease判新鲜；旧计划不得发布，也不得因恢复被升级为真实选源。
4. 初始化尚未完成时不能先回退A并发setter，否则仍有原缺陷窗口。连接计划应记为待helper恢复的只读snapshot，使用现有pendingInitialization／attach接缝在当前租约准备好后补一次；本设计不要求后台无限retry、无真实事件merge、放宽权限或合成状态。若主线选择更小的实现，至少须证明真实ServiceConnection回调严格晚于该helper恢复并固定这一前提。
5. 同一条计划的source和allowReselect必须原子对应同一stamp，避免分别调用两个静态getter时被真实选源插入。真实用户在连接期间选新C时，旧B计划失效；该用户原有选源/transport仍归原路径。若原显式命令在服务未连时未发出，保留其已有连接行为需要在这个明确EXPLICIT计划里处理，不能用恢复B当作补发授权。
6. 保留真实OEM source通知、公共唯一PLAYING/token、成员／签名／UID／安装代际、freshness、root/explicit epoch/latest、metadata/source一致和lyrics代际所有门。C03不改变C01/C02，也不新增播放器命令或音焦点探测。

原调用证据：`target/decoded/smali_classes3/com/hozonauto/netahome/dockcard/media/MediaStatusManager.smali:2167` 是setMediaSource；2264是getMediaInfo；`MediaManager.smali:753` 调updateCurCard；MSM:2355也是setMediaSource。原远端组件为of.mediaserver.hz/of.mediaserver.hz.service.MediaService，客户端原APK未选中该service类。故不能以“这里没有显式play方法”推导setMediaSource没有播放侧效应；候选B直接排除恢复触发该setter。

## 实现后应有的验收证据（本轮未运行）

- 固定前像／逐方法diff证明restore无persist、onPageSelect、setCurrentMode、updateCurCard、play/pause/open入口；B快照计划无setter，EXPLICIT保留原用户行为。
- 自然冷启动的OEM A旧legacy/B新选择，确认helper/SelectionGuard/manager/请求快照source均B；当前RESTORED分支无setMediaSource。B在未播放时不得被强制播放，缺快照仍应诚实显示等待/空态。
- 服务先连／helper后准备、helper已准备／服务后连、真实重连、过程中真实选C、卡片detach/rebuild与旧Activity destroy；旧计划失效且不会发旧setter或发布旧metadata。
- 外部／empty／暂不可见恢复、真实自动跟随B、同项merge不升级origin、C01/C02保存声明／顺序／签名边界均保持。

这份设计没有实现或运行承诺；root应在生产安排前选定具体实现边界和生成ABI，不能从候选A的局部无命令推导整条链无命令。
