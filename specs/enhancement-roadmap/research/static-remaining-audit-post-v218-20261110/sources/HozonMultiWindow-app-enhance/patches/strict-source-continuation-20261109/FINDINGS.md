# 严格供词续作：新增写者、队列和消费者证据

2026-11-09，Asia/Shanghai。本轮只对已封存公开安装 APK 做静态数据解析，不执行 APK、JS、native 或播放器逻辑。精确方法、完整描述符、smali 原字节切片、DEX 文件偏移和指令 code-unit 偏移见 [METHOD-INDEX.md](METHOD-INDEX.md)；53 个方法的独立代码区长度核对见 [method-evidence-01/report.json](method-evidence-01/report.json)。

汽水 APK SHA-256 为 `80ace36e3963c31f6f1b3046e939de34ffece923feb6a02c2995cea30b0fe24c`；风火轮 3.3.7-car 为 `ff73bed40d3a3aa804f57f9c5a2e8b2e4f2723fe0e915bdc1cbb706c72f91956`。DEX 与各自原 APK ZIP 条目逐字节相等。本轮方法统计是选定接缝的证据范围，不是全 APK 覆盖率。

## 汽水：requestInfo 的实际含义已进一步收敛

旧交付已核 165 方法、44 类，确认歌词请求/完成、队列相等、SeekContext 和分读状态不足以构成严格合同。本次继续追 requestInfo 的写者和消费者，新增 17 个精确方法锚点，与旧 165 方法交集为 0，见 [METHOD-DELTA.json](METHOD-DELTA.json)。未重复宣称旧歌词仓库链是本轮发现。

| 职责 | 本轮精确接缝 | 静态事实与影响 |
|---|---|---|
| 请求信息写者 | `PlaylistQueueLoader$loadPlayableQueue$1.invoke(NetGetPlaylistDetailResponse)` | `QueueItemRequestInfo.requestId` 来自响应 `BaseNetResponse.getLogId()`；requestType 取 ORIGIN；requestTime 来自 `ServerTimeSynchronizer.getServerUTCMillis()`。这是队列加载响应上下文，不是已证明的播放 occurrence 或单调采样时钟。 |
| 同类写者 | `ArtistQueueLoader$loadPlayableQueue$1.invoke(GetArtistTracksResponse)` | 同样构建请求上下文并交给曲目转换。不能仅因字段名叫 requestId 就把它视为歌词请求 ID。 |
| 批量传播 | `PlayingTrackExtKt.toPlayableList(List,QueueItemContext)`、`toTrackPlayable(NetTrack,QueueItemContext)` | 循环中反复把同一个传入 context 交给每个 track 转换；没有为整批每次实际播放重新分配独立 occurrence。 |
| 可变写入 | `IQueueItem$DefaultImpls.fillRequestInfo(IQueueItem,QueueItemRequestInfo)`；`BasePlayable` 对应委托及三个 setter | 先写 requestId、再写 type，有非空 time 才写 time；不是一次不可变身份/状态快照。requestInfo 为空时会清 ID/type，旧 time 可以保持。 |
| 复制消费者 | `IQueueItem$DefaultImpls.copyFrom`、`BasePlayable.copyFrom` | 从旧对象读 requestId/type/time，构造新 requestInfo 再填回；复制对象没有因此产生新的播放身份。 |

据此可以明确排除一条看似可用的捷径：直接把现有 requestId/requestTime 当作严格 trackInstance/clock。现有字段仍可作为它们原本的业务上下文；本轮没有证明所有可能的播放路径都缺少其他身份，也没有扩展为“整个汽水没有任何 token”。歌词请求捕获原 instance/request、旧完成/取消失效、SeekContext 原请求和同次状态位置快照的旧缺口继续成立。

## 风火轮：Media3 的真实时钟与 seek 接受边界

旧 3.3.7 交付已经定位 Hermes v96、RNTP 主 metadata 出口和旧桥匿名整词问题；本轮不重做 HBC96 调查。本轮新增的是物理 player owner、预测状态、操作应答和进度写者链。

