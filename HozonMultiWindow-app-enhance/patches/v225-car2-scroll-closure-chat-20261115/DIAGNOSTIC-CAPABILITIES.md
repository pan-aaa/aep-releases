# 既有诊断能回答什么

2026-11-15，适用于两车，基于当前V225代码及r2显示合同。这里只映射实际字段，没有制造日志、执行采集或要求用户立即补样本。

| 需要判断 | 现有证据与能回答的范围 | 不能据此回答 |
| --- | --- | --- |
| 是否同一请求/显示文档 | v8基础字段process/source/package/selection/connection/flow/request，document_seq、view_revision；document accepted/closed与各stage关联。 | document_seq为进程内对象序号，不是歌词内容指纹；两次request不同不能证明文档内容不同，同序号也不是上游响应签名。不能跨进程直接合并序号。 |
| 为什么显示空位/等待 | frame_kind区分lyric/rest/status/prelude，row_index/row_count/row_empty、row_time_ms、邻行时间及nearest非空邻索引；host/submit原因区分no_document/index/preview。 | 没有正文，不能判歌词文本正确、两次空行布局完全一致或上游候选是否同版。rest=2不等于没有有效文档。 |
| 源位置还是索引不对 | raw_position_ms、projected_position_ms、sample_age_ms、speed_bucket与原行时间/索引。-1明确未知。 | 没有源端原子seek代次；不能把分开的getter视为原子状态/位置。speed_bucket不是精确float速度。匿名native索引窗口不能变成timed整曲时间轴。 |
| 是否提交/调用绘制 | host→submit→draw，关联revision与document；drawn cause。 | 不是完整帧链或Surface显示回执，不能证明像素可见、顺滑、无掉帧或无遮挡。VIEW_DRAW计数也不是fps。 |
| 是否触发过渡 | transition、相邻原索引、同身份、playing健康状态及投影字段，结合实际代码门槛。 | 单条transition=1不证明完成180ms动画，也不能还原每帧y坐标。没有该条不能证明没有动画。 |
| 过渡中暂停是否停止 | 自然暂停状态/健康采样与新revision的transition=0、后续视频，原时钟/身份稳定；恢复后新索引可继续对账。 | 不记录每个回调移除动作；没有单独的cancel_cause。主线程投递前延迟或transition中间像素是否冻结，需真实视频。现合同为取消并到目标布局。 |
| 显示被明确清理的原因 | v8 frame_cause已有hidden/geometry/invalid_identity/invalid_clock/clear/failed/detached/window/disposed等；health.last_clear再区分Engine清track原因。 | 记录可能因限频/队列/轮转缺失；缺少某cause不证明没发生。health.last_clear=0也不表示View从未clear。geometry没有完整Rect/每帧裁剪。 |
| 文档退休的具体上游动因 | DOCUMENT closed证明该Frame已退休，若同窗请求/selection/Track/owner变更记录齐全可串联。 | `LyricFrame.retire`统一写closed；Host.frame替换、Request.close的具体调用动因没有独立枚举，不能单凭closed唯一反推是doc、owner、Track、Stamp或取消原因。 |
| rest暂停超过5秒为什么未保留 | 真实pause receipt/39 ok或refused/40失效原因、health/frame与视频；源码保留当前Host/View同doc/session/Track/Stamp/rest资格。 | 39 refused本身不细分所有谓词；缺实时doc/native/pause/host链时不能唯一定位哪个guard拒绝。不能为取证放宽身份门槛。 |
| 样本缺失与日志健康 | frame_suppressed、queue_dropped、io_failures_before、轮转及store预算丢弃等既有数字。 | frame_suppressed是共享host预算观察值，不是全局丢失总量；不能按frame_seq缺口补事件或制造连续帧。 |

## 限频为什么影响解释

LyricFrame.event对同stage/revision/cause/kind/index去重。每个host共享预算每秒最多2条非DOCUMENT观察，其中为draw留一位；DOCUMENT accepted/closed是每身份一次，仍经过共享writer。SmallLyricView.drawn每revision至多尝试一次。writer队列、容量、I/O、退避、轮转和片段导出都可能缺行。因而stage顺序缺口只能记作未观察；transition、draw或closed单条都不是完整行为证明。

## 真正缺的最小信息与增量条件

当前静态分析确认一个可表达性边界：统一`DOCUMENT closed`不含退休调用动因。现有frame_cause已能回答View自身明确clear的原因，故不能为这些已有原因再添一套日志。

只有下次真实复发在完整窗口中出现closed，且既有request、selection/connection、health.last_clear和身份链仍无法区分退休来源时，才评估最小增量：在原“每身份一次closed”记录上附有限整数的退休来源枚举，覆盖文档替换、owner/Track替换、Stamp失效及Request关闭；未知继续明确unknown。复用原预算和写队列，不增加频率，不记录doc正文、metadata、token或原始ID。若需要知道Request关闭的上游动因，则先沿实际调用点核实，不能把“Request关闭”本身冒充根因。任何新增字段须与严格导出版本及旧schema兼容一起审查，不能向v8偷偷追加字段或占用现有57号专辑诊断。

该条是有条件的最小设计建议，**本轮不实施、不为此出包，也不要求先补日志才继续静态工作**。跨request内容相等、精确几何及每帧动画另属不同问题；现无修订后故障证据要求增加这些信息，不扩大为通用全量跟踪。

## 下次复发的最短处理

先采用用户提供的事件区间。复用现有`offline_music_export.py`（会输出v8）、`lyric_frame_export.py`和`export_lyric_health.py`，输出到本任务对应ignored `.work`子目录；不改解析门槛，不因0条而判功能不存在。原始日志/媒体/曲名/歌词/账户token留ignored `.work`，对主线仅交数值、摘要和路径。

对同一process/source/selection/connection/flow/request/window，按实际mono_ms排序并结合wall_ms与视频时间；先判断是否换文档/身份，再查投影及索引，再看host/submit/draw的已记录cause。跨request复看明确保留“无法证明文档内容相同”。复用既有视频抽帧工具时先适配输入/输出到本会话目录，任何图片查看前严格核≤1,048,576字节；本轮未执行。

后续运行验收的≥10次相邻index+1仅计真实自然连续播放，且需要视频判断平滑。rest应保留上下非高亮邻句和中间空位；seek/快跨句不补间旧段；真实暂停被接收后停止纵向/横向运动，恢复不重放旧过渡。静态分支及schema正确只能作定位依据，不能独立判这些画面通过。
