# 受限并行摘要与原库存范围

只改本候选内部的文件读取调度。受控 `scripts/reverify_release.py` 和 `scripts/release_contract.py` 均不修改，其精确源字节在sources/，由ORIGINS及候选封存固定。

| 项目 | 原库存 | 本候选 |
| --- | --- | --- |
| decoded路径 | current_inputs枚举target/decoded.rglob('*')中is_file | 相同枚举和is_file |
| decoded排除 | 相对路径任一part为build、dist或__pycache__ | 同一集合、同一相对parts判断 |
| decoded键 | 'target/decoded/' + decoded相对POSIX路径 | 同一路径对工程根relative_to的POSIX路径，两者相同 |
| Java | target/java.rglob('*.java') | 相同 |
| Python | scripts.rglob('*.py') | 相同 |
| metadata | metadata.rglob('*.json') | 相同 |
| 内容 | 每文件读取当前真实字节做SHA256 | 每文件重新打开，按1MiB块更新同一SHA256；不改字节、不解析后代替原文 |
| 输出 | dict(sorted(values.items())) | 相同 |
| 异常 | 读取失败直接异常，不能成功 | ThreadPoolExecutor.map中的异常传播，不能返回成功 |
| 调度 | 串行 | ThreadPoolExecutor(max_workers=8)；不无限派生、不产生子进程 |
| 路径安全 | 原门禁在实际引用路径处执行located | 每个库存文件的located(resolve/越界/逐级symlink与junction)与SHA一起在最多8线程执行；键复枚举仅检查集合 |

不增减任何glob，不按已知旧清单只读子集，不使用mtime或旧摘要，不跳过原厂文件、资源、SO或metadata。keys必须唯一；摘要完成后再次枚举完整集合，新增/消失的键即失败。`validate`在契约前后各调用一次完整inventory，全部摘要重新计算并要求 before==after==expected；approve写唯一reviewed转换后再完整读取并精确比较一项差异。freeze/check也各自重做这些读取。

verify_map只验证JSON映射的键语法及64位摘要格式，不串行触发全树resolve/stat。它不打开映射中声明的路径：实际打开的证据均走located；真实库存内每一个文件均在读取线程内走located。映射与真实完整库存必须等值，因此不能靠映射引入工程外路径或漏掉输入。

原check_changes允许显式current参数。本候选把本次完整库存内全部target/decoded项去掉固定前缀后传入，不改变原方法内的任一断言。它仍精确比较1857累计白名单、前后文件hash、可信beforeFile、method_delta、outsideMethodsBeforeSha256、outsideMethodsAfterSha256；独立运行原check_feature_generation/check_historical_hosts/verify_versions。

SHA256分块读取与一次read_bytes对相同文件字节具有同一摘要定义。两个完整读之间如有永久漂移会失败；不把文件系统当事务快照，也不声称消除所有瞬态写入竞争。root在批准/冻结/唯一构建期间保持生产单写者约束。

准备阶段未对运行中的生产全集执行并行扫描，因此没有实测性能数字或全量运行等价通过声明。等价性需纳入本次整版独立代码审查；正式approve/freeze/check的完整真实库存结果才构成运行证据。每轮输出仍绑定完整inputs、实际count与按原JSON排序规则计算的inputSetSha256。
