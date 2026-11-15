# 下次真实复发：最小接续输入

2026-11-15。用户已说明两车离线，下一次复发时会提供日志或事件区间。本轮不要求当前日志、驻车授权或补做场景，不连接重试，不以车名分类根因。V225不重包、未验收。

最低输入是发生时间（日期、时区及约一分钟区间）与当时原厂网易或独立应用路线。若用户只给日志，也先从日志已有source/selection/process辨认；无法辨认时明确未知，不能把app与OEM8强映射。用户若已有画面或明确“暂停后仍见歌词、约+5秒才消失”的描述，可缩小时间段；画面不是开始分析的前置条件。

只复用该区间现有F10和lyrics受管卷，不清日志、不注入事件、不读取播放器私有缓存。原文仅留对应ignored `.work/v225-pause-closure-chat-20261115/`；当前没有新增原始日志。若用户自然保留了更长窗口，优先覆盖暂停前10秒、首空白点及恢复后10秒；+35秒连续观察是后续真实验收条件，不是要求本次必须重现。

现有工具如下，全部从工程运行，Python固定 `E:/WorkBuddy/resources/vendor/python/python.exe -X utf8 -B`，输出用本会话.work下未存在的新目录：

| 工具 | 能回答 | 不能回答 |
| --- | --- | --- |
| `scripts/offline_music_export.py <已取得日志> --out <新目录>` | 38/39/40、sample/request/document/clear、外部metadata/playback与Browser事件；同时已有frame等专用导出 | 无行不证明回调没发生；统一refused不能给出精确门槛。 |
| `scripts/export_lyric_health.py <已取得日志> --out <另一新目录>` | 当次document/route/playback/gate/request/display/last_clear与丢弃计数 | 抽样不证明持续画面；没有ingress和确认/进度原始位置对。 |
| `scripts/export_music_route.py`（按现有CLI） | metadata真实收件、投递、重放及已有路由seq/parent关系 | route seq不是engine ingress；无法单独证明文档同一身份。 |

`lyric_frame_export.py`已被offline_music_export调用，不再另造扫描器或合成样本。先核导出器的部分读取/拒绝/截断/预算，不把“解析0行”改写为功能失败。

本轮另有stage58/v10诊断候选，合同见`SCHEMA.md`，仅在`candidate/project`，尚未生产集成或实车验收。若后续正式集成，配套聚合导出器会新增`pause_boundary.json`；它允许合法flow/request=0，首个失败组只能说明原判定边界，累计count不能解释为当前cause次数。本轮不要求在线安装该候选。

按顺序只回答四件事：

1. 暂停先经布尔回调、metadata ingress，还是外部PlaybackState？有metadata时先确认是否切Track/flow/文档，再解释38/ok。
2. 首空白之前是否仍有合格timed provider文档？39/ok还是refused或无行？成功退休后的旧frame closed必须检查同document_seq新accepted/submit，不能直接判清词。
3. 首次无文档/清除出现在Run/session、Track/selection、外部token/metadata，还是Host/View？以event、health和frame的真实时序保留多个可能性，不用车名选答案。
4. 如果只剩“39门槛未知”，明确缺的是同一次observe前置、确认/样本位置相等及lease/host/doc资格；若日志来自后续正式集成的v10版本，使用本轮有界phase/cause缩小首个失败组。没有v10时仍保留未知，不取消ingress、不把getter重戳、不复活旧文档。

当前无法用旧20文件或静态分析代替这些现场事实。待用户提供区间后，本会话继续原问题，不新建重复修复包，也不提前将P1—P7标通过。
