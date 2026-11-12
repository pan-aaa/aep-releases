# music_route v1

独立 F10 tag：`music_route`。不增加 OfflineMusicDiagnostics stage，不读取或输出包名、歌名、媒体 ID、歌词、VIN、token 或对象地址。`source`、`selected` 是实际整数音源 ID；0 可能表示尚未知，不将它或负 ID 强行映射为某个应用。UID 仅为同一轮已有 Watch 的整数事实。

## 完整字段

严格要求以下33个字段各一次，值为规范十进制 signed int64；无加号、前导零、负零、额外字段或文本。

```
v pid mono_ms observed_ms flow seq parent event reason source selected selection connection
captured_selection captured_connection explicit captured_explicit card uid catalog external joined
sessions playing root follower latest lease external_selected main count suppressed dropped
```

| 字段 | 含义 |
| --- | --- |
| v / pid | 版本1 / 实际进程 PID；PID 可重用，不能单独证明同一进程生命周期 |
| mono_ms / observed_ms | 记录时单调时钟 / 原通知、包、请求或扫描捕获时间；未捕获为-1 |
| flow | 1 OEM source notice；2 metadata/snapshot/gate；3 public scan/follow |
| seq / parent | 进程内诊断序号；0未知；parent仅从真实 Request.notice 或同步 replay 上下文继承 |
| event / reason | 下表固定枚举，原因码只描述已执行分支 |
| source / selected | 本事件实际 source ID / 记录时当前选择 ID；INFO_GATE已读取的source原值保留，含负int32；仅明确未捕获source的HOLDER_GATE可继承同步replay source，否则0未知 |
| selection / connection | 记录时不可变 SelectionGuard.Stamp 的世代 |
| captured_selection / captured_connection | 事件捕获的 stamp 世代；成对-1表示未捕获 |
| explicit / captured_explicit | 当前显式选择世代 / notice捕获值；非 notice通常为-1 |
| card | 主线程当前 card epoch；非主线程必为-1；不是 lease有效证明 |
| uid | NOT_JOINED 同一轮候选已有 Watch.uid；其它事件-1 |
| catalog / external / joined | 三态：-1未求值或未知，0假，1真；不额外查询补齐 |
| sessions / playing | 仲裁或同一扫描已有计数；-1未知；部分扫描不能视作完整 all-paused |
| root | 现有 root变化拒绝门槛：0已失败，1已通过；1也包含 notice.hadRoot=false，不能理解为存在有效 root |
| follower / latest / lease | 已执行门槛的三态事实；未执行为-1，不重新调用门槛采样 |
| external_selected | OEM仲裁的真实入参；其它事件-1 |
| main | 实际日志调用是否位于主 Looper：0/1 |
| count | 同 event+reason 的进程内累计调用数，包含限流前调用；饱和至 Long.MAX_VALUE |
| suppressed | 本 schema 全局累计限流/行长抑制数，饱和；不是当前 seq 的丢失数 |
| dropped | 复用诊断队列的全局 dropped，包含已有 music_follow/music_identity，不专属于本 seq |

序号从1递增，到 Long.MAX_VALUE 饱和；饱和后多个事件可能重号。0和饱和序号不做组关联。序号只用于诊断，不能授权、延长新鲜度或替代对象/租约检查。记录字段仅是标量观察，不新增状态扫描。

## 事件和原因

