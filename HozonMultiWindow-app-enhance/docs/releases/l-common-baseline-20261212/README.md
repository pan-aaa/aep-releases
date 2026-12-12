# L 双版本共同基线交付记录

2026-12-12：V1.2.1、V1.3.1 套餐一均已完成原完整入口出包、最终签名 APK 离线验包、AEP 自检与独立结构检查，并已接收公共功能基线。两包是离线验收通过的完整成品；尚未执行正式产品归集、CURRENT、台账、发码预览或实车验收。

用户本轮另行授权源码提交和制品远端推送。源码使用既有私有 Gitee 仓库；制品使用既有 GitHub 制品仓，沿用 Draft Release 归档，不扩大公开范围。仅上传已验 AEP、schemaVersion=2 索引、说明及摘要；明文 APK、作者凭据、VIN、台账和实车日志留在本地。

## 已完成的远端同步

- 源码快照：[502e9352d3fb69917fc8ebe31419fa39789ea0cc](https://gitee.com/cat-fishing-fish/zq-muwin/commit/502e9352d3fb69917fc8ebe31419fa39789ea0cc)。提交和推送退出0，推送后远端 main 与该提交一致；包含50项实际变更，其他任务工作区改动保留。
- [V1.2.1 草稿归档](https://github.com/pan-aaa/aep-releases/releases/tag/untagged-d9e714fc3e8255573e50)，releaseId `479053355`，AEP 188,914,931字节。
- [V1.3.1 草稿归档](https://github.com/pan-aaa/aep-releases/releases/tag/untagged-f49a18eb0016b09e53c9)，releaseId `479054826`，AEP 207,632,042字节。
- 每版4个附件：AEP、`enhancements.json`、`RELEASE-NOTES.md`、`SHA256SUMS.txt`。上传入口退出0；最终再次读取 GitHub API，8个附件均为 uploaded，大小及服务端 SHA-256 与本次已接收摘要一致，没有重复计算本地大件摘要，也未整件下载回验。
- [remote-receipt.json](remote-receipt.json) 保存实际 tag、assetId、下载地址、原名与 GitHub 规范化文件名映射和摘要。两份草稿仅对有权限的账户可见；没有覆盖旧制品、公开发布或更改 latest。

- [用户更新公告](../../L双版本共同基线更新公告-20261212.md)说明本次七项用户可见变化及上车复测场景。
- [功能日志](../../L双版本功能日志-20261212.md)说明保留能力、公共对齐范围和必要版本差异。
- `accepted-artifacts.json` 保存本次四件、最终验包和共同基线接收的实际摘要。
- `source-provenance.json` 限定本次来源和工具快照；既有工作区其他任务改动不随本批提交。

共同基线覆盖268类：252类同字节、15类方法归一化等效、1类保留版本资源适配。两包各自使用原厂底包、宿主和兼容元数据，不可交叉安装。生成自检 payload 与 APK 签名通过，独立结构检查退出0；完整信封解密和实车功能表现未验证。

源码快照包含已接收的前置公共实现及本批歌词、生命周期修复。两份制品在提交前已经构建验收，本轮不据提交重新构建。历史生成配置及编译桩的可维护副本放在 `patches/lyrics-baseline-20261212/`，仅将桩引用迁出临时目录；冻结生成配置、实际装配及验包输入不改。该副本供下一批冻结选择，本轮未执行它，也不把历史恢复材料或执行授权收入源码仓。

L121 沿用2026-12-11 20:57发行字节，未重生产；L131 实际发行时间2026-12-12 02:45，原完整入口只生产一次。完整本地技术报告位于 `E:/muwindown/.work/l121-mainline-succession-20261211-r1/出包报告.md`；原失败及精确恢复记录继续保留本地。
