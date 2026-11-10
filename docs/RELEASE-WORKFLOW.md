# AEP 上传、回读与接入

## 1. 接收与审查

由唯一 builder 生成成品，主线正式接收后，固定源提交、build ID、最终 APK/AEP 的大小与 SHA-256，以及完整发行检查回执。检查批准的公开附件；排除明文 APK、原厂包、作者私钥、激活码、完整 VIN、车端日志和截图。资料含有第三方内容时核对再分发授权。只通过离线检查的包要保留未实车验证说明。

## 2. 先存 Draft

确认仓库与项目标签不存在冲突，以项目独立标签创建 Draft Release。上传 AEP、公开发行说明和仅覆盖附件的 `SHA256SUMS.txt`。标签与附件一旦被接收不复用来覆盖其他字节；修订使用新 build ID/标签。Draft 保存不等于正式发布，Draft 资产需要有权访问者读取。

可使用已登录 GitHub CLI 执行以下操作；占位参数需替换，不能直接运行：

```text
gh release create <project-tag> --repo pan-aaa/aep-releases --target <verified-commit> --draft --title <release-title> --notes-file <public-notes-file>
gh release upload <project-tag> <approved-aep> <SHA256SUMS.txt> --repo pan-aaa/aep-releases
gh release download <project-tag> --repo pan-aaa/aep-releases --dir <new-readback-directory>
```

不使用 `--clobber`，不覆盖已审查资产。凭据仅保存在用户的本地凭据管理中，不进入命令日志、聊天或仓库。

## 3. 回读核验

从远端读取 Release ID、tag、target、draft 状态和完整资产列表，记录每个资产 ID、名称、字节数和官方返回摘要（如有）。随后下载到全新目录，流式重算实际字节数和 SHA-256，与被接收本地原件逐一相等；再以既有 AEP 工具执行独立结构检查。下载摘要通过不代替加载器验签、兼容或激活检查。保存本地回执及对象身份，不在公共文件记录授权下载 URL 的敏感查询参数。

## 4. 正式发布与索引

仅在公开分发范围、实际索引合同与正式发布获准后，将对应 Draft 发布，并禁止把该项目标成整个仓库的统一最新版。以未登录读者身份重新下载资产并复算摘要，核实 URL/重定向和项目索引消费者读取。最后提交并推送真实兼容索引，远端按提交 SHA 回读索引原始字节并比对本地 SHA-256。发布前后的索引、资产和授权回执均保留。

此文件描述操作流程，实际执行结果以逐项回执为准。
