# 会话歌词候选 r1：Standards 逐行审查

2026-11-19。结论：不接受静态集成，P1=0、P2=2、P3=0。设计仍可实施；缺少上游 seq/revision 不是本次拒绝原因。此回执只绑定 CANDIDATE.json SHA d0f01da3c36f9f0f46423da3152a44500e7d69eeb10c46db08fa9ef09d1d87a8 的四个源码文件。后续修订须另行给出完整 pins 并复核，不覆盖此轮证据。

## 必须修正

1. **[P2] 让新 metadata 投影入口的身份读取失败退回 raw。** `ExternalLyrics.java:57–59` 在进入已有 `Binding.metadata(raw)` 的捕获区之前，直接调用 `value.valid()`；该入口由 `BrowserSession.publish:402` 调用，外层没有捕获。实际新增依赖链为 `Binding.valid:128–131 → SourceAvailability.identityRejection:53–57 → inspect:26–44`。`inspect` 只捕获 NameNotFoundException、SecurityException 和 IllegalArgumentException，PackageManager binder 失败等其他 RuntimeException 仍会传播。既有 `refresh:156–240` 会围护该身份读取；新增入口又在 refresh 之后读取一次，失败便跳过 connected 与 sink.changed，打断原 Browser 主发布。普通卸载、权限拒绝已有指定捕获，不是此项触发条件；也不主张 getSessionToken 必然抛错。应在新增投影入口内对现场资格读取设置窄 RuntimeException 兜底，清投影/memo，返回本次 raw；不要更改 Browser 原合法门。

2. **[P2] 将 projectionOnly 限于确实获得 Identity 的投影往返。** `ExternalLyrics.java:181` 使用 `neta && changed && candidate.sameBase(song)`，未要求当前或先前有合格 Identity，连空 MEDIA_ID 都适用。现有经验路线允许空 ID（`track:251` 会建立本地 fallback key）。在从未合格 extras 的 io.neta.music 路径，两个录音的 id 都空、title/album/duration 相同但 artist 不同，原逻辑将其视为 changed；本候选却在 `185` 保留旧曲预算，并在 `188–189` 拒绝用该真实 artist 变化确认 next/previous。若随后没有其他 base/replay 变化，await 会持续阻断歌词。应仅对本次/前次合格 Identity 的同 base 投影往返，或已接收 source 的同 base marker，启用该特殊语义；无 Identity 的原经验路径保留原 changed 行为。

## 其余逐行结论

| 边界 | r1 静态结论 |
|---|---|
| 仅当前 io.neta.music、原 stamp/token/签名 UID 入口 | 沿现有 Binding/Browser 入口；没有增设 controller 选择或放宽权限。 |
| VERSION 与身份字段类型、完整 ID | Long(1) 与 String 严格检查；512 字符界限在比较前；源 ID 的 source:id 形式与已核 Song.b() 一致。 |
| 双 metadata/header 围栏 | 恢复同一已核 original artist 后仍比较 id/title/album/duration；不声明原子或不可见 ABA 证明。 |
| loading/unavailable 原歌手 | 可维持合格 Identity 投影，文档立即撤下。 |
| 缺失/错类型/过长/两次不同/parse-invalid LRC | doc-only；仍允许合格 Identity；超过 65536 的 payload 不进入 Input。 |
| 原 parser 与拒绝 memo | 复用原 LyricDocument.parse；同 payload 与同本地代次可复用接受/拒绝结果；未扩大 parser 边界。 |
| 原 Browser 字段和输出匹配 | metadata/state 字段与 delegate 比较输入保持 raw；发布副本先核实际 raw 的完整 base。 |
| projection 对象复用 | 同 raw 对象和相同合格 publication 复用副本；header/payload 变化清 memo。作者另拟在真实 base/replay 变化显式清 memo，留待 r2 核查。 |
| 被动 extras | callback 丢弃参数；publish(false)→extrasChanged→refresh(false)，不调用 recoverNetaControls；搜索与重试均有 search 条件。 |
| source 替换网络及晚到回调 | 先 retireRequest/close；网络 delivery 在 refresh 前后保留 live()/Request 身份检查。 |
| 同 payload/变化/重新 ready | 相同 inspected Input 复用；文档变化、失效再恢复均退休旧 Request/frame 并新建本地 epoch。 |
| 接过 source 后的同 base hold | 仅保存空 artist 的有界 Song marker；不据 marker 构建 Track 或放行播放。 |
| 无源普通曲目 | 网络申请与原重试门保留；artist-only 预算/await 例外过宽见 P2。 |
| await、状态、clock/speed/duration | 原 validState 与真实时钟门保留；纯投影不能确认 await，但其当前范围见 P2。 |
| 观察到 A→B→A、replay | 取消旧请求并使用新代次；未观察到 B 的限制没有被伪装消除。 |
| close/token/stamp/source 变化 | 原 close/removeCallbacks/retire 保留并清投影、inspection 与 marker。 |
| source 与经验状态 | sessionLyrics 是显式入口，旧 lyrics 仍加经验前缀；共用 facts、lyricGeneration、refresh，无 reason 字符串猜来源。 |
| 日志和严格协议 | source 走 document/frame 路线，不提交 LyricProtocol，不记为网络 fetch，不新增原文日志。 |

## 核验范围

已独立读取四个候选源码的全部差分，并核对相关原合同。候选、三份真实前像、设计、API facts、manifest 的 bytes/SHA 均与封存清单吻合；用只读 Python/difflib 重建完整 diff 与封存 diff 逐字节相等。三份生产源码仍与前像逐字节一致，新 helper 的生产路径不存在。

本 reviewer 没有执行候选、编译、单元测试、合成事件、网络请求、设备操作、Git 或生产/metadata 写入。作者另做的编译不作为本回执的运行验收；此处没有安装、发布或实车结论。
