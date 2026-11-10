# 导航采集离线质量 CLI（隔离候选）

本工具只读显式manifest列出的本地输入，只在本目录 `runs/` 下创建新结果目录。它未进入生产scripts、未修改采集器/TurnDiagnostics/valid/OEM。候选仍待主线独立审查和接收。

封存前运行现有真实尾片的例子（输出名必须尚不存在）：

```powershell
& 'E:/WorkBuddy/resources/vendor/python/python.exe' -X utf8 -B 'E:/muwindown/specs/enhancement-roadmap/research/nav-quality-cli-20261110/nav_quality_report.py' --manifest 'E:/muwindown/specs/enhancement-roadmap/research/nav-quality-cli-20261110/manifests/tails.json' --output 'E:/muwindown/specs/enhancement-roadmap/research/nav-quality-cli-20261110/runs/reviewer-tails-01'
```

manifest_version=1，inputs为显式数组；每项要求 `id/path/bytes/sha256/scope`，可选 `identity_namespace/provenance`。相对路径相对于manifest。scope允许head/tail/full_file/unknown，是材料范围声明，不会触发自动目录扫描或原车文件读取；本候选实际验证了head/tail。`identity_namespace`表示调用者明确声明的一组来源材料，不由文件名/session自动推断。不给namespace则每输入独立归并，跨输入身份仍未知。文件名中的卷号、仅相同session或采样revision都不能证明跨卷连续、同一设备或实际APK版本；revision `V2.0.4-collection-1`是采集格式标记，并非装车版本断言。

输出 REPORT.json 给输入完整性/预算、各身份组的原始valid分布、已观察门槛问题、诊断省略/输入裁剪和每输入seq区间；IDENTITIES.json 给原行位置/摘要、内容变体和冲突。没有字段默认补0，没有last-wins。缺身份/未知schema单列为无法归属，不进入已归属样本数。health没有seq，其时间锚点仅用于内容观察的保守归并，不是严格事件ID。

`contentSha256`是JSON解析后对象键排序和紧凑序列化的内容摘要，消除对象键顺序和JSON空白差异；rawLineSha256/输入sha256保存原字节区别。数值按Python标准JSON解码语义；本工具不把它作为原数值词法或原字节相等的证明。每个内容变体保留全部原行摘要与位置，复核时以原字节输入为准。同一身份有多个内容摘要即冲突，全部变体保留且不进入无冲突样本统计。

“观察到的编号间隔”仅在同一输入、同一完整身份组内计算，不连接不同输入/卷；即便本地供给的一个JSONL读取完整，也不把seq差额命名为missingSamples、丢帧或写失败。seq在捕获预约时分配，后续允许失败、门控失效、队列丢弃和写失败。尾片/头片未覆盖区间原因未知，不能据此算全行程有效率。冲突编号仍属于已观察编号，不会伪造新的未观察间隔。当前真实片段内部采样编号连续；跨片段有未覆盖区间，但工具没有据此推断丢样本。

源时间只比较同一输入、相同代次、按捕获seq排序的相邻供给值。`decreased/equal/increased`只描述记录的原始数值关系，绝不转换未知单位或宣称物理时钟回拨/传感器新鲜度。`previous_write_seq`不补生成未提供样本，也不证明最后一条当前记录已经完成写入。`diagnosticLossObserved`表示该样本携带的累计覆盖/省略字段出现正值，不是本条实际丢诊断数量，更不能累加得到整个行程丢失率。`inputGroupTruncationObserved`记录动态目标等原采集预算造成的裁剪，与JSON片段截断和诊断环省略分开。

退出码：0表示列明输入的解析流程结束，仍统一报告 `dataQualityVerdict="not assessed as pass/fail"`；3表示输入缺失/读取或摘要错误/字节或行解析预算导致不完整处理；2表示参数、manifest或输出错误。命令错误stdout即使其旧采集命令exit0也不能算日志；零样本仍不表示数据通过。所有结果保留unity_ack=null、rendered=unknown，不改原valid。

默认上限：128输入、单输入8MiB、总16MiB、10000物理行、每行32768B；可通过CLI缩小或在硬上限内显式调节。读取和摘要按流进行。records预算限制解析行数而非保证完整采样数；超限仍按字节预算摘要读取，记录未解析行数。超长行不尝试片段拼接；本地输入摘要不符的记录全部排除。CLI只能创建本目录runs/下尚不存在的输出目录，不覆盖源或旧结果。

真实验证及覆盖边界见 cli-validation-final/VERIFICATION.json 与 RESULT.md。validate_real_cli.py是本次17条实际CLI调用的执行记录器；它使用独占固定输出名，已运行目录不可覆盖。封存后原目录保持只读：独审应在自己的获准独占目录放置摘要相同的工具副本，使用原封存manifest读取固定输入，输出到该工具副本目录的runs/下。工具以自身所在目录约束输出；不要在原封存候选中新增回放结果，否则完整文件集核验会拒绝。没有新建或运行单元测试，没有伪造日志；摘要不符/缺路径/重复输入id只在显式负向manifest中改变控制元数据，输入日志字节始终真实且不变。缺字段、同键异值、未知schema等没有真实正样本，未声称运行覆盖。

封存后只读核验：

```powershell
& 'E:/WorkBuddy/resources/vendor/python/python.exe' -X utf8 -B 'E:/muwindown/specs/enhancement-roadmap/research/nav-quality-cli-20261110/seal.py' audit --sources
```

该命令只核封存及来源完整性，不能替代独立规范/规格审查或证明生产/实车完成。
