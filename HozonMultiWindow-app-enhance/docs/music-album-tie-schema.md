# music_diag v9 / album_tie

本记录观察真实经验搜索选择，不证明源端身份、取到歌词、声音焦点或可见像素。复用现有 OfflineMusicDiagnostics 单worker/128队列、保留8健康等待位、F10/歌词存储预算、5秒同trace同stage抑制及累计丢失/I/O字段，不新增线程/文件或网络请求。同请求最多一条尝试；网络在解析候选前失败可以没有该记录。

基础字段与既有 music_diag 相同：v=9、process、source、package、selection、connection、flow、request、wall_ms、mono_ms、stage=album_tie（枚举57）、reason=observed、count、queue_dropped、io_failures_before、lock_contentions_before、rotations_before、source_overflow。flow/request/count>0，数字非负signed64，process为正pid加启动时单调纳秒。source/package仅现有目录标识，不含曲名、歌词、专辑、账号、VIN、原始ID或token。

新增字段：tie_ids=0..3（原全部门槛及同一最小时长差集合的不同ID数）、source_album=0/1（源专辑真实有界且保守归一化非空）、tie_albums_complete=0/1、exact_album_ids=0..tie_ids、decision=0..3。

decision 0：无候选或尚未到达最终决定，tie_ids/complete/exact均0；1：原唯一ID，tie_ids=1，专辑门槛未运行，complete/exact为0；2：原不同ID并列由专辑唯一解歧，tie_ids>=2，source/complete/exact均1；3：仍歧义，tie_ids>=2，不能同时source/complete/exact均1。任一source/complete为0时exact=0。

完整性在按ID去重前逐行验证：所有最小差合格行必须有album或al真实对象、name为长度1..512真实字符串且归一化非空；两字段同时出现必须均可读且一致；同ID行专辑必须一致。源缺专辑时仍可检查候选完整性，但不能选中。仅在source可用且complete=1时统计不同ID精确匹配数。其他时长差、未过原门槛行不参与。原唯一ID不因专辑缺失或冲突而被新增拒绝。

专辑归一化为NFKC、Locale.ROOT小写、统一Unicode分隔符/空白并去首尾空白；保留标点、括号和版本字样，不做子串或去版本。v6 album_relation继续原历史比较方式，新决策不能由v6推导。

scripts/album_tie_export.py使用f10_contract.export_bounded的32参数/16文件/40MB/200000物理行/4096B单行/4096结果/4MB输出限制；严格拒绝重复/多缺字段、非法数字/版本/枚举/跨字段关系、未知恢复后缀及无效日期。输出必须不存在；offline_music_export分流v9并生成独立album_tie.json，旧导出文件内容保持。敏感原始日志仅本地ignored .work。

r2补齐原aggregate支持的目录入口：仅展开mutwindown-*.log，源参数最多32；每目录最多检查4096目录项、最多取33个匹配项（含超限哨兵），再交共享读取器按真实解析路径去重和原有16文件/字节/行/输出预算处理。目录项、匹配数或源参数截断明确标input_partial与input_expansion，不能把部分0行写成无事件。未改变共享旧解析器。显式文件与真实目录两入口分别做旧输出对账，新v9正样本仍0。

实际新v9运行样本0；旧日志零行兼容扫描不能当新分支运行通过。检查input_partial、rejected、rows_omitted、累计队列/I/O以及保留窗口，缺行不能证明未发生。
