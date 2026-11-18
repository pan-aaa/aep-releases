# 第二轮规格独立源码审查

基线 `6d196e80d714affd10e558d8325ba451e59f86a5`。P1/P2/P3均0，接受固定三源的静态集成；无需源码修订。

PLAN:13要求“不得放宽身份、权限、唯一会话、销毁失效、新token播放门”。attach仅对非continuation路径补交，经delegateCurrent、严格seed和Owner.read；同token暂停可续，fresh token仍须两次PLAYING，销毁、epoch和lease门保留。

PLAN:15要求“仅在真实Browser metadata/playback callback通过valid后”重建。两处入口符合；sessionDestroyed置终态，新实例重走原start/gate/endpoint。旧pending清除，nonce/action/binding重建，迟到ACK不能确认新状态。原只读query序列未新增mutation。

PLAN:17要求“恢复不能放在publish/netaState”。被动对账、两秒调度和旧S01静默限制保持。真实MainActivity/holder/选源宿主接线已核。前后像及diff吻合，三源SHA见RESULT.json。

仅有限静态源码审查；未运行生成器、生产校验、APK构建、单测、合成事件或ADB。执行工具和实际生成结果另行审查，实车根因与效果未证。