| event | flow | reason |
| --- | --- | --- |
| 1 notice入口 | 1 | 0收到真实通知；1非OEM通知（同一通知也曾记录0） |
| 2 pending | 1 | 0保存pending |
| 3 delivery | 1 | 1过期；2显式选择变化；3root变化；4follower不活跃等待；5pending已变；6后续通知替代；7catalog缺失；8未joined；9非latest；10仲裁拒绝；11生命周期清理 |
| 4 arbitration | 1 | 0 follower不活跃，尚未执行权限/会话扫描，sessions=-1、playing=-1；32+r 冲突拒绝；64+r externalSelected且观测不完整拒绝；96+r 接受。r只可能为0 OK、1权限、2不可读、3超过上限、9缺state；64+r不允许r=0 |
| 5 commit | 1 | 0 followOem返回true；1返回false；不是元数据或像素成功 |
| 6 public NOT_JOINED | 3 | 0同一扫描拒绝，三元组只允许(0,-1,-1)、(1,0,-1)、(1,1,0) |
| 7 public follow | 3 | 0开始新bind；1follower不活跃；2未joined；3不permits；4复用follow token；5复用显式route；6同selected intent转cardWaiting；7browser关闭；8返回true；9异常 |
| 8 metadata入口 | 2 | 0 qualified packet；1null；2读取source失败；3非OEM；4metadata gate拒绝 |
| 9 native delivery | 2 | 0 callback返回true；1stamp过期；2metadata gate；3age；4回调前revision变；5回调后revision变；6pending被替代；7cancel |
| 10 replay | 2 | 0 invokeCallback返回true；1失败；不证明下游Holder/UI提交 |
| 11 info gate | 2 | 0允许；1null；2外部音源被选中；3allowOemMetadata拒绝；4反射异常 |
| 12 holder gate | 2 | 0OEM分支透传、该方法未验证lease；1holderLease失败；2外部render分支；3lease通过但owner不匹配 |
| 13 snapshot | 2 | 0requested；1timeout；2callback返回true；3cancel；4初始snapshotCurrent失败；5Request构造失败；6worker队列拒绝；7fresh/deadline/snapshotCurrent复合拒绝；8host identity/binder复合拒绝；9failed/null；10source不符；11revision/latest；12反射异常；13worker预检复合拒绝；14active被替代 |

仲裁接受码只在 playing=0 且原返回分支允许时记录；r非0时 external_selected必须为0。它保留原生 OEM→OEM 的既有规则，不将公共 NOT_JOINED 变成 OEM 权限。

native metadata入口/交付的parent始终0，即使source相同或时间接近也不与notice推定关联。snapshot的parent是它实际notice.seq。同步invokeCallback期间的info/holder gate可继承精确seq和parent，finally恢复上下文；异步Holder刷新或其它UI路径生成独立seq、parent0。renderExternal OEM透传不验证lease，宿主可能更早拒绝，因此event12不能覆盖全部Holder入口。Request.run在RPC返回后发现expired/active变化可直接返回，没有新增单独阶段；timeout/cancel/superseded受限流时也可能未观察。

## 生产端预算

固定2个 `14*128` long数组；无按包名/序号增长的Map。同event+reason每5秒最多1行，再受全局每10秒最多24行限制；单行payload至多1024字符，否则抑制。继承单线程、16容量异步日志队列；队列拒绝只累计dropped。计数在限流前增长。并发下落盘时间/行次序不代表业务因果顺序。诊断不刷新lease，不调用播放/连接/反射查询来补事实。

## 离线合同

`f10_contract.py` 从已封存r2逐字节复制，来源和SHA记录于EXPORTER-DEPENDENCY.json。完整匹配真实F10时间戳、tag、数字payload和可选一次已知 `ssLog_recovered` 后缀；不任意剥尾。未知、畸形、重复后缀、截断、无换行、重复字段、非法枚举和不可能的行内关系均拒绝；异常记录只有来源索引/行号/固定原因，无原文。

读取上限：32路径参数（最多再消费1个哨兵）、每路径4096字符、16常规文件、总实际读取40,000,000字节、200,000物理行、每行4096字节、4096接受行、256拒绝详情、32输入问题。最终紧凑ASCII JSON上限4,000,000字节，读取器为附加摘要预留65,536字节，最终serialize再次硬限制；完整/部分读取、被省略计数与读取字节SHA均显式输出。不展开目录或glob。

摘要最多32组，每组最多16个数值(event,reason)组合；行表仍受4096/输出预算。按**输入文件+pid+flow+seq**分组，进一步避免跨采集文件误连；同文件PID重用仍无法排除，结果显式标注。parent_group_observed只说明精确parent对应的flow1组也出现在受限摘要中，不保证日志完整、同进程生命周期、元数据或像素成功。不同seq的public scan和follow不凭时间补关联。达到摘要上限仅标summary truncated，接受行仍可单独检查；0/饱和序号不分组。

stages_not_observed列出该flow尚未观察的阶段目录，包含互斥或不适用阶段，**不是待执行步骤或失败证明**。不得把某条回调返回、仲裁接受或commit返回值升级为Holder/UI已更新。CLI在拒绝或输入/输出partial时返回2，其余返回0；summary自身truncated另有明确标志。
