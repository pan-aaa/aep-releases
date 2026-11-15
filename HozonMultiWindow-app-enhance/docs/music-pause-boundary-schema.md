# v10暂停边界诊断合同

2026-11-15，按主线最新明确授权直接准备候选，仅诊断；未改变业务保护或证明实车根因。阶段58 `pause_boundary`，version10，reason固定`observed`。原公共字段（process/source/package/selection/connection/flow/request/时间/计数及丢弃/I/O计数）保持，追加两个整数 `pause_phase`、`pause_cause`。不记录原始metadata/歌词/token/ID/进度正文，不新取源getter。

phase1为observe样本拒绝，cause为按原短路顺序首个失败组：

| cause | 原判定 |
| ---: | --- |
| 1 | Run不再live，包括observe入口前置 |
| 2 | Sample为空或Track不符 |
| 3 | Sample序号非正或回退 |
| 4 | Sample观察时钟负数或未来 |
| 5 | Sample状态不在原协议范围 |
| 6 | Sample位置负数或超过Integer.MAX_VALUE |
| 7 | Sample位置超过Track时长 |
| 8 | Sample观察时钟比last回退 |

phase2为Sample已经超过5秒但未调用retire，cause顺序：1 Sample不是原last，2尚未documentSent，3不是PAUSED。三者均满足则调用原retire，由phase3记录结果，不额外记录phase2成功行。

phase3为retire，cause0表示通过全部资格；1..17为按原短路顺序首个失败组：

| cause | 原判定 |
| ---: | --- |
| 1 | sender为空/非当前/closed/provider不符 |
| 2 | Host为空/未附着或Track为空 |
| 3 | sender.Track不是当前Track |
| 4 | sender.ingress/trackIngress/INGRESS不一致 |
| 5 | Sample为空/非当前historicalSample/Track不符 |
| 6 | Sample不是PAUSED |
| 7 | Sample位置不同于当前progress |
| 8 | Sample来自未来或尚未超过5秒 |
| 9 | lease来自未来或已达到原15秒期限 |
| 10 | 当前playing为真 |
| 11 | 没有explicitPlayback事实 |
| 12 | 正等待真实seek进度 |
| 13 | confirmedPause为空/Track不符/不是PAUSED |
| 14 | Sample序号或原时钟早于confirmedPause |
| 15 | 原Stamp或anonymous OEM选择门槛失败 |
| 16 | confirmedPause位置不同于Sample |
| 17 | 原pauseDocumentAvailable不合格 |

只返回首个失败组；后续条件可能也不合格，但不为了诊断执行原短路会跳过的getter/方法。phase1/2/3与cause组合在writer及exporter均严格校验。`flow`、`request`允许现有Trace的合法0值：Run创建时捕获track Trace，缓存命中可从未request；sender/Track缺失的早期拒绝也可能flow为0。不造request补证，`count`必须大于0。retire在有sender时用sender.track关联，否则回退当前Track诊断；Trace捕获及诊断均在异常保护内，不改变原39日志过滤、原因和成功/失败行为。

`count`沿用writer的source slot/stage/reason累计槽，在节流/队列准入之前累加，包含该槽所有phase/cause及被抑制事件，不按Trace、phase或cause独立计数。不能据此推断当前cause的次数。旧stage的sameTrace、计数槽与序列化逻辑不变；新stage58只给自己的Trace副本设置内部origin为phase*32+cause，因此仅新stage的节流比较受影响。共享writer的新增流量仍可能影响队列丢弃、I/O及预算，旧日志字节兼容不等于运行时完全无开销。

沿用原128容量writer、保留8健康槽、原事件预算/I/O背压及本地轮转，无新线程/定时器/文件。phase/cause进入Trace内部抑制指纹，避免同Trace不同边界在5秒/60秒节流中相互吞掉；字段仍只有上述两整数。相同phase/cause沿用原节流，缺行不证明无事件。

`scripts/pause_boundary_export.py`复用现有album导出器的严格envelope/数字/目录展开与f10_contract有界读取逻辑，只替换版本、阶段和两枚举校验，输出`pause_boundary.json`。聚合offline_music_export仅追加专用导出调用，所有旧文件保持原字节语义。真实v10样本本轮为0，禁止生成样本补证。
