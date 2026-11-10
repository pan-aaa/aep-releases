# 导航采集日志的离线质量报告

这个工具读取已经提取到电脑的导航采集日志，整理样本身份、原有 valid 值、重叠处理、诊断省略和输入截断。它不连接车机，不修改采集器，也不判断导航线或 SR 画面已经正确。工具与独审结果分别保存在路线图的 `research/nav-quality-cli-20261110` 和 `research/nav-quality-cli-independent-review-20261110`；以主线接收记录为准。

## 在新工作目录运行

原候选及独审目录已经或将被封存。每次分析先把工具复制到新的工作目录，在副本旁创建结果；不要往封存目录添加输出。以下 PowerShell 命令只在电脑本地创建文件。

```powershell
$navToolSource = 'E:/muwindown/specs/enhancement-roadmap/research/nav-quality-cli-20261110/nav_quality_report.py'
$navRunRoot = Join-Path 'E:/muwindown/HozonMultiWindow-app-enhance/.work' ('nav-quality-' + (Get-Date -Format 'yyyyMMddTHHmmssfff'))
New-Item -ItemType Directory -Path $navRunRoot -ErrorAction Stop | Out-Null
$navToolCopy = Join-Path $navRunRoot 'nav_quality_report.py'
Copy-Item -LiteralPath $navToolSource -Destination $navToolCopy -ErrorAction Stop
if ((Get-FileHash -LiteralPath $navToolCopy -Algorithm SHA256).Hash.ToLowerInvariant() -ne 'e870773b13536a0093585e78a09096ed4111315fd5c9c1be30d084b63b5d0ecd') {
    throw '工具副本摘要不符，停止分析。'
}
```

需要检查哪几份日志，就在 manifest 中明确列出哪几份。每项必填 `id`、绝对 `path`、实际 `bytes`、`sha256` 和 `scope`。可用 `Get-Item -LiteralPath`、`Get-FileHash -LiteralPath -Algorithm SHA256` 取得本地文件信息。`scope` 支持 `head`、`tail`、`full_file`、`unknown`；不确定提取范围时用 `unknown`。不要根据文件名填写同一身份组：未明确确认来源关联时，省略 `identity_namespace`，工具就会分别统计每份输入。

manifest 的外层格式为 `{"manifest_version":1,"inputs":[...]}`。具体字段和限制见候选目录的 `CONTRACT.md`、`README.md`；不要把头片、尾片写成全文件或全行程。原日志保持只读，manifest 和结果均放在本次新目录。

保存 manifest 后执行：

```powershell
$navManifest = Join-Path $navRunRoot 'manifest.json'
& 'E:/WorkBuddy/resources/vendor/python/python.exe' -X utf8 -B $navToolCopy --manifest $navManifest --output (Join-Path $navRunRoot 'runs/report')
$navExitCode = $LASTEXITCODE
```

结果目录必须尚不存在。默认最多 128 份输入、每份 8 MiB、总计 16 MiB、10,000 个物理行、每行 32,768 字节；超预算会明确记录，不会默默当作完整行程。大文件应先明确分批和范围，不能把被拒收部分当作没有问题。

## 如何理解结果

- 退出码 `0`：列出的输入已完成解析流程，不代表数据质量通过。
- 退出码 `3`：输入缺失、读取/摘要错误或预算限制，结果不完整。
- 退出码 `2`：参数、manifest 或输出位置有误。

`REPORT.json` 是汇总；`IDENTITIES.json` 保留原行位置、摘要和同身份的内容变体。同身份重复内容会归并，内容冲突会保留各版本，不用最后一条覆盖前一条。health 没有严格事件序号，其归并只是内容观察。

采样序号之间未观察到的编号不等于丢帧或写失败。原始时间数值的增减不等于已确认的物理时钟变化。没有 Unity 回执时，报告仍保留 `unity_ack=null`、`rendered=unknown`；valid 比例也不能证明车模、道路或导航线已经显示。

需要复核工具时可运行原候选 `seal.py audit --sources`；这是来源和封存完整性核验，不是重新执行实车验收。不要在原候选目录重新运行已完成的 CLI 记录器或覆盖原结果。
