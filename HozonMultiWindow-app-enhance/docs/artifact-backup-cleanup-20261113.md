# 2026-11-13 制品仓备份与本地清理

制品仓 `pan-aaa/aep-releases` 已完成账号认证及六份基础资料部署。远端 master 为 `10d6ade7e385a9d49ed61537baf3c43d2d3c2fa9`，六份文件按固定提交匿名回读，大小与 SHA-256 全部一致。

V2.0.14～V2.0.23 共十版正式接收产物已分版保存为 Draft Release，每版仅 AEP、RELEASE-NOTES.md、SHA256SUMS.txt，共三十个附件。AEP 合计 2,073,034,038 字节，全部下载回读后逐项验证大小与 SHA-256。Draft 需要有权账号登录访问；未正式公开发布、未改 latest、未配置真实应用中心索引、未上传 APK、原厂包、凭据或实车日志。

本地先将三十六个相同 APK/AEP 构建副本替换为硬链接，路径和内容保持，实测释放约 6.95 GiB。随后核对当前受保护输入和五十五份直接冻结文件，清理 V2.0.14、15、16、17、20、21 的本地 AEP 及构建目录副本，共十二个路径；临时下载的十个 AEP 也已从 C 盘清理。V2.0.18、19 被冻结引用，V2.0.22 为上一版，V2.0.23 为当前版，这四版 AEP 均保留并重新核对摘要。APK、源码及唯一原始日志未删除。

两批实测 E 盘可用空间合计增加 9,116,434,432 字节，约 8.49 GiB，终态可用 11,088,769,024 字节，约 10.33 GiB。D 盘约 2.76 GiB 可用，未删除其他项目、安装包或备份。

当前代码仍有主工程 `E:/muwindown`、旧工作树 `C:/Users/W/WorkBuddy/Worktrees/muwindown/main-b59b4972`、独立历史歌词工程及构建/审查快照。当前出包沿用 E 盘主工程。旧工作树的受控提交是主线祖先，受控文件干净，但存在九份独有未跟踪文档，已复制到 C 盘并验证摘要；该工作树没有额外忽略文件，本次仍保留。未把历史快照当多条生产线，也未宣称所有副本已清空。

原始清单和操作日志保存在 `C:/Users/W/.codex/disk-audits/muwindown-20261113/`：

- `REPORT.md`、`FINAL-CHECK.json`：盘点、边界与最终检查。
- `github-foundation-push-receipt.json`：六份远端文件回读结果。
- `github-backup/PLAN.json`、`BACKUP-SUMMARY.json` 和各版 `BACKUP-RESULT.json`：版本、releaseId、assetId、大小、SHA-256、回读结果。
- `dedup-actions.jsonl`、`dedup-result.json`：相同副本去重。
- `aep-cleanup-plan.json`、`aep-cleanup-actions.jsonl`、`aep-cleanup-result.json`：准确清理范围及逐项记录。
- `old-worktree-untracked.json`、`old-worktree-documents/`：旧工作树独有资料的校验备份。

恢复历史 AEP 时，登录制品仓，按 PLAN 中项目、版本及 build ID 找到对应 Draft，下载 buildId.aep，核对摘要后恢复为清单记录的原文件名和路径。不得覆盖已有标签或同名远端附件。更早版本尚未逐项核对接收依据，大型快照和历史工程也尚未全部归档清理；不能据本次结果删除这些唯一数据。

V223 已在本地正式接收，接收文档提交 `c03e2e7`，包和相邻 V222 对比见 `docs/media-v223-v222-comparison.md`。未部署车辆，未推送源码仓。其他研发仍暂停。
