# 第二轮媒体恢复修补

基线：main `6d196e80d714affd10e558d8325ba451e59f86a5`。用户授权继续静态修复、并行审查、验证及合并。两车离线；不重试ADB、不索要当前日志、不完整出包、不新增或运行单元测试、不合成车辆事件。

1. 固定三份源码前后像，组合两个有静态调用链的最小修补。
2. 规范、规格两轴独立审查候选和执行工具，发现问题先解决再应用。
3. root唯一应用生产；原生成器执行一次，限定源码/类/方法/字段差异，实际宿主、SDK和API28严格回读。
4. 两轴接收实际生成及验证结果；更新生成绑定和累计变化摘要，保留reviewed=false、原版本及发行状态。
5. 完整生产输入与原有三处dirty核对，精确暂存并提交main。

## 静态缺陷与修补边界

Browser：reconnect在异步连接前交付空seed，attach成功后未补交；Owner在非销毁失败返还后没有已证token，合法同token暂停被新token必须PLAYING规则拒绝。仅在非continuation attach尾部经既有route/stamp/CardLease/holder及严格seed验证补交。不得放宽身份、权限、唯一会话、销毁失效、新token播放门；不新增轮询。

吒友：NetaControls.gate的getActiveSessions暂时失败可单独关闭控件适配器，Browser仍存活。后续真实Browser callback即便合法，原适配器snapshot永久UNKNOWN，因为只在attach构建。仅在真实Browser metadata/playback callback通过valid后对关闭且未收到sessionDestroyed的旧适配器重建；新实例完整执行原start/gate/endpoint校验。真实sessionDestroyed置终态，不允许此路径恢复。新实例沿原启动行为只读query_mode/query_favorite；不自动发送模式/收藏变更命令。

恢复不能放在publish/netaState：两秒被动reconcile也可publish，原合同不允许它attach或注册callback。当前修补保持callback静默时不主动重建，不声称修复旧S01静默覆盖限制。旧控件请求、nonce和pending不会转移，迟到回复不能确认新控件状态。

歌词暂停状态机和视图生命周期分路静态核查；没有可证缺陷则只封存排除证据，不放宽现有防串词/暂停位置门。

## 验证与停止发行

使用48源原生产生成器；所有变化必须逐项限定，新增方法/字段有明确白名单，其余执行内容保持。沿用真实宿主/SDK/API28验证门，仅替换新报告路径及SHA。完整生产输入仅候选3份Java、对应smali和release-plan可变；生成器和脚本等生产工具保持。三处原有dirty对照既有PRESERVATION.json。静态通过不等于两车现场根因或实车验收，旧V225发行冻结不覆盖本轮源码。