| 职责 | 本轮接缝 | 静态事实与严格边界 |
|---|---|---|
| 播放 owner | `P3/a`、`P3/b` 构造；`P3/a.E0(J)` | RNTP wrapper 持有 Media3 player；E0 先分别保存当前 index/position，再调用 `common/d.a(J)`，未携带自定义 seek token。不能把 wrapper 方法返回视为物理完成。 |
| Promise 与 listener | `P3/a.K0(int,Promise)`、`H(player,events)`、`k0(PositionInfo,PositionInfo,int)` | K0 调 `player.v(index)` 后立即 resolve；两处选定 listener 转给 `M/z` 默认方法。所核 wrapper 接缝没有保存贯穿歌词任务的严格信封；不能外推全部 listener 都无其他逻辑。 |
| 公开 seek / 预测态 | `C0.Q(IJIZ)` | 增加待应答计数 K，计算预测 y1，向内部 T0 下发；广告分支可以产生忽略 seek 的应答。因此计数归零不等于某一原 seek 已完成。 |
| 下发队列 | `T0.e1(timeline,index,position)`、`T0$h.<init>`、`T0.handleMessage` | message what=3，payload 仅 timeline/index/position；没有原调用方 seek ID、歌词请求 ID 或不可变应用 occurrence。 |
| 内部接受与准备中暂存 | `T0.g1(T0$h,boolean)` | 入口先累加 `T0$e.b(count)`；准备中将请求写入单槽 I；后续分支也可保存 X。计数累加早于物理处理，不能解释为逐请求完成回执。 |
| 状态应答消费者 | `C0.t1(T0$e)` | 用 count 扣 K，K 为 0 时应用 y1 和 discontinuity 信息。该完成汇总没有恢复已未携带的原请求身份。 |
| 真实进度写者 | `T0.f2()` → `y1.o(J)` | 普通分支更新当前位置；`o` 依次写 volatile `s=position`，调用 `elapsedRealtime()`，再写 volatile `t=sampleTime`。这是 Java Media3 证据，不是对 native 能力的推断。 |
| 读取与外推 | `y1.m()`、`n()` | 非外推分支读 s；外推分支读 t/s/t，相等则以 speed 外推。这不构成 identity/state/seek 的整体原子快照。写者 s 已写、t 尚未写的窗口可让读取看见新位置/旧时间；同毫秒 t 也不能充当每次写入都变的版本号。 |
| 桌面 session 状态消费者 | `N3/b.x(P3/a)` | 分别读 state、position、speed、buffer，再发布 PlaybackState；不自动把这些值变为同次源端采样。 |
| 现有位置信息 | `C0.q1(J)` | 确有 PositionInfo/window/period 对象；本轮不声称 Media3 没有物理 period 身份，但这些对象尚未证明随原歌词请求一路传播。 |

## 风火轮：不能忽略已有的 period/window 序号

补查 `androidx/media3/exoplayer/e1` 和 `e0/F$b`，避免把“尚未贯穿歌词”误写为“底层完全无身份”。

`e1.S(timeline,periodUid)` 会先查保留的 p/q、队列已有 holder 中相同 period 或相同 window 的 `F$b.d`，也会尝试 `T(uid)`；这些分支返回已存在的序号。只有回退分支才从 f 分配并递增；队列为空时还保存 p/q。`e1.Q(...)` 将这个 long 传入 `F$b` 构造，最终写入 final d。`R` 连接 S/Q；本轮还保存了其他 f 写入点 k/B 的完整方法。

因此 d 是真实存在的 period/window 序号接缝，有继续设计源端合同的价值；它有明确复用分支，不能无条件当作“每次同歌重播都有新值”的应用实例。当前已核的 `N3/b` metadata/lyrics 路径没有证明携带这个序号，Hermes 原歌词任务的发起身份也仍未闭合。只在 Java 消费时给匿名正文贴当前 d、当前 songId 或当前 generation，仍会给晚到结果贴错身份。本轮没有增加这样的补丁或默认 Sampler。

## QQ：可静态实施的合法连接接缝

新增 `QqServiceBinding.java`，只建立明确选择下的原始服务连接。组件/action 为 `com.tencent.qqmusiccar.third.api.QQMusicApiService`，安装签名 pin 为 `bf3db8c6cbbf11104eb62fc20e9dfb27b37445d84bdb529241ed498b0044fa1e`。原始组件 enabled/exported 和 action 见 `input/apks/qq/manifest.txt:384`；签名摘录在同目录 `signature.txt` 前四行，完整历史输出保留。

`input/qq-evidence/qq-api-bind.smali` 表明 onBind 返回现有 QQMusicApiImpl；`qq-auth-0.smali` 和 `qq-auth-1.smali` 保留 callingUid/package/OpenID 正常鉴权链。因此连接成功、描述符匹配和 signer pin 都不等于桌面实际 UID 获得 QQ 取词授权。没有调用 QQ 业务命令，没有复制 OpenID/凭据、借别包身份或改鉴权。接入及生命周期边界见 [INTEGRATION.md](INTEGRATION.md)。

## 尚缺合同与可实施范围

| 仍缺的保证 | 必须由真实 owner 提供的内容 | 目前可诚实完成的动作 |
|---|---|---|
| 播放实例 | 源进程/session 和不可复用 occurrence；重播、A→B→A、停止重启的分配/失效规则 | 已定位上表 owner，保留精确证据；没有从 songId 或复制对象制造实例。 |
| 歌词任务原身份 | 创建前捕获 session/instance/request，成功、无词、失败、取消均带原值；先验后写 | 汽水队列 requestInfo 的真实含义已证明；风火轮 Hermes 原任务仍 unknown。不能补匿名完成回调。 |
| seek 合同 | 原 seek request/instance、接受屏障、失效旧样本、原请求完成/拒绝/取消状态 | 已证明 RNTP Promise 和 Media3 汇总计数不是该合同；没有映射成完成 generation。 |
| 同次时钟 | 同实例 position/duration/state/speed、采样单调时刻、递增 observationSeq 与 seek generation | 已定位 Media3 写者及双读局限；未用采样到达时间填空。 |
| 正常授权与选源 | 合法 UID/signer/user、实际卡片选择 token/generation 与正常 API 授权 | QQ raw binding 可编译候选；真实 SelectionGuard、正常授权和源端 Sampler 留给有证据的接入。 |

这份表是待提供的新合同，不是现有 ABI 已支持的字段承诺。网易旧结论继续保留：仅诊断/接缝候选，原子实例时钟与实际合法端点未闭合；本轮没有用新增扫描数量或 QQ 连接候选替代这些条件。
