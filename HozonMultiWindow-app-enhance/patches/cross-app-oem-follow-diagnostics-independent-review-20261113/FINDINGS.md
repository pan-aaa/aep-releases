# 路由诊断增量独立审查发现

## R1 / P2：inactive 分支把未执行扫描记录为零会话、零播放

固定候选 SEAL `1ba7e1b7c0faddd61dbe2881ad5bcee8dba94c677767f5966f58de92337b75af`。

PlaybackSourceFollower.acceptsOem 新三参重载在 `if (!active())` 提前返回时调用 `routeOemDecision(trace,id,0,0,0,externalSelected)`。该位置还没有进入权限/会话读取，也没有声明或累计本次 count/playing；两个0是新常量，不是一次实际扫描的结果。SourceRuntime.routeOemDecision把它们直接写成sessions/playing，而export_music_route.py的inactive_facts反而强制两项为0。

MUSIC-ROUTE-SCHEMA 明确这两个字段为同次仲裁/扫描已有计数，未知记-1。实际消费者会获得与“完整扫描无会话/全暂停”相同的0值；虽reason=follower_inactive可帮助区分，字段仍违背本任务的真实快照合同，不应让严格exporter固化这个歧义。

最小修订：只对inactive早退传sessions=-1、playing=-1，exporter要求该分支两项均-1，schema明确未执行扫描。保持follower=0、原external_selected入参、原返回false及业务控制流不变。无需设备、模拟样本或放宽仲裁；用新封存增量交付并保留原1925载荷。本项开放期间mainMayIntegrate=false。

## R2 / P2：traceGate 把真实负音源 ID 当未知哨兵并覆盖

OemMetadataSnapshot.traceGate 用 `source<0?(context?replaySource:0):source` 决定输出音源。SourceRuntime.allowOemInfo 在实际 getSourceType 已读到 id 后，把该原始 id 传给此方法；allowOemMetadata 对非 OEM 1..10 拒绝是原有合法可达分支。因此真实负音源 ID 会在 event11/reason3 被改成0，或同步回放上下文中的另一个 OEM source，无法作为当次真实被拒 ID。该工程外部音源使用负 ID，schema 也明确 source/selected 为完整 int32 并不把负值映射；不能用 `<0` 区分未知。

最小修订：仅当调用方明确没有捕获 source（如 Holder gate）时继承同步 replay source；info gate 的已读 source 必须原值保留，含负值。可按明确的事件/已捕获标志分开处理，避免用任意一个合法 int32 当通用未知哨兵。保持原反射调用和 allowOemMetadata 次数、短路顺序及返回不变，并以独立增量封存。原始 null/读取失败分支的 source=0 可按 schema 保留为未知。
