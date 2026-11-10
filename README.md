# AEP 增强制品

多个增强项目共用的 AEP 制品、版本说明与校验文件仓库。源码继续由各项目源码仓维护。

| 项目 | 说明 | 发布索引状态 |
| --- | --- | --- |
| [多窗口桌面](projects/multiwindow/README.md) | 哪吒 L（EP32），产品 V1.3.1 | 真实消费者合同待核对，尚未启用在线索引 |

项目资料放在 `projects/<project>/`，获准公开分发的 AEP 放在 GitHub Releases。版本标签采用 `<project>/v<enhancement-version>/<build-id>`，例如 `multiwindow/v2.0.16/multiwindow-05.33.33-20261110-104404634`。一个项目的最新版本只能由该项目已验证索引决定；仓库级 `latest` 不能代表每个项目。

当前基础资料不代表已发布任何安装包。待验包仅进入 Draft Release，正式发布和更新项目索引分别经过接收、分发审查与回读核验。Draft 无公共下载地址，不能写入公开索引。

阅读 [上传与回读流程](docs/RELEASE-WORKFLOW.md)、[索引合同](projects/multiwindow/index/README.md) 和 [保留与恢复](docs/RETENTION.md)。

仓库只使用现有免费仓库与 Releases；本方案不创建收费存储、付费服务、自动上传任务或 CI 工作流。明文 APK、原厂包、私钥、激活码、完整 VIN、车端原始日志及截图不在默认分发集合内。仓库没有替第三方软件或原厂资源授予再分发许可。
