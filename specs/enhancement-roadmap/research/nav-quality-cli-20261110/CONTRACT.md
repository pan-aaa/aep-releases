# 导航离线质量 CLI 候选范围

2026-11-10。按主线明确批准的建议 A 实施，仅本目录可写。B 保留排队；本目录不是生产脚本或采集器变更。主线后续另行独审。

真实字段先核查，原字节权威源副本和既有回收材料见 SOURCES.json。NavSnapshot.java:138–161 的记录有 schema_version=1、revision=V2.0.4-collection-1、session、generation、seq；NavCollector.java:14 的随机 session 为类加载生命周期标识，:236 的 seq 是捕获预约时递增，:249/:366–372 等路径可无最终写入。seq 不是保证连续落盘的行号。generation 是控制代次，不能缺省为0。健康行见 NavCollector.java:424–430，没有 seq/revision，仅有本地 elapsed_ms；其 callback_count 是既有回调计数，不是严格的跨文件唯一事件ID。

本次真实21份尾片：97个完整采样行、108个完整health行，按已有字段相同的内容可复算43个采样身份与47个health观察；其中重复采样54次，没有发现同键异值。21个不可解析行包含5条“inaccessible or not found”命令输出，16条从JSON中间开始的尾片。10份真实头片用于补充验证EOF截断。stdout含CRLF传输痕迹，原字节摘要保留，不改日志或把传输字符当采集新增字节。

采用显式manifest，优于按目录/文件名自动猜测来源。每个输入有独立id、实际路径、bytes、SHA256、scope=head/tail/full_file/unknown、可选identity_namespace。namespace是调用者明确给出的材料集合边界，并非工具从session或文件名推断设备/卷。未给namespace时仅在该输入内部归并，不跨文件合并，并标明跨输入归属未知。scope由调用者声明；工具完整读取某个本地尾片并不说明原车文件完整。

采样身份为(namespace，schema_version，revision，session，generation，seq)，每个必要字段均验证类型和值；缺字段/未知版本不自动补齐，不纳入已归属样本。health仅报告(namespace，schema_version，session，generation，elapsed_ms)锚点下的内容变体，不声称elapsed_ms是严格事件ID。每种canonical JSON内容保存摘要和全部输入位置；同键异值列冲突，不选最后值或把任意变体算通过。canonical摘要只消除JSON空白/对象键顺序，原行摘要与原输入摘要仍保留。

统计只针对有完整身份且无冲突的供给记录。原valid按true/false/unknown三分；同时列出原门槛字段的false/missing与元数据未知，不重写valid()。source_time仅原始数值重复/回退比较，按同输入/同代次的相邻采样捕获seq排序且标记比较间隔；未知单位不换算。缺段只报告每输入观察到的seq区间和相邻编号间隔，不叫missingSamples、丢帧或写失败，不把同session的不同卷首尾连接起来。previous_write_seq只作原字段观察，不补生成未提供记录。

解析完整JSON行；不拼接碎片或跨文件恢复。边界错误区分tail首行、head末行、未知边界、内部损坏、UTF-8/重复JSON键/非标准常量、命令错误文本、未知schema/缺身份。完整合法但无末尾换行的JSON仍保留，另记EOF无终止符。输入读取/摘要/大小/预算异常明确报告；未完整处理不能称全文件已覆盖。

工程预算是本工具实现上限，非车端性能门槛：默认128输入、单输入8MiB、总16MiB、10000物理行、每行32768B；硬上限分别128、16MiB、64MiB、100000行、1MiB。manifest最多512KiB。流式读取并摘要；超长行有界丢弃解析，保留位置/字节数/摘要；预算不足的输入不静默跳过。输出仅允许本目录runs/下新目录，不覆盖任何已有结果或输入。

交付包含候选代码、说明、manifest、输入及来源摘要、真实CLI回放命令/退出码/输出、封存校验器。实际验证用既有真实材料，不新增或运行单元测试，不制造伪造日志用例。未在真实材料出现的冲突、缺身份、未知schema等分支保持运行覆盖未验证，可静态检查但不声称已跑通。不会创建新代理/聊天，不执行Git、设备、网络或完整构建。
