# L121 / L131 SR环境采集修复双包

状态：双版完整包已构建、签名及离线验包，并已上传既有制品仓的草稿发行。新包尚未安装或实车验证；CURRENT/台账未提交，未公开发布。

- [逐包制品、摘要、退出码与检查结果](delivery.json)
- [消费者释放与保留边界](E:/muwindown/.work/build/l-srfix/261212/CONSUMER-RELEASE.json)
- [易读更新公告](../../SR环境采集更新公告-20261212.md)
- [源码提交及远端制品回执](remote-receipt.json)

## V1.2.1

- buildId：`multiwindow-full-stock30814-20261212-sr-environment-121-r1`
- 发行时间：2026-12-12 22:14:24（北京时间）
- AEP：[V1.2.1完整包](<../../../out/1.2.1/full/多窗口桌面-哪吒 L（EP32）-V1.2.1-一-2026-1212-2214.aep>)，188,932,109 B，SHA-256 `d747bb39efb1a3d33c54ccb8e2190b0e33bb2940db7dc28c5a3fb3207c904de6`
- APK：188,925,434 B，SHA-256 `af87de0fbc97926415df8fcca3f45fa8f3831d1e1308816608d6f227f2e6f535`
- producer、最终APK检查、AEP生成自检、独立结构检查、同件最终内容验收均通过。

## V1.3.1

- buildId：`multiwindow-full-053333-20261212-sr-environment-131-r1`
- 发行时间：2026-12-12 22:45:26（北京时间）
- AEP：[V1.3.1完整包](<../../../out/1.3.1/full/多窗口桌面-哪吒 L（EP32）-V1.3.1-一-2026-1212-2245.aep>)，207,649,216 B，SHA-256 `929a1d4483503a8e36efd654840b7680fc975cc0552b7a4870f0318781352a52`
- APK：207,616,234 B，SHA-256 `d0857fe5504e1588b4764731821269f021abfb66db0991a2295de624318695a2`
- producer、最终APK检查、AEP生成自检、独立结构检查、同件最终内容验收均通过。

两包各自完整DEX owner/分区集合匹配，各20个变更类与本批冻结装配逐类比较通过；DEX和签名条目以外，最终APK与各自上一包仅`assets/lyrics-build.json`变化。作者指纹、稳定增强ID及VIN激活模式保持。AEP create自检的payload与APK签名已验证；结构检查范围为structure。未执行完整AEP envelope验证、设备操作、公开发布、单元测试或激活码签发。

真实producer与补充最终验包的分码记录位于`.work/build/l-srfix/261212/{121,131}`；旧失败尝试保留，失败均为准备/验包观察脚本故障，修复后从该阶段续接，没有重跑已成功的producer。构建终态时曾观察E盘余量约6.3GiB，后继观察余量已有变化；本会话未清理，后续大写入须重新核空间。构建前余量实测满足门槛。

## 远端同步

源码快照为[`fbc13a048b1941554c2a52b0361c8d6e76a8df74`](https://gitee.com/cat-fishing-fish/zq-muwin/commit/fbc13a048b1941554c2a52b0361c8d6e76a8df74)，commit与push实际退出0，远端main读回一致。此后文档回执提交不改变制品来源。源码仓保留本批修改及既有源码，未将工作区其他任务改动一并提交；源文件与已构建制品的关系见[source-provenance.json](source-provenance.json)。

- [V1.2.1草稿归档](https://github.com/pan-aaa/aep-releases/releases/tag/untagged-964f5338aa58d759dcee)，releaseId `479619970`。
- [V1.3.1草稿归档](https://github.com/pan-aaa/aep-releases/releases/tag/untagged-05a5bcf9d6363db2edb5)，releaseId `479621110`。

每版4个附件：AEP、`enhancements.json`（schemaVersion=2）、`RELEASE-NOTES.md`和`SHA256SUMS.txt`；8件均已核对GitHub服务端uploaded状态、大小及SHA-256。草稿仅对有权限账户可见，未改变latest；GitHub规范化的附件名及实际下载地址保存在回执。只上传已验AEP原件和配套小文件，没有上传明文APK、密钥、VIN、台账或实车日志，没有重复本地大件hash或完整下载。

上传首轮在任何远端写入前因辅助脚本误将前导计入`headerSha256`而退出1；第二轮在创建草稿时因错误使用Gitee源码SHA作GitHub目标提交，被HTTP422拒绝，退出1且无上传。仅修正这两处接缝后，第三轮上传native/wrapper0；原失败脚本、真实gh子命令raw及分码保留`.work/build/l-srfix/261212/remote{,-r2,-r3}`，顶层失败输出仅原工具转录及注明来源的摘录，不补造raw。

本目录JSON按`.gitattributes`保留原字节，便于与冻结摘要核对；最初源码提交中的文本换行规范化副本由后续回执提交补齐原字节，本地冻结及历史硬链接从未改写。
