# 网易 Session 接收与同实例重发候选

2026-11-08。接续工单10的严格路线。此增量已有本地实现；播放器可信状态/进度、生产注册及运行验收仍未完成。

## 实际新增

- `NeteaseSessionWire`：显式 user/context/controller/selectionGeneration 选择，包名与安装签名核验，MediaController 事件接收、会话销毁关闭、缓存重发请求/响应、5秒超时和身份/类型/顺序校验。
- `NeteaseNativeAdapterBinding`：对接已存在的 `NativeLyricAdapter` 和 `LyricProtocol.Session`。每次启动独立 Run，旧 Run 的回调不能访问新 Session。先取得可信采样才接受歌词；4秒再次采样；失效、停止、采样异常、Session到期或宿主关闭时释放回调和计时任务。
- 网易 `NeteaseLyricBridge`：最多一份当前请求结果缓存，在请求替换、begin、stop/reset 时清理；播放代次失效事件；从已存在 `vc.g$b.onCommand(String,Bundle,ResultReceiver)` 入口接同实例缓存重发。原六方法补丁未改变，新加第七方法入口的一条调用，保留原寄存器数及原命令处理。

没有新增 Android 组件、广播入口、权限或网络查询。`requestReplay` 只请求已有缓存，不触发播放或歌词下载，也不使同歌重播直接复用上一播放代次。MediaSession 的既有访问控制仍是传输入口前提；本协议不声称替代系统授权或提供新的认证能力。

## 端点签名与选择

已取证播放器：`com.netease.cloudmusic.iot` 6.2.81 / 6002081，APK SHA-256 `c8c533e19f4e3f0481bb19feaf1ce71f2f86a08ce715a49213955d3d9f394121`，安装件签名摘要 `54254d2be09daef48dedc2b4a4f497d153e14ed9d70814fc9c360ee9240827f7`。Wire 固定核验该实际签名，拒绝多 signer 或不同签名；没有因为换包而自动信任新证书。未来部署方式是否保留系统看到的签名须单独核实。

`Selection` 要求当前用户0或10、当前包 UID 与所选用户一致、选定的 session token 和 package 匹配，并调用 `SelectionGuard.isCurrent`。Guard 必须由实际宿主音源选择策略提供，不能只是“找到第一个网易 session”；传入 selectedUserContext 不授予跨用户权限。每次收事件或采样都复核选择。播放器进程 UUID 只作重启代次，不是密码或权限凭据。

`Identity` 固定 host Track 对象、user/session 选择、process UUID、songId、playbackGeneration、seekGeneration。这个 Identity 必须来自源端已识别的播放实例，禁止收到歌词后用当时的当前曲目反向构造。歌词不依赖 seek 位置，但本地采样必须识别同一 seek 代次；V1 歌词事件本身不冒充 seek 或位置事件。

## 消息合同

| 路径 | 内容与验收 |
| --- | --- |
| 既有结果 `NETEASE_REQUEST_V1` | version=1、timeUnit=ms、process、songId、playbackGeneration、递增 requestGeneration、原 issued/completedElapsedMs、status(0有词/1无词/2失败)、可选 LRC≤65536字符。Wire 校验字段实际类型和大小；正常事件必须在完成后5秒内收到，重复/旧请求不再提交 |
| 失效 `NETEASE_INVALIDATED_V1` | 只含已失效实例的 version/timeUnit/process/song/playbackGeneration，只有匹配所选实例才关闭；不建立新实例 |
| 请求 `NETEASE_REPLAY_V1` | 八字段：version/timeUnit/process/songId/playbackGeneration/requestFloor/nonce/sentElapsedMs。请求身份必须等于源端当前实例，nonce是一次性请求关联，5秒有效 |
| 重发响应 | ResultReceiver 响应 code0=同实例且比 floor 新的已确认结果，code1=当前实例无可发缓存；带原请求/完成时间及 nonce/replyElapsedMs。保留原时间，不给旧文档盖上新的“播放采样时间” |

常规事件与重发响应共用 request 水位；正常结果先到可结束重发等待，随后旧响应被拒绝。会话销毁、超时、格式异常或选择失效都会解除订阅。合法 code1 保持无词等待真实结果，不伪造空文档或成功进度。

重发可以传送年龄超过5秒但仍属于**当前同一实例**的文档；其新鲜性来自源端当前实例核对、带 nonce 的5秒响应和桌面再次取得的可信状态采样。它不能续租播放状态；没有新采样就关闭。公共引擎仍在解析前、提交前、呈现前验证 host ingress。

## 仍缺的真实提供方

接缝签名是 `EndpointProvider.acquire(Context, LyricProtocol.Track)` 和 `Sampler.sample(NeteaseSessionWire.Identity)`。它们没有默认实现，未调用 `installNativeAdapter(8, ...)`。Provider 还须证明宿主选择对应哪个用户、token、源端进程及播放实例；Sampler须从同一源端观察一次性返回：

`{process, songId, playbackGeneration, seekGeneration, observationSequence, observedElapsedMs, state, positionMs}`。

快照须在源头捕获身份及递增序号，再入队；切歌、同歌重播、预加载切换、stop/reset、seek完成分别有确定边界。不能用桌面到达时间替代源头观察时间，不能把期望 Identity 贴到匿名回调，暂停也须能取得有身份的有效快照。

已定位的不足仍是：`wi.j0.N(JIJ)` 只有 hash/bitrate 线索，`t0(int)`/`s0(int)` 及状态队列没有源头播放代次；`NCMAudioPlayer` 的位置/播放态 getter 和 Java dataSource 分离，setDataSource 先写 Java 字段再调用 native，存在 preload 路径。首尾读到同一歌曲 ID 不能证明原子性。此次没有改原厂 SO 或凭空补出该合同。

因此当前退化行为仍是严格源显示曲目信息，不显示匿名旧词。可以审查接收/重发本地代码，不能把它称作严格端到端歌词已可用或值得装车的严格新包。

## 最小合法验证动作

先利用已经获准的驻车只读会话/包信息，确认用户、token、UID、签名与真实音源选择能一一关联；不选择第一个 active session。源端必须先具备上述可证明快照的实现，才开展明确获准的播放器候选部署及播放观察，覆盖同歌重播、切歌/切源、seek、暂停、重附着和进程重启。当前未安装补丁，不能发送重发命令并把不响应记为失败。

离线检查只运行 javac/javap/D8、真实公开ABI、寄存器/字段/调用门禁和隔离汇编；不运行单元测试、应用代码或实际媒体命令。当前报告见 `verification.json` 与网易目录的 `verification.json`；旧 final-report 保留历史，本次报告另存 evidence/20261108-session-report.json。

## 经验副本工具增量的审查

已读取165913849交付的 `regenerate_features.diff` 和 `release_contract.diff`。前者用明确类名、路径、SHA和生成类族排斥规则保留同包原宿主，方向可复用；后者在 `check_feature_generation(plan)` 内再次 `load_plan(ready=False)`，会重新读取默认计划，未证明与传入的非默认 plan 是同一基线。后续回收应让前一发行来自调用方选定计划，并补正路径归一化和前置校验范围。此次未改主线发行脚本，也未把经验历史引擎/DEX/版本带入严格主线。
