# 工单10：严格供词下一接缝调查

2026-11-09，Asia/Shanghai。本轮收窄了三个明确断点，**仍未证明可实现的严格 provider 或 QQ 真实选源 guard，因此没有写应用功能候选**。主线 V215/V214 SR 排查独立进行，不是本轮等待条件。

| 音源 | 本轮实际增量 | 未闭合合同 |
| --- | --- | --- |
| 汽水 1.1.35 | 定位队列变更时生成的真实 playSessionId UUID，以及其进入性能埋点的路径；明确单曲循环直接 stop→play 的分支 | 该 UUID 不是每次物理接受均更新的已证 occurrence；没有进入已见原歌词任务/seek完成/原子状态时钟 |
| 风火轮 3.3.7-car | 原队列 Bundle 保存在 Java，可回读；O3→MediaItem 仅传 URI；明确同 index transition 被 RNTP gate 压掉、PositionInfo 默认处理为空 | 原歌词请求身份、已接受物理实例及 seek 归属没有贯穿最终事件/metadata；索引、墙钟、window sequence 都不能单独补齐 |
| QQ | 区分 callingUid 权限检查、缓存策略、hi/verify 业务入口，以及 V215 OEM/app 两条选源生命周期 | OEM source5 未提供权威 user/token 映射；正常业务授权没有实证，无法静态填造 SelectionGuard |

**更正旧 QQ 叙述：**固定 DEX 未命中 SwordProxy 的基础分支中，`OpenIDAuthController.r([String])V` 只打印缓存权限条目，本身不触发授权。旧封存保持原样，本轮 [QQ报告](qq/FINDINGS.md) Q5 保留旧叙述位置及新方法证据。动态热修复与设备执行结果均未观察。

精确锚点共87方法：汽水23、风火轮41、QQ23，均保存原 smali 字节切片、原 APK DEX 指令字节、code_item/指令区偏移、完整逐指令列表。与旧53和汽水旧165的差集见 [METHOD-DELTA.json](METHOD-DELTA.json)；“新锚定”不冒充此前从未读过该语义，也不代表整包能力覆盖。风火轮完整 Hermes96 producer 复用既有封存，本轮没有重复整包 hbcdump。

- [汽水详细发现](luna/FINDINGS.md)、[风火轮详细发现](fhl/FINDINGS.md)、[QQ详细发现](qq/FINDINGS.md)
- [occurrence/歌词/seek/状态与clock传播矩阵](PROPAGATION.md)
- [最小合法观察计划及停止条件](OBSERVATION-PLAN.md)
- [精确方法索引](METHOD-INDEX.json)、[输入核验](INPUT-AUDIT.json)、[静态核验](STATIC-VERIFICATION.json)
- 两轴审查见 REVIEW.md/REVIEW.json，最终封存收据见 FINAL-VERIFICATION.json；这些收据只在相应步骤真实完成后生成，不代表运行时验收。

固定输入648项，另补充旧封存中的汽水165方法索引及 QQ raw binding 源文件只读来源。旧 strict-source-continuation 的13834文件及精确文件集合已核，风火轮134份复用研究副本逐项匹配原 producer OUTPUT-SHA256，而非仅做复制前后相等。最终核验再检查同一旧封存；不要求主线可变生产目录维持不变。

工具只把 DEX/源码当数据解析；没有目标 App/native/JS 执行、网络、ADB、业务命令、私有缓存读取、单元测试、播放器出包或部署。应用代码、SO、Git、生产、共享 map/worklog/index 均未写入；本轮所有写入位于当前隔离目录。
