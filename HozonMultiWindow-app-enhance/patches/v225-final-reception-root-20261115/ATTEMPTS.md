# 审查后只读核查及Git接收记录

2026-11-15。原封存与失败材料均保留。

- Root复核Spec时沿用了Standards的productionSnapshotSha256字段，KeyError退出1。未改任何文件；改为Spec实际manifest绑定后全部12载荷复核退出0。
- 实际提交清单复核首次用任意路径段.work作为私有路径判据，遇到准备封存内的generation report备份而退出1。随后按真实项目.work绝对范围判断；唯一项目.work输入为已固定report，备份也验证同字节，复核退出0。
- 暂存字节复核发现Git core.autocrlf=input把两份受审文档CRLF转换为LF；单次core.autocrlf=false的add未替换已刷新索引。未改工作区文件，按各文件实际原始blob显式更新索引后，479条清单逐blob复核通过。非绑定的既有work-log沿用Git标准LF；所有绑定文档与生产输入原字节一致。
- 唯一mainline提交4e07e165b8df83040c6775d7a014c8c78cc36ed2。approve/freeze/check均实际退出0，未跳关或改原门禁；唯一builder单次完整构建通知已发送。

所有以上失败均为本地只读核查或暂存接收问题，未形成新生产代码变更，不代表运行验收。
