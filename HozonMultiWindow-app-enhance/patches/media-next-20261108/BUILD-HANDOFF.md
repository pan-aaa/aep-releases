# V2.0.12 唯一发行交接

工程 `E:/muwindown/HozonMultiWindow-app-enhance`，原出包会话 `01a1b52c-b023-7ea1-a393-445e36c96569`。用户已授权本地按工单合入并出包。先完成双轴复核、源码提交和真实冻结，收到主线具体冻结摘要后才运行发行。此文档本身不表示审批、冻结或构建已经完成。

范围为已合入汽水外部小卡75px门槛及固定匹配/布局原因，叠加网易安装标记/init/change/helper/source8目录的被动有界诊断和离线导出。完整94功能类受控生成通过；组合102类SDK/OEM ABI与隔离汇编通过。本轮24生产输入变化、14556保持。最终指针以production-verification.json与新FREEZE.json为准。

产品V1.3.1、增强V2.0.12、VIN模式。保持旧匹配规则、原厂等于1门控、F1/F10、导航采集、按钮图标、作者/增强身份、证书、原厂SO与兼容条件。保留全部历史APK/AEP。严格源供词、真实像素、语音和新v3日志尚待车端验证；当前不安装、不写设置、不上传或发布。

在工程根目录按顺序执行：

```powershell
& 'E:/WorkBuddy/resources/vendor/python/python.exe' -X utf8 -B 'E:/muwindown/HozonMultiWindow-app-enhance/patches/media-next-20261108/freeze_inputs.py' --check
& 'E:/WorkBuddy/resources/vendor/python/python.exe' -X utf8 -B 'E:/muwindown/HozonMultiWindow-app-enhance/scripts/build_release.py'
& 'E:/WorkBuddy/resources/vendor/python/python.exe' -X utf8 -B 'E:/muwindown/HozonMultiWindow-app-enhance/patches/media-next-20261108/freeze_inputs.py' --check
```

仅运行一次完整入口。保存PID、audit目录、完整入口终态、前后freeze退出码、最终APK/发行记录/AEP/索引的路径/大小/摘要及最终验包报告。写入原builder自己的V212发行交付目录，冻结后不写本目录或生产。失败保留全部材料并报告具体失败，不改断言、不盲目重建。buildExitCode=0不能代替finalVerificationExitCode与entryExitCode=0；源码正确不能代替最终签名包内容正确。
